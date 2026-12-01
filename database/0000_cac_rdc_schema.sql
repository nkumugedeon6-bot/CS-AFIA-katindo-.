-- ============ ROLES & PROFILES ============
create type public.app_role as enum ('admin','medecin','infirmier','sage_femme','laborantin','pharmacien','nutritionniste','reco');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  facility text,
  health_zone text,
  phone text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
grant select, insert, update on public.profiles to authenticated;
grant all on public.profiles to service_role;
alter table public.profiles enable row level security;

create table public.user_roles (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade not null,
  role public.app_role not null,
  created_at timestamptz not null default now(),
  unique (user_id, role)
);
grant select, insert, delete on public.user_roles to authenticated;
grant all on public.user_roles to service_role;
alter table public.user_roles enable row level security;

create or replace function public.has_role(_user_id uuid, _role public.app_role)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.user_roles where user_id = _user_id and role = _role)
$$;

create or replace function public.has_any_role(_user_id uuid, _roles public.app_role[])
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.user_roles where user_id = _user_id and role = any(_roles))
$$;

-- every clinical staff role (excludes reco)
create or replace function public.is_clinical(_user_id uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select public.has_any_role(_user_id, array['admin','medecin','infirmier','sage_femme','laborantin','pharmacien','nutritionniste']::public.app_role[])
$$;

create or replace function public.has_some_role(_user_id uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.user_roles where user_id = _user_id)
$$;

create policy "profiles self read" on public.profiles for select to authenticated
  using (id = auth.uid() or public.has_some_role(auth.uid()));
create policy "profiles self update" on public.profiles for update to authenticated
  using (id = auth.uid()) with check (id = auth.uid());
create policy "profiles self insert" on public.profiles for insert to authenticated
  with check (id = auth.uid());

create policy "roles read own or admin" on public.user_roles for select to authenticated
  using (user_id = auth.uid() or public.has_role(auth.uid(),'admin'));
create policy "roles admin insert" on public.user_roles for insert to authenticated
  with check (public.has_role(auth.uid(),'admin'));
create policy "roles admin delete" on public.user_roles for delete to authenticated
  using (public.has_role(auth.uid(),'admin'));

-- new user: profile + first user becomes admin
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name)
  values (new.id, coalesce(new.raw_user_meta_data->>'full_name', new.raw_user_meta_data->>'name', ''));
  if not exists (select 1 from public.user_roles where role = 'admin') then
    insert into public.user_roles (user_id, role) values (new.id, 'admin');
  end if;
  return new;
end $$;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.handle_new_user();

create or replace function public.touch_updated_at()
returns trigger language plpgsql set search_path = public as $$
begin new.updated_at = now(); return new; end $$;
create trigger profiles_touch before update on public.profiles for each row execute function public.touch_updated_at();

-- ============ AUDIT (immutable) ============
create table public.audit_log (
  id bigint generated always as identity primary key,
  occurred_at timestamptz not null default now(),
  actor_id uuid,
  action text not null,
  table_name text not null,
  record_id uuid,
  old_data jsonb,
  new_data jsonb
);
grant select on public.audit_log to authenticated;
grant all on public.audit_log to service_role;
alter table public.audit_log enable row level security;
create policy "audit admin read" on public.audit_log for select to authenticated
  using (public.has_role(auth.uid(),'admin'));

create or replace function public.audit_block_changes()
returns trigger language plpgsql set search_path = public as $$
begin raise exception 'Le journal d''audit est immuable'; end $$;
create trigger audit_immutable before update or delete on public.audit_log
  for each row execute function public.audit_block_changes();

create or replace function public.audit_row()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.audit_log(actor_id, action, table_name, record_id, old_data, new_data)
  values (auth.uid(), tg_op, tg_table_name,
    coalesce((case when tg_op='DELETE' then old.id else new.id end), null),
    case when tg_op in ('UPDATE','DELETE') then to_jsonb(old) end,
    case when tg_op in ('INSERT','UPDATE') then to_jsonb(new) end);
  return coalesce(new, old);
end $$;

