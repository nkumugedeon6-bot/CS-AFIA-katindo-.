-- =============================================================================
-- Migration 0001: Protection PSEA, Incidents de Sécurité & Conflits Cliniques
-- Projet : Écosystème Numérique Zéro-Papier – Centre de Santé Afia Katindo
-- Référence CDC : CDC-FHM-AK-2026 (Articles 29, 30, 31, 33)
-- Charte : Le Livre du Bâtisseur Numérique (Chapitres 1 & 2)
-- =============================================================================

-- 1. Types énumérés pour la gestion PSEA (Protection contre l'Exploitation et les Abus Sexuels)
DO $$ BEGIN
    CREATE TYPE psea_category AS ENUM (
        'exploitation_sexuelle',
        'abus_sexuel',
        'harcelement_sexuel',
        'discrimination_genre',
        'autre_atteinte'
    );
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
    CREATE TYPE psea_status AS ENUM (
        'recu',
        'evaluation_preliminaire',
        'en_cours_d_assistance',
        'enquete_disciplinaire',
        'transmis_autorites_competentes',
        'clos_resolu',
        'clos_non_firme'
    );
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
    CREATE TYPE psea_severity AS ENUM (
        'faible',
        'moyen',
        'grave',
        'critique_danger_imminent'
    );
EXCEPTION WHEN duplicate_object THEN null; END $$;

-- 2. Types énumérés pour la gestion des incidents de sécurité (Article 31)
DO $$ BEGIN
    CREATE TYPE security_incident_category AS ENUM (
        'violation_donnees',
        'acces_non_autorise',
        'perte_de_materiel',
        'panne_serveur_locale',
        'coupure_prolongee_synchro',
        'usurpation_identite',
        'tentative_intrusion'
    );
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
    CREATE TYPE security_incident_severity AS ENUM (
        'mineur',
        'modere',
        'majeur',
        'critique'
    );
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
    CREATE TYPE security_incident_status AS ENUM (
        'detecte',
        'en_analyse',
        'contenu',
        'resolu',
        'post_mortem_clos'
    );
EXCEPTION WHEN duplicate_object THEN null; END $$;

-- 3. Types pour la résolution des conflits de synchronisation clinique (Article 33)
DO $$ BEGIN
    CREATE TYPE sync_conflict_status AS ENUM (
        'en_attente_arbitrage',
        'resolu_serveur_retenu',
        'resolu_local_ecrase',
        'resolu_fusion_manuelle'
    );
EXCEPTION WHEN duplicate_object THEN null; END $$;

-- =============================================================================
-- TABLE 1 : psea_reports (Signalements PSEA - Article 30)
-- Confidentialité stricte : Ségrégation d'accès hermétique (RLS dédiée)
-- =============================================================================
CREATE TABLE IF NOT EXISTS public.psea_reports (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    reference_code VARCHAR(32) NOT NULL UNIQUE, -- Code anonymisé pour suivi par le plaignant
    category psea_category NOT NULL,
    severity psea_severity NOT NULL DEFAULT 'moyen',
    incident_date DATE,
    incident_location TEXT,
    description TEXT NOT NULL,
    alleged_perpetrator_role TEXT, -- Rôle présumé (sans forcer l'accusation formelle)
    immediate_protection_needed BOOLEAN NOT NULL DEFAULT false,
    medical_assistance_needed BOOLEAN NOT NULL DEFAULT false,
    psychosocial_support_needed BOOLEAN NOT NULL DEFAULT false,
    contact_phone_encrypted TEXT, -- Chiffré ou protégé
    contact_preferred_method TEXT,
    status psea_status NOT NULL DEFAULT 'recu',
    assigned_focal_point_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    actions_taken TEXT,
    resolution_notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- =============================================================================
-- TABLE 2 : psea_case_notes (Notes de suivi confidentielles PSEA)
-- =============================================================================
CREATE TABLE IF NOT EXISTS public.psea_case_notes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    report_id UUID NOT NULL REFERENCES public.psea_reports(id) ON DELETE CASCADE,
    author_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE RESTRICT,
    note TEXT NOT NULL,
    is_external_transmission BOOLEAN NOT NULL DEFAULT false,
    transmitted_to TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- =============================================================================
-- TABLE 3 : security_incidents (Registre des incidents de sécurité - Article 31)
-- =============================================================================
CREATE TABLE IF NOT EXISTS public.security_incidents (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title VARCHAR(255) NOT NULL,
    category security_incident_category NOT NULL,
    severity security_incident_severity NOT NULL DEFAULT 'modere',
    status security_incident_status NOT NULL DEFAULT 'detecte',
    description TEXT NOT NULL,
    impacted_assets TEXT[], -- Équipements ou tables impactées
    containment_measures TEXT, -- Mesures conservatoires immédiates
    remediation_plan TEXT, -- Plan de correction pérenne
    detected_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    contained_at TIMESTAMPTZ,
    resolved_at TIMESTAMPTZ,
    reported_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    lead_investigator_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- =============================================================================
-- TABLE 4 : clinical_sync_conflicts (Registre des conflits de synchro - Article 33)
-- Empêche l'écrasement automatique silencieux des données cliniques
-- =============================================================================
CREATE TABLE IF NOT EXISTS public.clinical_sync_conflicts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_name VARCHAR(64) NOT NULL,
    record_uuid UUID NOT NULL,
    patient_id UUID REFERENCES public.patients(id) ON DELETE CASCADE,
    client_payload JSONB NOT NULL, -- Donnée envoyée par l'appareil déconnecté
    server_payload JSONB NOT NULL, -- Donnée existant déjà sur le serveur
    client_device_id TEXT,
    submitted_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    status sync_conflict_status NOT NULL DEFAULT 'en_attente_arbitrage',
    arbitrated_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    arbitration_notes TEXT,
    arbitrated_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- =============================================================================
-- INDEX DE PERFORMANCE ET INTÉGRITÉ
-- =============================================================================
CREATE INDEX IF NOT EXISTS idx_psea_reports_status ON public.psea_reports(status);
CREATE INDEX IF NOT EXISTS idx_psea_reports_reference ON public.psea_reports(reference_code);
CREATE INDEX IF NOT EXISTS idx_security_incidents_status ON public.security_incidents(status);
CREATE INDEX IF NOT EXISTS idx_sync_conflicts_status ON public.clinical_sync_conflicts(status);
CREATE INDEX IF NOT EXISTS idx_sync_conflicts_patient ON public.clinical_sync_conflicts(patient_id);

-- =============================================================================
-- TRIGGERS POUR LA GESTION AUTOMATIQUE DE updated_at
-- =============================================================================
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trigger_psea_reports_updated_at ON public.psea_reports;
CREATE TRIGGER trigger_psea_reports_updated_at
    BEFORE UPDATE ON public.psea_reports
    FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

DROP TRIGGER IF EXISTS trigger_security_incidents_updated_at ON public.security_incidents;
CREATE TRIGGER trigger_security_incidents_updated_at
    BEFORE UPDATE ON public.security_incidents
    FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

-- =============================================================================
-- SÉCURITÉ ET POLITIQUES RLS (ROW LEVEL SECURITY)
-- =============================================================================
ALTER TABLE public.psea_reports ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.psea_case_notes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.security_incidents ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.clinical_sync_conflicts ENABLE ROW LEVEL SECURITY;

-- Politiques PSEA :
-- 1. Tout utilisateur authentifié ou anonyme peut déposer un signalement (principe d'accessibilité)
DROP POLICY IF EXISTS "PSEA: Création ouverte pour signalement" ON public.psea_reports;
CREATE POLICY "PSEA: Création ouverte pour signalement"
    ON public.psea_reports
    FOR INSERT
    TO authenticated, anon
    WITH CHECK (true);

-- 2. Seuls le point focal PSEA désigné ou l'administrateur strict peuvent lire les signalements
DROP POLICY IF EXISTS "PSEA: Lecture restreinte au point focal et admin" ON public.psea_reports;
CREATE POLICY "PSEA: Lecture restreinte au point focal et admin"
    ON public.psea_reports
    FOR SELECT
    TO authenticated
    USING (
        auth.jwt() ->> 'role_name' IN ('point_focal_psea', 'directeur', 'administrateur_systeme')
        OR assigned_focal_point_id = auth.uid()
    );

-- 3. Mise à jour restreinte au point focal
DROP POLICY IF EXISTS "PSEA: Mise à jour réservée au point focal" ON public.psea_reports;
CREATE POLICY "PSEA: Mise à jour réservée au point focal"
    ON public.psea_reports
    FOR UPDATE
    TO authenticated
    USING (
        auth.jwt() ->> 'role_name' IN ('point_focal_psea', 'directeur', 'administrateur_systeme')
        OR assigned_focal_point_id = auth.uid()
    );

-- Politiques Incidents de sécurité :
DROP POLICY IF EXISTS "SecIncidents: Lecture personnel autorisé" ON public.security_incidents;
CREATE POLICY "SecIncidents: Lecture personnel autorisé"
    ON public.security_incidents
    FOR SELECT
    TO authenticated
    USING (
        auth.jwt() ->> 'role_name' IN ('administrateur_systeme', 'coordinateur_technique', 'directeur')
    );

DROP POLICY IF EXISTS "SecIncidents: Insertion signalement technique" ON public.security_incidents;
CREATE POLICY "SecIncidents: Insertion signalement technique"
    ON public.security_incidents
    FOR INSERT
    TO authenticated
    WITH CHECK (true);

-- Politiques Conflits de synchronisation clinique :
-- Les soignants (titulaire, médecin, infirmier) doivent pouvoir voir et arbitrer les conflits
DROP POLICY IF EXISTS "SyncConflicts: Soignants et direction" ON public.clinical_sync_conflicts;
CREATE POLICY "SyncConflicts: Soignants et direction"
    ON public.clinical_sync_conflicts
    FOR ALL
    TO authenticated
    USING (
        auth.jwt() ->> 'role_name' IN ('medecin', 'infirmier_titulaire', 'infirmier', 'administrateur_systeme')
    );

-- =============================================================================
-- LOGS D'AUDIT SUR LES NOUVELLES TABLES
-- =============================================================================
CREATE OR REPLACE FUNCTION public.audit_log_security_events()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO public.audit_logs (
        user_id,
        action,
        resource_type,
        resource_id,
        details,
        created_at
    ) VALUES (
        auth.uid(),
        TG_OP,
        TG_TABLE_NAME,
        COALESCE(NEW.id, OLD.id),
        jsonb_build_object(
            'timestamp', now(),
            'action_type', TG_OP,
            'table', TG_TABLE_NAME
        ),
        now()
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

DROP TRIGGER IF EXISTS trigger_audit_psea ON public.psea_reports;
CREATE TRIGGER trigger_audit_psea
    AFTER INSERT OR UPDATE OR DELETE ON public.psea_reports
    FOR EACH ROW EXECUTE FUNCTION public.audit_log_security_events();

DROP TRIGGER IF EXISTS trigger_audit_sec_incidents ON public.security_incidents;
CREATE TRIGGER trigger_audit_sec_incidents
    AFTER INSERT OR UPDATE OR DELETE ON public.security_incidents
    FOR EACH ROW EXECUTE FUNCTION public.audit_log_security_events();