-- record reads ("qui a consulté quoi")
create or replace function public.log_access(_table text, _record uuid)
returns void language plpgsql security definer set search_path = public as $$
begin
  if not public.has_some_role(auth.uid()) then raise exception 'Accès refusé'; end if;
  insert into public.audit_log(actor_id, action, table_name, record_id) values (auth.uid(), 'READ', _table, _record);
end $$;
revoke execute on function public.log_access(text, uuid) from public, anon;
grant execute on function public.log_access(text, uuid) to authenticated;

-- ============ PATIENTS (FHIR Patient) ============
create sequence public.patient_mrn_seq;
create table public.patients (
  id uuid primary key default gen_random_uuid(),
  mrn text not null unique default ('CAC-' || lpad(nextval('public.patient_mrn_seq')::text, 6, '0')),
  family_name text not null,
  given_name text not null,
  sex text not null check (sex in ('male','female','other','unknown')),
  birth_date date,
  phone text,
  address text,
  health_zone text,
  emergency_contact text,
  created_by uuid default auth.uid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index patients_name_idx on public.patients (lower(family_name), lower(given_name));
grant select, insert, update on public.patients to authenticated;
grant all on public.patients to service_role;
alter table public.patients enable row level security;
create policy "patients read staff" on public.patients for select to authenticated using (public.has_some_role(auth.uid()));
create policy "patients insert staff" on public.patients for insert to authenticated with check (public.has_some_role(auth.uid()));
create policy "patients update clinical" on public.patients for update to authenticated using (public.is_clinical(auth.uid())) with check (public.is_clinical(auth.uid()));
create trigger patients_touch before update on public.patients for each row execute function public.touch_updated_at();

-- AllergyIntolerance
create table public.allergies (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  substance text not null,
  criticality text not null default 'low' check (criticality in ('low','high','unable-to-assess')),
  reaction text,
  recorded_by uuid default auth.uid(),
  created_at timestamptz not null default now()
);
-- Condition (antécédents / diagnostics)
create table public.conditions (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  icd_code text,
  label text not null,
  clinical_status text not null default 'active' check (clinical_status in ('active','resolved','inactive')),
  onset_date date,
  recorded_by uuid default auth.uid(),
  created_at timestamptz not null default now()
);
-- Consent
create table public.consents (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  scope text not null,
  granted boolean not null default true,
  recorded_by uuid default auth.uid(),
  created_at timestamptz not null default now()
);

-- Encounter
create table public.encounters (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  encounter_class text not null default 'AMB' check (encounter_class in ('AMB','EMER','IMP','HH')),
  status text not null default 'en_attente' check (status in ('en_attente','triage','en_consultation','termine','annule')),
  priority text not null default 'normale' check (priority in ('normale','urgente','critique')),
  reason text,
  exam_notes text,
  diagnosis_icd text,
  diagnosis_label text,
  practitioner_id uuid,
  started_at timestamptz not null default now(),
  ended_at timestamptz,
  created_by uuid default auth.uid(),
  updated_at timestamptz not null default now()
);
create trigger encounters_touch before update on public.encounters for each row execute function public.touch_updated_at();

-- Observation (vital-signs, laboratory, anthropometry)
create table public.observations (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  encounter_id uuid references public.encounters(id) on delete set null,
  category text not null check (category in ('vital-signs','laboratory','anthropometry','exam')),
  loinc_code text,
  label text not null,
  value_num numeric,
  value_text text,
  unit text,
  effective_at timestamptz not null default now(),
  recorded_by uuid default auth.uid()
);
create index observations_patient_idx on public.observations(patient_id, effective_at desc);

-- MedicationRequest
create table public.medication_requests (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  encounter_id uuid references public.encounters(id) on delete set null,
  stock_item_id uuid,
  medication text not null,
  dosage text not null,
  duration text,
  quantity integer not null default 1 check (quantity > 0),
  status text not null default 'active' check (status in ('active','dispensee','annulee')),
  prescriber_id uuid default auth.uid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create trigger medreq_touch before update on public.medication_requests for each row execute function public.touch_updated_at();

-- ServiceRequest + DiagnosticReport (laboratoire)
create table public.service_requests (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  encounter_id uuid references public.encounters(id) on delete set null,
  loinc_code text,
  label text not null,
  status text not null default 'demande' check (status in ('demande','preleve','resultat','valide','annule')),
  specimen text,
  specimen_collected_at timestamptz,
  result_value text,
  result_unit text,
  reference_range text,
  interpretation text check (interpretation in ('N','H','L','A','POS','NEG')),
  requested_by uuid default auth.uid(),
  resulted_by uuid,
  validated_by uuid,
  validated_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create trigger servreq_touch before update on public.service_requests for each row execute function public.touch_updated_at();

-- Immunization
create table public.immunizations (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  vaccine_code text not null,
  vaccine_label text not null,
  dose_number integer not null default 1,
  administered_at date not null default current_date,
  lot_number text,
  next_due date,
  recorded_by uuid default auth.uid(),
  created_at timestamptz not null default now()
);

-- Maternité / SSR
create table public.maternity_events (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  event_type text not null check (event_type in ('cpn','accouchement','post_partum','planification_familiale','suivi_nourrisson')),
  event_date date not null default current_date,
  gestational_age_weeks numeric,
  details jsonb not null default '{}'::jsonb,
  risk_flags text[] not null default '{}',
  next_due date,
  recorded_by uuid default auth.uid(),
  created_at timestamptz not null default now()
);

-- Nutrition
create table public.nutrition_assessments (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  assessed_at date not null default current_date,
  age_months integer,
  weight_kg numeric,
  height_cm numeric,
  muac_mm integer,
  oedema boolean not null default false,
  wfh_zscore numeric,
  status text not null check (status in ('normal','MAM','MAS')),
  protocol text,
  ration_notes text,
  recorded_by uuid default auth.uid(),
  created_at timestamptz not null default now()
);

-- ============ PHARMACIE ============
create table public.stock_items (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  name text not null,
  form text,
  unit text not null default 'unité',
  min_threshold integer not null default 0,
  max_threshold integer not null default 0,
  unit_cost numeric not null default 0,
  created_at timestamptz not null default now()
);
alter table public.medication_requests add constraint medreq_item_fk foreign key (stock_item_id) references public.stock_items(id) on delete set null;

create table public.stock_lots (
  id uuid primary key default gen_random_uuid(),
  item_id uuid not null references public.stock_items(id) on delete cascade,
  lot_number text not null,
  expiry_date date not null,
  quantity integer not null default 0 check (quantity >= 0),
  created_at timestamptz not null default now(),
  unique (item_id, lot_number)
);

create table public.stock_movements (
  id uuid primary key default gen_random_uuid(),
  item_id uuid not null references public.stock_items(id) on delete cascade,
  lot_id uuid not null references public.stock_lots(id) on delete cascade,
  movement_type text not null check (movement_type in ('entree','sortie','ajustement','dispensation')),
  quantity integer not null check (quantity <> 0),
  reason text,
  medication_request_id uuid references public.medication_requests(id) on delete set null,
  created_by uuid default auth.uid(),
  created_at timestamptz not null default now()
);

create or replace function public.apply_stock_movement()
returns trigger language plpgsql security definer set search_path = public as $$
declare delta integer;
begin
  delta := case when new.movement_type = 'entree' then abs(new.quantity)
                when new.movement_type in ('sortie','dispensation') then -abs(new.quantity)
                else new.quantity end;
  update public.stock_lots set quantity = quantity + delta where id = new.lot_id and item_id = new.item_id;
  if not found then raise exception 'Lot introuvable pour cet article'; end if;
  if new.movement_type = 'dispensation' and new.medication_request_id is not null then
    update public.medication_requests set status = 'dispensee' where id = new.medication_request_id;
  end if;
  return new;
end $$;
create trigger stock_movement_apply after insert on public.stock_movements for each row execute function public.apply_stock_movement();

create view public.stock_status with (security_invoker = true) as
  select i.id, i.code, i.name, i.unit, i.min_threshold, i.max_threshold, i.unit_cost,
    coalesce(sum(l.quantity) filter (where l.expiry_date >= current_date), 0)::int as quantity_valid,
    coalesce(sum(l.quantity) filter (where l.expiry_date < current_date), 0)::int as quantity_expired,
    min(l.expiry_date) filter (where l.quantity > 0 and l.expiry_date >= current_date) as next_expiry,
    (coalesce(sum(l.quantity) filter (where l.expiry_date >= current_date), 0) * i.unit_cost) as stock_value
  from public.stock_items i left join public.stock_lots l on l.item_id = i.id
  group by i.id;

-- ============ RECO ============
create table public.community_visits (
  id uuid primary key default gen_random_uuid(),
  client_uuid uuid not null unique,
  reco_id uuid not null default auth.uid(),
  patient_id uuid references public.patients(id) on delete set null,
  household text not null,
  village text,
  visit_type text not null check (visit_type in ('visite_domicile','sensibilisation','referencement','suivi')),
  findings text,
  referred boolean not null default false,
  referral_reason text,
  people_reached integer not null default 0,
  visited_at timestamptz not null,
  synced_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create trigger visits_touch before update on public.community_visits for each row execute function public.touch_updated_at();

-- ============ BIBLIOTHÈQUE ============
create table public.library_references (
  id uuid primary key default gen_random_uuid(),
  source text not null,
  external_id text not null,
  title text not null,
  authors text,
  journal text,
  pub_year integer,
  doi text,
  url text,
  abstract text,
  tags text[] not null default '{}',
  saved_by uuid default auth.uid(),
  created_at timestamptz not null default now(),
  unique (source, external_id)
);

-- ============ GRANTS ============
grant select, insert, update on public.allergies, public.conditions, public.consents, public.encounters, public.observations,
  public.medication_requests, public.service_requests, public.immunizations, public.maternity_events, public.nutrition_assessments,
  public.stock_items, public.stock_lots, public.community_visits, public.library_references to authenticated;
grant select, insert on public.stock_movements to authenticated;
grant delete on public.library_references to authenticated;
grant select on public.stock_status to authenticated;
grant all on public.allergies, public.conditions, public.consents, public.encounters, public.observations,
  public.medication_requests, public.service_requests, public.immunizations, public.maternity_events, public.nutrition_assessments,
  public.stock_items, public.stock_lots, public.stock_movements, public.community_visits, public.library_references to service_role;

alter table public.allergies enable row level security;
alter table public.conditions enable row level security;
alter table public.consents enable row level security;
alter table public.encounters enable row level security;
alter table public.observations enable row level security;
alter table public.medication_requests enable row level security;
alter table public.service_requests enable row level security;
alter table public.immunizations enable row level security;
alter table public.maternity_events enable row level security;
alter table public.nutrition_assessments enable row level security;
alter table public.stock_items enable row level security;
alter table public.stock_lots enable row level security;
alter table public.stock_movements enable row level security;
alter table public.community_visits enable row level security;
alter table public.library_references enable row level security;

-- Clinical data: clinical staff only (RECO excluded = cloisonnement)
create policy "allergies read" on public.allergies for select to authenticated using (public.is_clinical(auth.uid()));
create policy "allergies write" on public.allergies for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','medecin','infirmier','sage_femme']::public.app_role[]));
create policy "allergies update" on public.allergies for update to authenticated using (public.has_any_role(auth.uid(), array['admin','medecin','infirmier','sage_femme']::public.app_role[]));

create policy "conditions read" on public.conditions for select to authenticated using (public.is_clinical(auth.uid()));
create policy "conditions write" on public.conditions for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','medecin','sage_femme']::public.app_role[]));
create policy "conditions update" on public.conditions for update to authenticated using (public.has_any_role(auth.uid(), array['admin','medecin','sage_femme']::public.app_role[]));

create policy "consents read" on public.consents for select to authenticated using (public.is_clinical(auth.uid()));
create policy "consents write" on public.consents for insert to authenticated with check (public.is_clinical(auth.uid()));
create policy "consents update" on public.consents for update to authenticated using (public.is_clinical(auth.uid()));

create policy "encounters read" on public.encounters for select to authenticated using (public.is_clinical(auth.uid()));
create policy "encounters write" on public.encounters for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','medecin','infirmier','sage_femme','nutritionniste']::public.app_role[]));
create policy "encounters update" on public.encounters for update to authenticated using (public.has_any_role(auth.uid(), array['admin','medecin','infirmier','sage_femme','nutritionniste']::public.app_role[]));

create policy "observations read" on public.observations for select to authenticated using (public.is_clinical(auth.uid()));
create policy "observations write" on public.observations for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','medecin','infirmier','sage_femme','nutritionniste','laborantin']::public.app_role[]));

create policy "medreq read" on public.medication_requests for select to authenticated using (public.is_clinical(auth.uid()));
create policy "medreq write" on public.medication_requests for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','medecin','sage_femme']::public.app_role[]));
create policy "medreq update" on public.medication_requests for update to authenticated using (public.has_any_role(auth.uid(), array['admin','medecin','sage_femme','pharmacien']::public.app_role[]));

create policy "servreq read" on public.service_requests for select to authenticated using (public.is_clinical(auth.uid()));
create policy "servreq write" on public.service_requests for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','medecin','sage_femme','infirmier']::public.app_role[]));
create policy "servreq update" on public.service_requests for update to authenticated using (public.has_any_role(auth.uid(), array['admin','medecin','laborantin']::public.app_role[]));

create policy "immun read" on public.immunizations for select to authenticated using (public.is_clinical(auth.uid()));
create policy "immun write" on public.immunizations for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','medecin','infirmier','sage_femme']::public.app_role[]));

create policy "mater read" on public.maternity_events for select to authenticated using (public.is_clinical(auth.uid()));
create policy "mater write" on public.maternity_events for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','medecin','sage_femme','infirmier']::public.app_role[]));

create policy "nutri read" on public.nutrition_assessments for select to authenticated using (public.is_clinical(auth.uid()));
create policy "nutri write" on public.nutrition_assessments for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','medecin','infirmier','nutritionniste']::public.app_role[]));

create policy "items read" on public.stock_items for select to authenticated using (public.is_clinical(auth.uid()));
create policy "items write" on public.stock_items for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','pharmacien']::public.app_role[]));
create policy "items update" on public.stock_items for update to authenticated using (public.has_any_role(auth.uid(), array['admin','pharmacien']::public.app_role[]));
create policy "lots read" on public.stock_lots for select to authenticated using (public.is_clinical(auth.uid()));
create policy "lots write" on public.stock_lots for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','pharmacien']::public.app_role[]));
create policy "movements read" on public.stock_movements for select to authenticated using (public.is_clinical(auth.uid()));
create policy "movements write" on public.stock_movements for insert to authenticated with check (public.has_any_role(auth.uid(), array['admin','pharmacien']::public.app_role[]));

create policy "visits read" on public.community_visits for select to authenticated using (reco_id = auth.uid() or public.is_clinical(auth.uid()));
create policy "visits insert" on public.community_visits for insert to authenticated with check (reco_id = auth.uid() and public.has_some_role(auth.uid()));
create policy "visits update own" on public.community_visits for update to authenticated using (reco_id = auth.uid()) with check (reco_id = auth.uid());

create policy "library read" on public.library_references for select to authenticated using (public.has_some_role(auth.uid()));
create policy "library insert" on public.library_references for insert to authenticated with check (public.has_some_role(auth.uid()));
create policy "library delete" on public.library_references for delete to authenticated using (saved_by = auth.uid() or public.has_role(auth.uid(),'admin'));

-- ============ AUDIT TRIGGERS ============
do $$ declare t text; begin
  foreach t in array array['patients','allergies','conditions','consents','encounters','observations','medication_requests',
    'service_requests','immunizations','maternity_events','nutrition_assessments','stock_items','stock_lots','stock_movements',
    'community_visits','user_roles'] loop
    execute format('create trigger %I_audit after insert or update or delete on public.%I for each row execute function public.audit_row()', t, t);
  end loop;
end $$;

revoke execute on function public.audit_row() from public, anon, authenticated;
revoke execute on function public.handle_new_user() from public, anon, authenticated;
revoke execute on function public.apply_stock_movement() from public, anon, authenticated;