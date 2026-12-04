# Afia Katindo — Code source complet

Fichiers modifiés dans cette livraison : src/components/demo/app-shell.tsx, src/routes/__root.tsx, src/assets/logo-emblem.png (réduit), public/favicon.png (créé), public/favicon.ico (supprimé).

## public/favicon.png
(fichier binaire, dans l archive)

## .env.example

````example
# Copiez ce fichier en ".env" puis renseignez vos valeurs (Supabase > Project Settings > API).
# Ces deux valeurs sont publiques (protégées par les règles RLS) : elles peuvent être côté navigateur.
VITE_SUPABASE_URL=https://VOTRE-PROJET.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=sb_publishable_xxxxxxxxxxxxxxxx

# Clé SECRÈTE — uniquement côté serveur, jamais dans le code ni préfixée VITE_.
# SUPABASE_SERVICE_ROLE_KEY=

# Cible de déploiement du serveur (Netlify)
NITRO_PRESET=netlify

````

## .gitignore

````gitignore
# Logs
logs
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*
pnpm-debug.log*
lerna-debug.log*

node_modules
dist
dist-ssr
.output
.vinxi
.tanstack/**
.nitro
*.local

# Wrangler / Cloudflare
.wrangler/
.dev.vars

# Editor directories and files
.vscode/*
!.vscode/extensions.json
.idea
.DS_Store
*.suo
*.ntvs*
*.njsproj
*.sln
*.sw?

# Secrets
.env
.env.*
!.env.example
.netlify

````

## .prettierignore

````prettierignore
node_modules
dist
.output
.vinxi
pnpm-lock.yaml
package-lock.json
bun.lock
routeTree.gen.ts

````

## .prettierrc

````prettierrc
{
  "printWidth": 100,
  "semi": true,
  "singleQuote": false,
  "trailingComma": "all"
}

````

## AGENTS.md

````md
<!-- LOVABLE:BEGIN -->
> [!IMPORTANT]
> This project is connected to [Lovable](https://lovable.dev). Avoid rewriting
> published git history — force pushing, or rebasing/amending/squashing commits
> that are already pushed — as it rewrites history on Lovable's side and the
> user will likely lose their project history.
>
> Commits you push to the connected branch sync back to Lovable and show up in
> the editor, so keep the branch in a working state.

## What Lovable manages

Rules outside this block are the project's own. Change the pieces below in
Lovable, not by hand. With the [Lovable MCP](https://mcp.lovable.dev)
connected, `send_message` asks Lovable to do it; otherwise ask the user to
use the editor.

- **Database.** Do not add or edit `supabase/migrations/` or `drizzle/`.
  Ask Lovable to change the schema.
- **Generated files.** Do not edit a file whose header says it is automatically
  generated.
- **AI gateway.** Keep model calls on Lovable's gateway, and keep
  `LOVABLE_API_KEY` out of browser code.
- **Connectors.** Lovable provides native connectors. `list_connectors` shows
  which are enabled; `add_connector` only returns the dashboard link. When a
  connector is enabled, calls go through the connector gateway and need
  `LOVABLE_API_KEY`. When Lovable does not provide one, users can bring their
  own key and store it in Secrets.
- **Secrets.** Lovable manages them. Do not put secret values in the repo.
<!-- LOVABLE:END -->

- Keep demo form additions and laboratory transitions in local React state, with regression tests; persistent storage belongs to a separately authorized migration.
- The Supabase integration design (table mapping, schema gaps, views, RLS checks, execution order) lives in `docs/INTEGRATION-SUPABASE.md`; read and update it before writing any database query, and keep it the single source of truth for the migration.
- Never wire a module to the database while its screen/schema mismatch is unresolved: list the mismatch in that document and get it arbitrated first.

- AI calls go only through createServerFn using LOVABLE_API_KEY (src/lib/*.functions.ts); never from the browser. Why: keeps the key server-side.
- Quiz pass rule lives in src/lib/quiz.ts (SEUIL_REUSSITE), tested in src/test/quiz.test.ts. Why: single source for certificate eligibility.

````

## README.md

````md
# Écosystème Numérique Zéro-Papier — Centre de Santé Afia Katindo (Goma, RDC)

Prototype navigable d'un système de gestion intégré pour centre de santé :
tableau de bord, patients, consultations, maternité (CPN), vaccination, nutrition,
laboratoire, pharmacie (FEFO), RECO, signalements, formation et administration.

> **État actuel : PROTOTYPE DE DÉMONSTRATION.** L'interface fonctionne entièrement avec
> des **données fictives en mémoire** (`src/lib/demo-data.ts`). Rien n'est enregistré et un
> rechargement efface les ajouts. Le schéma de base de données Supabase est fourni dans
> `supabase/` et prêt à être installé, mais **l'interface n'y est pas encore branchée**.
> Ne pas utiliser pour des soins réels.

## Technologies
- React 19 + TanStack Start / TanStack Router (routage par fichiers dans `src/routes/`)
- Vite 8, TypeScript, Tailwind CSS v4 (thème dans `src/styles.css`), composants shadcn/ui
- Tests : Vitest + Testing Library
- Base de données prévue : Supabase (PostgreSQL + RLS) — `supabase/schema.sql`
- Hébergement : Netlify (`netlify.toml`)

## Structure
```
src/routes/            un fichier par écran (index.tsx = tableau de bord)
src/components/demo/   gabarit, menu, formulaires de démonstration
src/components/ui/     composants d'interface
src/lib/demo-data.ts   données fictives + matrice d'accès simulée par rôle
src/lib/demo-context.tsx  rôle choisi et mode démonstration
supabase/schema.sql    tables, droits, rôles et règles de sécurité (RLS)
supabase/seed.sql      données fictives optionnelles
netlify.toml           configuration de déploiement
.env.example           modèle des variables d'environnement
docs/DEPLOIEMENT.md    guide GitHub + Supabase + Netlify
```

## Installation locale
Prérequis : Node.js 22+ (ou Bun).
```bash
npm install          # ou : bun install
cp .env.example .env # facultatif tant que l'interface n'utilise pas Supabase
npm run dev          # http://localhost:8080 (ou le port affiché)
npm test             # tests automatisés
npm run build        # compilation de production
```

## Déploiement
Voir **[docs/DEPLOIEMENT.md](docs/DEPLOIEMENT.md)**.

````

## bun.lock
(fichier généré, dans l archive)

## bunfig.toml

````toml
[install]
saveTextLockfile = true
# 24h supply-chain guard: skip package versions published less than a day ago.
minimumReleaseAge = 86400
# Each entry bypasses the 24h guard for one package — confirm with the user
# before adding any.
minimumReleaseAgeExcludes = ["@lovable.dev/vite-tanstack-config", "@lovable.dev/mcp-js", "@lovable.dev/ai-gateway", "@lovable.dev/email-js", "@lovable.dev/webhooks-js"]

````

## components.json

````json
{
  "$schema": "https://ui.shadcn.com/schema.json",
  "style": "new-york",
  "rsc": false,
  "tsx": true,
  "tailwind": {
    "css": "src/styles.css",
    "baseColor": "slate",
    "cssVariables": true,
    "prefix": ""
  },
  "iconLibrary": "lucide",
  "rtl": false,
  "aliases": {
    "components": "@/components",
    "utils": "@/lib/utils",
    "ui": "@/components/ui",
    "lib": "@/lib",
    "hooks": "@/hooks"
  },
  "registries": {}
}

````

## docs/DEPLOIEMENT.md

````md
# Guide de déploiement — GitHub, Supabase, Netlify

## 1. Mettre le code sur votre GitHub

**Option A — depuis Lovable (recommandé, synchronisation automatique)**
1. Dans Lovable : *Project settings → Git → Connect GitHub*.
2. Autorisez votre compte ; un dépôt privé est créé et reçoit tout le code.
3. Chaque modification faite dans Lovable y est poussée, et inversement.

**Option B — depuis l'archive ZIP**
```bash
unzip afia-katindo-source.zip && cd afia-katindo
git init && git add . && git commit -m "Version initiale"
git branch -M main
git remote add origin https://github.com/VOTRE-COMPTE/afia-katindo.git
git push -u origin main
```
Le fichier `.env` n'est jamais envoyé (exclu par `.gitignore`).

## 2. Créer la base Supabase
1. https://supabase.com → *New project* (région proche, ex. Europe). Notez le mot de passe.
2. *SQL Editor → New query* : collez tout `supabase/schema.sql` → *Run*.
3. (Facultatif, test uniquement) exécutez `supabase/seed.sql` pour des données fictives.
4. *Authentication → Providers* : laissez *Email* activé ; désactivez les inscriptions
   publiques (*Allow new users to sign up*) pour qu'un centre de santé ne reçoive pas d'inconnus.
5. Créez les comptes du personnel : *Authentication → Users → Add user*.
6. Attribuez un rôle à chacun (SQL Editor) :
   ```sql
   insert into public.user_roles (user_id, role)
   select id, 'titulaire' from auth.users where email = 'titulaire@exemple.cd';
   ```
   Rôles : `titulaire`, `infirmier`, `maternite`, `laboratoire`, `pharmacie`, `reco`, `administration`.
7. *Project Settings → API* : copiez **Project URL** et **publishable/anon key**.
   Ne copiez jamais la clé *service_role / secret* dans le code ou dans une variable `VITE_`.

## 3. Variables d'environnement
| Variable | Où | Rôle |
|---|---|---|
| `VITE_SUPABASE_URL` | `.env` local + Netlify | Adresse du projet Supabase |
| `VITE_SUPABASE_PUBLISHABLE_KEY` | `.env` local + Netlify | Clé publique (protégée par RLS) |
| `SUPABASE_SERVICE_ROLE_KEY` | Netlify uniquement, si besoin serveur | Clé secrète — jamais côté navigateur |
| `NITRO_PRESET` | déjà dans `netlify.toml` (`netlify`) | Cible de compilation |

## 4. Déployer sur Netlify
1. https://app.netlify.com → *Add new site → Import an existing project → GitHub*.
2. Choisissez le dépôt. Les réglages sont lus depuis `netlify.toml` :
   commande `npm run build`, dossier publié `dist`, Node 22, `NITRO_PRESET=netlify`.
3. *Site configuration → Environment variables* : ajoutez les variables du tableau.
4. *Deploy*. Chaque `git push` sur `main` redéploie automatiquement.
5. Domaine personnalisé : *Domain management → Add a domain*.

## 5. Brancher l'interface sur Supabase (étape de développement suivante)
Le prototype lit aujourd'hui `src/lib/demo-data.ts`. Pour passer en production :
1. `npm install @supabase/supabase-js`
2. Créer `src/lib/supabase.ts` :
   ```ts
   import { createClient } from "@supabase/supabase-js";
   export const supabase = createClient(
     import.meta.env.VITE_SUPABASE_URL,
     import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY,
   );
   ```
3. Ajouter un écran de connexion (`supabase.auth.signInWithPassword`).
4. Remplacer, module par module, les listes fictives par des lectures/écritures
   (`supabase.from("patients").select()` / `.insert()`), les tables portant les mêmes noms
   que les modules.
5. Remplacer le sélecteur de rôle simulé par la lecture de `user_roles` : la vraie
   sécurité est assurée par les règles RLS du schéma, pas par l'interface.

## Avant tout usage réel
Données de santé : faites valider l'hébergement, les sauvegardes, la confidentialité et les
accès par la direction du centre et selon la réglementation applicable en RDC.

````

## docs/INTEGRATION-SUPABASE.md

````md
# Conception d'intégration Supabase — Afia Katindo

**Statut : document de conception. Aucun code applicatif modifié, aucune base créée, aucune variable d'environnement lue, aucune migration appliquée.**
Objectif : que le branchement réel se fasse ensuite en un minimum d'appels, sans approximation ni allers-retours.

Périmètre : remplacer progressivement les lectures de `src/lib/demo-data.ts` par des requêtes Supabase, imposer l'authentification et les rôles côté serveur, et rendre l'application utilisable avec une connexion instable (Goma).

Cible d'hébergement choisie : **compte Supabase du centre + Netlify** (Path B ci-dessous). Le Path A (Lovable Cloud) est documenté pour comparaison.

---

## 0. État des lieux vérifié

| Constat | Vérifié dans |
|---|---|
| 13 fichiers lisent encore les données fictives | `rg -l "demo-data"` → app-shell, ui-bits, demo-context, et 11 routes |
| `@tanstack/react-query` est déjà installé | `package.json` (`^5.101.1`) |
| `@supabase/supabase-js` n'est **pas** installé | `node_modules/@supabase` absent |
| Aucun middleware d'authentification serveur | `src/start.ts` : `requestMiddleware` seulement, pas de `functionMiddleware` |
| Le rôle affiché vient d'un `useState` local | `src/lib/demo-context.tsx` |
| Les 12 écrans sont stables et le build est vert | journal de build + tests Vitest existants |
| `signalements.tsx` n'affiche aucune ligne, même fictive | `src/routes/signalements.tsx` |

Conséquence structurante : l'application est rendue en **SSR** (TanStack Start). Un client Supabase qui ne lit la session que dans `localStorage` n'aura **aucune session pendant le rendu serveur**. Les loaders de serveur ne pourront donc pas lire les données protégées. La conception ci-dessous impose des cookies.

---

## 1. Couche client (3 fichiers, aucun secret côté navigateur)

| Fichier | Rôle |
|---|---|
| `src/lib/supabase.ts` | Client navigateur (`createBrowserClient` de `@supabase/ssr`) + client de lecture publique. Lit `VITE_SUPABASE_URL` et `VITE_SUPABASE_PUBLISHABLE_KEY`. |
| `src/lib/supabase.server.ts` | Client serveur (`createServerClient` de `@supabase/ssr`) lié aux cookies de la requête, pour les loaders SSR et les fonctions serveur. |
| `src/lib/auth.ts` | Hook `useAuth()` : session, profil, tableau des rôles, `hasRole()`, `hasAnyRole()`, `signOut()`. |

Règles non négociables :
- La clé `service_role` / `SUPABASE_SECRET_KEY` **ne doit jamais** être importée dans un fichier reachable depuis le navigateur, ni porter un préfixe `VITE_`.
- Aucun accès anonyme : le schéma ne accorde rien à `anon`. Une page ouverte sans session doit afficher l'écran de connexion, jamais une liste de patients.
- Les variables `VITE_` sont publiques par nature : seule la clé publishable y a sa place, car la protection vient des règles RLS.

## 2. Authentification et rôles réels

1. Écran `/connexion` : `signInWithPassword`. Aucun lien « créer un compte » : les comptes du personnel sont créés à la main par la direction.
2. Layout protégé `_authenticated` : le loader vérifie la session via le client serveur et redirige vers `/connexion` sinon.
3. `useAuth()` lit `user_roles` **via RLS** (l'utilisateur ne voit que ses propres lignes, ou tout s'il est titulaire). Aucun rôle n'est stocké dans `localStorage`, aucun rôle n'est passé en paramètre d'une requête.
4. `DemoProvider` est remplacé : le sélecteur de rôle de démonstration disparaît une fois la base branchée ; il est remplacé par le nom de la session et ses rôles réels.
5. `src/start.ts` : ajout de `functionMiddleware` qui apporte le jeton porteur à chaque fonction serveur (middleware existant conservé, jamais remplacé).

## 3. Résilience terrain (connexion instable)

- **Lecture** : TanStack Query avec `retry: 3` (retour exponentiel), `staleTime` court pour les files d'attente, plus long pour les référentiels, `refetchOnWindowFocus` activé.
- **Bandeau réseau** : état `navigator.onLine` + événement `offline` → bandeau « Vous êtes hors ligne : les saisies seront renvoyées ».
- **Envoi en attente (outbox)** : les écritures non envoyées sont gardées dans IndexedDB, **uniquement les champs nécessaires à l'opération** (table, lignes, horodatage, identifiant local), jamais un dossier patient complet. Renvoi automatique au retour de connexion, avec suppression après accusé de réception, et purge totale à la déconnexion.
- **Avertissement honnête** : IndexedDB n'est pas chiffré. Sur un poste partagé d'un centre de santé, cette file d'attente doit rester courte et courte durée. Cette limite doit être écrite à l'écran, pas seulement dans le code.
- **Conflits** : chaque table touchée porte un `updated_at` ; une écriture partisante compare `updated_at` avant d'écrire et signale un conflit plutôt que d'écraser.

## 4. Correspondance module → table

| Module (route) | Table | Lecture | Écriture |
|---|---|---|---|
| Tableau de bord (`index.tsx`) | toutes | `v_dashboard` ou 6 requêtes parallèles | — |
| Patients | `patients` | `v_patients_synthese` | `insert` + `journal_audit` |
| Consultations | `consultations` | `select` + jointure `patients` | `insert`, `update` statut |
| Maternité / CPN | `maternite_suivis` | `select` + jointure | `insert`, `update` |
| Vaccination | `vaccinations` | `select` + jointure | `insert`, `update` |
| Nutrition | `nutrition_suivis` | `select` + jointure | `insert`, `update` |
| Laboratoire | `examens_labo` | `select` + jointures | `insert`, `update` statut, `resultat` |
| Pharmacie | `produits`, `lots`, `v_stock_fefo`, `mouvements_stock` | vue FEFO | `insert` lot, fonction `sortir_lot_fefo` |
| RECO | `reco_visites` | `select` + jointure `profiles` | `insert`, `update` |
| Signalements PSEA | `signalements_psea` (à créer) | `select` titulaire/désignés | `insert` |
| Surveillance épidémiologique | `signalements` | `select` titulaire | `insert`, `update` statut |
| Formation | `formations`, `formation_progressions` | `select` | `update` progression |
| Administration | `user_roles`, `profiles`, `journal_audit` | `select` | `insert`/`delete` rôle (titulaire), `insert` audit |

## 5. Écarts entre les écrans actuels et le schéma

Chaque écart doit être tranché **avant** d'écrire les requêtes, sinon le branchement produira des approximations.

| # | Écart | Détail | Décision à prendre |
|---|---|---|---|
| 1 | Âge du patient | `patients` a `date_naissance`, les écrans affichent `age` | Calculer à l'affichage depuis `date_naissance` ; aucune colonne `age` |
| 2 | « Dernière visite » et « programme » | Absents de `patients` | Vue `v_patients_synthese` (voir §6) |
| 3 | Vocabulaire des statuts de consultation | Écran : `en attente / en cours / terminé`. Schéma : `En attente / En cours / Terminée / Référée` | Une seule source de vérité : les valeurs du schéma. Constante `STATUTS_CONSULT` partagée |
| 4 | Prochaine date de CPN | Écran affiche `prochain`, `maternite_suivis` n'a que `date_visite` | Ajouter `date_prochaine date` à `maternite_suivis` |
| 5 | Statut de suivi CPN | Écran : Planifié / Manqué / À confirmer / Aujourd'hui. Non stocké | Dérivé à partir de `date_prochaine` ; ne pas le stocker |
| 6 | Statut « Validé » au laboratoire | L'écran a 5 statuts, la contrainte SQL en a 4 | Ajouter `'Validé'` à la contrainte `examens_labo_statut_check` |
| 7 | Demandeur d'un examen | `examens_labo` n'a que `technicien_id` | Ajouter `demandeur_id uuid references auth.users` |
| 8 | Suivi nutrition | Écran : Suivi actif / À revoir / Clôturé. Schéma : `classification`, `prise_en_charge` | Ajouter `statut_suivi text` à `nutrition_suivis` |
| 9 | RECO : compteurs | Écran : `menages` et `references` en nombres. Schéma : `menage text`, `reference_cs boolean` | Ajouter `menages int`, `references int` ; garder `menage` comme nom du ménage |
| 10 | Statut RECO | Écran : Rapport reçu / Référence à suivre / Rapport en retard | Dérivé (date + references) ou colonne `statut` — trancher |
| 11 | Catégorie de formation | Écran affiche `categorie`, `formations` ne l'a pas | Ajouter `categorie text` |
| 12 | Durée de formation | Écran : `"30 min"`, schéma : `duree_min int` | Stocker l'entier, formater à l'affichage |
| 13 | Code patient | Format `AK-2026-0001` | Fonction `nouveau_code_patient()` avec séquence, sinon collisions |
| 14 | Sortie FEFO atomique | Deux écritures (mouvement + décrément) peuvent se contredire | Fonction `sortir_lot_fefo(produit, quantite, motif)` en `security invoker` |
| 15 | PSEA ≠ surveillance épidémiologique | `signalements` décrit des maladies (`maladie`, `nombre_cas`) ; l'écran PSEA est confidentiel | **Table séparée `signalements_psea`** — ne jamais mélanger les deux flux |
| 16 | Nom de l'auteur dans le journal | `journal_audit` a `user_id`, l'écran affiche un nom | Jointure `profiles` ; ne pas dupliquer le nom |
| 17 | Audit à chaque écriture | Le schéma prévoit la table, rien n'y écrit | Déclencheur `audit_trigger` sur les tables cliniques |
| 18 | `updated_at` | Seule `patients` en porte un | Ajouter sur `consultations`, `examens_labo`, `lots`, `maternite_suivis`, `nutrition_suivis`, `reco_visites` |
| 19 | Index de performance | Aucun index hors clés | Index sur `patient_id`, `statut`, `date_*`, `lot.date_peremption` |
| 20 | Rétention et purge | Aucune règle | À fixer par la direction (durée, anonymisation, suppression) |

## 6. Vues et fonctions à faire valider

Toutes en `security invoker` (les règles RLS s'appliquent), `set search_path = public`.

- `v_patients_synthese` : patient + âge + dernière visite + programme suivi + prochain rendez-vous.
- `v_dashboard` : compteurs du jour (patients reçus, consultations, CPN, vaccinations, examens en attente) + alertes (stock bas, lots proches de péremption, rendez-vous manqués).
- `nouveau_code_patient()` : code `AK-AAAA-NNNN` sans collision.
- `sortir_lot_fefo(_produit uuid, _quantite int, _motif text)` : choisit le lot qui périme le plus tôt, décrémente, écrit le mouvement, en une seule opération.
- `journal_audit` alimenté par déclencheur sur les tables cliniques (auteur = `auth.uid()`, action, cible).

SQL de ces objets : à écrire dans une seule requête de validation après arbitrage des §5 et §7, puis à faire appliquer par Lovable Cloud / l'éditeur SQL Supabase. **Aucun fichier `supabase/migrations/` créé à la main.**

## 7. Contrôles RLS à exécuter après application

Un contrôle par ligne et par rôle, avec un compte de test par rôle. Aucun contrôle ne se fait depuis l'interface.

| Table | Titulaire | Infirmier | Maternité | Labo | Pharma | RECO | Admin | Anonyme |
|---|---|---|---|---|---|---|---|---|
| `patients` | tout | tout | lire/écrire | lire | — | — | tout | refus |
| `consultations` | tout | tout | — | — | — | — | — | refus |
| `maternite_suivis` | tout | tout | tout | — | — | — | — | refus |
| `vaccinations` | tout | tout | tout | — | — | — | — | refus |
| `nutrition_suivis` | tout | tout | — | — | — | tout | — | refus |
| `examens_labo` | tout | tout | — | tout | — | — | — | refus |
| `produits` / `lots` / `mouvements_stock` | tout | — | — | — | tout | — | — | refus |
| `reco_visites` | tout | tout | — | — | — | tout | — | refus |
| `signalements` | lire/écrire | écrire | — | — | — | écrire | — | refus |
| `signalements_psea` | désignés | — | — | — | — | — | — | refus |
| `user_roles` | tout | lire ses rôles | lire ses rôles | lire ses rôles | lire ses rôles | lire ses rôles | lire ses rôles | refus |
| `journal_audit` | lire | écrire | écrire | écrire | écrire | écrire | lire | refus |

Points de vigilance déjà visibles dans le schéma :
- `patients_rw` autorise la lecture au rôle `laboratoire` mais pas l'écriture (`with check` sans `laboratoire`) : conforme à l'intention, à confirmer.
- `signalements` : écriture ouverte à RECO et infirmier, lecture et mise à jour réservées au titulaire : à confirmer avec la procédure du centre.
- `formations_read` est ouvert à tout utilisateur authentifié : acceptable (contenu de formation), à confirmer.

## 8. Ordre d'exécution à bas coût (une fois les crédits revenus)

Chaque phase est une seule salve de fichiers, sans allers-retours.

| Phase | Fichiers créés ou modifiés | Contrôle |
|---|---|---|
| A. Socle | `src/lib/supabase.ts`, `src/lib/supabase.server.ts`, `src/lib/auth.ts`, `src/start.ts`, `src/router.tsx`, `.env.example` | typecheck |
| B. Auth | `src/routes/connexion.tsx`, `src/routes/_authenticated.tsx`, `src/components/demo/app-shell.tsx`, suppression du sélecteur de rôle | test de flux connexion |
| C. Lecture | `src/lib/queries/*.ts` (1 par module) + 11 routes branchées en `loader` + `useSuspenseQuery` | 12 routes en HTTP 200 |
| D. Écriture | mêmes routes : `insert`/`update` + audit + outbox hors ligne | test d'ajout patient, cycle labo |
| E. Schéma | 1 requête SQL de validation (§5 arbitrés + §6) puis application | §7 exécuté |
| F. Durcissement | index, `updated_at`, conflits, bandeau réseau | tests existants + 1 test par règle |

Estimation : 6 salves. Le coût réel dépend de la phase E (arbitrages du §5), pas du volume de code.

## 9. Décisions attendues de la part du centre

1. Les 20 écarts du §5 : valider ou corriger chaque ligne.
2. Circuit réel d'un signalement PSEA : qui reçoit, sous quel délai, où est stockée la pièce, pendant combien de temps.
3. Qui a le droit d'attribuer un rôle, et le titulaire peut-il se retirer lui-même.
4. Politique hors ligne acceptée : que peut-on saisir sans réseau, et pendant combien de temps.
5. Rétention : durée de conservation, anonymisation, suppression.
6. Convention de codage patient et format d'affichage des dates (français, `jj/mm/aaaa`).

## 10. Ce qui reste vrai aujourd'hui

L'application est une maquette : données fictives en mémoire, pas de compte, pas de stockage, pas de hors-ligne réel, permissions simulées. Ce document ne change rien à cet état.

---

## 11. Arbitrages reçus (16/11/2026) — doctrine du superviseur

Décisions retenues :
- **PSEA isolé** : table dédiée `psea_reports`, sans lien avec `signalements` (épidémiologie). Lecture/mise à jour réservées à un rôle `point_focal_psea` ; `titulaire` et `administration` n'y ont **pas** accès par défaut. Anonymat optionnel, horodatage immuable. Dépôt via fonction RPC `security definer` qui n'écrit que les champs utiles.
- **Rôles** : uniquement `user_roles` liée à `auth.users`, attribution par fonction réservée au titulaire/super-administrateur. Fin du sélecteur simulé.
- **Hors ligne** : outbox IndexedDB avec identifiant d'idempotence (UUID), envoi par lots ordonnés ; serveur prioritaire pour les données cliniques ; conflit de stock = `FEFO_CONFLICT` arbitré par le pharmacien.
- **Rétention** : PSEA = durée de l'enquête + 2 ans puis anonymisation irréversible ; cliniques et stock = 5 ans (à confirmer par la réglementation RDC).
- **Ordre SQL** : extensions/enums → tables → RLS → vues/RPC → déclencheurs d'audit → amorçage.

## 12. Écarts bloquants dans le SQL proposé (salves 2 à 5) — à arbitrer avant application

| # | Problème | Correction proposée |
|---|---|---|
| A | Nouveaux noms (`triage_records`, `pharmacy_items/batches/movements`, `audit_logs`) en doublon de `consultations`, `produits`, `lots`, `mouvements_stock`, `journal_audit` du schéma existant | Choisir **un seul** jeu de tables ; sinon deux sources de vérité |
| B | Droits fondés sur `profiles.position` (`POSITION_A/B`), alors que la doctrine impose `user_roles` | Remplacer par `has_role(auth.uid(), '...')` |
| C | Aucun `GRANT` après `CREATE TABLE` | Sans GRANT, l'application reçoit un refus d'accès |
| D | `audit_logs` : politique INSERT `WITH CHECK (TRUE)` → tout utilisateur peut forger une ligne d'audit | Supprimer la politique ; seul le déclencheur `security definer` écrit |
| E | Fonctions `security definer` sans `set search_path = public` | Ajouter, sinon risque de détournement |
| F | `dispense_fefo` et `pharmacy_movements` : tout membre actif peut sortir du stock | Restreindre au rôle `pharmacie` (+ titulaire) |
| G | Triage : tout membre actif lit/écrit (y compris pharmacie, RECO) | Aligner sur la matrice du §7 |
| H | `pharmacy_movements.offline_sync_id UNIQUE` en salve 2 puis supprimé en salve 3 | Créer directement l'index simple |
| I | Salves 3 et 4 tronquées (`VALUES (p_offline_sync`, `COALES`) ; salves 1 (enums, `profiles`) et 6 absentes ; `psea_reports` jamais créée mais visée par un déclencheur | Fournir le texte complet |
| J | Triage « Manchester » (rouge…bleu) et signes vitaux : classification clinique | Validation humaine obligatoire, aucun calcul automatique (règle du prototype) |
| K | Audit des PSEA copie tout l'enregistrement dans `audit_logs` (lisible par la gouvernance) | Pour `psea_reports`, journaliser l'action seulement, jamais le contenu |

Statut : **rien appliqué**, aucune base touchée.

````

## drizzle/migrations/meta/_journal.json

````json
{
  "version": "7",
  "dialect": "postgresql",
  "entries": []
}

````

## drizzle/schema.ts

````ts
// auto-generated and intentionally left blank, do not edit

````

## eslint.config.js

````js
import js from "@eslint/js";
import eslintPluginPrettier from "eslint-plugin-prettier/recommended";
import globals from "globals";
import reactHooks from "eslint-plugin-react-hooks";
import reactRefresh from "eslint-plugin-react-refresh";
import tseslint from "typescript-eslint";

export default tseslint.config(
  { ignores: ["dist", ".output", ".vinxi"] },
  {
    extends: [js.configs.recommended, ...tseslint.configs.recommended],
    files: ["**/*.{ts,tsx}"],
    languageOptions: {
      ecmaVersion: 2020,
      globals: globals.browser,
    },
    plugins: {
      "react-hooks": reactHooks,
      "react-refresh": reactRefresh,
    },
    rules: {
      ...reactHooks.configs.recommended.rules,
      "no-restricted-imports": [
        "error",
        {
          paths: [
            {
              name: "server-only",
              message:
                "TanStack Start does not use the Next.js `server-only` package. Rename the module to `*.server.ts` or mark it with `@tanstack/react-start/server-only`.",
            },
          ],
        },
      ],
      "react-refresh/only-export-components": ["warn", { allowConstantExport: true }],
      "@typescript-eslint/no-unused-vars": "off",
    },
  },
  eslintPluginPrettier,
);

````

## netlify.toml

````toml
[build]
  command = "npm run build"
  publish = "dist"

[build.environment]
  NODE_VERSION = "22"
  NITRO_PRESET = "netlify"

````

## package.json

````json
{
  "name": "tanstack_start_ts",
  "private": true,
  "sideEffects": false,
  "type": "module",
  "scripts": {
    "dev": "vite dev",
    "build": "vite build",
    "build:dev": "vite build --mode development",
    "preview": "vite preview",
    "lint": "eslint .",
    "format": "prettier --write .",
    "test": "vitest run",
    "test:watch": "vitest"
  },
  "overrides": {
    "rolldown": "1.2.1"
  },
  "dependencies": {
    "@hookform/resolvers": "^5.2.2",
    "@radix-ui/react-accordion": "^1.2.12",
    "@radix-ui/react-alert-dialog": "^1.1.15",
    "@radix-ui/react-aspect-ratio": "^1.1.8",
    "@radix-ui/react-avatar": "^1.1.11",
    "@radix-ui/react-checkbox": "^1.3.3",
    "@radix-ui/react-collapsible": "^1.1.12",
    "@radix-ui/react-context-menu": "^2.2.16",
    "@radix-ui/react-dialog": "^1.1.15",
    "@radix-ui/react-dropdown-menu": "^2.1.16",
    "@radix-ui/react-hover-card": "^1.1.15",
    "@radix-ui/react-label": "^2.1.8",
    "@radix-ui/react-menubar": "^1.1.16",
    "@radix-ui/react-navigation-menu": "^1.2.14",
    "@radix-ui/react-popover": "^1.1.15",
    "@radix-ui/react-progress": "^1.1.8",
    "@radix-ui/react-radio-group": "^1.3.8",
    "@radix-ui/react-scroll-area": "^1.2.10",
    "@radix-ui/react-select": "^2.2.6",
    "@radix-ui/react-separator": "^1.1.8",
    "@radix-ui/react-slider": "^1.3.6",
    "@radix-ui/react-slot": "^1.2.4",
    "@radix-ui/react-switch": "^1.2.6",
    "@radix-ui/react-tabs": "^1.1.13",
    "@radix-ui/react-toggle": "^1.1.10",
    "@radix-ui/react-toggle-group": "^1.1.11",
    "@radix-ui/react-tooltip": "^1.2.8",
    "@supabase/supabase-js": "^2.120.0",
    "@tailwindcss/vite": "^4.2.1",
    "@tanstack/react-query": "^5.101.1",
    "@tanstack/react-router": "1.170.41",
    "@tanstack/react-start": "1.168.60",
    "@tanstack/router-plugin": "1.168.42",
    "class-variance-authority": "^0.7.1",
    "clsx": "^2.1.1",
    "cmdk": "^1.1.1",
    "date-fns": "^4.1.0",
    "embla-carousel-react": "^8.6.0",
    "input-otp": "^1.4.2",
    "lucide-react": "^0.575.0",
    "react": "^19.2.0",
    "react-day-picker": "^9.14.0",
    "react-dom": "^19.2.0",
    "react-hook-form": "^7.71.2",
    "react-resizable-panels": "^4.6.5",
    "recharts": "^2.15.4",
    "sonner": "^2.0.7",
    "tailwind-merge": "^3.5.0",
    "tailwindcss": "^4.2.1",
    "tw-animate-css": "^1.3.4",
    "vaul": "^1.1.2",
    "vite-tsconfig-paths": "^6.0.2",
    "zod": "^3.25.76"
  },
  "devDependencies": {
    "@eslint/js": "^9.32.0",
    "@lovable.dev/vite-tanstack-config": "2.28.0",
    "@testing-library/jest-dom": "^6.6.0",
    "@testing-library/react": "^16.0.0",
    "@types/node": "^22.16.5",
    "@types/react": "^19.2.0",
    "@types/react-dom": "^19.2.0",
    "@vitejs/plugin-react": "^5.2.0",
    "drizzle-kit": "0.x",
    "drizzle-orm": "0.x",
    "eslint": "^9.32.0",
    "eslint-config-prettier": "^10.1.1",
    "eslint-plugin-prettier": "^5.2.6",
    "eslint-plugin-react-hooks": "^5.2.0",
    "eslint-plugin-react-refresh": "^0.4.20",
    "globals": "^15.15.0",
    "jsdom": "^20.0.3",
    "nitro": "3.0.260603-beta",
    "postgres": "^4.2.0",
    "prettier": "^3.7.3",
    "typescript": "^5.8.3",
    "typescript-eslint": "^8.56.1",
    "vite": "8.1.5",
    "vitest": "^4.1.10"
  }
}

````

## public/favicon.ico
(fichier binaire, dans l archive)

## public/robots.txt

````txt
User-agent: Googlebot
Allow: /

User-agent: Bingbot
Allow: /

User-agent: Twitterbot
Allow: /

User-agent: facebookexternalhit
Allow: /

User-agent: *
Allow: /

````

## roadmap.md

````md
# Roadmap

- [x] Corriger les erreurs ciblées et vérifier les formulaires, statuts et menu mobile.
- [x] Rédiger la conception d'intégration Supabase sur papier (`docs/INTEGRATION-SUPABASE.md`) : écarts écran/schéma, vues et fonctions à faire valider, contrôles RLS, ordre d'exécution en 6 salves.
- [x] Doctrine reçue pour PSEA et §9 (consignée au §11).
- [ ] Arbitrer les 11 écarts du SQL proposé (§12) et fournir les salves 1, 3, 4, 6 complètes.
- [ ] Brancher l'application sur Supabase réel (authentification, rôles, modules, audit, hors-ligne) — en attente de l'accord explicite et des ressources.

- [x] Quiz final Agora (seuil 80 %) + tuteur IA (feedback pédagogique, serveur Lovable Cloud)
- [ ] Certificat AFIA : génération PDF après réussite (en attente)

````

## src/assets/logo-emblem.png
(fichier binaire, dans l archive)

## src/components/demo/app-shell.tsx

````tsx
import logoEmblem from "@/assets/logo-emblem.png";
import { useEffect, useState, type ReactNode } from "react";
import { Link, useRouterState } from "@tanstack/react-router";
import {
  LayoutDashboard,
  Users,
  Stethoscope,
  Baby,
  Syringe,
  Apple,
  FlaskConical,
  Pill as PillIcon,
  HeartHandshake,
  ShieldAlert,
  GraduationCap,
  Settings,
  Menu,
  Lock,
  PlayCircle,
  TriangleAlert,
} from "lucide-react";
import { Sheet, SheetContent, SheetTitle, SheetDescription } from "@/components/ui/sheet";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import { Switch } from "@/components/ui/switch";
import { Button } from "@/components/ui/button";
import { cn } from "@/lib/utils";
import { useDemo } from "@/lib/demo-context";
import { ROLES, TODAY, type ModuleKey, type Role } from "@/lib/demo-data";

type NavItem = { to: string; label: string; icon: typeof Users; module: ModuleKey };
export const NAV: NavItem[] = [
  { to: "/", label: "Tableau de bord", icon: LayoutDashboard, module: "dashboard" },
  { to: "/patients", label: "Patients", icon: Users, module: "patients" },
  { to: "/consultations", label: "Consultations", icon: Stethoscope, module: "consultations" },
  { to: "/maternite", label: "Maternité & CPN", icon: Baby, module: "maternite" },
  { to: "/vaccination", label: "Vaccination", icon: Syringe, module: "vaccination" },
  { to: "/nutrition", label: "Nutrition", icon: Apple, module: "nutrition" },
  { to: "/laboratoire", label: "Laboratoire", icon: FlaskConical, module: "laboratoire" },
  { to: "/pharmacie", label: "Pharmacie", icon: PillIcon, module: "pharmacie" },
  { to: "/reco", label: "RECO", icon: HeartHandshake, module: "reco" },
  { to: "/signalements", label: "Signalements / PSEA", icon: ShieldAlert, module: "signalements" },
  { to: "/formation", label: "Agora / Formation", icon: GraduationCap, module: "formation" },
  { to: "/administration", label: "Administration", icon: Settings, module: "administration" },
];

function Brand() {
  return (
    <div className="flex items-center gap-3">
      <div className="grid h-11 w-11 shrink-0 place-items-center rounded-xl bg-white p-1 shadow-card">
        <img src={logoEmblem} alt="Logo Afia Katindo" width={40} height={40} className="h-full w-full object-contain" />
      </div>
      <div className="leading-tight">
        <p className="font-display text-sm font-semibold">Centre de Santé Afia Katindo</p>
        <p className="text-xs opacity-75">Écosystème Numérique Zéro-Papier</p>
      </div>
    </div>
  );
}

function NavList({ onNavigate }: { onNavigate?: (() => void) | undefined }) {
  const path = useRouterState({ select: (s) => s.location.pathname });
  const { canAccess } = useDemo();
  return (
    <nav className="flex flex-col gap-0.5" aria-label="Modules">
      {NAV.map((item) => {
        const active = item.to === "/" ? path === "/" : path.startsWith(item.to);
        const allowed = canAccess(item.module);
        return (
          <Link
            key={item.to}
            to={item.to}
            onClick={onNavigate}
            className={cn(
              "flex items-center gap-3 rounded-md px-3 py-2 text-sm transition-colors",
              active
                ? "bg-sidebar-accent font-semibold text-sidebar-accent-foreground"
                : "text-sidebar-foreground hover:bg-sidebar-accent/60",
              !allowed && "opacity-55",
            )}
          >
            <item.icon className={cn("h-4 w-4 shrink-0", active && "text-sidebar-primary")} aria-hidden />
            <span className="flex-1">{item.label}</span>
            {!allowed && <Lock className="h-3.5 w-3.5" aria-label="Accès restreint (simulation)" />}
          </Link>
        );
      })}
    </nav>
  );
}

function RoleSelect() {
  const { role, setRole } = useDemo();
  return (
    <div className="rounded-lg border border-sidebar-border bg-sidebar-accent/40 p-3">
      <label className="text-xs font-semibold uppercase tracking-wide text-sidebar-foreground/80" htmlFor="role-select">
        Rôle de démonstration
      </label>
      <select
        id="role-select"
        value={role}
        onChange={(e) => setRole(e.target.value as Role)}
        className="mt-1.5 h-9 w-full rounded-md border border-sidebar-border bg-sidebar px-2 text-sm text-sidebar-accent-foreground outline-none focus-visible:ring-2 focus-visible:ring-sidebar-ring"
      >
        {ROLES.map((r) => (
          <option key={r}>{r}</option>
        ))}
      </select>
      <p className="mt-2 text-[11px] leading-snug text-sidebar-foreground/75">
        Simulation visuelle, pas une sécurité réelle. Les permissions seront imposées côté serveur (RLS).
      </p>
    </div>
  );
}

function SidebarBody({ onNavigate }: { onNavigate?: () => void }) {
  return (
    <div className="flex h-full flex-col gap-5 bg-sidebar p-4 text-sidebar-foreground">
      <div className="text-sidebar-accent-foreground">
        <Brand />
      </div>
      <RoleSelect />
      <div className="-mx-1 flex-1 overflow-y-auto px-1">
        <NavList onNavigate={onNavigate} />
      </div>
      <p className="text-[11px] text-sidebar-foreground/60">Goma, RDC · Maquette v0.1</p>
    </div>
  );
}

function DemoModeDialog({ open, onOpenChange }: { open: boolean; onOpenChange: (v: boolean) => void }) {
  const { demoMode, setDemoMode, role } = useDemo();
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent>
        <DialogHeader>
          <DialogTitle>Mode démonstration</DialogTitle>
          <DialogDescription>
            Ce prototype sert à valider les écrans et parcours avec les responsables du centre.
          </DialogDescription>
        </DialogHeader>
        <ul className="list-disc space-y-1.5 pl-5 text-sm text-foreground">
          <li>Toutes les données sont fictives et ne concernent aucune personne réelle.</li>
          <li>Les formulaires ne sauvegardent rien de façon durable ; un rechargement efface les ajouts.</li>
          <li>Aucune aide au diagnostic, prescription ou décision clinique n'est proposée.</li>
          <li>Le sélecteur de rôle (actuel : « {role} ») illustre seulement l'interface ; ce n'est pas une sécurité.</li>
          <li>Le fonctionnement hors ligne et la sécurité réelle ne sont pas encore implémentés.</li>
        </ul>
        <label className="mt-2 flex items-center justify-between gap-3 rounded-lg border bg-muted/50 p-3 text-sm">
          <span>
            <span className="font-semibold">Afficher les aides de démonstration</span>
            <span className="block text-xs text-muted-foreground">Encadrés explicatifs sur chaque écran</span>
          </span>
          <Switch checked={demoMode} onCheckedChange={setDemoMode} aria-label="Aides de démonstration" />
        </label>
      </DialogContent>
    </Dialog>
  );
}

export function AppShell({ children }: { children: ReactNode }) {
  const [mobileOpen, setMobileOpen] = useState(false);
  const [demoOpen, setDemoOpen] = useState(false);
  const locationKey = useRouterState({ select: (state) => state.location.href });
  useEffect(() => {
    setMobileOpen(false);
  }, [locationKey]);
  const { demoMode, role } = useDemo();
  const today = TODAY.toLocaleDateString("fr-FR", { weekday: "long", day: "numeric", month: "long", year: "numeric" });

  return (
    <div className="flex min-h-screen w-full bg-background">
      <aside className="sticky top-0 hidden h-screen w-64 shrink-0 lg:block">
        <SidebarBody />
      </aside>

      <Sheet open={mobileOpen} onOpenChange={setMobileOpen}>
        <SheetContent side="left" className="w-72 border-0 p-0">
          <SheetTitle className="sr-only">Navigation</SheetTitle>
          <SheetDescription className="sr-only">Modules du centre de santé</SheetDescription>
          <SidebarBody onNavigate={() => setMobileOpen(false)} />
        </SheetContent>
      </Sheet>

      <div className="flex min-w-0 flex-1 flex-col">
        <div role="note" className="flex items-center justify-center gap-2 bg-warning-soft px-3 py-1.5 text-center text-[11px] font-semibold tracking-wide text-warning-foreground sm:text-xs">
          <TriangleAlert className="h-3.5 w-3.5 shrink-0" aria-hidden />
          PROTOTYPE — DONNÉES FICTIVES — NE PAS UTILISER POUR LES SOINS
        </div>
        <header className="sticky top-0 z-20 flex items-center gap-3 border-b bg-card/95 px-4 py-3 backdrop-blur sm:px-6">
          <Button
            variant="outline"
            size="icon"
            onClick={() => setMobileOpen(true)}
            className="grid h-9 w-9 place-items-center rounded-md border lg:hidden"
            aria-label="Ouvrir la navigation"
          >
            <Menu className="h-4 w-4" />
          </Button>
          <div className="min-w-0 flex-1">
            <div className="flex items-center gap-2 lg:hidden">
              <img src={logoEmblem} alt="" width={32} height={32} className="h-8 w-8 shrink-0 object-contain" />
              <div className="min-w-0">
              <p className="truncate font-display text-sm font-semibold">Centre de Santé Afia Katindo</p>
              <p className="truncate text-xs text-muted-foreground">Écosystème Numérique Zéro-Papier</p>
              </div>
            </div>
            <p className="hidden text-sm capitalize text-muted-foreground lg:block">{today}</p>
          </div>
          <span className="hidden rounded-full bg-muted px-3 py-1 text-xs font-semibold text-muted-foreground sm:inline">
            Rôle : {role}
          </span>
          <button
            onClick={() => setDemoOpen(true)}
            className={cn(
              "inline-flex h-9 items-center gap-2 rounded-md px-3 text-sm font-semibold transition-colors",
              demoMode ? "bg-accent text-accent-foreground" : "border text-foreground",
            )}
          >
            <PlayCircle className="h-4 w-4" aria-hidden />
            <span className="hidden sm:inline">Mode démonstration</span>
            <span className="sm:hidden">Démo</span>
          </button>
        </header>

        <main className="mx-auto w-full max-w-7xl flex-1 px-4 py-6 sm:px-6 lg:py-8">{children}</main>
      </div>
      <DemoModeDialog open={demoOpen} onOpenChange={setDemoOpen} />
    </div>
  );
}

````

## src/components/demo/demo-form-dialog.tsx

````tsx
import { useState, type FormEvent, type ReactNode } from "react";
import { toast } from "sonner";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
  DialogTrigger,
} from "@/components/ui/dialog";
import { Button } from "@/components/ui/button";

export interface Field {
  name: string;
  label: string;
  type?: "text" | "number" | "date" | "select" | "textarea";
  options?: string[];
  placeholder?: string;
  required?: boolean;
}

export const fieldClass =
  "w-full rounded-md border border-input bg-card px-3 py-2 text-sm outline-none focus-visible:ring-2 focus-visible:ring-ring";

/** Formulaire de démonstration : rien n'est enregistré de façon durable. */
export function DemoFormDialog({
  trigger,
  title,
  description,
  fields,
  submitLabel = "Enregistrer la démo",
  onSubmit,
  note,
}: {
  trigger: ReactNode;
  title: string;
  description?: string;
  fields: Field[];
  submitLabel?: string;
  onSubmit?: (values: Record<string, string>) => void;
  note?: ReactNode;
}) {
  const [open, setOpen] = useState(false);

  function handle(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();
    const values = Object.fromEntries(new FormData(e.currentTarget).entries()) as Record<string, string>;
    onSubmit?.(values);
    toast.success("Démonstration enregistrée", {
      description: "Aucune donnée n'a été sauvegardée de façon durable.",
    });
    setOpen(false);
  }

  return (
    <Dialog open={open} onOpenChange={setOpen}>
      <DialogTrigger asChild>{trigger}</DialogTrigger>
      <DialogContent className="max-h-[90vh] overflow-y-auto sm:max-w-lg">
        <DialogHeader>
          <DialogTitle>{title}</DialogTitle>
          <DialogDescription>
            {description ?? "Formulaire de démonstration — n'utilisez aucune donnée réelle."}
          </DialogDescription>
        </DialogHeader>
        {note}
        <form onSubmit={handle} className="grid gap-3 sm:grid-cols-2">
          {fields.map((f) => (
            <label key={f.name} className={f.type === "textarea" ? "grid gap-1 sm:col-span-2" : "grid gap-1"}>
              <span className="text-xs font-semibold text-muted-foreground">
                {f.label}
                {f.required && " *"}
              </span>
              {f.type === "select" ? (
                <select name={f.name} required={f.required} className={fieldClass} defaultValue="">
                  <option value="" disabled>
                    Choisir…
                  </option>
                  {f.options?.map((o) => (
                    <option key={o}>{o}</option>
                  ))}
                </select>
              ) : f.type === "textarea" ? (
                <textarea name={f.name} rows={3} required={f.required} placeholder={f.placeholder} className={fieldClass} />
              ) : (
                <input name={f.name} type={f.type ?? "text"} required={f.required} placeholder={f.placeholder} className={fieldClass} />
              )}
            </label>
          ))}
          <DialogFooter className="mt-2 gap-2 sm:col-span-2">
            <Button type="button" variant="outline" onClick={() => setOpen(false)}>
              Annuler
            </Button>
            <Button type="submit">{submitLabel}</Button>
          </DialogFooter>
        </form>
      </DialogContent>
    </Dialog>
  );
}

````

## src/components/demo/quiz-dialog.tsx

````tsx
import { useState } from "react";
import { useMutation } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { obtenirFeedbackTuteur } from "@/lib/tuteur.functions";
import { Award, RotateCcw } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle, DialogTrigger } from "@/components/ui/dialog";
import { QUIZ_DEMO, SEUIL_REUSSITE, corrigerQuiz, type ResultatQuiz } from "@/lib/quiz";

export function QuizDialog({ titreModule }: { titreModule: string }) {
  const [reponses, setReponses] = useState<Record<string, number>>({});
  const [resultat, setResultat] = useState<ResultatQuiz | null>(null);
  const complet = QUIZ_DEMO.every((q) => reponses[q.id] !== undefined);
  const feedbackFn = useServerFn(obtenirFeedbackTuteur);
  const tuteur = useMutation({ mutationFn: feedbackFn });
  const recommencer = () => { setReponses({}); setResultat(null); tuteur.reset(); };
  const valider = () => {
    const r = corrigerQuiz(QUIZ_DEMO, reponses);
    setResultat(r);
    tuteur.mutate({ data: { module: titreModule, pourcentage: r.pourcentage, erreurs: r.erreurs.map((q) => ({ enonce: q.enonce, explication: q.explication })) } });
  };

  return (
    <Dialog onOpenChange={(o) => !o && recommencer()}>
      <DialogTrigger asChild>
        <Button size="sm" variant="outline">Quiz final</Button>
      </DialogTrigger>
      <DialogContent className="max-h-[90vh] overflow-y-auto sm:max-w-lg">
        <DialogHeader>
          <DialogTitle>Quiz final (démo)</DialogTitle>
          <DialogDescription>{titreModule} — réussite à partir de {SEUIL_REUSSITE} %.</DialogDescription>
        </DialogHeader>
        {!resultat ? (
          <div className="space-y-4">
            {QUIZ_DEMO.map((q, i) => (
              <fieldset key={q.id} className="space-y-1.5">
                <legend className="text-sm font-semibold">{i + 1}. {q.enonce}</legend>
                {q.choix.map((c, j) => (
                  <label key={j} className="flex cursor-pointer items-start gap-2 rounded-md px-2 py-1 text-sm hover:bg-muted">
                    <input type="radio" name={q.id} className="mt-1" checked={reponses[q.id] === j} onChange={() => setReponses((r) => ({ ...r, [q.id]: j }))} />
                    <span>{c}</span>
                  </label>
                ))}
              </fieldset>
            ))}
            <Button className="w-full" disabled={!complet} onClick={valider}>
              Valider mes réponses
            </Button>
          </div>
        ) : (
          <div className="space-y-4">
            <div className={"rounded-lg border p-4 " + (resultat.reussi ? "border-success" : "border-warning")}>
              <p className="font-display text-2xl font-semibold">{resultat.pourcentage} %</p>
              <p className="text-sm">{resultat.score} / {resultat.total} bonnes réponses</p>
              <p className="mt-2 text-sm font-semibold">
                {resultat.reussi ? "Bravo, module réussi ! Le certificat sera délivré une fois la plateforme reliée au serveur." : "Pas encore : prenez le temps de relire les points ci-dessous, puis réessayez."}
              </p>
            </div>
            {resultat.erreurs.length > 0 && (
              <div>
                <h3 className="mb-2 text-sm font-semibold">Ce qu'il faut retenir</h3>
                <ul className="space-y-2 text-sm">
                  {resultat.erreurs.map((q) => (
                    <li key={q.id} className="rounded-md bg-muted p-2"><span className="font-semibold">{q.enonce}</span><br />{q.explication}</li>
                  ))}
                </ul>
              </div>
            )}
            <div className="flex gap-2">
              <Button variant="outline" onClick={recommencer}><RotateCcw className="h-4 w-4" /> Réessayer</Button>
              {resultat.reussi && <Button disabled><Award className="h-4 w-4" /> Certificat (bientôt)</Button>}
            </div>
            <div className="rounded-lg border border-teal p-3 text-sm" aria-live="polite">
              <p className="mb-1 font-semibold">Mot du tuteur IA</p>
              {tuteur.isPending && <p className="text-muted-foreground">Le tuteur prépare son retour…</p>}
              {tuteur.data?.texte && <p className="whitespace-pre-line">{tuteur.data.texte}</p>}
              {(tuteur.data?.erreur || tuteur.isError) && <p className="text-muted-foreground">{tuteur.data?.erreur ?? "Tuteur indisponible pour le moment."}</p>}
              <p className="mt-2 text-xs text-muted-foreground">Aide pédagogique générée par IA, à vérifier par un formateur. Aucun conseil médical.</p>
            </div>
          </div>
        )}
      </DialogContent>
    </Dialog>
  );
}

````

## src/components/demo/ui-bits.tsx

````tsx
import type { ReactNode } from "react";
import { Link } from "@tanstack/react-router";
import { Lock, SearchX, Info } from "lucide-react";
import { cn } from "@/lib/utils";
import { useDemo } from "@/lib/demo-context";
import { ACCESS, type ModuleKey } from "@/lib/demo-data";

export function PageHeader({
  title,
  description,
  actions,
}: {
  title: string;
  description?: string;
  actions?: ReactNode;
}) {
  return (
    <div className="mb-6 flex flex-col gap-3 sm:flex-row sm:items-end sm:justify-between">
      <div>
        <h1 className="text-2xl font-semibold text-foreground sm:text-3xl">{title}</h1>
        {description && <p className="mt-1 max-w-2xl text-sm text-muted-foreground">{description}</p>}
      </div>
      {actions && <div className="flex flex-wrap gap-2">{actions}</div>}
    </div>
  );
}

export function Panel({ className, children }: { className?: string; children: ReactNode }) {
  return (
    <section className={cn("rounded-xl border bg-card p-4 shadow-card sm:p-5", className)}>
      {children}
    </section>
  );
}

const TONES = {
  neutral: "bg-muted text-muted-foreground",
  info: "bg-info-soft text-primary",
  success: "bg-success-soft text-success",
  warning: "bg-warning-soft text-warning-foreground",
  danger: "bg-danger-soft text-destructive",
  teal: "bg-accent text-accent-foreground",
} as const;
export type Tone = keyof typeof TONES;

export function Pill({ tone = "neutral", children }: { tone?: Tone; children: ReactNode }) {
  return (
    <span className={cn("inline-flex items-center whitespace-nowrap rounded-full px-2.5 py-0.5 text-xs font-semibold", TONES[tone])}>
      {children}
    </span>
  );
}

export function EmptyState({ title, hint, onReset }: { title: string; hint?: string; onReset?: () => void }) {
  return (
    <div className="flex flex-col items-center justify-center gap-2 rounded-lg border border-dashed bg-muted/40 px-4 py-10 text-center">
      <SearchX className="h-8 w-8 text-muted-foreground" aria-hidden />
      <p className="font-semibold text-foreground">{title}</p>
      {hint && <p className="max-w-sm text-sm text-muted-foreground">{hint}</p>}
      {onReset && (
        <button onClick={onReset} className="mt-1 text-sm font-semibold text-primary underline-offset-4 hover:underline">
          Réinitialiser les filtres
        </button>
      )}
    </div>
  );
}

export function Notice({ children, tone = "info" }: { children: ReactNode; tone?: "info" | "warning" }) {
  return (
    <div
      className={cn(
        "mb-5 flex gap-3 rounded-lg border px-4 py-3 text-sm",
        tone === "warning" ? "border-warning/40 bg-warning-soft text-warning-foreground" : "border-primary/15 bg-info-soft text-primary",
      )}
    >
      <Info className="mt-0.5 h-4 w-4 shrink-0" aria-hidden />
      <div>{children}</div>
    </div>
  );
}

export function SearchInput({ value, onChange, placeholder }: { value: string; onChange: (v: string) => void; placeholder: string }) {
  return (
    <input
      type="search"
      value={value}
      onChange={(e) => onChange(e.target.value)}
      placeholder={placeholder}
      aria-label={placeholder}
      className="h-10 w-full rounded-md border border-input bg-card px-3 text-sm outline-none focus-visible:ring-2 focus-visible:ring-ring sm:max-w-xs"
    />
  );
}

export function SelectFilter({
  value,
  onChange,
  options,
  label,
}: {
  value: string;
  onChange: (v: string) => void;
  options: string[];
  label: string;
}) {
  return (
    <select
      aria-label={label}
      value={value}
      onChange={(e) => onChange(e.target.value)}
      className="h-10 rounded-md border border-input bg-card px-3 text-sm outline-none focus-visible:ring-2 focus-visible:ring-ring"
    >
      <option value="">{label} : tous</option>
      {options.map((o) => (
        <option key={o} value={o}>
          {o}
        </option>
      ))}
    </select>
  );
}

/** Contrôle d'accès SIMULÉ côté interface. Les vraies permissions devront être imposées côté serveur (RLS). */
export function RoleGate({ module, children }: { module: ModuleKey; children: ReactNode }) {
  const { canAccess, role } = useDemo();
  if (canAccess(module)) return <>{children}</>;
  return (
    <div className="mx-auto mt-10 max-w-lg rounded-xl border bg-card p-8 text-center shadow-card">
      <Lock className="mx-auto h-10 w-10 text-muted-foreground" aria-hidden />
      <h2 className="mt-3 text-xl font-semibold">Accès restreint (simulation)</h2>
      <p className="mt-2 text-sm text-muted-foreground">
        Le rôle de démonstration « {role} » n'a pas accès à ce module. Rôles autorisés : {ACCESS[module].join(", ")}.
      </p>
      <p className="mt-3 text-xs text-muted-foreground">
        Ce blocage est uniquement visuel. Dans le système réel, les permissions seront imposées côté serveur et base de données.
      </p>
      <Link to="/" className="mt-5 inline-flex h-9 items-center rounded-md bg-primary px-4 text-sm font-semibold text-primary-foreground">
        Retour au tableau de bord
      </Link>
    </div>
  );
}

export function DataTable({ head, children }: { head: string[]; children: ReactNode }) {
  return (
    <div className="overflow-x-auto rounded-lg border">
      <table className="w-full min-w-[640px] text-sm">
        <thead className="bg-muted/60 text-left text-xs uppercase tracking-wide text-muted-foreground">
          <tr>
            {head.map((h) => (
              <th key={h} className="px-3 py-2.5 font-semibold">
                {h}
              </th>
            ))}
          </tr>
        </thead>
        <tbody className="divide-y bg-card">{children}</tbody>
      </table>
    </div>
  );
}

export const td = "px-3 py-2.5 align-middle";

````

## src/components/ui/accordion.tsx

````tsx
import * as React from "react";
import * as AccordionPrimitive from "@radix-ui/react-accordion";
import { ChevronDown } from "lucide-react";

import { cn } from "@/lib/utils";

const Accordion = AccordionPrimitive.Root;

const AccordionItem = React.forwardRef<
  React.ElementRef<typeof AccordionPrimitive.Item>,
  React.ComponentPropsWithoutRef<typeof AccordionPrimitive.Item>
>(({ className, ...props }, ref) => (
  <AccordionPrimitive.Item ref={ref} className={cn("border-b", className)} {...props} />
));
AccordionItem.displayName = "AccordionItem";

const AccordionTrigger = React.forwardRef<
  React.ElementRef<typeof AccordionPrimitive.Trigger>,
  React.ComponentPropsWithoutRef<typeof AccordionPrimitive.Trigger>
>(({ className, children, ...props }, ref) => (
  <AccordionPrimitive.Header className="flex">
    <AccordionPrimitive.Trigger
      ref={ref}
      className={cn(
        "flex flex-1 items-center justify-between py-4 text-sm font-medium cursor-pointer transition-all hover:underline text-left [&[data-state=open]>svg]:rotate-180",
        className,
      )}
      {...props}
    >
      {children}
      <ChevronDown className="h-4 w-4 shrink-0 text-muted-foreground transition-transform duration-200" />
    </AccordionPrimitive.Trigger>
  </AccordionPrimitive.Header>
));
AccordionTrigger.displayName = AccordionPrimitive.Trigger.displayName;

const AccordionContent = React.forwardRef<
  React.ElementRef<typeof AccordionPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof AccordionPrimitive.Content>
>(({ className, children, ...props }, ref) => (
  <AccordionPrimitive.Content
    ref={ref}
    className="overflow-hidden text-sm data-[state=closed]:animate-accordion-up data-[state=open]:animate-accordion-down"
    {...props}
  >
    <div className={cn("pb-4 pt-0", className)}>{children}</div>
  </AccordionPrimitive.Content>
));
AccordionContent.displayName = AccordionPrimitive.Content.displayName;

export { Accordion, AccordionItem, AccordionTrigger, AccordionContent };

````

## src/components/ui/alert-dialog.tsx

````tsx
import * as React from "react";
import * as AlertDialogPrimitive from "@radix-ui/react-alert-dialog";

import { cn } from "@/lib/utils";
import { buttonVariants } from "@/components/ui/button";

const AlertDialog = AlertDialogPrimitive.Root;

const AlertDialogTrigger = AlertDialogPrimitive.Trigger;

const AlertDialogPortal = AlertDialogPrimitive.Portal;

const AlertDialogOverlay = React.forwardRef<
  React.ElementRef<typeof AlertDialogPrimitive.Overlay>,
  React.ComponentPropsWithoutRef<typeof AlertDialogPrimitive.Overlay>
>(({ className, ...props }, ref) => (
  <AlertDialogPrimitive.Overlay
    className={cn(
      "fixed inset-0 z-50 bg-black/80 data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0",
      className,
    )}
    {...props}
    ref={ref}
  />
));
AlertDialogOverlay.displayName = AlertDialogPrimitive.Overlay.displayName;

const AlertDialogContent = React.forwardRef<
  React.ElementRef<typeof AlertDialogPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof AlertDialogPrimitive.Content>
>(({ className, ...props }, ref) => (
  <AlertDialogPortal>
    <AlertDialogOverlay />
    <AlertDialogPrimitive.Content
      ref={ref}
      className={cn(
        "fixed left-[50%] top-[50%] z-50 grid w-full max-w-lg translate-x-[-50%] translate-y-[-50%] gap-4 border bg-background p-6 shadow-lg duration-200 data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 sm:rounded-lg",
        className,
      )}
      {...props}
    />
  </AlertDialogPortal>
));
AlertDialogContent.displayName = AlertDialogPrimitive.Content.displayName;

const AlertDialogHeader = ({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) => (
  <div className={cn("flex flex-col space-y-2 text-center sm:text-left", className)} {...props} />
);
AlertDialogHeader.displayName = "AlertDialogHeader";

const AlertDialogFooter = ({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) => (
  <div
    className={cn("flex flex-col-reverse sm:flex-row sm:justify-end sm:space-x-2", className)}
    {...props}
  />
);
AlertDialogFooter.displayName = "AlertDialogFooter";

const AlertDialogTitle = React.forwardRef<
  React.ElementRef<typeof AlertDialogPrimitive.Title>,
  React.ComponentPropsWithoutRef<typeof AlertDialogPrimitive.Title>
>(({ className, ...props }, ref) => (
  <AlertDialogPrimitive.Title
    ref={ref}
    className={cn("text-lg font-semibold", className)}
    {...props}
  />
));
AlertDialogTitle.displayName = AlertDialogPrimitive.Title.displayName;

const AlertDialogDescription = React.forwardRef<
  React.ElementRef<typeof AlertDialogPrimitive.Description>,
  React.ComponentPropsWithoutRef<typeof AlertDialogPrimitive.Description>
>(({ className, ...props }, ref) => (
  <AlertDialogPrimitive.Description
    ref={ref}
    className={cn("text-sm text-muted-foreground", className)}
    {...props}
  />
));
AlertDialogDescription.displayName = AlertDialogPrimitive.Description.displayName;

const AlertDialogAction = React.forwardRef<
  React.ElementRef<typeof AlertDialogPrimitive.Action>,
  React.ComponentPropsWithoutRef<typeof AlertDialogPrimitive.Action>
>(({ className, ...props }, ref) => (
  <AlertDialogPrimitive.Action ref={ref} className={cn(buttonVariants(), className)} {...props} />
));
AlertDialogAction.displayName = AlertDialogPrimitive.Action.displayName;

const AlertDialogCancel = React.forwardRef<
  React.ElementRef<typeof AlertDialogPrimitive.Cancel>,
  React.ComponentPropsWithoutRef<typeof AlertDialogPrimitive.Cancel>
>(({ className, ...props }, ref) => (
  <AlertDialogPrimitive.Cancel
    ref={ref}
    className={cn(buttonVariants({ variant: "outline" }), "mt-2 sm:mt-0", className)}
    {...props}
  />
));
AlertDialogCancel.displayName = AlertDialogPrimitive.Cancel.displayName;

export {
  AlertDialog,
  AlertDialogPortal,
  AlertDialogOverlay,
  AlertDialogTrigger,
  AlertDialogContent,
  AlertDialogHeader,
  AlertDialogFooter,
  AlertDialogTitle,
  AlertDialogDescription,
  AlertDialogAction,
  AlertDialogCancel,
};

````

## src/components/ui/alert.tsx

````tsx
import * as React from "react";
import { cva, type VariantProps } from "class-variance-authority";

import { cn } from "@/lib/utils";

const alertVariants = cva(
  "relative w-full rounded-lg border px-4 py-3 text-sm [&>svg+div]:translate-y-[-3px] [&>svg]:absolute [&>svg]:left-4 [&>svg]:top-4 [&>svg]:text-foreground [&>svg~*]:pl-7",
  {
    variants: {
      variant: {
        default: "bg-background text-foreground",
        destructive:
          "border-destructive/50 text-destructive dark:border-destructive [&>svg]:text-destructive",
      },
    },
    defaultVariants: {
      variant: "default",
    },
  },
);

const Alert = React.forwardRef<
  HTMLDivElement,
  React.HTMLAttributes<HTMLDivElement> & VariantProps<typeof alertVariants>
>(({ className, variant, ...props }, ref) => (
  <div ref={ref} role="alert" className={cn(alertVariants({ variant }), className)} {...props} />
));
Alert.displayName = "Alert";

const AlertTitle = React.forwardRef<HTMLParagraphElement, React.HTMLAttributes<HTMLHeadingElement>>(
  ({ className, ...props }, ref) => (
    <h5
      ref={ref}
      className={cn("mb-1 font-medium leading-none tracking-tight", className)}
      {...props}
    />
  ),
);
AlertTitle.displayName = "AlertTitle";

const AlertDescription = React.forwardRef<
  HTMLParagraphElement,
  React.HTMLAttributes<HTMLParagraphElement>
>(({ className, ...props }, ref) => (
  <div ref={ref} className={cn("text-sm [&_p]:leading-relaxed", className)} {...props} />
));
AlertDescription.displayName = "AlertDescription";

export { Alert, AlertTitle, AlertDescription };

````

## src/components/ui/aspect-ratio.tsx

````tsx
import * as AspectRatioPrimitive from "@radix-ui/react-aspect-ratio";

const AspectRatio = AspectRatioPrimitive.Root;

export { AspectRatio };

````

## src/components/ui/avatar.tsx

````tsx
"use client";

import * as React from "react";
import * as AvatarPrimitive from "@radix-ui/react-avatar";

import { cn } from "@/lib/utils";

const Avatar = React.forwardRef<
  React.ElementRef<typeof AvatarPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof AvatarPrimitive.Root>
>(({ className, ...props }, ref) => (
  <AvatarPrimitive.Root
    ref={ref}
    className={cn("relative flex h-10 w-10 shrink-0 overflow-hidden rounded-full", className)}
    {...props}
  />
));
Avatar.displayName = AvatarPrimitive.Root.displayName;

const AvatarImage = React.forwardRef<
  React.ElementRef<typeof AvatarPrimitive.Image>,
  React.ComponentPropsWithoutRef<typeof AvatarPrimitive.Image>
>(({ className, ...props }, ref) => (
  <AvatarPrimitive.Image
    ref={ref}
    className={cn("aspect-square h-full w-full", className)}
    {...props}
  />
));
AvatarImage.displayName = AvatarPrimitive.Image.displayName;

const AvatarFallback = React.forwardRef<
  React.ElementRef<typeof AvatarPrimitive.Fallback>,
  React.ComponentPropsWithoutRef<typeof AvatarPrimitive.Fallback>
>(({ className, ...props }, ref) => (
  <AvatarPrimitive.Fallback
    ref={ref}
    className={cn(
      "flex h-full w-full items-center justify-center rounded-full bg-muted",
      className,
    )}
    {...props}
  />
));
AvatarFallback.displayName = AvatarPrimitive.Fallback.displayName;

export { Avatar, AvatarImage, AvatarFallback };

````

## src/components/ui/badge.tsx

````tsx
import * as React from "react";
import { cva, type VariantProps } from "class-variance-authority";

import { cn } from "@/lib/utils";

const badgeVariants = cva(
  "inline-flex items-center rounded-md border px-2.5 py-0.5 text-xs font-semibold transition-colors focus:outline-none focus:ring-2 focus:ring-ring focus:ring-offset-2",
  {
    variants: {
      variant: {
        default: "border-transparent bg-primary text-primary-foreground shadow hover:bg-primary/80",
        secondary:
          "border-transparent bg-secondary text-secondary-foreground hover:bg-secondary/80",
        destructive:
          "border-transparent bg-destructive text-destructive-foreground shadow hover:bg-destructive/80",
        outline: "text-foreground",
      },
    },
    defaultVariants: {
      variant: "default",
    },
  },
);

export interface BadgeProps
  extends React.HTMLAttributes<HTMLDivElement>, VariantProps<typeof badgeVariants> {}

function Badge({ className, variant, ...props }: BadgeProps) {
  return <div className={cn(badgeVariants({ variant }), className)} {...props} />;
}

export { Badge, badgeVariants };

````

## src/components/ui/breadcrumb.tsx

````tsx
import * as React from "react";
import { Slot } from "@radix-ui/react-slot";
import { ChevronRight, MoreHorizontal } from "lucide-react";

import { cn } from "@/lib/utils";

const Breadcrumb = React.forwardRef<
  HTMLElement,
  React.ComponentPropsWithoutRef<"nav"> & {
    separator?: React.ReactNode;
  }
>(({ ...props }, ref) => <nav ref={ref} aria-label="breadcrumb" {...props} />);
Breadcrumb.displayName = "Breadcrumb";

const BreadcrumbList = React.forwardRef<HTMLOListElement, React.ComponentPropsWithoutRef<"ol">>(
  ({ className, ...props }, ref) => (
    <ol
      ref={ref}
      className={cn(
        "flex flex-wrap items-center gap-1.5 break-words text-sm text-muted-foreground sm:gap-2.5",
        className,
      )}
      {...props}
    />
  ),
);
BreadcrumbList.displayName = "BreadcrumbList";

const BreadcrumbItem = React.forwardRef<HTMLLIElement, React.ComponentPropsWithoutRef<"li">>(
  ({ className, ...props }, ref) => (
    <li ref={ref} className={cn("inline-flex items-center gap-1.5", className)} {...props} />
  ),
);
BreadcrumbItem.displayName = "BreadcrumbItem";

const BreadcrumbLink = React.forwardRef<
  HTMLAnchorElement,
  React.ComponentPropsWithoutRef<"a"> & {
    asChild?: boolean;
  }
>(({ asChild, className, ...props }, ref) => {
  const Comp = asChild ? Slot : "a";

  return (
    <Comp
      ref={ref}
      className={cn("transition-colors hover:text-foreground", className)}
      {...props}
    />
  );
});
BreadcrumbLink.displayName = "BreadcrumbLink";

const BreadcrumbPage = React.forwardRef<HTMLSpanElement, React.ComponentPropsWithoutRef<"span">>(
  ({ className, ...props }, ref) => (
    <span
      ref={ref}
      role="link"
      aria-disabled="true"
      aria-current="page"
      className={cn("font-normal text-foreground", className)}
      {...props}
    />
  ),
);
BreadcrumbPage.displayName = "BreadcrumbPage";

const BreadcrumbSeparator = ({ children, className, ...props }: React.ComponentProps<"li">) => (
  <li
    role="presentation"
    aria-hidden="true"
    className={cn("[&>svg]:w-3.5 [&>svg]:h-3.5", className)}
    {...props}
  >
    {children ?? <ChevronRight />}
  </li>
);
BreadcrumbSeparator.displayName = "BreadcrumbSeparator";

const BreadcrumbEllipsis = ({ className, ...props }: React.ComponentProps<"span">) => (
  <span
    role="presentation"
    aria-hidden="true"
    className={cn("flex h-9 w-9 items-center justify-center", className)}
    {...props}
  >
    <MoreHorizontal className="h-4 w-4" />
    <span className="sr-only">More</span>
  </span>
);
BreadcrumbEllipsis.displayName = "BreadcrumbElipssis";

export {
  Breadcrumb,
  BreadcrumbList,
  BreadcrumbItem,
  BreadcrumbLink,
  BreadcrumbPage,
  BreadcrumbSeparator,
  BreadcrumbEllipsis,
};

````

## src/components/ui/button.tsx

````tsx
import * as React from "react";
import { Slot } from "@radix-ui/react-slot";
import { cva, type VariantProps } from "class-variance-authority";

import { cn } from "@/lib/utils";

const buttonVariants = cva(
  "inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-md text-sm font-medium cursor-pointer transition-colors focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50 disabled:cursor-not-allowed [&_svg]:pointer-events-none [&_svg]:size-4 [&_svg]:shrink-0",
  {
    variants: {
      variant: {
        default: "bg-primary text-primary-foreground shadow hover:bg-primary/90",
        destructive: "bg-destructive text-destructive-foreground shadow-sm hover:bg-destructive/90",
        outline:
          "border border-input bg-background shadow-sm hover:bg-accent hover:text-accent-foreground",
        secondary: "bg-secondary text-secondary-foreground shadow-sm hover:bg-secondary/80",
        ghost: "hover:bg-accent hover:text-accent-foreground",
        link: "text-primary underline-offset-4 hover:underline",
      },
      size: {
        default: "h-9 px-4 py-2",
        sm: "h-8 rounded-md px-3 text-xs",
        lg: "h-10 rounded-md px-8",
        icon: "h-9 w-9",
      },
    },
    defaultVariants: {
      variant: "default",
      size: "default",
    },
  },
);

export interface ButtonProps
  extends React.ButtonHTMLAttributes<HTMLButtonElement>, VariantProps<typeof buttonVariants> {
  asChild?: boolean;
}

const Button = React.forwardRef<HTMLButtonElement, ButtonProps>(
  ({ className, variant, size, asChild = false, ...props }, ref) => {
    const Comp = asChild ? Slot : "button";
    return (
      <Comp className={cn(buttonVariants({ variant, size, className }))} ref={ref} {...props} />
    );
  },
);
Button.displayName = "Button";

export { Button, buttonVariants };

````

## src/components/ui/calendar.tsx

````tsx
"use client";

import * as React from "react";
import { ChevronDownIcon, ChevronLeftIcon, ChevronRightIcon } from "lucide-react";
import { DayButton, DayPicker, getDefaultClassNames } from "react-day-picker";

import { cn } from "@/lib/utils";
import { Button, buttonVariants } from "@/components/ui/button";

function Calendar({
  className,
  classNames,
  showOutsideDays = true,
  captionLayout = "label",
  buttonVariant = "ghost",
  formatters,
  components,
  ...props
}: React.ComponentProps<typeof DayPicker> & {
  buttonVariant?: React.ComponentProps<typeof Button>["variant"];
}) {
  const defaultClassNames = getDefaultClassNames();

  return (
    <DayPicker
      showOutsideDays={showOutsideDays}
      className={cn(
        "bg-background group/calendar p-3 [--cell-size:2rem] [[data-slot=card-content]_&]:bg-transparent [[data-slot=popover-content]_&]:bg-transparent",
        String.raw`rtl:**:[.rdp-button\_next>svg]:rotate-180`,
        String.raw`rtl:**:[.rdp-button\_previous>svg]:rotate-180`,
        className,
      )}
      captionLayout={captionLayout}
      formatters={{
        formatMonthDropdown: (date) => date.toLocaleString("default", { month: "short" }),
        ...formatters,
      }}
      classNames={{
        root: cn("w-fit", defaultClassNames.root),
        months: cn("relative flex flex-col gap-4 md:flex-row", defaultClassNames.months),
        month: cn("flex w-full flex-col gap-4", defaultClassNames.month),
        nav: cn(
          "absolute inset-x-0 top-0 flex w-full items-center justify-between gap-1",
          defaultClassNames.nav,
        ),
        button_previous: cn(
          buttonVariants({ variant: buttonVariant }),
          "h-(--cell-size) w-(--cell-size) select-none p-0 aria-disabled:opacity-50",
          defaultClassNames.button_previous,
        ),
        button_next: cn(
          buttonVariants({ variant: buttonVariant }),
          "h-(--cell-size) w-(--cell-size) select-none p-0 aria-disabled:opacity-50",
          defaultClassNames.button_next,
        ),
        month_caption: cn(
          "flex h-(--cell-size) w-full items-center justify-center px-(--cell-size)",
          defaultClassNames.month_caption,
        ),
        dropdowns: cn(
          "flex h-(--cell-size) w-full items-center justify-center gap-1.5 text-sm font-medium",
          defaultClassNames.dropdowns,
        ),
        dropdown_root: cn(
          "has-focus:border-ring border-input shadow-xs has-focus:ring-ring/50 has-focus:ring-[3px] relative rounded-md border",
          defaultClassNames.dropdown_root,
        ),
        dropdown: cn("bg-popover absolute inset-0 opacity-0", defaultClassNames.dropdown),
        caption_label: cn(
          "select-none font-medium",
          captionLayout === "label"
            ? "text-sm"
            : "[&>svg]:text-muted-foreground flex h-8 items-center gap-1 rounded-md pl-2 pr-1 text-sm [&>svg]:size-3.5",
          defaultClassNames.caption_label,
        ),
        table: "w-full border-collapse",
        weekdays: cn("flex", defaultClassNames.weekdays),
        weekday: cn(
          "text-muted-foreground flex-1 select-none rounded-md text-[0.8rem] font-normal",
          defaultClassNames.weekday,
        ),
        week: cn("mt-2 flex w-full", defaultClassNames.week),
        week_number_header: cn("w-(--cell-size) select-none", defaultClassNames.week_number_header),
        week_number: cn(
          "text-muted-foreground select-none text-[0.8rem]",
          defaultClassNames.week_number,
        ),
        day: cn(
          "group/day relative aspect-square h-full w-full select-none p-0 text-center [&:first-child[data-selected=true]_button]:rounded-l-md [&:last-child[data-selected=true]_button]:rounded-r-md",
          defaultClassNames.day,
        ),
        range_start: cn("bg-accent rounded-l-md", defaultClassNames.range_start),
        range_middle: cn("rounded-none", defaultClassNames.range_middle),
        range_end: cn("bg-accent rounded-r-md", defaultClassNames.range_end),
        today: cn(
          "bg-accent text-accent-foreground rounded-md data-[selected=true]:rounded-none",
          defaultClassNames.today,
        ),
        outside: cn(
          "text-muted-foreground aria-selected:text-muted-foreground",
          defaultClassNames.outside,
        ),
        disabled: cn("text-muted-foreground opacity-50", defaultClassNames.disabled),
        hidden: cn("invisible", defaultClassNames.hidden),
        ...classNames,
      }}
      components={{
        Root: ({ className, rootRef, ...props }) => {
          return <div data-slot="calendar" ref={rootRef} className={cn(className)} {...props} />;
        },
        Chevron: ({ className, orientation, ...props }) => {
          if (orientation === "left") {
            return <ChevronLeftIcon className={cn("size-4", className)} {...props} />;
          }

          if (orientation === "right") {
            return <ChevronRightIcon className={cn("size-4", className)} {...props} />;
          }

          return <ChevronDownIcon className={cn("size-4", className)} {...props} />;
        },
        DayButton: CalendarDayButton,
        WeekNumber: ({ children, ...props }) => {
          return (
            <td {...props}>
              <div className="flex size-(--cell-size) items-center justify-center text-center">
                {children}
              </div>
            </td>
          );
        },
        ...components,
      }}
      {...props}
    />
  );
}

function CalendarDayButton({
  className,
  day,
  modifiers,
  ...props
}: React.ComponentProps<typeof DayButton>) {
  const defaultClassNames = getDefaultClassNames();

  const ref = React.useRef<HTMLButtonElement>(null);
  React.useEffect(() => {
    if (modifiers["focused"]) ref.current?.focus();
  }, [modifiers]);

  return (
    <Button
      ref={ref}
      variant="ghost"
      size="icon"
      data-day={day.date.toLocaleDateString()}
      data-selected-single={
        modifiers["selected"] &&
        !modifiers["range_start"] &&
        !modifiers["range_end"] &&
        !modifiers["range_middle"]
      }
      data-range-start={modifiers["range_start"]}
      data-range-end={modifiers["range_end"]}
      data-range-middle={modifiers["range_middle"]}
      className={cn(
        "data-[selected-single=true]:bg-primary data-[selected-single=true]:text-primary-foreground data-[range-middle=true]:bg-accent data-[range-middle=true]:text-accent-foreground data-[range-start=true]:bg-primary data-[range-start=true]:text-primary-foreground data-[range-end=true]:bg-primary data-[range-end=true]:text-primary-foreground group-data-[focused=true]/day:border-ring group-data-[focused=true]/day:ring-ring/50 flex aspect-square h-auto w-full min-w-(--cell-size) flex-col gap-1 font-normal leading-none data-[range-end=true]:rounded-md data-[range-middle=true]:rounded-none data-[range-start=true]:rounded-md group-data-[focused=true]/day:relative group-data-[focused=true]/day:z-10 group-data-[focused=true]/day:ring-[3px] [&>span]:text-xs [&>span]:opacity-70",
        defaultClassNames.day,
        className,
      )}
      {...props}
    />
  );
}

export { Calendar, CalendarDayButton };

````

## src/components/ui/card.tsx

````tsx
import * as React from "react";

import { cn } from "@/lib/utils";

const Card = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className, ...props }, ref) => (
    <div
      ref={ref}
      className={cn("rounded-xl border bg-card text-card-foreground shadow", className)}
      {...props}
    />
  ),
);
Card.displayName = "Card";

const CardHeader = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className, ...props }, ref) => (
    <div ref={ref} className={cn("flex flex-col space-y-1.5 p-6", className)} {...props} />
  ),
);
CardHeader.displayName = "CardHeader";

const CardTitle = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className, ...props }, ref) => (
    <div
      ref={ref}
      className={cn("font-semibold leading-none tracking-tight", className)}
      {...props}
    />
  ),
);
CardTitle.displayName = "CardTitle";

const CardDescription = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className, ...props }, ref) => (
    <div ref={ref} className={cn("text-sm text-muted-foreground", className)} {...props} />
  ),
);
CardDescription.displayName = "CardDescription";

const CardContent = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className, ...props }, ref) => (
    <div ref={ref} className={cn("p-6 pt-0", className)} {...props} />
  ),
);
CardContent.displayName = "CardContent";

const CardFooter = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className, ...props }, ref) => (
    <div ref={ref} className={cn("flex items-center p-6 pt-0", className)} {...props} />
  ),
);
CardFooter.displayName = "CardFooter";

export { Card, CardHeader, CardFooter, CardTitle, CardDescription, CardContent };

````

## src/components/ui/carousel.tsx

````tsx
import * as React from "react";
import useEmblaCarousel, { type UseEmblaCarouselType } from "embla-carousel-react";
import { ArrowLeft, ArrowRight } from "lucide-react";

import { cn } from "@/lib/utils";
import { Button } from "@/components/ui/button";

type CarouselApi = UseEmblaCarouselType[1];
type UseCarouselParameters = Parameters<typeof useEmblaCarousel>;
type CarouselOptions = UseCarouselParameters[0];
type CarouselPlugin = UseCarouselParameters[1];

type CarouselProps = {
  opts?: CarouselOptions;
  plugins?: CarouselPlugin;
  orientation?: "horizontal" | "vertical";
  setApi?: (api: CarouselApi) => void;
};

type CarouselContextProps = {
  carouselRef: ReturnType<typeof useEmblaCarousel>[0];
  api: ReturnType<typeof useEmblaCarousel>[1];
  scrollPrev: () => void;
  scrollNext: () => void;
  canScrollPrev: boolean;
  canScrollNext: boolean;
} & CarouselProps;

const CarouselContext = React.createContext<CarouselContextProps | null>(null);

function useCarousel() {
  const context = React.useContext(CarouselContext);

  if (!context) {
    throw new Error("useCarousel must be used within a <Carousel />");
  }

  return context;
}

const Carousel = React.forwardRef<
  HTMLDivElement,
  React.HTMLAttributes<HTMLDivElement> & CarouselProps
>(({ orientation = "horizontal", opts, setApi, plugins, className, children, ...props }, ref) => {
  const [carouselRef, api] = useEmblaCarousel(
    {
      ...opts,
      axis: orientation === "horizontal" ? "x" : "y",
    },
    plugins,
  );
  const [canScrollPrev, setCanScrollPrev] = React.useState(false);
  const [canScrollNext, setCanScrollNext] = React.useState(false);

  const onSelect = React.useCallback((api: CarouselApi) => {
    if (!api) {
      return;
    }

    setCanScrollPrev(api.canScrollPrev());
    setCanScrollNext(api.canScrollNext());
  }, []);

  const scrollPrev = React.useCallback(() => {
    api?.scrollPrev();
  }, [api]);

  const scrollNext = React.useCallback(() => {
    api?.scrollNext();
  }, [api]);

  const handleKeyDown = React.useCallback(
    (event: React.KeyboardEvent<HTMLDivElement>) => {
      if (event.key === "ArrowLeft") {
        event.preventDefault();
        scrollPrev();
      } else if (event.key === "ArrowRight") {
        event.preventDefault();
        scrollNext();
      }
    },
    [scrollPrev, scrollNext],
  );

  React.useEffect(() => {
    if (!api || !setApi) {
      return;
    }

    setApi(api);
  }, [api, setApi]);

  React.useEffect(() => {
    if (!api) {
      return;
    }

    onSelect(api);
    api.on("reInit", onSelect);
    api.on("select", onSelect);

    return () => {
      api?.off("select", onSelect);
    };
  }, [api, onSelect]);

  return (
    <CarouselContext.Provider
      value={{
        carouselRef,
        api: api,
        opts,
        orientation: orientation || (opts?.axis === "y" ? "vertical" : "horizontal"),
        scrollPrev,
        scrollNext,
        canScrollPrev,
        canScrollNext,
      }}
    >
      <div
        ref={ref}
        onKeyDownCapture={handleKeyDown}
        className={cn("relative", className)}
        role="region"
        aria-roledescription="carousel"
        {...props}
      >
        {children}
      </div>
    </CarouselContext.Provider>
  );
});
Carousel.displayName = "Carousel";

const CarouselContent = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className, ...props }, ref) => {
    const { carouselRef, orientation } = useCarousel();

    return (
      <div ref={carouselRef} className="overflow-hidden">
        <div
          ref={ref}
          className={cn(
            "flex",
            orientation === "horizontal" ? "-ml-4" : "-mt-4 flex-col",
            className,
          )}
          {...props}
        />
      </div>
    );
  },
);
CarouselContent.displayName = "CarouselContent";

const CarouselItem = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className, ...props }, ref) => {
    const { orientation } = useCarousel();

    return (
      <div
        ref={ref}
        role="group"
        aria-roledescription="slide"
        className={cn(
          "min-w-0 shrink-0 grow-0 basis-full",
          orientation === "horizontal" ? "pl-4" : "pt-4",
          className,
        )}
        {...props}
      />
    );
  },
);
CarouselItem.displayName = "CarouselItem";

const CarouselPrevious = React.forwardRef<HTMLButtonElement, React.ComponentProps<typeof Button>>(
  ({ className, variant = "outline", size = "icon", ...props }, ref) => {
    const { orientation, scrollPrev, canScrollPrev } = useCarousel();

    return (
      <Button
        ref={ref}
        variant={variant}
        size={size}
        className={cn(
          "absolute  h-8 w-8 rounded-full",
          orientation === "horizontal"
            ? "-left-12 top-1/2 -translate-y-1/2"
            : "-top-12 left-1/2 -translate-x-1/2 rotate-90",
          className,
        )}
        disabled={!canScrollPrev}
        onClick={scrollPrev}
        {...props}
      >
        <ArrowLeft className="h-4 w-4" />
        <span className="sr-only">Previous slide</span>
      </Button>
    );
  },
);
CarouselPrevious.displayName = "CarouselPrevious";

const CarouselNext = React.forwardRef<HTMLButtonElement, React.ComponentProps<typeof Button>>(
  ({ className, variant = "outline", size = "icon", ...props }, ref) => {
    const { orientation, scrollNext, canScrollNext } = useCarousel();

    return (
      <Button
        ref={ref}
        variant={variant}
        size={size}
        className={cn(
          "absolute h-8 w-8 rounded-full",
          orientation === "horizontal"
            ? "-right-12 top-1/2 -translate-y-1/2"
            : "-bottom-12 left-1/2 -translate-x-1/2 rotate-90",
          className,
        )}
        disabled={!canScrollNext}
        onClick={scrollNext}
        {...props}
      >
        <ArrowRight className="h-4 w-4" />
        <span className="sr-only">Next slide</span>
      </Button>
    );
  },
);
CarouselNext.displayName = "CarouselNext";

export {
  type CarouselApi,
  Carousel,
  CarouselContent,
  CarouselItem,
  CarouselPrevious,
  CarouselNext,
};

````

## src/components/ui/chart.tsx

````tsx
import * as React from "react";
import * as RechartsPrimitive from "recharts";

import { cn } from "@/lib/utils";

// Format: { THEME_NAME: CSS_SELECTOR }
const THEMES = { light: "", dark: ".dark" } as const;

export type ChartConfig = {
  [k in string]: {
    label?: React.ReactNode;
    icon?: React.ComponentType;
  } & (
    | { color?: string; theme?: never }
    | { color?: never; theme: Record<keyof typeof THEMES, string> }
  );
};

type ChartContextProps = {
  config: ChartConfig;
};

const ChartContext = React.createContext<ChartContextProps | null>(null);

function useChart() {
  const context = React.useContext(ChartContext);

  if (!context) {
    throw new Error("useChart must be used within a <ChartContainer />");
  }

  return context;
}

const ChartContainer = React.forwardRef<
  HTMLDivElement,
  React.ComponentProps<"div"> & {
    config: ChartConfig;
    children: React.ComponentProps<typeof RechartsPrimitive.ResponsiveContainer>["children"];
  }
>(({ id, className, children, config, ...props }, ref) => {
  const uniqueId = React.useId();
  const chartId = `chart-${id || uniqueId.replace(/:/g, "")}`;

  return (
    <ChartContext.Provider value={{ config }}>
      <div
        data-chart={chartId}
        ref={ref}
        className={cn(
          "flex aspect-video justify-center text-xs [&_.recharts-cartesian-axis-tick_text]:fill-muted-foreground [&_.recharts-cartesian-grid_line[stroke='#ccc']]:stroke-border/50 [&_.recharts-curve.recharts-tooltip-cursor]:stroke-border [&_.recharts-dot[stroke='#fff']]:stroke-transparent [&_.recharts-layer]:outline-none [&_.recharts-polar-grid_[stroke='#ccc']]:stroke-border [&_.recharts-radial-bar-background-sector]:fill-muted [&_.recharts-rectangle.recharts-tooltip-cursor]:fill-muted [&_.recharts-reference-line_[stroke='#ccc']]:stroke-border [&_.recharts-sector[stroke='#fff']]:stroke-transparent [&_.recharts-sector]:outline-none [&_.recharts-surface]:outline-none",
          className,
        )}
        {...props}
      >
        <ChartStyle id={chartId} config={config} />
        <RechartsPrimitive.ResponsiveContainer>{children}</RechartsPrimitive.ResponsiveContainer>
      </div>
    </ChartContext.Provider>
  );
});
ChartContainer.displayName = "Chart";

const ChartStyle = ({ id, config }: { id: string; config: ChartConfig }) => {
  const colorConfig = Object.entries(config).filter(([, config]) => config.theme || config.color);

  if (!colorConfig.length) {
    return null;
  }

  return (
    <style
      dangerouslySetInnerHTML={{
        __html: Object.entries(THEMES)
          .map(
            ([theme, prefix]) => `
${prefix} [data-chart=${id}] {
${colorConfig
  .map(([key, itemConfig]) => {
    const color = itemConfig.theme?.[theme as keyof typeof itemConfig.theme] || itemConfig.color;
    return color ? `  --color-${key}: ${color};` : null;
  })
  .join("\n")}
}
`,
          )
          .join("\n"),
      }}
    />
  );
};

const ChartTooltip = RechartsPrimitive.Tooltip;

const ChartTooltipContent = React.forwardRef<
  HTMLDivElement,
  React.ComponentProps<typeof RechartsPrimitive.Tooltip> &
    React.ComponentProps<"div"> & {
      hideLabel?: boolean;
      hideIndicator?: boolean;
      indicator?: "line" | "dot" | "dashed";
      nameKey?: string;
      labelKey?: string;
    }
>(
  (
    {
      active,
      payload,
      className,
      indicator = "dot",
      hideLabel = false,
      hideIndicator = false,
      label,
      labelFormatter,
      labelClassName,
      formatter,
      color,
      nameKey,
      labelKey,
    },
    ref,
  ) => {
    const { config } = useChart();

    const tooltipLabel = React.useMemo(() => {
      if (hideLabel || !payload?.length) {
        return null;
      }

      const [item] = payload;
      const key = `${labelKey || item?.dataKey || item?.name || "value"}`;
      const itemConfig = getPayloadConfigFromPayload(config, item, key);
      const value =
        !labelKey && typeof label === "string"
          ? config[label as keyof typeof config]?.label || label
          : itemConfig?.label;

      if (labelFormatter) {
        return (
          <div className={cn("font-medium", labelClassName)}>{labelFormatter(value, payload)}</div>
        );
      }

      if (!value) {
        return null;
      }

      return <div className={cn("font-medium", labelClassName)}>{value}</div>;
    }, [label, labelFormatter, payload, hideLabel, labelClassName, config, labelKey]);

    if (!active || !payload?.length) {
      return null;
    }

    const nestLabel = payload.length === 1 && indicator !== "dot";

    return (
      <div
        ref={ref}
        className={cn(
          "grid min-w-[8rem] items-start gap-1.5 rounded-lg border border-border/50 bg-background px-2.5 py-1.5 text-xs shadow-xl",
          className,
        )}
      >
        {!nestLabel ? tooltipLabel : null}
        <div className="grid gap-1.5">
          {payload
            .filter((item) => item.type !== "none")
            .map((item, index) => {
              const key = `${nameKey || item.name || item.dataKey || "value"}`;
              const itemConfig = getPayloadConfigFromPayload(config, item, key);
              const indicatorColor = color || item.payload.fill || item.color;

              return (
                <div
                  key={item.dataKey}
                  className={cn(
                    "flex w-full flex-wrap items-stretch gap-2 [&>svg]:h-2.5 [&>svg]:w-2.5 [&>svg]:text-muted-foreground",
                    indicator === "dot" && "items-center",
                  )}
                >
                  {formatter && item?.value !== undefined && item.name ? (
                    formatter(item.value, item.name, item, index, item.payload)
                  ) : (
                    <>
                      {itemConfig?.icon ? (
                        <itemConfig.icon />
                      ) : (
                        !hideIndicator && (
                          <div
                            className={cn(
                              "shrink-0 rounded-[2px] border-(--color-border) bg-(--color-bg)",
                              {
                                "h-2.5 w-2.5": indicator === "dot",
                                "w-1": indicator === "line",
                                "w-0 border-[1.5px] border-dashed bg-transparent":
                                  indicator === "dashed",
                                "my-0.5": nestLabel && indicator === "dashed",
                              },
                            )}
                            style={
                              {
                                "--color-bg": indicatorColor,
                                "--color-border": indicatorColor,
                              } as React.CSSProperties
                            }
                          />
                        )
                      )}
                      <div
                        className={cn(
                          "flex flex-1 justify-between leading-none",
                          nestLabel ? "items-end" : "items-center",
                        )}
                      >
                        <div className="grid gap-1.5">
                          {nestLabel ? tooltipLabel : null}
                          <span className="text-muted-foreground">
                            {itemConfig?.label || item.name}
                          </span>
                        </div>
                        {item.value && (
                          <span className="font-mono font-medium tabular-nums text-foreground">
                            {item.value.toLocaleString()}
                          </span>
                        )}
                      </div>
                    </>
                  )}
                </div>
              );
            })}
        </div>
      </div>
    );
  },
);
ChartTooltipContent.displayName = "ChartTooltip";

const ChartLegend = RechartsPrimitive.Legend;

const ChartLegendContent = React.forwardRef<
  HTMLDivElement,
  React.ComponentProps<"div"> &
    Pick<RechartsPrimitive.LegendProps, "payload" | "verticalAlign"> & {
      hideIcon?: boolean;
      nameKey?: string;
    }
>(({ className, hideIcon = false, payload, verticalAlign = "bottom", nameKey }, ref) => {
  const { config } = useChart();

  if (!payload?.length) {
    return null;
  }

  return (
    <div
      ref={ref}
      className={cn(
        "flex items-center justify-center gap-4",
        verticalAlign === "top" ? "pb-3" : "pt-3",
        className,
      )}
    >
      {payload
        .filter((item) => item.type !== "none")
        .map((item) => {
          const key = `${nameKey || item.dataKey || "value"}`;
          const itemConfig = getPayloadConfigFromPayload(config, item, key);

          return (
            <div
              key={item.value}
              className={cn(
                "flex items-center gap-1.5 [&>svg]:h-3 [&>svg]:w-3 [&>svg]:text-muted-foreground",
              )}
            >
              {itemConfig?.icon && !hideIcon ? (
                <itemConfig.icon />
              ) : (
                <div
                  className="h-2 w-2 shrink-0 rounded-[2px]"
                  style={{
                    backgroundColor: item.color,
                  }}
                />
              )}
              {itemConfig?.label}
            </div>
          );
        })}
    </div>
  );
});
ChartLegendContent.displayName = "ChartLegend";

// Helper to extract item config from a payload.
function getPayloadConfigFromPayload(config: ChartConfig, payload: unknown, key: string) {
  if (typeof payload !== "object" || payload === null) {
    return undefined;
  }

  const payloadPayload =
    "payload" in payload && typeof payload.payload === "object" && payload.payload !== null
      ? payload.payload
      : undefined;

  let configLabelKey: string = key;

  if (key in payload && typeof payload[key as keyof typeof payload] === "string") {
    configLabelKey = payload[key as keyof typeof payload] as string;
  } else if (
    payloadPayload &&
    key in payloadPayload &&
    typeof payloadPayload[key as keyof typeof payloadPayload] === "string"
  ) {
    configLabelKey = payloadPayload[key as keyof typeof payloadPayload] as string;
  }

  return configLabelKey in config ? config[configLabelKey] : config[key as keyof typeof config];
}

export {
  ChartContainer,
  ChartTooltip,
  ChartTooltipContent,
  ChartLegend,
  ChartLegendContent,
  ChartStyle,
};

````

## src/components/ui/checkbox.tsx

````tsx
import * as React from "react";
import * as CheckboxPrimitive from "@radix-ui/react-checkbox";
import { Check } from "lucide-react";

import { cn } from "@/lib/utils";

const Checkbox = React.forwardRef<
  React.ElementRef<typeof CheckboxPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof CheckboxPrimitive.Root>
>(({ className, ...props }, ref) => (
  <CheckboxPrimitive.Root
    ref={ref}
    className={cn(
      "grid place-content-center peer h-4 w-4 shrink-0 rounded-sm border border-primary shadow cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:cursor-not-allowed disabled:opacity-50 data-[state=checked]:bg-primary data-[state=checked]:text-primary-foreground",
      className,
    )}
    {...props}
  >
    <CheckboxPrimitive.Indicator className={cn("grid place-content-center text-current")}>
      <Check className="h-4 w-4" />
    </CheckboxPrimitive.Indicator>
  </CheckboxPrimitive.Root>
));
Checkbox.displayName = CheckboxPrimitive.Root.displayName;

export { Checkbox };

````

## src/components/ui/collapsible.tsx

````tsx
"use client";

import * as CollapsiblePrimitive from "@radix-ui/react-collapsible";

const Collapsible = CollapsiblePrimitive.Root;

const CollapsibleTrigger = CollapsiblePrimitive.CollapsibleTrigger;

const CollapsibleContent = CollapsiblePrimitive.CollapsibleContent;

export { Collapsible, CollapsibleTrigger, CollapsibleContent };

````

## src/components/ui/command.tsx

````tsx
"use client";

import * as React from "react";
import { type DialogProps } from "@radix-ui/react-dialog";
import { Command as CommandPrimitive } from "cmdk";
import { Search } from "lucide-react";

import { cn } from "@/lib/utils";
import { Dialog, DialogContent } from "@/components/ui/dialog";

const Command = React.forwardRef<
  React.ElementRef<typeof CommandPrimitive>,
  React.ComponentPropsWithoutRef<typeof CommandPrimitive>
>(({ className, ...props }, ref) => (
  <CommandPrimitive
    ref={ref}
    className={cn(
      "flex h-full w-full flex-col overflow-hidden rounded-md bg-popover text-popover-foreground",
      className,
    )}
    {...props}
  />
));
Command.displayName = CommandPrimitive.displayName;

const CommandDialog = ({ children, ...props }: DialogProps) => {
  return (
    <Dialog {...props}>
      <DialogContent className="overflow-hidden p-0">
        <Command className="[&_[cmdk-group-heading]]:px-2 [&_[cmdk-group-heading]]:font-medium [&_[cmdk-group-heading]]:text-muted-foreground [&_[cmdk-group]:not([hidden])_~[cmdk-group]]:pt-0 [&_[cmdk-group]]:px-2 [&_[cmdk-input-wrapper]_svg]:h-5 [&_[cmdk-input-wrapper]_svg]:w-5 [&_[cmdk-input]]:h-12 [&_[cmdk-item]]:px-2 [&_[cmdk-item]]:py-3 [&_[cmdk-item]_svg]:h-5 [&_[cmdk-item]_svg]:w-5">
          {children}
        </Command>
      </DialogContent>
    </Dialog>
  );
};

const CommandInput = React.forwardRef<
  React.ElementRef<typeof CommandPrimitive.Input>,
  React.ComponentPropsWithoutRef<typeof CommandPrimitive.Input>
>(({ className, ...props }, ref) => (
  <div className="flex items-center border-b px-3" cmdk-input-wrapper="">
    <Search className="mr-2 h-4 w-4 shrink-0 opacity-50" />
    <CommandPrimitive.Input
      ref={ref}
      className={cn(
        "flex h-10 w-full rounded-md bg-transparent py-3 text-sm outline-none placeholder:text-muted-foreground disabled:cursor-not-allowed disabled:opacity-50",
        className,
      )}
      {...props}
    />
  </div>
));

CommandInput.displayName = CommandPrimitive.Input.displayName;

const CommandList = React.forwardRef<
  React.ElementRef<typeof CommandPrimitive.List>,
  React.ComponentPropsWithoutRef<typeof CommandPrimitive.List>
>(({ className, ...props }, ref) => (
  <CommandPrimitive.List
    ref={ref}
    className={cn("max-h-[300px] overflow-y-auto overflow-x-hidden", className)}
    {...props}
  />
));

CommandList.displayName = CommandPrimitive.List.displayName;

const CommandEmpty = React.forwardRef<
  React.ElementRef<typeof CommandPrimitive.Empty>,
  React.ComponentPropsWithoutRef<typeof CommandPrimitive.Empty>
>((props, ref) => (
  <CommandPrimitive.Empty ref={ref} className="py-6 text-center text-sm" {...props} />
));

CommandEmpty.displayName = CommandPrimitive.Empty.displayName;

const CommandGroup = React.forwardRef<
  React.ElementRef<typeof CommandPrimitive.Group>,
  React.ComponentPropsWithoutRef<typeof CommandPrimitive.Group>
>(({ className, ...props }, ref) => (
  <CommandPrimitive.Group
    ref={ref}
    className={cn(
      "overflow-hidden p-1 text-foreground [&_[cmdk-group-heading]]:px-2 [&_[cmdk-group-heading]]:py-1.5 [&_[cmdk-group-heading]]:text-xs [&_[cmdk-group-heading]]:font-medium [&_[cmdk-group-heading]]:text-muted-foreground",
      className,
    )}
    {...props}
  />
));

CommandGroup.displayName = CommandPrimitive.Group.displayName;

const CommandSeparator = React.forwardRef<
  React.ElementRef<typeof CommandPrimitive.Separator>,
  React.ComponentPropsWithoutRef<typeof CommandPrimitive.Separator>
>(({ className, ...props }, ref) => (
  <CommandPrimitive.Separator
    ref={ref}
    className={cn("-mx-1 h-px bg-border", className)}
    {...props}
  />
));
CommandSeparator.displayName = CommandPrimitive.Separator.displayName;

const CommandItem = React.forwardRef<
  React.ElementRef<typeof CommandPrimitive.Item>,
  React.ComponentPropsWithoutRef<typeof CommandPrimitive.Item>
>(({ className, ...props }, ref) => (
  <CommandPrimitive.Item
    ref={ref}
    className={cn(
      "relative flex cursor-default gap-2 select-none items-center rounded-sm px-2 py-1.5 text-sm outline-none data-[disabled=true]:pointer-events-none data-[selected=true]:bg-accent data-[selected=true]:text-accent-foreground data-[disabled=true]:opacity-50 [&_svg]:pointer-events-none [&_svg]:size-4 [&_svg]:shrink-0",
      className,
    )}
    {...props}
  />
));

CommandItem.displayName = CommandPrimitive.Item.displayName;

const CommandShortcut = ({ className, ...props }: React.HTMLAttributes<HTMLSpanElement>) => {
  return (
    <span
      className={cn("ml-auto text-xs tracking-widest text-muted-foreground", className)}
      {...props}
    />
  );
};
CommandShortcut.displayName = "CommandShortcut";

export {
  Command,
  CommandDialog,
  CommandInput,
  CommandList,
  CommandEmpty,
  CommandGroup,
  CommandItem,
  CommandShortcut,
  CommandSeparator,
};

````

## src/components/ui/context-menu.tsx

````tsx
import * as React from "react";
import * as ContextMenuPrimitive from "@radix-ui/react-context-menu";
import { Check, ChevronRight, Circle } from "lucide-react";

import { cn } from "@/lib/utils";

const ContextMenu = ContextMenuPrimitive.Root;

const ContextMenuTrigger = ContextMenuPrimitive.Trigger;

const ContextMenuGroup = ContextMenuPrimitive.Group;

const ContextMenuPortal = ContextMenuPrimitive.Portal;

const ContextMenuSub = ContextMenuPrimitive.Sub;

const ContextMenuRadioGroup = ContextMenuPrimitive.RadioGroup;

const ContextMenuSubTrigger = React.forwardRef<
  React.ElementRef<typeof ContextMenuPrimitive.SubTrigger>,
  React.ComponentPropsWithoutRef<typeof ContextMenuPrimitive.SubTrigger> & {
    inset?: boolean;
  }
>(({ className, inset, children, ...props }, ref) => (
  <ContextMenuPrimitive.SubTrigger
    ref={ref}
    className={cn(
      "flex cursor-default select-none items-center rounded-sm px-2 py-1.5 text-sm outline-none focus:bg-accent focus:text-accent-foreground data-[state=open]:bg-accent data-[state=open]:text-accent-foreground",
      inset && "pl-8",
      className,
    )}
    {...props}
  >
    {children}
    <ChevronRight className="ml-auto h-4 w-4" />
  </ContextMenuPrimitive.SubTrigger>
));
ContextMenuSubTrigger.displayName = ContextMenuPrimitive.SubTrigger.displayName;

const ContextMenuSubContent = React.forwardRef<
  React.ElementRef<typeof ContextMenuPrimitive.SubContent>,
  React.ComponentPropsWithoutRef<typeof ContextMenuPrimitive.SubContent>
>(({ className, ...props }, ref) => (
  <ContextMenuPrimitive.SubContent
    ref={ref}
    className={cn(
      "z-50 min-w-[8rem] overflow-hidden rounded-md border bg-popover p-1 text-popover-foreground shadow-lg data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 origin-(--radix-context-menu-content-transform-origin)",
      className,
    )}
    {...props}
  />
));
ContextMenuSubContent.displayName = ContextMenuPrimitive.SubContent.displayName;

const ContextMenuContent = React.forwardRef<
  React.ElementRef<typeof ContextMenuPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof ContextMenuPrimitive.Content>
>(({ className, ...props }, ref) => (
  <ContextMenuPrimitive.Portal>
    <ContextMenuPrimitive.Content
      ref={ref}
      className={cn(
        "z-50 max-h-(--radix-context-menu-content-available-height) min-w-[8rem] overflow-y-auto overflow-x-hidden rounded-md border bg-popover p-1 text-popover-foreground shadow-md data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 origin-(--radix-context-menu-content-transform-origin)",
        className,
      )}
      {...props}
    />
  </ContextMenuPrimitive.Portal>
));
ContextMenuContent.displayName = ContextMenuPrimitive.Content.displayName;

const ContextMenuItem = React.forwardRef<
  React.ElementRef<typeof ContextMenuPrimitive.Item>,
  React.ComponentPropsWithoutRef<typeof ContextMenuPrimitive.Item> & {
    inset?: boolean;
  }
>(({ className, inset, ...props }, ref) => (
  <ContextMenuPrimitive.Item
    ref={ref}
    className={cn(
      "relative flex cursor-default select-none items-center rounded-sm px-2 py-1.5 text-sm outline-none focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50",
      inset && "pl-8",
      className,
    )}
    {...props}
  />
));
ContextMenuItem.displayName = ContextMenuPrimitive.Item.displayName;

const ContextMenuCheckboxItem = React.forwardRef<
  React.ElementRef<typeof ContextMenuPrimitive.CheckboxItem>,
  React.ComponentPropsWithoutRef<typeof ContextMenuPrimitive.CheckboxItem>
>(({ className, children, ...props }, ref) => (
  <ContextMenuPrimitive.CheckboxItem
    ref={ref}
    className={cn(
      "relative flex cursor-default select-none items-center rounded-sm py-1.5 pl-8 pr-2 text-sm outline-none focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50",
      className,
    )}
    {...props}
  >
    <span className="absolute left-2 flex h-3.5 w-3.5 items-center justify-center">
      <ContextMenuPrimitive.ItemIndicator>
        <Check className="h-4 w-4" />
      </ContextMenuPrimitive.ItemIndicator>
    </span>
    {children}
  </ContextMenuPrimitive.CheckboxItem>
));
ContextMenuCheckboxItem.displayName = ContextMenuPrimitive.CheckboxItem.displayName;

const ContextMenuRadioItem = React.forwardRef<
  React.ElementRef<typeof ContextMenuPrimitive.RadioItem>,
  React.ComponentPropsWithoutRef<typeof ContextMenuPrimitive.RadioItem>
>(({ className, children, ...props }, ref) => (
  <ContextMenuPrimitive.RadioItem
    ref={ref}
    className={cn(
      "relative flex cursor-default select-none items-center rounded-sm py-1.5 pl-8 pr-2 text-sm outline-none focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50",
      className,
    )}
    {...props}
  >
    <span className="absolute left-2 flex h-3.5 w-3.5 items-center justify-center">
      <ContextMenuPrimitive.ItemIndicator>
        <Circle className="h-4 w-4 fill-current" />
      </ContextMenuPrimitive.ItemIndicator>
    </span>
    {children}
  </ContextMenuPrimitive.RadioItem>
));
ContextMenuRadioItem.displayName = ContextMenuPrimitive.RadioItem.displayName;

const ContextMenuLabel = React.forwardRef<
  React.ElementRef<typeof ContextMenuPrimitive.Label>,
  React.ComponentPropsWithoutRef<typeof ContextMenuPrimitive.Label> & {
    inset?: boolean;
  }
>(({ className, inset, ...props }, ref) => (
  <ContextMenuPrimitive.Label
    ref={ref}
    className={cn("px-2 py-1.5 text-sm font-semibold text-foreground", inset && "pl-8", className)}
    {...props}
  />
));
ContextMenuLabel.displayName = ContextMenuPrimitive.Label.displayName;

const ContextMenuSeparator = React.forwardRef<
  React.ElementRef<typeof ContextMenuPrimitive.Separator>,
  React.ComponentPropsWithoutRef<typeof ContextMenuPrimitive.Separator>
>(({ className, ...props }, ref) => (
  <ContextMenuPrimitive.Separator
    ref={ref}
    className={cn("-mx-1 my-1 h-px bg-border", className)}
    {...props}
  />
));
ContextMenuSeparator.displayName = ContextMenuPrimitive.Separator.displayName;

const ContextMenuShortcut = ({ className, ...props }: React.HTMLAttributes<HTMLSpanElement>) => {
  return (
    <span
      className={cn("ml-auto text-xs tracking-widest text-muted-foreground", className)}
      {...props}
    />
  );
};
ContextMenuShortcut.displayName = "ContextMenuShortcut";

export {
  ContextMenu,
  ContextMenuTrigger,
  ContextMenuContent,
  ContextMenuItem,
  ContextMenuCheckboxItem,
  ContextMenuRadioItem,
  ContextMenuLabel,
  ContextMenuSeparator,
  ContextMenuShortcut,
  ContextMenuGroup,
  ContextMenuPortal,
  ContextMenuSub,
  ContextMenuSubContent,
  ContextMenuSubTrigger,
  ContextMenuRadioGroup,
};

````

## src/components/ui/dialog.tsx

````tsx
"use client";

import * as React from "react";
import * as DialogPrimitive from "@radix-ui/react-dialog";
import { X } from "lucide-react";

import { cn } from "@/lib/utils";

const Dialog = DialogPrimitive.Root;

const DialogTrigger = DialogPrimitive.Trigger;

const DialogPortal = DialogPrimitive.Portal;

const DialogClose = DialogPrimitive.Close;

const DialogOverlay = React.forwardRef<
  React.ElementRef<typeof DialogPrimitive.Overlay>,
  React.ComponentPropsWithoutRef<typeof DialogPrimitive.Overlay>
>(({ className, ...props }, ref) => (
  <DialogPrimitive.Overlay
    ref={ref}
    className={cn(
      "fixed inset-0 z-50 bg-black/80  data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0",
      className,
    )}
    {...props}
  />
));
DialogOverlay.displayName = DialogPrimitive.Overlay.displayName;

const DialogContent = React.forwardRef<
  React.ElementRef<typeof DialogPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof DialogPrimitive.Content>
>(({ className, children, ...props }, ref) => (
  <DialogPortal>
    <DialogOverlay />
    <DialogPrimitive.Content
      ref={ref}
      className={cn(
        "fixed left-[50%] top-[50%] z-50 grid w-full max-w-lg translate-x-[-50%] translate-y-[-50%] gap-4 border bg-background p-6 shadow-lg duration-200 data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 sm:rounded-lg",
        className,
      )}
      {...props}
    >
      {children}
      <DialogPrimitive.Close className="absolute right-4 top-4 rounded-sm opacity-70 ring-offset-background cursor-pointer transition-opacity hover:opacity-100 focus:outline-none focus:ring-2 focus:ring-ring focus:ring-offset-2 disabled:pointer-events-none data-[state=open]:bg-accent data-[state=open]:text-muted-foreground">
        <X className="h-4 w-4" />
        <span className="sr-only">Close</span>
      </DialogPrimitive.Close>
    </DialogPrimitive.Content>
  </DialogPortal>
));
DialogContent.displayName = DialogPrimitive.Content.displayName;

const DialogHeader = ({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) => (
  <div className={cn("flex flex-col space-y-1.5 text-center sm:text-left", className)} {...props} />
);
DialogHeader.displayName = "DialogHeader";

const DialogFooter = ({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) => (
  <div
    className={cn("flex flex-col-reverse sm:flex-row sm:justify-end sm:space-x-2", className)}
    {...props}
  />
);
DialogFooter.displayName = "DialogFooter";

const DialogTitle = React.forwardRef<
  React.ElementRef<typeof DialogPrimitive.Title>,
  React.ComponentPropsWithoutRef<typeof DialogPrimitive.Title>
>(({ className, ...props }, ref) => (
  <DialogPrimitive.Title
    ref={ref}
    className={cn("text-lg font-semibold leading-none tracking-tight", className)}
    {...props}
  />
));
DialogTitle.displayName = DialogPrimitive.Title.displayName;

const DialogDescription = React.forwardRef<
  React.ElementRef<typeof DialogPrimitive.Description>,
  React.ComponentPropsWithoutRef<typeof DialogPrimitive.Description>
>(({ className, ...props }, ref) => (
  <DialogPrimitive.Description
    ref={ref}
    className={cn("text-sm text-muted-foreground", className)}
    {...props}
  />
));
DialogDescription.displayName = DialogPrimitive.Description.displayName;

export {
  Dialog,
  DialogPortal,
  DialogOverlay,
  DialogTrigger,
  DialogClose,
  DialogContent,
  DialogHeader,
  DialogFooter,
  DialogTitle,
  DialogDescription,
};

````

## src/components/ui/drawer.tsx

````tsx
import * as React from "react";
import { Drawer as DrawerPrimitive } from "vaul";

import { cn } from "@/lib/utils";

const Drawer = ({
  shouldScaleBackground = true,
  ...props
}: React.ComponentProps<typeof DrawerPrimitive.Root>) => (
  <DrawerPrimitive.Root shouldScaleBackground={shouldScaleBackground} {...props} />
);
Drawer.displayName = "Drawer";

const DrawerTrigger = DrawerPrimitive.Trigger;

const DrawerPortal = DrawerPrimitive.Portal;

const DrawerClose = DrawerPrimitive.Close;

const DrawerOverlay = React.forwardRef<
  React.ElementRef<typeof DrawerPrimitive.Overlay>,
  React.ComponentPropsWithoutRef<typeof DrawerPrimitive.Overlay>
>(({ className, ...props }, ref) => (
  <DrawerPrimitive.Overlay
    ref={ref}
    className={cn("fixed inset-0 z-50 bg-black/80", className)}
    {...props}
  />
));
DrawerOverlay.displayName = DrawerPrimitive.Overlay.displayName;

const DrawerContent = React.forwardRef<
  React.ElementRef<typeof DrawerPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof DrawerPrimitive.Content>
>(({ className, children, ...props }, ref) => (
  <DrawerPortal>
    <DrawerOverlay />
    <DrawerPrimitive.Content
      ref={ref}
      className={cn(
        "fixed inset-x-0 bottom-0 z-50 mt-24 flex h-auto flex-col rounded-t-[10px] border bg-background",
        className,
      )}
      {...props}
    >
      <div className="mx-auto mt-4 h-2 w-[100px] rounded-full bg-muted" />
      {children}
    </DrawerPrimitive.Content>
  </DrawerPortal>
));
DrawerContent.displayName = "DrawerContent";

const DrawerHeader = ({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) => (
  <div className={cn("grid gap-1.5 p-4 text-center sm:text-left", className)} {...props} />
);
DrawerHeader.displayName = "DrawerHeader";

const DrawerFooter = ({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) => (
  <div className={cn("mt-auto flex flex-col gap-2 p-4", className)} {...props} />
);
DrawerFooter.displayName = "DrawerFooter";

const DrawerTitle = React.forwardRef<
  React.ElementRef<typeof DrawerPrimitive.Title>,
  React.ComponentPropsWithoutRef<typeof DrawerPrimitive.Title>
>(({ className, ...props }, ref) => (
  <DrawerPrimitive.Title
    ref={ref}
    className={cn("text-lg font-semibold leading-none tracking-tight", className)}
    {...props}
  />
));
DrawerTitle.displayName = DrawerPrimitive.Title.displayName;

const DrawerDescription = React.forwardRef<
  React.ElementRef<typeof DrawerPrimitive.Description>,
  React.ComponentPropsWithoutRef<typeof DrawerPrimitive.Description>
>(({ className, ...props }, ref) => (
  <DrawerPrimitive.Description
    ref={ref}
    className={cn("text-sm text-muted-foreground", className)}
    {...props}
  />
));
DrawerDescription.displayName = DrawerPrimitive.Description.displayName;

export {
  Drawer,
  DrawerPortal,
  DrawerOverlay,
  DrawerTrigger,
  DrawerClose,
  DrawerContent,
  DrawerHeader,
  DrawerFooter,
  DrawerTitle,
  DrawerDescription,
};

````

## src/components/ui/dropdown-menu.tsx

````tsx
"use client";

import * as React from "react";
import * as DropdownMenuPrimitive from "@radix-ui/react-dropdown-menu";
import { Check, ChevronRight, Circle } from "lucide-react";

import { cn } from "@/lib/utils";

const DropdownMenu = DropdownMenuPrimitive.Root;

const DropdownMenuTrigger = DropdownMenuPrimitive.Trigger;

const DropdownMenuGroup = DropdownMenuPrimitive.Group;

const DropdownMenuPortal = DropdownMenuPrimitive.Portal;

const DropdownMenuSub = DropdownMenuPrimitive.Sub;

const DropdownMenuRadioGroup = DropdownMenuPrimitive.RadioGroup;

const DropdownMenuSubTrigger = React.forwardRef<
  React.ElementRef<typeof DropdownMenuPrimitive.SubTrigger>,
  React.ComponentPropsWithoutRef<typeof DropdownMenuPrimitive.SubTrigger> & {
    inset?: boolean;
  }
>(({ className, inset, children, ...props }, ref) => (
  <DropdownMenuPrimitive.SubTrigger
    ref={ref}
    className={cn(
      "flex cursor-default select-none items-center gap-2 rounded-sm px-2 py-1.5 text-sm outline-none focus:bg-accent data-[state=open]:bg-accent [&_svg]:pointer-events-none [&_svg]:size-4 [&_svg]:shrink-0",
      inset && "pl-8",
      className,
    )}
    {...props}
  >
    {children}
    <ChevronRight className="ml-auto" />
  </DropdownMenuPrimitive.SubTrigger>
));
DropdownMenuSubTrigger.displayName = DropdownMenuPrimitive.SubTrigger.displayName;

const DropdownMenuSubContent = React.forwardRef<
  React.ElementRef<typeof DropdownMenuPrimitive.SubContent>,
  React.ComponentPropsWithoutRef<typeof DropdownMenuPrimitive.SubContent>
>(({ className, ...props }, ref) => (
  <DropdownMenuPrimitive.SubContent
    ref={ref}
    className={cn(
      "z-50 min-w-[8rem] overflow-hidden rounded-md border bg-popover p-1 text-popover-foreground shadow-lg data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 origin-(--radix-dropdown-menu-content-transform-origin)",
      className,
    )}
    {...props}
  />
));
DropdownMenuSubContent.displayName = DropdownMenuPrimitive.SubContent.displayName;

const DropdownMenuContent = React.forwardRef<
  React.ElementRef<typeof DropdownMenuPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof DropdownMenuPrimitive.Content>
>(({ className, sideOffset = 4, ...props }, ref) => (
  <DropdownMenuPrimitive.Portal>
    <DropdownMenuPrimitive.Content
      ref={ref}
      sideOffset={sideOffset}
      className={cn(
        "z-50 max-h-[var(--radix-dropdown-menu-content-available-height)] min-w-[8rem] overflow-y-auto overflow-x-hidden rounded-md border bg-popover p-1 text-popover-foreground shadow-md",
        "data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 origin-(--radix-dropdown-menu-content-transform-origin)",
        className,
      )}
      {...props}
    />
  </DropdownMenuPrimitive.Portal>
));
DropdownMenuContent.displayName = DropdownMenuPrimitive.Content.displayName;

const DropdownMenuItem = React.forwardRef<
  React.ElementRef<typeof DropdownMenuPrimitive.Item>,
  React.ComponentPropsWithoutRef<typeof DropdownMenuPrimitive.Item> & {
    inset?: boolean;
  }
>(({ className, inset, ...props }, ref) => (
  <DropdownMenuPrimitive.Item
    ref={ref}
    className={cn(
      "relative flex cursor-default select-none items-center gap-2 rounded-sm px-2 py-1.5 text-sm outline-none transition-colors focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50 [&>svg]:size-4 [&>svg]:shrink-0",
      inset && "pl-8",
      className,
    )}
    {...props}
  />
));
DropdownMenuItem.displayName = DropdownMenuPrimitive.Item.displayName;

const DropdownMenuCheckboxItem = React.forwardRef<
  React.ElementRef<typeof DropdownMenuPrimitive.CheckboxItem>,
  React.ComponentPropsWithoutRef<typeof DropdownMenuPrimitive.CheckboxItem>
>(({ className, children, ...props }, ref) => (
  <DropdownMenuPrimitive.CheckboxItem
    ref={ref}
    className={cn(
      "relative flex cursor-default select-none items-center rounded-sm py-1.5 pl-8 pr-2 text-sm outline-none transition-colors focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50",
      className,
    )}
    {...props}
  >
    <span className="absolute left-2 flex h-3.5 w-3.5 items-center justify-center">
      <DropdownMenuPrimitive.ItemIndicator>
        <Check className="h-4 w-4" />
      </DropdownMenuPrimitive.ItemIndicator>
    </span>
    {children}
  </DropdownMenuPrimitive.CheckboxItem>
));
DropdownMenuCheckboxItem.displayName = DropdownMenuPrimitive.CheckboxItem.displayName;

const DropdownMenuRadioItem = React.forwardRef<
  React.ElementRef<typeof DropdownMenuPrimitive.RadioItem>,
  React.ComponentPropsWithoutRef<typeof DropdownMenuPrimitive.RadioItem>
>(({ className, children, ...props }, ref) => (
  <DropdownMenuPrimitive.RadioItem
    ref={ref}
    className={cn(
      "relative flex cursor-default select-none items-center rounded-sm py-1.5 pl-8 pr-2 text-sm outline-none transition-colors focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50",
      className,
    )}
    {...props}
  >
    <span className="absolute left-2 flex h-3.5 w-3.5 items-center justify-center">
      <DropdownMenuPrimitive.ItemIndicator>
        <Circle className="h-2 w-2 fill-current" />
      </DropdownMenuPrimitive.ItemIndicator>
    </span>
    {children}
  </DropdownMenuPrimitive.RadioItem>
));
DropdownMenuRadioItem.displayName = DropdownMenuPrimitive.RadioItem.displayName;

const DropdownMenuLabel = React.forwardRef<
  React.ElementRef<typeof DropdownMenuPrimitive.Label>,
  React.ComponentPropsWithoutRef<typeof DropdownMenuPrimitive.Label> & {
    inset?: boolean;
  }
>(({ className, inset, ...props }, ref) => (
  <DropdownMenuPrimitive.Label
    ref={ref}
    className={cn("px-2 py-1.5 text-sm font-semibold", inset && "pl-8", className)}
    {...props}
  />
));
DropdownMenuLabel.displayName = DropdownMenuPrimitive.Label.displayName;

const DropdownMenuSeparator = React.forwardRef<
  React.ElementRef<typeof DropdownMenuPrimitive.Separator>,
  React.ComponentPropsWithoutRef<typeof DropdownMenuPrimitive.Separator>
>(({ className, ...props }, ref) => (
  <DropdownMenuPrimitive.Separator
    ref={ref}
    className={cn("-mx-1 my-1 h-px bg-muted", className)}
    {...props}
  />
));
DropdownMenuSeparator.displayName = DropdownMenuPrimitive.Separator.displayName;

const DropdownMenuShortcut = ({ className, ...props }: React.HTMLAttributes<HTMLSpanElement>) => {
  return (
    <span className={cn("ml-auto text-xs tracking-widest opacity-60", className)} {...props} />
  );
};
DropdownMenuShortcut.displayName = "DropdownMenuShortcut";

export {
  DropdownMenu,
  DropdownMenuTrigger,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuCheckboxItem,
  DropdownMenuRadioItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
  DropdownMenuShortcut,
  DropdownMenuGroup,
  DropdownMenuPortal,
  DropdownMenuSub,
  DropdownMenuSubContent,
  DropdownMenuSubTrigger,
  DropdownMenuRadioGroup,
};

````

## src/components/ui/form.tsx

````tsx
import * as React from "react";
import * as LabelPrimitive from "@radix-ui/react-label";
import { Slot } from "@radix-ui/react-slot";
import {
  Controller,
  FormProvider,
  useFormContext,
  type ControllerProps,
  type FieldPath,
  type FieldValues,
} from "react-hook-form";

import { cn } from "@/lib/utils";
import { Label } from "@/components/ui/label";

const Form = FormProvider;

type FormFieldContextValue<
  TFieldValues extends FieldValues = FieldValues,
  TName extends FieldPath<TFieldValues> = FieldPath<TFieldValues>,
> = {
  name: TName;
};

const FormFieldContext = React.createContext<FormFieldContextValue | null>(null);

const FormField = <
  TFieldValues extends FieldValues = FieldValues,
  TName extends FieldPath<TFieldValues> = FieldPath<TFieldValues>,
>({
  ...props
}: ControllerProps<TFieldValues, TName>) => {
  return (
    <FormFieldContext.Provider value={{ name: props.name }}>
      <Controller {...props} />
    </FormFieldContext.Provider>
  );
};

const useFormField = () => {
  const fieldContext = React.useContext(FormFieldContext);
  const itemContext = React.useContext(FormItemContext);
  const { getFieldState, formState } = useFormContext();

  if (!fieldContext) {
    throw new Error("useFormField should be used within <FormField>");
  }

  if (!itemContext) {
    throw new Error("useFormField should be used within <FormItem>");
  }

  const fieldState = getFieldState(fieldContext.name, formState);

  const { id } = itemContext;

  return {
    id,
    name: fieldContext.name,
    formItemId: `${id}-form-item`,
    formDescriptionId: `${id}-form-item-description`,
    formMessageId: `${id}-form-item-message`,
    ...fieldState,
  };
};

type FormItemContextValue = {
  id: string;
};

const FormItemContext = React.createContext<FormItemContextValue | null>(null);

const FormItem = React.forwardRef<HTMLDivElement, React.HTMLAttributes<HTMLDivElement>>(
  ({ className, ...props }, ref) => {
    const id = React.useId();

    return (
      <FormItemContext.Provider value={{ id }}>
        <div ref={ref} className={cn("space-y-2", className)} {...props} />
      </FormItemContext.Provider>
    );
  },
);
FormItem.displayName = "FormItem";

const FormLabel = React.forwardRef<
  React.ElementRef<typeof LabelPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof LabelPrimitive.Root>
>(({ className, ...props }, ref) => {
  const { error, formItemId } = useFormField();

  return (
    <Label
      ref={ref}
      className={cn(error && "text-destructive", className)}
      htmlFor={formItemId}
      {...props}
    />
  );
});
FormLabel.displayName = "FormLabel";

const FormControl = React.forwardRef<
  React.ElementRef<typeof Slot>,
  React.ComponentPropsWithoutRef<typeof Slot>
>(({ ...props }, ref) => {
  const { error, formItemId, formDescriptionId, formMessageId } = useFormField();

  return (
    <Slot
      ref={ref}
      id={formItemId}
      aria-describedby={!error ? `${formDescriptionId}` : `${formDescriptionId} ${formMessageId}`}
      aria-invalid={!!error}
      {...props}
    />
  );
});
FormControl.displayName = "FormControl";

const FormDescription = React.forwardRef<
  HTMLParagraphElement,
  React.HTMLAttributes<HTMLParagraphElement>
>(({ className, ...props }, ref) => {
  const { formDescriptionId } = useFormField();

  return (
    <p
      ref={ref}
      id={formDescriptionId}
      className={cn("text-[0.8rem] text-muted-foreground", className)}
      {...props}
    />
  );
});
FormDescription.displayName = "FormDescription";

const FormMessage = React.forwardRef<
  HTMLParagraphElement,
  React.HTMLAttributes<HTMLParagraphElement>
>(({ className, children, ...props }, ref) => {
  const { error, formMessageId } = useFormField();
  const body = error ? String(error?.message ?? "") : children;

  if (!body) {
    return null;
  }

  return (
    <p
      ref={ref}
      id={formMessageId}
      className={cn("text-[0.8rem] font-medium text-destructive", className)}
      {...props}
    >
      {body}
    </p>
  );
});
FormMessage.displayName = "FormMessage";

export {
  useFormField,
  Form,
  FormItem,
  FormLabel,
  FormControl,
  FormDescription,
  FormMessage,
  FormField,
};

````

## src/components/ui/hover-card.tsx

````tsx
import * as React from "react";
import * as HoverCardPrimitive from "@radix-ui/react-hover-card";

import { cn } from "@/lib/utils";

const HoverCard = HoverCardPrimitive.Root;

const HoverCardTrigger = HoverCardPrimitive.Trigger;

const HoverCardContent = React.forwardRef<
  React.ElementRef<typeof HoverCardPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof HoverCardPrimitive.Content>
>(({ className, align = "center", sideOffset = 4, ...props }, ref) => (
  <HoverCardPrimitive.Content
    ref={ref}
    align={align}
    sideOffset={sideOffset}
    className={cn(
      "z-50 w-64 rounded-md border bg-popover p-4 text-popover-foreground shadow-md outline-none data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 origin-(--radix-hover-card-content-transform-origin)",
      className,
    )}
    {...props}
  />
));
HoverCardContent.displayName = HoverCardPrimitive.Content.displayName;

export { HoverCard, HoverCardTrigger, HoverCardContent };

````

## src/components/ui/input-otp.tsx

````tsx
import * as React from "react";
import { OTPInput, OTPInputContext } from "input-otp";
import { Minus } from "lucide-react";

import { cn } from "@/lib/utils";

const InputOTP = React.forwardRef<
  React.ElementRef<typeof OTPInput>,
  React.ComponentPropsWithoutRef<typeof OTPInput>
>(({ className, containerClassName, ...props }, ref) => (
  <OTPInput
    ref={ref}
    containerClassName={cn(
      "flex items-center gap-2 has-[:disabled]:opacity-50",
      containerClassName,
    )}
    className={cn("disabled:cursor-not-allowed", className)}
    {...props}
  />
));
InputOTP.displayName = "InputOTP";

const InputOTPGroup = React.forwardRef<
  React.ElementRef<"div">,
  React.ComponentPropsWithoutRef<"div">
>(({ className, ...props }, ref) => (
  <div ref={ref} className={cn("flex items-center", className)} {...props} />
));
InputOTPGroup.displayName = "InputOTPGroup";

const InputOTPSlot = React.forwardRef<
  React.ElementRef<"div">,
  React.ComponentPropsWithoutRef<"div"> & { index: number }
>(({ index, className, ...props }, ref) => {
  const inputOTPContext = React.useContext(OTPInputContext);
  const { char, hasFakeCaret, isActive } = inputOTPContext.slots[index] ?? {
    char: null,
    hasFakeCaret: false,
    isActive: false,
  };

  return (
    <div
      ref={ref}
      className={cn(
        "relative flex h-9 w-9 items-center justify-center border-y border-r border-input text-sm shadow-sm transition-all first:rounded-l-md first:border-l last:rounded-r-md",
        isActive && "z-10 ring-1 ring-ring",
        className,
      )}
      {...props}
    >
      {char}
      {hasFakeCaret && (
        <div className="pointer-events-none absolute inset-0 flex items-center justify-center">
          <div className="h-4 w-px animate-caret-blink bg-foreground duration-1000" />
        </div>
      )}
    </div>
  );
});
InputOTPSlot.displayName = "InputOTPSlot";

const InputOTPSeparator = React.forwardRef<
  React.ElementRef<"div">,
  React.ComponentPropsWithoutRef<"div">
>(({ ...props }, ref) => (
  <div ref={ref} role="separator" {...props}>
    <Minus />
  </div>
));
InputOTPSeparator.displayName = "InputOTPSeparator";

export { InputOTP, InputOTPGroup, InputOTPSlot, InputOTPSeparator };

````

## src/components/ui/input.tsx

````tsx
import * as React from "react";

import { cn } from "@/lib/utils";

const Input = React.forwardRef<HTMLInputElement, React.ComponentProps<"input">>(
  ({ className, type, ...props }, ref) => {
    return (
      <input
        type={type}
        className={cn(
          "flex h-9 w-full rounded-md border border-input bg-transparent px-3 py-1 text-base shadow-sm transition-colors file:border-0 file:bg-transparent file:text-sm file:font-medium file:text-foreground placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:cursor-not-allowed disabled:opacity-50 md:text-sm",
          className,
        )}
        ref={ref}
        {...props}
      />
    );
  },
);
Input.displayName = "Input";

export { Input };

````

## src/components/ui/label.tsx

````tsx
"use client";

import * as React from "react";
import * as LabelPrimitive from "@radix-ui/react-label";
import { cva, type VariantProps } from "class-variance-authority";

import { cn } from "@/lib/utils";

const labelVariants = cva(
  "text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70",
);

const Label = React.forwardRef<
  React.ElementRef<typeof LabelPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof LabelPrimitive.Root> & VariantProps<typeof labelVariants>
>(({ className, ...props }, ref) => (
  <LabelPrimitive.Root ref={ref} className={cn(labelVariants(), className)} {...props} />
));
Label.displayName = LabelPrimitive.Root.displayName;

export { Label };

````

## src/components/ui/menubar.tsx

````tsx
import * as React from "react";
import * as MenubarPrimitive from "@radix-ui/react-menubar";
import { Check, ChevronRight, Circle } from "lucide-react";

import { cn } from "@/lib/utils";

function MenubarMenu({ ...props }: React.ComponentProps<typeof MenubarPrimitive.Menu>) {
  return <MenubarPrimitive.Menu {...props} />;
}

function MenubarGroup({ ...props }: React.ComponentProps<typeof MenubarPrimitive.Group>) {
  return <MenubarPrimitive.Group {...props} />;
}

function MenubarPortal({ ...props }: React.ComponentProps<typeof MenubarPrimitive.Portal>) {
  return <MenubarPrimitive.Portal {...props} />;
}

function MenubarRadioGroup({ ...props }: React.ComponentProps<typeof MenubarPrimitive.RadioGroup>) {
  return <MenubarPrimitive.RadioGroup {...props} />;
}

function MenubarSub({ ...props }: React.ComponentProps<typeof MenubarPrimitive.Sub>) {
  return <MenubarPrimitive.Sub data-slot="menubar-sub" {...props} />;
}

const Menubar = React.forwardRef<
  React.ElementRef<typeof MenubarPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof MenubarPrimitive.Root>
>(({ className, ...props }, ref) => (
  <MenubarPrimitive.Root
    ref={ref}
    className={cn(
      "flex h-9 items-center space-x-1 rounded-md border bg-background p-1 shadow-sm",
      className,
    )}
    {...props}
  />
));
Menubar.displayName = MenubarPrimitive.Root.displayName;

const MenubarTrigger = React.forwardRef<
  React.ElementRef<typeof MenubarPrimitive.Trigger>,
  React.ComponentPropsWithoutRef<typeof MenubarPrimitive.Trigger>
>(({ className, ...props }, ref) => (
  <MenubarPrimitive.Trigger
    ref={ref}
    className={cn(
      "flex cursor-default select-none items-center rounded-sm px-3 py-1 text-sm font-medium outline-none focus:bg-accent focus:text-accent-foreground data-[state=open]:bg-accent data-[state=open]:text-accent-foreground",
      className,
    )}
    {...props}
  />
));
MenubarTrigger.displayName = MenubarPrimitive.Trigger.displayName;

const MenubarSubTrigger = React.forwardRef<
  React.ElementRef<typeof MenubarPrimitive.SubTrigger>,
  React.ComponentPropsWithoutRef<typeof MenubarPrimitive.SubTrigger> & {
    inset?: boolean;
  }
>(({ className, inset, children, ...props }, ref) => (
  <MenubarPrimitive.SubTrigger
    ref={ref}
    className={cn(
      "flex cursor-default select-none items-center rounded-sm px-2 py-1.5 text-sm outline-none focus:bg-accent focus:text-accent-foreground data-[state=open]:bg-accent data-[state=open]:text-accent-foreground",
      inset && "pl-8",
      className,
    )}
    {...props}
  >
    {children}
    <ChevronRight className="ml-auto h-4 w-4" />
  </MenubarPrimitive.SubTrigger>
));
MenubarSubTrigger.displayName = MenubarPrimitive.SubTrigger.displayName;

const MenubarSubContent = React.forwardRef<
  React.ElementRef<typeof MenubarPrimitive.SubContent>,
  React.ComponentPropsWithoutRef<typeof MenubarPrimitive.SubContent>
>(({ className, ...props }, ref) => (
  <MenubarPrimitive.SubContent
    ref={ref}
    className={cn(
      "z-50 min-w-[8rem] overflow-hidden rounded-md border bg-popover p-1 text-popover-foreground shadow-lg data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 origin-(--radix-menubar-content-transform-origin)",
      className,
    )}
    {...props}
  />
));
MenubarSubContent.displayName = MenubarPrimitive.SubContent.displayName;

const MenubarContent = React.forwardRef<
  React.ElementRef<typeof MenubarPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof MenubarPrimitive.Content>
>(({ className, align = "start", alignOffset = -4, sideOffset = 8, ...props }, ref) => (
  <MenubarPrimitive.Portal>
    <MenubarPrimitive.Content
      ref={ref}
      align={align}
      alignOffset={alignOffset}
      sideOffset={sideOffset}
      className={cn(
        "z-50 min-w-[12rem] overflow-hidden rounded-md border bg-popover p-1 text-popover-foreground shadow-md data-[state=open]:animate-in data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 origin-(--radix-menubar-content-transform-origin)",
        className,
      )}
      {...props}
    />
  </MenubarPrimitive.Portal>
));
MenubarContent.displayName = MenubarPrimitive.Content.displayName;

const MenubarItem = React.forwardRef<
  React.ElementRef<typeof MenubarPrimitive.Item>,
  React.ComponentPropsWithoutRef<typeof MenubarPrimitive.Item> & {
    inset?: boolean;
  }
>(({ className, inset, ...props }, ref) => (
  <MenubarPrimitive.Item
    ref={ref}
    className={cn(
      "relative flex cursor-default select-none items-center rounded-sm px-2 py-1.5 text-sm outline-none focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50",
      inset && "pl-8",
      className,
    )}
    {...props}
  />
));
MenubarItem.displayName = MenubarPrimitive.Item.displayName;

const MenubarCheckboxItem = React.forwardRef<
  React.ElementRef<typeof MenubarPrimitive.CheckboxItem>,
  React.ComponentPropsWithoutRef<typeof MenubarPrimitive.CheckboxItem>
>(({ className, children, ...props }, ref) => (
  <MenubarPrimitive.CheckboxItem
    ref={ref}
    className={cn(
      "relative flex cursor-default select-none items-center rounded-sm py-1.5 pl-8 pr-2 text-sm outline-none focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50",
      className,
    )}
    {...props}
  >
    <span className="absolute left-2 flex h-3.5 w-3.5 items-center justify-center">
      <MenubarPrimitive.ItemIndicator>
        <Check className="h-4 w-4" />
      </MenubarPrimitive.ItemIndicator>
    </span>
    {children}
  </MenubarPrimitive.CheckboxItem>
));
MenubarCheckboxItem.displayName = MenubarPrimitive.CheckboxItem.displayName;

const MenubarRadioItem = React.forwardRef<
  React.ElementRef<typeof MenubarPrimitive.RadioItem>,
  React.ComponentPropsWithoutRef<typeof MenubarPrimitive.RadioItem>
>(({ className, children, ...props }, ref) => (
  <MenubarPrimitive.RadioItem
    ref={ref}
    className={cn(
      "relative flex cursor-default select-none items-center rounded-sm py-1.5 pl-8 pr-2 text-sm outline-none focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50",
      className,
    )}
    {...props}
  >
    <span className="absolute left-2 flex h-3.5 w-3.5 items-center justify-center">
      <MenubarPrimitive.ItemIndicator>
        <Circle className="h-4 w-4 fill-current" />
      </MenubarPrimitive.ItemIndicator>
    </span>
    {children}
  </MenubarPrimitive.RadioItem>
));
MenubarRadioItem.displayName = MenubarPrimitive.RadioItem.displayName;

const MenubarLabel = React.forwardRef<
  React.ElementRef<typeof MenubarPrimitive.Label>,
  React.ComponentPropsWithoutRef<typeof MenubarPrimitive.Label> & {
    inset?: boolean;
  }
>(({ className, inset, ...props }, ref) => (
  <MenubarPrimitive.Label
    ref={ref}
    className={cn("px-2 py-1.5 text-sm font-semibold", inset && "pl-8", className)}
    {...props}
  />
));
MenubarLabel.displayName = MenubarPrimitive.Label.displayName;

const MenubarSeparator = React.forwardRef<
  React.ElementRef<typeof MenubarPrimitive.Separator>,
  React.ComponentPropsWithoutRef<typeof MenubarPrimitive.Separator>
>(({ className, ...props }, ref) => (
  <MenubarPrimitive.Separator
    ref={ref}
    className={cn("-mx-1 my-1 h-px bg-muted", className)}
    {...props}
  />
));
MenubarSeparator.displayName = MenubarPrimitive.Separator.displayName;

const MenubarShortcut = ({ className, ...props }: React.HTMLAttributes<HTMLSpanElement>) => {
  return (
    <span
      className={cn("ml-auto text-xs tracking-widest text-muted-foreground", className)}
      {...props}
    />
  );
};
MenubarShortcut.displayname = "MenubarShortcut";

export {
  Menubar,
  MenubarMenu,
  MenubarTrigger,
  MenubarContent,
  MenubarItem,
  MenubarSeparator,
  MenubarLabel,
  MenubarCheckboxItem,
  MenubarRadioGroup,
  MenubarRadioItem,
  MenubarPortal,
  MenubarSubContent,
  MenubarSubTrigger,
  MenubarGroup,
  MenubarSub,
  MenubarShortcut,
};

````

## src/components/ui/navigation-menu.tsx

````tsx
import * as React from "react";
import * as NavigationMenuPrimitive from "@radix-ui/react-navigation-menu";
import { cva } from "class-variance-authority";
import { ChevronDown } from "lucide-react";

import { cn } from "@/lib/utils";

const NavigationMenu = React.forwardRef<
  React.ElementRef<typeof NavigationMenuPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof NavigationMenuPrimitive.Root>
>(({ className, children, ...props }, ref) => (
  <NavigationMenuPrimitive.Root
    ref={ref}
    className={cn("relative z-10 flex max-w-max flex-1 items-center justify-center", className)}
    {...props}
  >
    {children}
    <NavigationMenuViewport />
  </NavigationMenuPrimitive.Root>
));
NavigationMenu.displayName = NavigationMenuPrimitive.Root.displayName;

const NavigationMenuList = React.forwardRef<
  React.ElementRef<typeof NavigationMenuPrimitive.List>,
  React.ComponentPropsWithoutRef<typeof NavigationMenuPrimitive.List>
>(({ className, ...props }, ref) => (
  <NavigationMenuPrimitive.List
    ref={ref}
    className={cn("group flex flex-1 list-none items-center justify-center space-x-1", className)}
    {...props}
  />
));
NavigationMenuList.displayName = NavigationMenuPrimitive.List.displayName;

const NavigationMenuItem = NavigationMenuPrimitive.Item;

const navigationMenuTriggerStyle = cva(
  "group inline-flex h-9 w-max items-center justify-center rounded-md bg-background px-4 py-2 text-sm font-medium cursor-pointer transition-colors hover:bg-accent hover:text-accent-foreground focus:bg-accent focus:text-accent-foreground focus:outline-none disabled:pointer-events-none disabled:opacity-50 disabled:cursor-not-allowed data-[state=open]:text-accent-foreground data-[state=open]:bg-accent/50 data-[state=open]:hover:bg-accent data-[state=open]:focus:bg-accent",
);

const NavigationMenuTrigger = React.forwardRef<
  React.ElementRef<typeof NavigationMenuPrimitive.Trigger>,
  React.ComponentPropsWithoutRef<typeof NavigationMenuPrimitive.Trigger>
>(({ className, children, ...props }, ref) => (
  <NavigationMenuPrimitive.Trigger
    ref={ref}
    className={cn(navigationMenuTriggerStyle(), "group", className)}
    {...props}
  >
    {children}{" "}
    <ChevronDown
      className="relative top-[1px] ml-1 h-3 w-3 transition duration-300 group-data-[state=open]:rotate-180"
      aria-hidden="true"
    />
  </NavigationMenuPrimitive.Trigger>
));
NavigationMenuTrigger.displayName = NavigationMenuPrimitive.Trigger.displayName;

const NavigationMenuContent = React.forwardRef<
  React.ElementRef<typeof NavigationMenuPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof NavigationMenuPrimitive.Content>
>(({ className, ...props }, ref) => (
  <NavigationMenuPrimitive.Content
    ref={ref}
    className={cn(
      "left-0 top-0 w-full data-[motion^=from-]:animate-in data-[motion^=to-]:animate-out data-[motion^=from-]:fade-in data-[motion^=to-]:fade-out data-[motion=from-end]:slide-in-from-right-52 data-[motion=from-start]:slide-in-from-left-52 data-[motion=to-end]:slide-out-to-right-52 data-[motion=to-start]:slide-out-to-left-52 md:absolute md:w-auto ",
      className,
    )}
    {...props}
  />
));
NavigationMenuContent.displayName = NavigationMenuPrimitive.Content.displayName;

const NavigationMenuLink = NavigationMenuPrimitive.Link;

const NavigationMenuViewport = React.forwardRef<
  React.ElementRef<typeof NavigationMenuPrimitive.Viewport>,
  React.ComponentPropsWithoutRef<typeof NavigationMenuPrimitive.Viewport>
>(({ className, ...props }, ref) => (
  <div className={cn("absolute left-0 top-full flex justify-center")}>
    <NavigationMenuPrimitive.Viewport
      className={cn(
        "origin-top-center relative mt-1.5 h-[var(--radix-navigation-menu-viewport-height)] w-full overflow-hidden rounded-md border bg-popover text-popover-foreground shadow data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-90 md:w-[var(--radix-navigation-menu-viewport-width)]",
        className,
      )}
      ref={ref}
      {...props}
    />
  </div>
));
NavigationMenuViewport.displayName = NavigationMenuPrimitive.Viewport.displayName;

const NavigationMenuIndicator = React.forwardRef<
  React.ElementRef<typeof NavigationMenuPrimitive.Indicator>,
  React.ComponentPropsWithoutRef<typeof NavigationMenuPrimitive.Indicator>
>(({ className, ...props }, ref) => (
  <NavigationMenuPrimitive.Indicator
    ref={ref}
    className={cn(
      "top-full z-[1] flex h-1.5 items-end justify-center overflow-hidden data-[state=visible]:animate-in data-[state=hidden]:animate-out data-[state=hidden]:fade-out data-[state=visible]:fade-in",
      className,
    )}
    {...props}
  >
    <div className="relative top-[60%] h-2 w-2 rotate-45 rounded-tl-sm bg-border shadow-md" />
  </NavigationMenuPrimitive.Indicator>
));
NavigationMenuIndicator.displayName = NavigationMenuPrimitive.Indicator.displayName;

export {
  navigationMenuTriggerStyle,
  NavigationMenu,
  NavigationMenuList,
  NavigationMenuItem,
  NavigationMenuContent,
  NavigationMenuTrigger,
  NavigationMenuLink,
  NavigationMenuIndicator,
  NavigationMenuViewport,
};

````

## src/components/ui/pagination.tsx

````tsx
import * as React from "react";
import { ChevronLeft, ChevronRight, MoreHorizontal } from "lucide-react";

import { cn } from "@/lib/utils";
import { ButtonProps, buttonVariants } from "@/components/ui/button";

const Pagination = ({ className, ...props }: React.ComponentProps<"nav">) => (
  <nav
    role="navigation"
    aria-label="pagination"
    className={cn("mx-auto flex w-full justify-center", className)}
    {...props}
  />
);
Pagination.displayName = "Pagination";

const PaginationContent = React.forwardRef<HTMLUListElement, React.ComponentProps<"ul">>(
  ({ className, ...props }, ref) => (
    <ul ref={ref} className={cn("flex flex-row items-center gap-1", className)} {...props} />
  ),
);
PaginationContent.displayName = "PaginationContent";

const PaginationItem = React.forwardRef<HTMLLIElement, React.ComponentProps<"li">>(
  ({ className, ...props }, ref) => <li ref={ref} className={cn("", className)} {...props} />,
);
PaginationItem.displayName = "PaginationItem";

type PaginationLinkProps = {
  isActive?: boolean;
} & Pick<ButtonProps, "size"> &
  React.ComponentProps<"a">;

const PaginationLink = ({ className, isActive, size = "icon", ...props }: PaginationLinkProps) => (
  <a
    aria-current={isActive ? "page" : undefined}
    className={cn(
      buttonVariants({
        variant: isActive ? "outline" : "ghost",
        size,
      }),
      className,
    )}
    {...props}
  />
);
PaginationLink.displayName = "PaginationLink";

const PaginationPrevious = ({
  className,
  ...props
}: React.ComponentProps<typeof PaginationLink>) => (
  <PaginationLink
    aria-label="Go to previous page"
    size="default"
    className={cn("gap-1 pl-2.5", className)}
    {...props}
  >
    <ChevronLeft className="h-4 w-4" />
    <span>Previous</span>
  </PaginationLink>
);
PaginationPrevious.displayName = "PaginationPrevious";

const PaginationNext = ({ className, ...props }: React.ComponentProps<typeof PaginationLink>) => (
  <PaginationLink
    aria-label="Go to next page"
    size="default"
    className={cn("gap-1 pr-2.5", className)}
    {...props}
  >
    <span>Next</span>
    <ChevronRight className="h-4 w-4" />
  </PaginationLink>
);
PaginationNext.displayName = "PaginationNext";

const PaginationEllipsis = ({ className, ...props }: React.ComponentProps<"span">) => (
  <span
    aria-hidden
    className={cn("flex h-9 w-9 items-center justify-center", className)}
    {...props}
  >
    <MoreHorizontal className="h-4 w-4" />
    <span className="sr-only">More pages</span>
  </span>
);
PaginationEllipsis.displayName = "PaginationEllipsis";

export {
  Pagination,
  PaginationContent,
  PaginationLink,
  PaginationItem,
  PaginationPrevious,
  PaginationNext,
  PaginationEllipsis,
};

````

## src/components/ui/popover.tsx

````tsx
import * as React from "react";
import * as PopoverPrimitive from "@radix-ui/react-popover";

import { cn } from "@/lib/utils";

const Popover = PopoverPrimitive.Root;

const PopoverTrigger = PopoverPrimitive.Trigger;

const PopoverAnchor = PopoverPrimitive.Anchor;

const PopoverContent = React.forwardRef<
  React.ElementRef<typeof PopoverPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof PopoverPrimitive.Content>
>(({ className, align = "center", sideOffset = 4, ...props }, ref) => (
  <PopoverPrimitive.Portal>
    <PopoverPrimitive.Content
      ref={ref}
      align={align}
      sideOffset={sideOffset}
      className={cn(
        "z-50 w-72 rounded-md border bg-popover p-4 text-popover-foreground shadow-md outline-none data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 origin-(--radix-popover-content-transform-origin)",
        className,
      )}
      {...props}
    />
  </PopoverPrimitive.Portal>
));
PopoverContent.displayName = PopoverPrimitive.Content.displayName;

export { Popover, PopoverTrigger, PopoverContent, PopoverAnchor };

````

## src/components/ui/progress.tsx

````tsx
"use client";

import * as React from "react";
import * as ProgressPrimitive from "@radix-ui/react-progress";

import { cn } from "@/lib/utils";

const Progress = React.forwardRef<
  React.ElementRef<typeof ProgressPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof ProgressPrimitive.Root>
>(({ className, value, ...props }, ref) => (
  <ProgressPrimitive.Root
    ref={ref}
    className={cn("relative h-2 w-full overflow-hidden rounded-full bg-primary/20", className)}
    {...props}
  >
    <ProgressPrimitive.Indicator
      className="h-full w-full flex-1 bg-primary transition-all"
      style={{ transform: `translateX(-${100 - (value || 0)}%)` }}
    />
  </ProgressPrimitive.Root>
));
Progress.displayName = ProgressPrimitive.Root.displayName;

export { Progress };

````

## src/components/ui/radio-group.tsx

````tsx
import * as React from "react";
import * as RadioGroupPrimitive from "@radix-ui/react-radio-group";
import { Circle } from "lucide-react";

import { cn } from "@/lib/utils";

const RadioGroup = React.forwardRef<
  React.ElementRef<typeof RadioGroupPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof RadioGroupPrimitive.Root>
>(({ className, ...props }, ref) => {
  return <RadioGroupPrimitive.Root className={cn("grid gap-2", className)} {...props} ref={ref} />;
});
RadioGroup.displayName = RadioGroupPrimitive.Root.displayName;

const RadioGroupItem = React.forwardRef<
  React.ElementRef<typeof RadioGroupPrimitive.Item>,
  React.ComponentPropsWithoutRef<typeof RadioGroupPrimitive.Item>
>(({ className, ...props }, ref) => {
  return (
    <RadioGroupPrimitive.Item
      ref={ref}
      className={cn(
        "aspect-square h-4 w-4 rounded-full border border-primary text-primary shadow cursor-pointer focus:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:cursor-not-allowed disabled:opacity-50",
        className,
      )}
      {...props}
    >
      <RadioGroupPrimitive.Indicator className="flex items-center justify-center">
        <Circle className="h-3.5 w-3.5 fill-primary" />
      </RadioGroupPrimitive.Indicator>
    </RadioGroupPrimitive.Item>
  );
});
RadioGroupItem.displayName = RadioGroupPrimitive.Item.displayName;

export { RadioGroup, RadioGroupItem };

````

## src/components/ui/resizable.tsx

````tsx
import { GripVertical } from "lucide-react";
import { Group, Panel, Separator } from "react-resizable-panels";

import { cn } from "@/lib/utils";

const ResizablePanelGroup = ({ className, ...props }: React.ComponentProps<typeof Group>) => (
  <Group
    className={cn("flex h-full w-full data-[panel-group-direction=vertical]:flex-col", className)}
    {...props}
  />
);

const ResizablePanel = Panel;

const ResizableHandle = ({
  withHandle,
  className,
  ...props
}: React.ComponentProps<typeof Separator> & {
  withHandle?: boolean;
}) => (
  <Separator
    className={cn(
      "relative flex w-px items-center justify-center bg-border after:absolute after:inset-y-0 after:left-1/2 after:w-1 after:-translate-x-1/2 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring focus-visible:ring-offset-1 data-[panel-group-direction=vertical]:h-px data-[panel-group-direction=vertical]:w-full data-[panel-group-direction=vertical]:after:left-0 data-[panel-group-direction=vertical]:after:h-1 data-[panel-group-direction=vertical]:after:w-full data-[panel-group-direction=vertical]:after:-translate-y-1/2 data-[panel-group-direction=vertical]:after:translate-x-0 [&[data-panel-group-direction=vertical]>div]:rotate-90",
      className,
    )}
    {...props}
  >
    {withHandle && (
      <div className="z-10 flex h-4 w-3 items-center justify-center rounded-sm border bg-border">
        <GripVertical className="h-2.5 w-2.5" />
      </div>
    )}
  </Separator>
);

export { ResizablePanelGroup, ResizablePanel, ResizableHandle };

````

## src/components/ui/scroll-area.tsx

````tsx
import * as React from "react";
import * as ScrollAreaPrimitive from "@radix-ui/react-scroll-area";

import { cn } from "@/lib/utils";

const ScrollArea = React.forwardRef<
  React.ElementRef<typeof ScrollAreaPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof ScrollAreaPrimitive.Root>
>(({ className, children, ...props }, ref) => (
  <ScrollAreaPrimitive.Root
    ref={ref}
    className={cn("relative overflow-hidden", className)}
    {...props}
  >
    <ScrollAreaPrimitive.Viewport className="h-full w-full rounded-[inherit]">
      {children}
    </ScrollAreaPrimitive.Viewport>
    <ScrollBar />
    <ScrollAreaPrimitive.Corner />
  </ScrollAreaPrimitive.Root>
));
ScrollArea.displayName = ScrollAreaPrimitive.Root.displayName;

const ScrollBar = React.forwardRef<
  React.ElementRef<typeof ScrollAreaPrimitive.ScrollAreaScrollbar>,
  React.ComponentPropsWithoutRef<typeof ScrollAreaPrimitive.ScrollAreaScrollbar>
>(({ className, orientation = "vertical", ...props }, ref) => (
  <ScrollAreaPrimitive.ScrollAreaScrollbar
    ref={ref}
    orientation={orientation}
    className={cn(
      "flex touch-none select-none transition-colors",
      orientation === "vertical" && "h-full w-2.5 border-l border-l-transparent p-[1px]",
      orientation === "horizontal" && "h-2.5 flex-col border-t border-t-transparent p-[1px]",
      className,
    )}
    {...props}
  >
    <ScrollAreaPrimitive.ScrollAreaThumb className="relative flex-1 rounded-full bg-border" />
  </ScrollAreaPrimitive.ScrollAreaScrollbar>
));
ScrollBar.displayName = ScrollAreaPrimitive.ScrollAreaScrollbar.displayName;

export { ScrollArea, ScrollBar };

````

## src/components/ui/select.tsx

````tsx
"use client";

import * as React from "react";
import * as SelectPrimitive from "@radix-ui/react-select";
import { Check, ChevronDown, ChevronUp } from "lucide-react";

import { cn } from "@/lib/utils";

const Select = SelectPrimitive.Root;

const SelectGroup = SelectPrimitive.Group;

const SelectValue = SelectPrimitive.Value;

const SelectTrigger = React.forwardRef<
  React.ElementRef<typeof SelectPrimitive.Trigger>,
  React.ComponentPropsWithoutRef<typeof SelectPrimitive.Trigger>
>(({ className, children, ...props }, ref) => (
  <SelectPrimitive.Trigger
    ref={ref}
    className={cn(
      "flex h-9 w-full items-center justify-between whitespace-nowrap rounded-md border border-input bg-transparent px-3 py-2 text-sm shadow-sm ring-offset-background cursor-pointer data-[placeholder]:text-muted-foreground focus:outline-none focus:ring-1 focus:ring-ring disabled:cursor-not-allowed disabled:opacity-50 [&>span]:line-clamp-1",
      className,
    )}
    {...props}
  >
    {children}
    <SelectPrimitive.Icon asChild>
      <ChevronDown className="h-4 w-4 opacity-50" />
    </SelectPrimitive.Icon>
  </SelectPrimitive.Trigger>
));
SelectTrigger.displayName = SelectPrimitive.Trigger.displayName;

const SelectScrollUpButton = React.forwardRef<
  React.ElementRef<typeof SelectPrimitive.ScrollUpButton>,
  React.ComponentPropsWithoutRef<typeof SelectPrimitive.ScrollUpButton>
>(({ className, ...props }, ref) => (
  <SelectPrimitive.ScrollUpButton
    ref={ref}
    className={cn("flex cursor-default items-center justify-center py-1", className)}
    {...props}
  >
    <ChevronUp className="h-4 w-4" />
  </SelectPrimitive.ScrollUpButton>
));
SelectScrollUpButton.displayName = SelectPrimitive.ScrollUpButton.displayName;

const SelectScrollDownButton = React.forwardRef<
  React.ElementRef<typeof SelectPrimitive.ScrollDownButton>,
  React.ComponentPropsWithoutRef<typeof SelectPrimitive.ScrollDownButton>
>(({ className, ...props }, ref) => (
  <SelectPrimitive.ScrollDownButton
    ref={ref}
    className={cn("flex cursor-default items-center justify-center py-1", className)}
    {...props}
  >
    <ChevronDown className="h-4 w-4" />
  </SelectPrimitive.ScrollDownButton>
));
SelectScrollDownButton.displayName = SelectPrimitive.ScrollDownButton.displayName;

const SelectContent = React.forwardRef<
  React.ElementRef<typeof SelectPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof SelectPrimitive.Content>
>(({ className, children, position = "popper", ...props }, ref) => (
  <SelectPrimitive.Portal>
    <SelectPrimitive.Content
      ref={ref}
      className={cn(
        "relative z-50 max-h-(--radix-select-content-available-height) min-w-[8rem] overflow-y-auto overflow-x-hidden rounded-md border bg-popover text-popover-foreground shadow-md data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 origin-(--radix-select-content-transform-origin)",
        position === "popper" &&
          "data-[side=bottom]:translate-y-1 data-[side=left]:-translate-x-1 data-[side=right]:translate-x-1 data-[side=top]:-translate-y-1",
        className,
      )}
      position={position}
      {...props}
    >
      <SelectScrollUpButton />
      <SelectPrimitive.Viewport
        className={cn(
          "p-1",
          position === "popper" &&
            "h-[var(--radix-select-trigger-height)] w-full min-w-[var(--radix-select-trigger-width)]",
        )}
      >
        {children}
      </SelectPrimitive.Viewport>
      <SelectScrollDownButton />
    </SelectPrimitive.Content>
  </SelectPrimitive.Portal>
));
SelectContent.displayName = SelectPrimitive.Content.displayName;

const SelectLabel = React.forwardRef<
  React.ElementRef<typeof SelectPrimitive.Label>,
  React.ComponentPropsWithoutRef<typeof SelectPrimitive.Label>
>(({ className, ...props }, ref) => (
  <SelectPrimitive.Label
    ref={ref}
    className={cn("px-2 py-1.5 text-sm font-semibold", className)}
    {...props}
  />
));
SelectLabel.displayName = SelectPrimitive.Label.displayName;

const SelectItem = React.forwardRef<
  React.ElementRef<typeof SelectPrimitive.Item>,
  React.ComponentPropsWithoutRef<typeof SelectPrimitive.Item>
>(({ className, children, ...props }, ref) => (
  <SelectPrimitive.Item
    ref={ref}
    className={cn(
      "relative flex w-full cursor-default select-none items-center rounded-sm py-1.5 pl-2 pr-8 text-sm outline-none focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50",
      className,
    )}
    {...props}
  >
    <span className="absolute right-2 flex h-3.5 w-3.5 items-center justify-center">
      <SelectPrimitive.ItemIndicator>
        <Check className="h-4 w-4" />
      </SelectPrimitive.ItemIndicator>
    </span>
    <SelectPrimitive.ItemText>{children}</SelectPrimitive.ItemText>
  </SelectPrimitive.Item>
));
SelectItem.displayName = SelectPrimitive.Item.displayName;

const SelectSeparator = React.forwardRef<
  React.ElementRef<typeof SelectPrimitive.Separator>,
  React.ComponentPropsWithoutRef<typeof SelectPrimitive.Separator>
>(({ className, ...props }, ref) => (
  <SelectPrimitive.Separator
    ref={ref}
    className={cn("-mx-1 my-1 h-px bg-muted", className)}
    {...props}
  />
));
SelectSeparator.displayName = SelectPrimitive.Separator.displayName;

export {
  Select,
  SelectGroup,
  SelectValue,
  SelectTrigger,
  SelectContent,
  SelectLabel,
  SelectItem,
  SelectSeparator,
  SelectScrollUpButton,
  SelectScrollDownButton,
};

````

## src/components/ui/separator.tsx

````tsx
import * as React from "react";
import * as SeparatorPrimitive from "@radix-ui/react-separator";

import { cn } from "@/lib/utils";

const Separator = React.forwardRef<
  React.ElementRef<typeof SeparatorPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof SeparatorPrimitive.Root>
>(({ className, orientation = "horizontal", decorative = true, ...props }, ref) => (
  <SeparatorPrimitive.Root
    ref={ref}
    decorative={decorative}
    orientation={orientation}
    className={cn(
      "shrink-0 bg-border",
      orientation === "horizontal" ? "h-[1px] w-full" : "h-full w-[1px]",
      className,
    )}
    {...props}
  />
));
Separator.displayName = SeparatorPrimitive.Root.displayName;

export { Separator };

````

## src/components/ui/sheet.tsx

````tsx
"use client";

import * as React from "react";
import * as SheetPrimitive from "@radix-ui/react-dialog";
import { cva, type VariantProps } from "class-variance-authority";
import { X } from "lucide-react";

import { cn } from "@/lib/utils";

const Sheet = SheetPrimitive.Root;

const SheetTrigger = SheetPrimitive.Trigger;

const SheetClose = SheetPrimitive.Close;

const SheetPortal = SheetPrimitive.Portal;

const SheetOverlay = React.forwardRef<
  React.ElementRef<typeof SheetPrimitive.Overlay>,
  React.ComponentPropsWithoutRef<typeof SheetPrimitive.Overlay>
>(({ className, ...props }, ref) => (
  <SheetPrimitive.Overlay
    className={cn(
      "fixed inset-0 z-50 bg-black/80  data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0",
      className,
    )}
    {...props}
    ref={ref}
  />
));
SheetOverlay.displayName = SheetPrimitive.Overlay.displayName;

const sheetVariants = cva(
  "fixed z-50 gap-4 bg-background p-6 shadow-lg transition ease-in-out data-[state=closed]:duration-300 data-[state=open]:duration-500 data-[state=open]:animate-in data-[state=closed]:animate-out",
  {
    variants: {
      side: {
        top: "inset-x-0 top-0 border-b data-[state=closed]:slide-out-to-top data-[state=open]:slide-in-from-top",
        bottom:
          "inset-x-0 bottom-0 border-t data-[state=closed]:slide-out-to-bottom data-[state=open]:slide-in-from-bottom",
        left: "inset-y-0 left-0 h-full w-3/4 border-r data-[state=closed]:slide-out-to-left data-[state=open]:slide-in-from-left sm:max-w-sm",
        right:
          "inset-y-0 right-0 h-full w-3/4 border-l data-[state=closed]:slide-out-to-right data-[state=open]:slide-in-from-right sm:max-w-sm",
      },
    },
    defaultVariants: {
      side: "right",
    },
  },
);

interface SheetContentProps
  extends
    React.ComponentPropsWithoutRef<typeof SheetPrimitive.Content>,
    VariantProps<typeof sheetVariants> {}

const SheetContent = React.forwardRef<
  React.ElementRef<typeof SheetPrimitive.Content>,
  SheetContentProps
>(({ side = "right", className, children, ...props }, ref) => (
  <SheetPortal>
    <SheetOverlay />
    <SheetPrimitive.Content ref={ref} className={cn(sheetVariants({ side }), className)} {...props}>
      <SheetPrimitive.Close className="absolute right-4 top-4 rounded-sm opacity-70 ring-offset-background cursor-pointer transition-opacity hover:opacity-100 focus:outline-none focus:ring-2 focus:ring-ring focus:ring-offset-2 disabled:pointer-events-none data-[state=open]:bg-secondary">
        <X className="h-4 w-4" />
        <span className="sr-only">Close</span>
      </SheetPrimitive.Close>
      {children}
    </SheetPrimitive.Content>
  </SheetPortal>
));
SheetContent.displayName = SheetPrimitive.Content.displayName;

const SheetHeader = ({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) => (
  <div className={cn("flex flex-col space-y-2 text-center sm:text-left", className)} {...props} />
);
SheetHeader.displayName = "SheetHeader";

const SheetFooter = ({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) => (
  <div
    className={cn("flex flex-col-reverse sm:flex-row sm:justify-end sm:space-x-2", className)}
    {...props}
  />
);
SheetFooter.displayName = "SheetFooter";

const SheetTitle = React.forwardRef<
  React.ElementRef<typeof SheetPrimitive.Title>,
  React.ComponentPropsWithoutRef<typeof SheetPrimitive.Title>
>(({ className, ...props }, ref) => (
  <SheetPrimitive.Title
    ref={ref}
    className={cn("text-lg font-semibold text-foreground", className)}
    {...props}
  />
));
SheetTitle.displayName = SheetPrimitive.Title.displayName;

const SheetDescription = React.forwardRef<
  React.ElementRef<typeof SheetPrimitive.Description>,
  React.ComponentPropsWithoutRef<typeof SheetPrimitive.Description>
>(({ className, ...props }, ref) => (
  <SheetPrimitive.Description
    ref={ref}
    className={cn("text-sm text-muted-foreground", className)}
    {...props}
  />
));
SheetDescription.displayName = SheetPrimitive.Description.displayName;

export {
  Sheet,
  SheetPortal,
  SheetOverlay,
  SheetTrigger,
  SheetClose,
  SheetContent,
  SheetHeader,
  SheetFooter,
  SheetTitle,
  SheetDescription,
};

````

## src/components/ui/sidebar.tsx

````tsx
import * as React from "react";
import { Slot } from "@radix-ui/react-slot";
import { cva, type VariantProps } from "class-variance-authority";
import { PanelLeft } from "lucide-react";

import { useIsMobile } from "@/hooks/use-mobile";
import { cn } from "@/lib/utils";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Separator } from "@/components/ui/separator";
import {
  Sheet,
  SheetContent,
  SheetDescription,
  SheetHeader,
  SheetTitle,
} from "@/components/ui/sheet";
import { Skeleton } from "@/components/ui/skeleton";
import { Tooltip, TooltipContent, TooltipProvider, TooltipTrigger } from "@/components/ui/tooltip";

const SIDEBAR_COOKIE_NAME = "sidebar_state";
const SIDEBAR_COOKIE_MAX_AGE = 60 * 60 * 24 * 7;
const SIDEBAR_WIDTH = "16rem";
const SIDEBAR_WIDTH_MOBILE = "18rem";
const SIDEBAR_WIDTH_ICON = "3rem";
const SIDEBAR_KEYBOARD_SHORTCUT = "b";

type SidebarContextProps = {
  state: "expanded" | "collapsed";
  open: boolean;
  setOpen: (open: boolean) => void;
  openMobile: boolean;
  setOpenMobile: (open: boolean) => void;
  isMobile: boolean;
  toggleSidebar: () => void;
};

const SidebarContext = React.createContext<SidebarContextProps | null>(null);

function useSidebar() {
  const context = React.useContext(SidebarContext);
  if (!context) {
    throw new Error("useSidebar must be used within a SidebarProvider.");
  }

  return context;
}

const SidebarProvider = React.forwardRef<
  HTMLDivElement,
  React.ComponentProps<"div"> & {
    defaultOpen?: boolean;
    open?: boolean;
    onOpenChange?: (open: boolean) => void;
  }
>(
  (
    {
      defaultOpen = true,
      open: openProp,
      onOpenChange: setOpenProp,
      className,
      style,
      children,
      ...props
    },
    ref,
  ) => {
    const isMobile = useIsMobile();
    const [openMobile, setOpenMobile] = React.useState(false);

    // This is the internal state of the sidebar.
    // We use openProp and setOpenProp for control from outside the component.
    const [_open, _setOpen] = React.useState(defaultOpen);
    const open = openProp ?? _open;
    const setOpen = React.useCallback(
      (value: boolean | ((value: boolean) => boolean)) => {
        const openState = typeof value === "function" ? value(open) : value;
        if (setOpenProp) {
          setOpenProp(openState);
        } else {
          _setOpen(openState);
        }

        // This sets the cookie to keep the sidebar state.
        document.cookie = `${SIDEBAR_COOKIE_NAME}=${openState}; path=/; max-age=${SIDEBAR_COOKIE_MAX_AGE}`;
      },
      [setOpenProp, open],
    );

    // Helper to toggle the sidebar.
    const toggleSidebar = React.useCallback(() => {
      return isMobile ? setOpenMobile((open) => !open) : setOpen((open) => !open);
    }, [isMobile, setOpen, setOpenMobile]);

    // Adds a keyboard shortcut to toggle the sidebar.
    React.useEffect(() => {
      const handleKeyDown = (event: KeyboardEvent) => {
        if (event.key === SIDEBAR_KEYBOARD_SHORTCUT && (event.metaKey || event.ctrlKey)) {
          event.preventDefault();
          toggleSidebar();
        }
      };

      window.addEventListener("keydown", handleKeyDown);
      return () => window.removeEventListener("keydown", handleKeyDown);
    }, [toggleSidebar]);

    // We add a state so that we can do data-state="expanded" or "collapsed".
    // This makes it easier to style the sidebar with Tailwind classes.
    const state = open ? "expanded" : "collapsed";

    const contextValue = React.useMemo<SidebarContextProps>(
      () => ({
        state,
        open,
        setOpen,
        isMobile,
        openMobile,
        setOpenMobile,
        toggleSidebar,
      }),
      [state, open, setOpen, isMobile, openMobile, setOpenMobile, toggleSidebar],
    );

    return (
      <SidebarContext.Provider value={contextValue}>
        <TooltipProvider delayDuration={0}>
          <div
            style={
              {
                "--sidebar-width": SIDEBAR_WIDTH,
                "--sidebar-width-icon": SIDEBAR_WIDTH_ICON,
                ...style,
              } as React.CSSProperties
            }
            className={cn(
              "group/sidebar-wrapper flex min-h-svh w-full has-[[data-variant=inset]]:bg-sidebar",
              className,
            )}
            ref={ref}
            {...props}
          >
            {children}
          </div>
        </TooltipProvider>
      </SidebarContext.Provider>
    );
  },
);
SidebarProvider.displayName = "SidebarProvider";

const Sidebar = React.forwardRef<
  HTMLDivElement,
  React.ComponentProps<"div"> & {
    side?: "left" | "right";
    variant?: "sidebar" | "floating" | "inset";
    collapsible?: "offcanvas" | "icon" | "none";
  }
>(
  (
    {
      side = "left",
      variant = "sidebar",
      collapsible = "offcanvas",
      className,
      children,
      ...props
    },
    ref,
  ) => {
    const { isMobile, state, openMobile, setOpenMobile } = useSidebar();

    if (collapsible === "none") {
      return (
        <div
          className={cn(
            "flex h-full w-(--sidebar-width) flex-col bg-sidebar text-sidebar-foreground",
            className,
          )}
          ref={ref}
          {...props}
        >
          {children}
        </div>
      );
    }

    if (isMobile) {
      return (
        <Sheet open={openMobile} onOpenChange={setOpenMobile} {...props}>
          <SheetContent
            data-sidebar="sidebar"
            data-mobile="true"
            className="w-(--sidebar-width) bg-sidebar p-0 text-sidebar-foreground [&>button]:hidden"
            style={
              {
                "--sidebar-width": SIDEBAR_WIDTH_MOBILE,
              } as React.CSSProperties
            }
            side={side}
          >
            <SheetHeader className="sr-only">
              <SheetTitle>Sidebar</SheetTitle>
              <SheetDescription>Displays the mobile sidebar.</SheetDescription>
            </SheetHeader>
            <div className="flex h-full w-full flex-col">{children}</div>
          </SheetContent>
        </Sheet>
      );
    }

    return (
      <div
        ref={ref}
        className="group peer hidden text-sidebar-foreground md:block"
        data-state={state}
        data-collapsible={state === "collapsed" ? collapsible : ""}
        data-variant={variant}
        data-side={side}
      >
        {/* This is what handles the sidebar gap on desktop */}
        <div
          className={cn(
            "relative w-(--sidebar-width) bg-transparent transition-[width] duration-200 ease-linear",
            "group-data-[collapsible=offcanvas]:w-0",
            "group-data-[side=right]:rotate-180",
            variant === "floating" || variant === "inset"
              ? "group-data-[collapsible=icon]:w-[calc(var(--sidebar-width-icon)_+_theme(spacing.4))]"
              : "group-data-[collapsible=icon]:w-(--sidebar-width-icon)",
          )}
        />
        <div
          className={cn(
            "fixed inset-y-0 z-10 hidden h-svh w-(--sidebar-width) transition-[left,right,width] duration-200 ease-linear md:flex",
            side === "left"
              ? "left-0 group-data-[collapsible=offcanvas]:left-[calc(var(--sidebar-width)*-1)]"
              : "right-0 group-data-[collapsible=offcanvas]:right-[calc(var(--sidebar-width)*-1)]",
            // Adjust the padding for floating and inset variants.
            variant === "floating" || variant === "inset"
              ? "p-2 group-data-[collapsible=icon]:w-[calc(var(--sidebar-width-icon)_+_theme(spacing.4)_+2px)]"
              : "group-data-[collapsible=icon]:w-(--sidebar-width-icon) group-data-[side=left]:border-r group-data-[side=right]:border-l",
            className,
          )}
          {...props}
        >
          <div
            data-sidebar="sidebar"
            className="flex h-full w-full flex-col bg-sidebar group-data-[variant=floating]:rounded-lg group-data-[variant=floating]:border group-data-[variant=floating]:border-sidebar-border group-data-[variant=floating]:shadow"
          >
            {children}
          </div>
        </div>
      </div>
    );
  },
);
Sidebar.displayName = "Sidebar";

const SidebarTrigger = React.forwardRef<
  React.ElementRef<typeof Button>,
  React.ComponentProps<typeof Button>
>(({ className, onClick, ...props }, ref) => {
  const { toggleSidebar } = useSidebar();

  return (
    <Button
      ref={ref}
      data-sidebar="trigger"
      variant="ghost"
      size="icon"
      className={cn("h-7 w-7", className)}
      onClick={(event) => {
        onClick?.(event);
        toggleSidebar();
      }}
      {...props}
    >
      <PanelLeft />
      <span className="sr-only">Toggle Sidebar</span>
    </Button>
  );
});
SidebarTrigger.displayName = "SidebarTrigger";

const SidebarRail = React.forwardRef<HTMLButtonElement, React.ComponentProps<"button">>(
  ({ className, ...props }, ref) => {
    const { toggleSidebar } = useSidebar();

    return (
      <button
        ref={ref}
        data-sidebar="rail"
        aria-label="Toggle Sidebar"
        tabIndex={-1}
        onClick={toggleSidebar}
        title="Toggle Sidebar"
        className={cn(
          "absolute inset-y-0 z-20 hidden w-4 -translate-x-1/2 transition-all ease-linear after:absolute after:inset-y-0 after:left-1/2 after:w-[2px] hover:after:bg-sidebar-border group-data-[side=left]:-right-4 group-data-[side=right]:left-0 sm:flex",
          "[[data-side=left]_&]:cursor-w-resize [[data-side=right]_&]:cursor-e-resize",
          "[[data-side=left][data-state=collapsed]_&]:cursor-e-resize [[data-side=right][data-state=collapsed]_&]:cursor-w-resize",
          "group-data-[collapsible=offcanvas]:translate-x-0 group-data-[collapsible=offcanvas]:after:left-full group-data-[collapsible=offcanvas]:hover:bg-sidebar",
          "[[data-side=left][data-collapsible=offcanvas]_&]:-right-2",
          "[[data-side=right][data-collapsible=offcanvas]_&]:-left-2",
          className,
        )}
        {...props}
      />
    );
  },
);
SidebarRail.displayName = "SidebarRail";

const SidebarInset = React.forwardRef<HTMLDivElement, React.ComponentProps<"main">>(
  ({ className, ...props }, ref) => {
    return (
      <main
        ref={ref}
        className={cn(
          "relative flex w-full flex-1 flex-col bg-background",
          "md:peer-data-[variant=inset]:m-2 md:peer-data-[state=collapsed]:peer-data-[variant=inset]:ml-2 md:peer-data-[variant=inset]:ml-0 md:peer-data-[variant=inset]:rounded-xl md:peer-data-[variant=inset]:shadow",
          className,
        )}
        {...props}
      />
    );
  },
);
SidebarInset.displayName = "SidebarInset";

const SidebarInput = React.forwardRef<
  React.ElementRef<typeof Input>,
  React.ComponentProps<typeof Input>
>(({ className, ...props }, ref) => {
  return (
    <Input
      ref={ref}
      data-sidebar="input"
      className={cn(
        "h-8 w-full bg-background shadow-none focus-visible:ring-2 focus-visible:ring-sidebar-ring",
        className,
      )}
      {...props}
    />
  );
});
SidebarInput.displayName = "SidebarInput";

const SidebarHeader = React.forwardRef<HTMLDivElement, React.ComponentProps<"div">>(
  ({ className, ...props }, ref) => {
    return (
      <div
        ref={ref}
        data-sidebar="header"
        className={cn("flex flex-col gap-2 p-2", className)}
        {...props}
      />
    );
  },
);
SidebarHeader.displayName = "SidebarHeader";

const SidebarFooter = React.forwardRef<HTMLDivElement, React.ComponentProps<"div">>(
  ({ className, ...props }, ref) => {
    return (
      <div
        ref={ref}
        data-sidebar="footer"
        className={cn("flex flex-col gap-2 p-2", className)}
        {...props}
      />
    );
  },
);
SidebarFooter.displayName = "SidebarFooter";

const SidebarSeparator = React.forwardRef<
  React.ElementRef<typeof Separator>,
  React.ComponentProps<typeof Separator>
>(({ className, ...props }, ref) => {
  return (
    <Separator
      ref={ref}
      data-sidebar="separator"
      className={cn("mx-2 w-auto bg-sidebar-border", className)}
      {...props}
    />
  );
});
SidebarSeparator.displayName = "SidebarSeparator";

const SidebarContent = React.forwardRef<HTMLDivElement, React.ComponentProps<"div">>(
  ({ className, ...props }, ref) => {
    return (
      <div
        ref={ref}
        data-sidebar="content"
        className={cn(
          "flex min-h-0 flex-1 flex-col gap-2 overflow-auto group-data-[collapsible=icon]:overflow-hidden",
          className,
        )}
        {...props}
      />
    );
  },
);
SidebarContent.displayName = "SidebarContent";

const SidebarGroup = React.forwardRef<HTMLDivElement, React.ComponentProps<"div">>(
  ({ className, ...props }, ref) => {
    return (
      <div
        ref={ref}
        data-sidebar="group"
        className={cn("relative flex w-full min-w-0 flex-col p-2", className)}
        {...props}
      />
    );
  },
);
SidebarGroup.displayName = "SidebarGroup";

const SidebarGroupLabel = React.forwardRef<
  HTMLDivElement,
  React.ComponentProps<"div"> & { asChild?: boolean }
>(({ className, asChild = false, ...props }, ref) => {
  const Comp = asChild ? Slot : "div";

  return (
    <Comp
      ref={ref}
      data-sidebar="group-label"
      className={cn(
        "flex h-8 shrink-0 items-center rounded-md px-2 text-xs font-medium text-sidebar-foreground/70 outline-none ring-sidebar-ring transition-[margin,opacity] duration-200 ease-linear focus-visible:ring-2 [&>svg]:size-4 [&>svg]:shrink-0",
        "group-data-[collapsible=icon]:-mt-8 group-data-[collapsible=icon]:opacity-0",
        className,
      )}
      {...props}
    />
  );
});
SidebarGroupLabel.displayName = "SidebarGroupLabel";

const SidebarGroupAction = React.forwardRef<
  HTMLButtonElement,
  React.ComponentProps<"button"> & { asChild?: boolean }
>(({ className, asChild = false, ...props }, ref) => {
  const Comp = asChild ? Slot : "button";

  return (
    <Comp
      ref={ref}
      data-sidebar="group-action"
      className={cn(
        "absolute right-3 top-3.5 flex aspect-square w-5 items-center justify-center rounded-md p-0 text-sidebar-foreground outline-none ring-sidebar-ring cursor-pointer transition-transform hover:bg-sidebar-accent hover:text-sidebar-accent-foreground focus-visible:ring-2 [&>svg]:size-4 [&>svg]:shrink-0",
        // Increases the hit area of the button on mobile.
        "after:absolute after:-inset-2 after:md:hidden",
        "group-data-[collapsible=icon]:hidden",
        className,
      )}
      {...props}
    />
  );
});
SidebarGroupAction.displayName = "SidebarGroupAction";

const SidebarGroupContent = React.forwardRef<HTMLDivElement, React.ComponentProps<"div">>(
  ({ className, ...props }, ref) => (
    <div
      ref={ref}
      data-sidebar="group-content"
      className={cn("w-full text-sm", className)}
      {...props}
    />
  ),
);
SidebarGroupContent.displayName = "SidebarGroupContent";

const SidebarMenu = React.forwardRef<HTMLUListElement, React.ComponentProps<"ul">>(
  ({ className, ...props }, ref) => (
    <ul
      ref={ref}
      data-sidebar="menu"
      className={cn("flex w-full min-w-0 flex-col gap-1", className)}
      {...props}
    />
  ),
);
SidebarMenu.displayName = "SidebarMenu";

const SidebarMenuItem = React.forwardRef<HTMLLIElement, React.ComponentProps<"li">>(
  ({ className, ...props }, ref) => (
    <li
      ref={ref}
      data-sidebar="menu-item"
      className={cn("group/menu-item relative", className)}
      {...props}
    />
  ),
);
SidebarMenuItem.displayName = "SidebarMenuItem";

const sidebarMenuButtonVariants = cva(
  "peer/menu-button flex w-full items-center gap-2 overflow-hidden rounded-md p-2 text-left text-sm outline-none ring-sidebar-ring cursor-pointer transition-[width,height,padding] hover:bg-sidebar-accent hover:text-sidebar-accent-foreground focus-visible:ring-2 active:bg-sidebar-accent active:text-sidebar-accent-foreground disabled:pointer-events-none disabled:opacity-50 disabled:cursor-not-allowed group-has-[[data-sidebar=menu-action]]/menu-item:pr-8 aria-disabled:pointer-events-none aria-disabled:opacity-50 data-[active=true]:bg-sidebar-accent data-[active=true]:font-medium data-[active=true]:text-sidebar-accent-foreground data-[state=open]:hover:bg-sidebar-accent data-[state=open]:hover:text-sidebar-accent-foreground group-data-[collapsible=icon]:!size-8 group-data-[collapsible=icon]:!p-2 [&>span:last-child]:truncate [&>svg]:size-4 [&>svg]:shrink-0",
  {
    variants: {
      variant: {
        default: "hover:bg-sidebar-accent hover:text-sidebar-accent-foreground",
        outline:
          "bg-background shadow-[0_0_0_1px_var(--sidebar-border)] hover:bg-sidebar-accent hover:text-sidebar-accent-foreground hover:shadow-[0_0_0_1px_var(--sidebar-accent)]",
      },
      size: {
        default: "h-8 text-sm",
        sm: "h-7 text-xs",
        lg: "h-12 text-sm group-data-[collapsible=icon]:!p-0",
      },
    },
    defaultVariants: {
      variant: "default",
      size: "default",
    },
  },
);

const SidebarMenuButton = React.forwardRef<
  HTMLButtonElement,
  React.ComponentProps<"button"> & {
    asChild?: boolean;
    isActive?: boolean;
    tooltip?: string | React.ComponentProps<typeof TooltipContent>;
  } & VariantProps<typeof sidebarMenuButtonVariants>
>(
  (
    {
      asChild = false,
      isActive = false,
      variant = "default",
      size = "default",
      tooltip,
      className,
      ...props
    },
    ref,
  ) => {
    const Comp = asChild ? Slot : "button";
    const { isMobile, state } = useSidebar();

    const button = (
      <Comp
        ref={ref}
        data-sidebar="menu-button"
        data-size={size}
        data-active={isActive}
        className={cn(sidebarMenuButtonVariants({ variant, size }), className)}
        {...props}
      />
    );

    if (!tooltip) {
      return button;
    }

    if (typeof tooltip === "string") {
      tooltip = {
        children: tooltip,
      };
    }

    return (
      <Tooltip>
        <TooltipTrigger asChild>{button}</TooltipTrigger>
        <TooltipContent
          side="right"
          align="center"
          hidden={state !== "collapsed" || isMobile}
          {...tooltip}
        />
      </Tooltip>
    );
  },
);
SidebarMenuButton.displayName = "SidebarMenuButton";

const SidebarMenuAction = React.forwardRef<
  HTMLButtonElement,
  React.ComponentProps<"button"> & {
    asChild?: boolean;
    showOnHover?: boolean;
  }
>(({ className, asChild = false, showOnHover = false, ...props }, ref) => {
  const Comp = asChild ? Slot : "button";

  return (
    <Comp
      ref={ref}
      data-sidebar="menu-action"
      className={cn(
        "absolute right-1 top-1.5 flex aspect-square w-5 items-center justify-center rounded-md p-0 text-sidebar-foreground outline-none ring-sidebar-ring cursor-pointer transition-transform hover:bg-sidebar-accent hover:text-sidebar-accent-foreground focus-visible:ring-2 peer-hover/menu-button:text-sidebar-accent-foreground [&>svg]:size-4 [&>svg]:shrink-0",
        // Increases the hit area of the button on mobile.
        "after:absolute after:-inset-2 after:md:hidden",
        "peer-data-[size=sm]/menu-button:top-1",
        "peer-data-[size=default]/menu-button:top-1.5",
        "peer-data-[size=lg]/menu-button:top-2.5",
        "group-data-[collapsible=icon]:hidden",
        showOnHover &&
          "group-focus-within/menu-item:opacity-100 group-hover/menu-item:opacity-100 data-[state=open]:opacity-100 peer-data-[active=true]/menu-button:text-sidebar-accent-foreground md:opacity-0",
        className,
      )}
      {...props}
    />
  );
});
SidebarMenuAction.displayName = "SidebarMenuAction";

const SidebarMenuBadge = React.forwardRef<HTMLDivElement, React.ComponentProps<"div">>(
  ({ className, ...props }, ref) => (
    <div
      ref={ref}
      data-sidebar="menu-badge"
      className={cn(
        "pointer-events-none absolute right-1 flex h-5 min-w-5 select-none items-center justify-center rounded-md px-1 text-xs font-medium tabular-nums text-sidebar-foreground",
        "peer-hover/menu-button:text-sidebar-accent-foreground peer-data-[active=true]/menu-button:text-sidebar-accent-foreground",
        "peer-data-[size=sm]/menu-button:top-1",
        "peer-data-[size=default]/menu-button:top-1.5",
        "peer-data-[size=lg]/menu-button:top-2.5",
        "group-data-[collapsible=icon]:hidden",
        className,
      )}
      {...props}
    />
  ),
);
SidebarMenuBadge.displayName = "SidebarMenuBadge";

const SidebarMenuSkeleton = React.forwardRef<
  HTMLDivElement,
  React.ComponentProps<"div"> & {
    showIcon?: boolean;
  }
>(({ className, showIcon = false, ...props }, ref) => {
  // Random width between 50 to 90%.
  const width = React.useMemo(() => {
    return `${Math.floor(Math.random() * 40) + 50}%`;
  }, []);

  return (
    <div
      ref={ref}
      data-sidebar="menu-skeleton"
      className={cn("flex h-8 items-center gap-2 rounded-md px-2", className)}
      {...props}
    >
      {showIcon && <Skeleton className="size-4 rounded-md" data-sidebar="menu-skeleton-icon" />}
      <Skeleton
        className="h-4 max-w-(--skeleton-width) flex-1"
        data-sidebar="menu-skeleton-text"
        style={
          {
            "--skeleton-width": width,
          } as React.CSSProperties
        }
      />
    </div>
  );
});
SidebarMenuSkeleton.displayName = "SidebarMenuSkeleton";

const SidebarMenuSub = React.forwardRef<HTMLUListElement, React.ComponentProps<"ul">>(
  ({ className, ...props }, ref) => (
    <ul
      ref={ref}
      data-sidebar="menu-sub"
      className={cn(
        "mx-3.5 flex min-w-0 translate-x-px flex-col gap-1 border-l border-sidebar-border px-2.5 py-0.5",
        "group-data-[collapsible=icon]:hidden",
        className,
      )}
      {...props}
    />
  ),
);
SidebarMenuSub.displayName = "SidebarMenuSub";

const SidebarMenuSubItem = React.forwardRef<HTMLLIElement, React.ComponentProps<"li">>(
  ({ ...props }, ref) => <li ref={ref} {...props} />,
);
SidebarMenuSubItem.displayName = "SidebarMenuSubItem";

const SidebarMenuSubButton = React.forwardRef<
  HTMLAnchorElement,
  React.ComponentProps<"a"> & {
    asChild?: boolean;
    size?: "sm" | "md";
    isActive?: boolean;
  }
>(({ asChild = false, size = "md", isActive, className, ...props }, ref) => {
  const Comp = asChild ? Slot : "a";

  return (
    <Comp
      ref={ref}
      data-sidebar="menu-sub-button"
      data-size={size}
      data-active={isActive}
      className={cn(
        "flex h-7 min-w-0 -translate-x-px items-center gap-2 overflow-hidden rounded-md px-2 text-sidebar-foreground outline-none ring-sidebar-ring cursor-pointer hover:bg-sidebar-accent hover:text-sidebar-accent-foreground focus-visible:ring-2 active:bg-sidebar-accent active:text-sidebar-accent-foreground disabled:pointer-events-none disabled:opacity-50 disabled:cursor-not-allowed aria-disabled:pointer-events-none aria-disabled:opacity-50 [&>span:last-child]:truncate [&>svg]:size-4 [&>svg]:shrink-0 [&>svg]:text-sidebar-accent-foreground",
        "data-[active=true]:bg-sidebar-accent data-[active=true]:text-sidebar-accent-foreground",
        size === "sm" && "text-xs",
        size === "md" && "text-sm",
        "group-data-[collapsible=icon]:hidden",
        className,
      )}
      {...props}
    />
  );
});
SidebarMenuSubButton.displayName = "SidebarMenuSubButton";

export {
  Sidebar,
  SidebarContent,
  SidebarFooter,
  SidebarGroup,
  SidebarGroupAction,
  SidebarGroupContent,
  SidebarGroupLabel,
  SidebarHeader,
  SidebarInput,
  SidebarInset,
  SidebarMenu,
  SidebarMenuAction,
  SidebarMenuBadge,
  SidebarMenuButton,
  SidebarMenuItem,
  SidebarMenuSkeleton,
  SidebarMenuSub,
  SidebarMenuSubButton,
  SidebarMenuSubItem,
  SidebarProvider,
  SidebarRail,
  SidebarSeparator,
  SidebarTrigger,
  useSidebar,
};

````

## src/components/ui/skeleton.tsx

````tsx
import { cn } from "@/lib/utils";

function Skeleton({ className, ...props }: React.HTMLAttributes<HTMLDivElement>) {
  return <div className={cn("animate-pulse rounded-md bg-primary/10", className)} {...props} />;
}

export { Skeleton };

````

## src/components/ui/slider.tsx

````tsx
import * as React from "react";
import * as SliderPrimitive from "@radix-ui/react-slider";

import { cn } from "@/lib/utils";

const Slider = React.forwardRef<
  React.ElementRef<typeof SliderPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof SliderPrimitive.Root>
>(({ className, ...props }, ref) => (
  <SliderPrimitive.Root
    ref={ref}
    className={cn("relative flex w-full touch-none select-none items-center", className)}
    {...props}
  >
    <SliderPrimitive.Track className="relative h-1.5 w-full grow overflow-hidden rounded-full bg-primary/20">
      <SliderPrimitive.Range className="absolute h-full bg-primary" />
    </SliderPrimitive.Track>
    <SliderPrimitive.Thumb className="block h-4 w-4 rounded-full border border-primary/50 bg-background shadow transition-colors focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50" />
  </SliderPrimitive.Root>
));
Slider.displayName = SliderPrimitive.Root.displayName;

export { Slider };

````

## src/components/ui/sonner.tsx

````tsx
import { Toaster as Sonner } from "sonner";

type ToasterProps = React.ComponentProps<typeof Sonner>;

const Toaster = ({ ...props }: ToasterProps) => {
  return (
    <Sonner
      className="toaster group"
      toastOptions={{
        classNames: {
          toast:
            "group toast group-[.toaster]:bg-background group-[.toaster]:text-foreground group-[.toaster]:border-border group-[.toaster]:shadow-lg",
          description: "group-[.toast]:text-muted-foreground",
          actionButton: "group-[.toast]:bg-primary group-[.toast]:text-primary-foreground",
          cancelButton: "group-[.toast]:bg-muted group-[.toast]:text-muted-foreground",
        },
      }}
      {...props}
    />
  );
};

export { Toaster };

````

## src/components/ui/switch.tsx

````tsx
import * as React from "react";
import * as SwitchPrimitives from "@radix-ui/react-switch";

import { cn } from "@/lib/utils";

const Switch = React.forwardRef<
  React.ElementRef<typeof SwitchPrimitives.Root>,
  React.ComponentPropsWithoutRef<typeof SwitchPrimitives.Root>
>(({ className, ...props }, ref) => (
  <SwitchPrimitives.Root
    className={cn(
      "peer inline-flex h-5 w-9 shrink-0 cursor-pointer items-center rounded-full border-2 border-transparent shadow-sm transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 focus-visible:ring-offset-background disabled:cursor-not-allowed disabled:opacity-50 data-[state=checked]:bg-primary data-[state=unchecked]:bg-input",
      className,
    )}
    {...props}
    ref={ref}
  >
    <SwitchPrimitives.Thumb
      className={cn(
        "pointer-events-none block h-4 w-4 rounded-full bg-background shadow-lg ring-0 transition-transform data-[state=checked]:translate-x-4 data-[state=unchecked]:translate-x-0",
      )}
    />
  </SwitchPrimitives.Root>
));
Switch.displayName = SwitchPrimitives.Root.displayName;

export { Switch };

````

## src/components/ui/table.tsx

````tsx
import * as React from "react";

import { cn } from "@/lib/utils";

const Table = React.forwardRef<HTMLTableElement, React.HTMLAttributes<HTMLTableElement>>(
  ({ className, ...props }, ref) => (
    <div className="relative w-full overflow-auto">
      <table ref={ref} className={cn("w-full caption-bottom text-sm", className)} {...props} />
    </div>
  ),
);
Table.displayName = "Table";

const TableHeader = React.forwardRef<
  HTMLTableSectionElement,
  React.HTMLAttributes<HTMLTableSectionElement>
>(({ className, ...props }, ref) => (
  <thead ref={ref} className={cn("[&_tr]:border-b", className)} {...props} />
));
TableHeader.displayName = "TableHeader";

const TableBody = React.forwardRef<
  HTMLTableSectionElement,
  React.HTMLAttributes<HTMLTableSectionElement>
>(({ className, ...props }, ref) => (
  <tbody ref={ref} className={cn("[&_tr:last-child]:border-0", className)} {...props} />
));
TableBody.displayName = "TableBody";

const TableFooter = React.forwardRef<
  HTMLTableSectionElement,
  React.HTMLAttributes<HTMLTableSectionElement>
>(({ className, ...props }, ref) => (
  <tfoot
    ref={ref}
    className={cn("border-t bg-muted/50 font-medium [&>tr]:last:border-b-0", className)}
    {...props}
  />
));
TableFooter.displayName = "TableFooter";

const TableRow = React.forwardRef<HTMLTableRowElement, React.HTMLAttributes<HTMLTableRowElement>>(
  ({ className, ...props }, ref) => (
    <tr
      ref={ref}
      className={cn(
        "border-b transition-colors hover:bg-muted/50 data-[state=selected]:bg-muted",
        className,
      )}
      {...props}
    />
  ),
);
TableRow.displayName = "TableRow";

const TableHead = React.forwardRef<
  HTMLTableCellElement,
  React.ThHTMLAttributes<HTMLTableCellElement>
>(({ className, ...props }, ref) => (
  <th
    ref={ref}
    className={cn(
      "h-10 px-2 text-left align-middle font-medium text-muted-foreground [&:has([role=checkbox])]:pr-0 [&>[role=checkbox]]:translate-y-[2px]",
      className,
    )}
    {...props}
  />
));
TableHead.displayName = "TableHead";

const TableCell = React.forwardRef<
  HTMLTableCellElement,
  React.TdHTMLAttributes<HTMLTableCellElement>
>(({ className, ...props }, ref) => (
  <td
    ref={ref}
    className={cn(
      "p-2 align-middle [&:has([role=checkbox])]:pr-0 [&>[role=checkbox]]:translate-y-[2px]",
      className,
    )}
    {...props}
  />
));
TableCell.displayName = "TableCell";

const TableCaption = React.forwardRef<
  HTMLTableCaptionElement,
  React.HTMLAttributes<HTMLTableCaptionElement>
>(({ className, ...props }, ref) => (
  <caption ref={ref} className={cn("mt-4 text-sm text-muted-foreground", className)} {...props} />
));
TableCaption.displayName = "TableCaption";

export { Table, TableHeader, TableBody, TableFooter, TableHead, TableRow, TableCell, TableCaption };

````

## src/components/ui/tabs.tsx

````tsx
import * as React from "react";
import * as TabsPrimitive from "@radix-ui/react-tabs";

import { cn } from "@/lib/utils";

const Tabs = TabsPrimitive.Root;

const TabsList = React.forwardRef<
  React.ElementRef<typeof TabsPrimitive.List>,
  React.ComponentPropsWithoutRef<typeof TabsPrimitive.List>
>(({ className, ...props }, ref) => (
  <TabsPrimitive.List
    ref={ref}
    className={cn(
      "inline-flex h-9 items-center justify-center rounded-lg bg-muted p-1 text-muted-foreground",
      className,
    )}
    {...props}
  />
));
TabsList.displayName = TabsPrimitive.List.displayName;

const TabsTrigger = React.forwardRef<
  React.ElementRef<typeof TabsPrimitive.Trigger>,
  React.ComponentPropsWithoutRef<typeof TabsPrimitive.Trigger>
>(({ className, ...props }, ref) => (
  <TabsPrimitive.Trigger
    ref={ref}
    className={cn(
      "inline-flex items-center justify-center whitespace-nowrap rounded-md px-3 py-1 text-sm font-medium ring-offset-background cursor-pointer transition-all focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 disabled:cursor-not-allowed data-[state=active]:bg-background data-[state=active]:text-foreground data-[state=active]:shadow",
      className,
    )}
    {...props}
  />
));
TabsTrigger.displayName = TabsPrimitive.Trigger.displayName;

const TabsContent = React.forwardRef<
  React.ElementRef<typeof TabsPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof TabsPrimitive.Content>
>(({ className, ...props }, ref) => (
  <TabsPrimitive.Content
    ref={ref}
    className={cn(
      "mt-2 ring-offset-background focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2",
      className,
    )}
    {...props}
  />
));
TabsContent.displayName = TabsPrimitive.Content.displayName;

export { Tabs, TabsList, TabsTrigger, TabsContent };

````

## src/components/ui/textarea.tsx

````tsx
import * as React from "react";

import { cn } from "@/lib/utils";

const Textarea = React.forwardRef<HTMLTextAreaElement, React.ComponentProps<"textarea">>(
  ({ className, ...props }, ref) => {
    return (
      <textarea
        className={cn(
          "flex min-h-[60px] w-full rounded-md border border-input bg-transparent px-3 py-2 text-base shadow-sm placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:cursor-not-allowed disabled:opacity-50 md:text-sm",
          className,
        )}
        ref={ref}
        {...props}
      />
    );
  },
);
Textarea.displayName = "Textarea";

export { Textarea };

````

## src/components/ui/toggle-group.tsx

````tsx
"use client";

import * as React from "react";
import * as ToggleGroupPrimitive from "@radix-ui/react-toggle-group";
import { type VariantProps } from "class-variance-authority";

import { cn } from "@/lib/utils";
import { toggleVariants } from "@/components/ui/toggle";

const ToggleGroupContext = React.createContext<VariantProps<typeof toggleVariants>>({
  size: "default",
  variant: "default",
});

const ToggleGroup = React.forwardRef<
  React.ElementRef<typeof ToggleGroupPrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof ToggleGroupPrimitive.Root> &
    VariantProps<typeof toggleVariants>
>(({ className, variant, size, children, ...props }, ref) => (
  <ToggleGroupPrimitive.Root
    ref={ref}
    className={cn("flex items-center justify-center gap-1", className)}
    {...props}
  >
    <ToggleGroupContext.Provider value={{ variant, size }}>{children}</ToggleGroupContext.Provider>
  </ToggleGroupPrimitive.Root>
));

ToggleGroup.displayName = ToggleGroupPrimitive.Root.displayName;

const ToggleGroupItem = React.forwardRef<
  React.ElementRef<typeof ToggleGroupPrimitive.Item>,
  React.ComponentPropsWithoutRef<typeof ToggleGroupPrimitive.Item> &
    VariantProps<typeof toggleVariants>
>(({ className, children, variant, size, ...props }, ref) => {
  const context = React.useContext(ToggleGroupContext);

  return (
    <ToggleGroupPrimitive.Item
      ref={ref}
      className={cn(
        toggleVariants({
          variant: context.variant || variant,
          size: context.size || size,
        }),
        className,
      )}
      {...props}
    >
      {children}
    </ToggleGroupPrimitive.Item>
  );
});

ToggleGroupItem.displayName = ToggleGroupPrimitive.Item.displayName;

export { ToggleGroup, ToggleGroupItem };

````

## src/components/ui/toggle.tsx

````tsx
import * as React from "react";
import * as TogglePrimitive from "@radix-ui/react-toggle";
import { cva, type VariantProps } from "class-variance-authority";

import { cn } from "@/lib/utils";

const toggleVariants = cva(
  "inline-flex items-center justify-center gap-2 rounded-md text-sm font-medium cursor-pointer transition-colors hover:bg-muted hover:text-muted-foreground focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50 disabled:cursor-not-allowed data-[state=on]:bg-accent data-[state=on]:text-accent-foreground [&_svg]:pointer-events-none [&_svg]:size-4 [&_svg]:shrink-0",
  {
    variants: {
      variant: {
        default: "bg-transparent",
        outline:
          "border border-input bg-transparent shadow-sm hover:bg-accent hover:text-accent-foreground",
      },
      size: {
        default: "h-9 px-2 min-w-9",
        sm: "h-8 px-1.5 min-w-8",
        lg: "h-10 px-2.5 min-w-10",
      },
    },
    defaultVariants: {
      variant: "default",
      size: "default",
    },
  },
);

const Toggle = React.forwardRef<
  React.ElementRef<typeof TogglePrimitive.Root>,
  React.ComponentPropsWithoutRef<typeof TogglePrimitive.Root> & VariantProps<typeof toggleVariants>
>(({ className, variant, size, ...props }, ref) => (
  <TogglePrimitive.Root
    ref={ref}
    className={cn(toggleVariants({ variant, size, className }))}
    {...props}
  />
));

Toggle.displayName = TogglePrimitive.Root.displayName;

export { Toggle, toggleVariants };

````

## src/components/ui/tooltip.tsx

````tsx
"use client";

import * as React from "react";
import * as TooltipPrimitive from "@radix-ui/react-tooltip";

import { cn } from "@/lib/utils";

const TooltipProvider = TooltipPrimitive.Provider;

const Tooltip = TooltipPrimitive.Root;

const TooltipTrigger = TooltipPrimitive.Trigger;

const TooltipContent = React.forwardRef<
  React.ElementRef<typeof TooltipPrimitive.Content>,
  React.ComponentPropsWithoutRef<typeof TooltipPrimitive.Content>
>(({ className, sideOffset = 4, ...props }, ref) => (
  <TooltipPrimitive.Portal>
    <TooltipPrimitive.Content
      ref={ref}
      sideOffset={sideOffset}
      className={cn(
        "z-50 overflow-hidden rounded-md bg-primary px-3 py-1.5 text-xs text-primary-foreground animate-in fade-in-0 zoom-in-95 data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=closed]:zoom-out-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 origin-(--radix-tooltip-content-transform-origin)",
        className,
      )}
      {...props}
    />
  </TooltipPrimitive.Portal>
));
TooltipContent.displayName = TooltipPrimitive.Content.displayName;

export { Tooltip, TooltipTrigger, TooltipContent, TooltipProvider };

````

## src/hooks/use-mobile.tsx

````tsx
import * as React from "react";

const MOBILE_BREAKPOINT = 768;

export function useIsMobile() {
  const [isMobile, setIsMobile] = React.useState<boolean | undefined>(undefined);

  React.useEffect(() => {
    const mql = window.matchMedia(`(max-width: ${MOBILE_BREAKPOINT - 1}px)`);
    const onChange = () => {
      setIsMobile(window.innerWidth < MOBILE_BREAKPOINT);
    };
    mql.addEventListener("change", onChange);
    setIsMobile(window.innerWidth < MOBILE_BREAKPOINT);
    return () => mql.removeEventListener("change", onChange);
  }, []);

  return !!isMobile;
}

````

## src/integrations/supabase/auth-attacher.ts

````ts
// This file is automatically generated. Do not edit it directly.
import { createMiddleware } from '@tanstack/react-start'
import { supabase } from './client'

// Must be registered as a global `functionMiddleware` in `src/start.ts`; otherwise
// the browser never attaches the bearer token to serverFn RPCs.
export const attachSupabaseAuth = createMiddleware({ type: 'function' }).client(
  async ({ next }) => {
    const { data } = await supabase.auth.getSession()
    const token = data.session?.access_token
    return next({
      headers: token ? { Authorization: `Bearer ${token}` } : {},
    })
  },
)

````

## src/integrations/supabase/auth-middleware.ts

````ts
// This file is automatically generated. Do not edit it directly.
import { createMiddleware } from '@tanstack/react-start'
import { getRequest } from '@tanstack/react-start/server'
import { createClient } from '@supabase/supabase-js'
import type { Database } from './types'




function isNewSupabaseApiKey(value: string): boolean {
  return value.startsWith('sb_publishable_') || value.startsWith('sb_secret_');
}

function createSupabaseFetch(supabaseKey: string): typeof fetch {
  return (input, init) => {
    const headers = new Headers(
      typeof Request !== 'undefined' && input instanceof Request ? input.headers : undefined,
    );

    if (init?.headers) {
      new Headers(init.headers).forEach((value, key) => headers.set(key, value));
    }

    // New Supabase API keys are opaque strings, not bearer JWTs.
    if (isNewSupabaseApiKey(supabaseKey) && headers.get('Authorization') === `Bearer ${supabaseKey}`) {
      headers.delete('Authorization');
    }

    headers.set('apikey', supabaseKey);
    return fetch(input, { ...init, headers });
  };
}

export const requireSupabaseAuth = createMiddleware({ type: 'function' }).server(
  async ({ next }) => {
    
    const SUPABASE_URL = process.env['SUPABASE_URL'];
    const SUPABASE_PUBLISHABLE_KEY = process.env['SUPABASE_PUBLISHABLE_KEY'];

    if (!SUPABASE_URL || !SUPABASE_PUBLISHABLE_KEY) {
      const missing = [
        ...(!SUPABASE_URL ? ['SUPABASE_URL'] : []),
        ...(!SUPABASE_PUBLISHABLE_KEY ? ['SUPABASE_PUBLISHABLE_KEY'] : []),
      ];
      const message = `Missing Supabase environment variable(s): ${missing.join(', ')}. Connect Supabase in Lovable Cloud.`;
      console.error(`[Supabase] ${message}`);
      throw new Error(message);
    }
    
    const request = getRequest();

    if (!request?.headers) {
      throw new Error('Unauthorized: No request headers available');
    }


    const authHeader = request.headers.get('authorization');

    if (!authHeader) {
      throw new Error('Unauthorized: No authorization header provided');
    }

    if (!authHeader.startsWith('Bearer ')) {
      throw new Error('Unauthorized: Only Bearer tokens are supported');
    }

    const token = authHeader.replace('Bearer ', '');
    if (!token) {
      throw new Error('Unauthorized: No token provided');
    }

    if (token.split('.').length !== 3) {
      throw new Error('Unauthorized: Invalid token');
    }

    const supabase = createClient<Database>(
      SUPABASE_URL!,
      SUPABASE_PUBLISHABLE_KEY!,
      {
        global: {
          fetch: createSupabaseFetch(SUPABASE_PUBLISHABLE_KEY!),
          headers: {
            Authorization: `Bearer ${token}`,
          },
        },
        auth: {
          storage: undefined,
          persistSession: false,
          autoRefreshToken: false,
        },
      }
    );

    const { data, error } = await supabase.auth.getClaims(token);
    if (error || !data?.claims) {
      throw new Error('Unauthorized: Invalid token');
    }

    if (!data.claims.sub) {
      throw new Error('Unauthorized: No user ID found in token');
    }

    return next({
      context: {
        supabase,
        userId: data.claims.sub,
        claims: data.claims,
      },
    });
  },
);

````

## src/integrations/supabase/client.server.ts

````ts
// This file is automatically generated. Do not edit it directly.
// Server-side Supabase client with service role key - bypasses RLS.
// Use this for admin operations in server functions and server routes only.
// For user-authenticated queries (with RLS), use the auth middleware instead.
import { createClient } from '@supabase/supabase-js';
import type { Database } from './types';

function isNewSupabaseApiKey(value: string): boolean {
  return value.startsWith('sb_publishable_') || value.startsWith('sb_secret_');
}

function createSupabaseFetch(supabaseKey: string): typeof fetch {
  return (input, init) => {
    const headers = new Headers(
      typeof Request !== 'undefined' && input instanceof Request ? input.headers : undefined,
    );

    if (init?.headers) {
      new Headers(init.headers).forEach((value, key) => headers.set(key, value));
    }

    // New Supabase API keys are opaque strings, not bearer JWTs.
    if (isNewSupabaseApiKey(supabaseKey) && headers.get('Authorization') === `Bearer ${supabaseKey}`) {
      headers.delete('Authorization');
    }

    headers.set('apikey', supabaseKey);
    return fetch(input, { ...init, headers });
  };
}

function createSupabaseAdminClient() {
  const SUPABASE_URL = process.env['SUPABASE_URL'];
  const SUPABASE_SERVICE_ROLE_KEY = process.env['SUPABASE_SERVICE_ROLE_KEY'];

  if (!SUPABASE_URL || !SUPABASE_SERVICE_ROLE_KEY) {
    const missing = [
      ...(!SUPABASE_URL ? ['SUPABASE_URL'] : []),
      ...(!SUPABASE_SERVICE_ROLE_KEY ? ['SUPABASE_SERVICE_ROLE_KEY'] : []),
    ];
    const message = `Missing Supabase environment variable(s): ${missing.join(', ')}. Connect Supabase in Lovable Cloud.`;
    console.error(`[Supabase] ${message}`);
    throw new Error(message);
  }

  return createClient<Database>(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, {
    global: {
      fetch: createSupabaseFetch(SUPABASE_SERVICE_ROLE_KEY),
    },
    auth: {
      storage: undefined,
      persistSession: false,
      autoRefreshToken: false,
    }
  });
}

let _supabaseAdmin: ReturnType<typeof createSupabaseAdminClient> | undefined;

// Server-side Supabase client with service role - bypasses RLS
// SECURITY: Only use this for trusted server-side operations, never expose to client code
// Load inside server handlers: const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
// Top-level import is safe only in other .server.ts modules - route files and *.functions.ts ship to the client bundle.
export const supabaseAdmin = new Proxy({} as ReturnType<typeof createSupabaseAdminClient>, {
  get(_, prop, receiver) {
    if (!_supabaseAdmin) _supabaseAdmin = createSupabaseAdminClient();
    return Reflect.get(_supabaseAdmin, prop, receiver);
  },
});

````

## src/integrations/supabase/client.ts

````ts
// This file is automatically generated. Do not edit it directly.
import { createClient } from '@supabase/supabase-js';
import type { Database } from './types';
import { brokeredPreviewStorage } from './previewAuthStorage';

function isNewSupabaseApiKey(value: string): boolean {
  return value.startsWith('sb_publishable_') || value.startsWith('sb_secret_');
}

// The public URL can be reachable only from the browser, so server requests go to the runtime URL of the same backend.
function serverSupabaseUrl(publicUrl: string, supabaseKey: string): string | undefined {
  if (typeof window !== 'undefined' || typeof process === 'undefined') return undefined;
  const serverUrl = process.env['SUPABASE_URL']?.replace(/\/+$/, '');
  if (!serverUrl || serverUrl === publicUrl || process.env['SUPABASE_PUBLISHABLE_KEY'] !== supabaseKey) return undefined;
  return serverUrl;
}

function createSupabaseFetch(supabaseUrl: string, supabaseKey: string): typeof fetch {
  const publicUrl = supabaseUrl.replace(/\/+$/, '');
  const serverUrl = serverSupabaseUrl(publicUrl, supabaseKey);
  return (input, init) => {
    const headers = new Headers(
      typeof Request !== 'undefined' && input instanceof Request ? input.headers : undefined,
    );

    if (init?.headers) {
      new Headers(init.headers).forEach((value, key) => headers.set(key, value));
    }

    // New Supabase API keys are opaque strings, not bearer JWTs.
    if (isNewSupabaseApiKey(supabaseKey) && headers.get('Authorization') === `Bearer ${supabaseKey}`) {
      headers.delete('Authorization');
    }

    headers.set('apikey', supabaseKey);
    if (serverUrl) {
      const url = typeof input === 'string' ? input : input instanceof URL ? input.href : input.url;
      if (url.startsWith(`${publicUrl}/`)) {
        const target = serverUrl + url.slice(publicUrl.length);
        const request = typeof input === 'string' || input instanceof URL ? target : new Request(target, input);
        return fetch(request, { ...init, headers });
      }
    }
    return fetch(input, { ...init, headers });
  };
}


function createSupabaseClient() {
  // Use import.meta.env for client-side (Vite build-time replacement)
  // Fall back to process.env for SSR (server-side rendering)
  const SUPABASE_URL = import.meta.env['VITE_SUPABASE_URL'] || process.env['SUPABASE_URL'];
  const SUPABASE_PUBLISHABLE_KEY = import.meta.env['VITE_SUPABASE_PUBLISHABLE_KEY'] || process.env['SUPABASE_PUBLISHABLE_KEY'];

  if (!SUPABASE_URL || !SUPABASE_PUBLISHABLE_KEY) {
    const missing = [
      ...(!SUPABASE_URL ? ['SUPABASE_URL'] : []),
      ...(!SUPABASE_PUBLISHABLE_KEY ? ['SUPABASE_PUBLISHABLE_KEY'] : []),
    ];
    const message = `Missing Supabase environment variable(s): ${missing.join(', ')}. Connect Supabase in Lovable Cloud.`;
    console.error(`[Supabase] ${message}`);
    throw new Error(message);
  }

  return createClient<Database>(SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY, {
    global: {
      fetch: createSupabaseFetch(SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY),
    },
    auth: {
      storage: brokeredPreviewStorage(),
      persistSession: true,
      autoRefreshToken: true,
    },
  });
}

let _supabase: ReturnType<typeof createSupabaseClient> | undefined;

// Import the supabase client like this:
// import { supabase } from "@/integrations/supabase/client";
export const supabase = new Proxy({} as ReturnType<typeof createSupabaseClient>, {
  get(_, prop, receiver) {
    if (!_supabase) _supabase = createSupabaseClient();
    return Reflect.get(_supabase, prop, receiver);
  },
});


````

## src/integrations/supabase/cron-auth.ts

````ts
// This file is automatically generated. Do not edit it directly.
export async function authenticateCronRequest(
  request: Request,
): Promise<Response | null> {
  const currentSecret = process.env['LOVABLE_CRON_SECRET']
  const previousSecret = process.env['LOVABLE_CRON_SECRET_PREVIOUS']

  if (!currentSecret) {
    return new Response('Server configuration error', { status: 500 })
  }

  const match = /^Bearer ([^\s,]+)$/.exec(
    request.headers.get('authorization') ?? '',
  )
  const token = match?.[1]
  if (!token) {
    return new Response('Unauthorized', { status: 401 })
  }

  const { createHash, timingSafeEqual } = await import('node:crypto')
  const digest = (value: string) =>
    createHash('sha256').update(value, 'utf8').digest()
  const providedDigest = digest(token)
  const currentMatches = timingSafeEqual(providedDigest, digest(currentSecret))
  const previousMatches = timingSafeEqual(
    providedDigest,
    digest(previousSecret ?? currentSecret),
  )

  if (!currentMatches && !previousMatches) {
    return new Response('Unauthorized', { status: 401 })
  }

  return null
}

````

## src/integrations/supabase/previewAuthStorage.ts

````ts
// This file is automatically generated. Do not edit it directly.

/** Storage accepted by Supabase's `auth.storage` option; `localStorage` and the editor broker both satisfy it. */
export interface PreviewAuthStorage {
  getItem: (key: string) => string | null | Promise<string | null>;
  setItem: (key: string, value: string) => void | Promise<void>;
  removeItem: (key: string) => void | Promise<void>;
}

type BrokerRequestType = 'lovable-preview-auth:get' | 'lovable-preview-auth:set' | 'lovable-preview-auth:remove';

interface BrokerRequest {
  type: BrokerRequestType;
  requestId: string;
  projectId: string;
  key: string;
  value?: string;
}

interface BrokerReply {
  ok: boolean;
  value: string | null;
}

const RESULT = 'lovable-preview-auth:result';

function readBrokerReply(data: unknown, requestId: string): BrokerReply | null {
  if (typeof data !== 'object' || data === null) return null;
  if (!('type' in data) || data.type !== RESULT) return null;
  if (!('requestId' in data) || data.requestId !== requestId) return null;
  return {
    ok: 'ok' in data && Boolean(data.ok),
    value: 'value' in data && typeof data.value === 'string' ? data.value : null,
  };
}

/** Undefined when the browser blocks storage, so Supabase keeps the session in memory. */
function safeLocalStorage(): Storage | undefined {
  try {
    const storage = localStorage;
    // Storage at quota still holds a session to restore, so probe with a read.
    storage.getItem('__lovable_storage_probe__');
    return storage;
  } catch {
    return undefined;
  }
}

/**
 * On a Lovable preview surface, broker the auth session to the editor over
 * postMessage so the project's preview surfaces share one login; else localStorage.
 */
export function brokeredPreviewStorage(): PreviewAuthStorage | undefined {
  if (typeof window === 'undefined') return undefined;
  const host = location.hostname;
  const PREVIEW_ZONES = ['lovableproject.com', 'lovableproject-dev.com', 'lovable.app', 'gpt-eng.com', 'gptengineer.run'];
  const onPreviewZone = PREVIEW_ZONES.some((z) => host === z || host.endsWith('.' + z));
  // Read the id only from non-user-controlled host positions, so a user-named
  // preview--<name> host can't smuggle another project's id.
  const UUID = '[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}';
  const projectId = onPreviewZone
    ? (new RegExp('^(?:id-preview(?:-[a-z0-9]+)?|project)--(' + UUID + ')(?:-dev)?(?=\\.|$)', 'i').exec(host)?.[1]
        ?? new RegExp('^live--(' + UUID + ')(?:-thr_[a-z0-9]+)?(?=\\.|$)', 'i').exec(host)?.[1]
        ?? new RegExp('^(' + UUID + ')(?=[.-])', 'i').exec(host)?.[1])
    : undefined;
  // lib.dom types window.parent and location.ancestorOrigins as always set, but a
  // detached frame has no parent and not every browser implements ancestorOrigins.
  const parentWindow = window.parent as Window | null;
  const framed = parentWindow !== null && parentWindow !== window;
  if (!projectId || !framed) return safeLocalStorage();

  // Post only to the real editor ancestor, validated as a Lovable origin, so the
  // session token can never reach an untrusted embedder.
  const dev = host.endsWith('.lovableproject-dev.com') || host.endsWith('.gpt-eng.com');
  const EDITOR = dev
    ? /^https:\/\/([a-z0-9-]+\.)*(lovable\.dev|gptengineer\.app)$|^http:\/\/localhost:3000$/
    : /^https:\/\/([a-z0-9-]+\.)*(lovable\.dev|gptengineer\.app)$/;
  const ancestorOrigins = location.ancestorOrigins as DOMStringList | undefined;
  const ancestor = ancestorOrigins?.[0] ?? (document.referrer ? new URL(document.referrer).origin : '');
  const editorOrigins = ancestor && EDITOR.test(ancestor)
    ? [ancestor]
    : (dev ? ['https://lovable.dev', 'http://localhost:3000'] : ['https://lovable.dev']);
  const TIMEOUT = 2000;
  const newId = () => Math.random().toString(36).slice(2) + Date.now().toString(36);

  const request = (type: BrokerRequestType, key: string, value?: string): Promise<BrokerReply | null> =>
    new Promise((resolve) => {
      const requestId = newId();
      let done = false;
      const finish = (reply: BrokerReply | null) => {
        if (done) return;
        done = true;
        clearTimeout(timer);
        window.removeEventListener('message', onMessage);
        resolve(reply);
      };
      const onMessage = (e: MessageEvent<unknown>) => {
        if (!editorOrigins.includes(e.origin)) return;
        const reply = readBrokerReply(e.data, requestId);
        if (reply) finish(reply);
      };
      window.addEventListener('message', onMessage);
      const timer = setTimeout(() => { finish(null); }, TIMEOUT);
      const msg: BrokerRequest = { type, requestId, projectId, key };
      if (value !== undefined) msg.value = value;
      // targetOrigin per trusted editor origin, so a session token never reaches an arbitrary embedder.
      for (const origin of editorOrigins) window.parent.postMessage(msg, origin);
    });

  // The editor may not be listening yet at the first getItem, so retry once.
  let firstGet = true;
  const RETRY_DELAY = 250;
  // Blocked third-party storage throws here; seeding must not break broker reads.
  const readLocal = (key: string): string | null | undefined => { try { return localStorage.getItem(key); } catch { return undefined; } };

  return {
    getItem: async (key) => {
      // Sent with GET and REMOVE so an editor that never cached this session can check or revoke it.
      const local = readLocal(key);
      let res = await request('lovable-preview-auth:get', key, local ?? undefined);
      if (!res && firstGet) {
        await new Promise<void>((resolve) => setTimeout(resolve, RETRY_DELAY));
        res = await request('lovable-preview-auth:get', key, local ?? undefined);
      }
      firstGet = false;
      // '' is the logout tombstone: clear the local copy too so it can't resurrect if
      // the broker later goes silent. A null value means never-synced -> keep local.
      if (res?.ok && res.value !== null) {
        if (res.value === '') {
          if (local !== undefined && readLocal(key) === local) {
            try { localStorage.removeItem(key); } catch { /* blocked storage: the editor already revoked the session */ }
          }
          return null;
        }
        // Seed this origin so a new tab, whose editor holds no session, stays signed in.
        if (local === null && readLocal(key) === null) {
          try { localStorage.setItem(key, res.value); } catch { /* storage full: still return the editor's session */ }
        }
        return res.value;
      }
      return readLocal(key) ?? null;
    },
    setItem: (key, value) => {
      try { localStorage.setItem(key, value); } catch { /* blocked storage: the editor still gets the session */ }
      return request('lovable-preview-auth:set', key, value).then((res) => {
        if (res?.ok && res.value !== null && readLocal(key) === value) {
          try {
            if (res.value === '') localStorage.removeItem(key);
            else localStorage.setItem(key, res.value);
          } catch { /* storage full: the editor still holds the session */ }
        }
      });
    },
    removeItem: (key) => {
      const local = readLocal(key);
      try { localStorage.removeItem(key); } catch { /* blocked storage: the editor still revokes the session */ }
      return request('lovable-preview-auth:remove', key, local ?? undefined).then(() => {});
    },
  };
}

````

## src/integrations/supabase/types.ts

````ts
export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  // Allows to automatically instantiate createClient with right options
  // instead of createClient<Database, { PostgrestVersion: 'XX' }>(URL, KEY)
  __InternalSupabase: {
    PostgrestVersion: "17.1"
  }
  public: {
    Tables: {
      [_ in never]: never
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      [_ in never]: never
    }
    Enums: {
      [_ in never]: never
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  public: {
    Enums: {},
  },
} as const

````

## src/lib/demo-context.tsx

````tsx
import { createContext, useContext, useState, type ReactNode } from "react";
import { ACCESS, type ModuleKey, type Role } from "./demo-data";

interface DemoState {
  role: Role;
  setRole: (r: Role) => void;
  demoMode: boolean;
  setDemoMode: (v: boolean) => void;
  canAccess: (m: ModuleKey) => boolean;
}

const Ctx = createContext<DemoState | null>(null);

/** État local temporaire (mémoire du navigateur). Aucune persistance, aucune sécurité réelle. */
export function DemoProvider({ children }: { children: ReactNode }) {
  const [role, setRole] = useState<Role>("Titulaire");
  const [demoMode, setDemoMode] = useState(true);
  const canAccess = (m: ModuleKey) => ACCESS[m].includes(role);
  return (
    <Ctx.Provider value={{ role, setRole, demoMode, setDemoMode, canAccess }}>
      {children}
    </Ctx.Provider>
  );
}

export function useDemo() {
  const c = useContext(Ctx);
  if (!c) throw new Error("useDemo doit être utilisé dans DemoProvider");
  return c;
}

````

## src/lib/demo-data.ts

````ts
// Toutes les données de ce fichier sont FICTIVES et servent uniquement à la démonstration.

export type Role =
  | "Titulaire"
  | "Infirmier"
  | "Maternité"
  | "Laboratoire"
  | "Pharmacie"
  | "RECO"
  | "Administration";

export const ROLES: Role[] = [
  "Titulaire",
  "Infirmier",
  "Maternité",
  "Laboratoire",
  "Pharmacie",
  "RECO",
  "Administration",
];

export type ModuleKey =
  | "dashboard"
  | "patients"
  | "consultations"
  | "maternite"
  | "vaccination"
  | "nutrition"
  | "laboratoire"
  | "pharmacie"
  | "reco"
  | "signalements"
  | "formation"
  | "administration";

const ALL = ROLES;

/** Accès simulés dans l'interface. Ce n'est PAS une sécurité réelle. */
export const ACCESS: Record<ModuleKey, Role[]> = {
  dashboard: ALL,
  patients: ["Titulaire", "Infirmier", "Maternité", "Laboratoire", "Administration"],
  consultations: ["Titulaire", "Infirmier"],
  maternite: ["Titulaire", "Maternité", "Infirmier"],
  vaccination: ["Titulaire", "Infirmier", "Maternité"],
  nutrition: ["Titulaire", "Infirmier", "RECO"],
  laboratoire: ["Titulaire", "Laboratoire", "Infirmier"],
  pharmacie: ["Titulaire", "Pharmacie"],
  reco: ["Titulaire", "RECO", "Infirmier"],
  signalements: ["Titulaire"],
  formation: ALL,
  administration: ["Titulaire", "Administration"],
};

export const TODAY = new Date("2026-11-07T08:00:00");

export function addDays(d: number) {
  const x = new Date(TODAY);
  x.setDate(x.getDate() + d);
  return x.toISOString().slice(0, 10);
}

export function fmtDate(iso: string) {
  return new Date(iso + "T00:00:00").toLocaleDateString("fr-FR", {
    day: "2-digit",
    month: "2-digit",
    year: "numeric",
  });
}

export function daysFromToday(iso: string) {
  return Math.round((new Date(iso + "T00:00:00").getTime() - TODAY.getTime()) / 86400000);
}

export type Sexe = "F" | "M";
export interface Patient {
  id: string;
  nom: string;
  sexe: Sexe;
  age: number;
  quartier: string;
  telephone: string;
  derniereVisite: string;
  programme: "Général" | "CPN" | "Vaccination" | "Nutrition";
}

export const QUARTIERS = ["Katindo", "Himbi", "Mabanga", "Majengo", "Kyeshero", "Ndosho"];

export const PATIENTS: Patient[] = [
  { id: "DEMO-0001", nom: "Patient Démo A", sexe: "F", age: 27, quartier: "Katindo", telephone: "+243 000 000 001", derniereVisite: addDays(0), programme: "CPN" },
  { id: "DEMO-0002", nom: "Patient Démo B", sexe: "M", age: 4, quartier: "Himbi", telephone: "+243 000 000 002", derniereVisite: addDays(-2), programme: "Vaccination" },
  { id: "DEMO-0003", nom: "Patient Démo C", sexe: "M", age: 45, quartier: "Mabanga", telephone: "+243 000 000 003", derniereVisite: addDays(0), programme: "Général" },
  { id: "DEMO-0004", nom: "Patient Démo D", sexe: "F", age: 2, quartier: "Majengo", telephone: "+243 000 000 004", derniereVisite: addDays(-5), programme: "Nutrition" },
  { id: "DEMO-0005", nom: "Patient Démo E", sexe: "F", age: 31, quartier: "Kyeshero", telephone: "+243 000 000 005", derniereVisite: addDays(-1), programme: "CPN" },
  { id: "DEMO-0006", nom: "Patient Démo F", sexe: "M", age: 62, quartier: "Ndosho", telephone: "+243 000 000 006", derniereVisite: addDays(-12), programme: "Général" },
  { id: "DEMO-0007", nom: "Patient Démo G", sexe: "F", age: 1, quartier: "Katindo", telephone: "+243 000 000 007", derniereVisite: addDays(-3), programme: "Vaccination" },
  { id: "DEMO-0008", nom: "Patient Démo H", sexe: "M", age: 19, quartier: "Himbi", telephone: "+243 000 000 008", derniereVisite: addDays(-20), programme: "Général" },
  { id: "DEMO-0009", nom: "Patient Démo I", sexe: "F", age: 3, quartier: "Mabanga", telephone: "+243 000 000 009", derniereVisite: addDays(-7), programme: "Nutrition" },
  { id: "DEMO-0010", nom: "Patient Démo J", sexe: "F", age: 24, quartier: "Majengo", telephone: "+243 000 000 010", derniereVisite: addDays(-4), programme: "CPN" },
];

export type StatutConsult = "en attente" | "en cours" | "terminé";
export interface Consultation {
  id: string;
  patientId: string;
  patient: string;
  arrivee: string;
  motif: string;
  statut: StatutConsult;
}
export const CONSULTATIONS: Consultation[] = [
  { id: "C-01", patientId: "DEMO-0003", patient: "Patient Démo C", arrivee: "07:45", motif: "Visite de démonstration", statut: "terminé" },
  { id: "C-02", patientId: "DEMO-0001", patient: "Patient Démo A", arrivee: "08:10", motif: "Suivi (exemple)", statut: "en cours" },
  { id: "C-03", patientId: "DEMO-0008", patient: "Patient Démo H", arrivee: "08:25", motif: "Motif fictif", statut: "en attente" },
  { id: "C-04", patientId: "DEMO-0006", patient: "Patient Démo F", arrivee: "08:40", motif: "Contrôle (exemple)", statut: "en attente" },
  { id: "C-05", patientId: "DEMO-0005", patient: "Patient Démo E", arrivee: "09:05", motif: "Motif fictif", statut: "en attente" },
];

export const CPN = [
  { id: "CPN-01", patiente: "Patient Démo A", visite: "Visite 2", derniere: addDays(0), prochain: addDays(28), statut: "Planifié" },
  { id: "CPN-02", patiente: "Patient Démo E", visite: "Visite 1", derniere: addDays(-1), prochain: addDays(30), statut: "Planifié" },
  { id: "CPN-03", patiente: "Patient Démo J", visite: "Visite 3", derniere: addDays(-35), prochain: addDays(-3), statut: "Manqué" },
  { id: "CPN-04", patiente: "Patient Démo K", visite: "Visite 1", derniere: addDays(-10), prochain: addDays(2), statut: "À confirmer" },
  { id: "CPN-05", patiente: "Patient Démo L", visite: "Visite 4", derniere: addDays(-28), prochain: addDays(0), statut: "Aujourd'hui" },
];

export const VACCINS = [
  { id: "V-01", enfant: "Patient Démo B", antigene: "Antigène A (exemple)", dose: "Dose 2", faite: addDays(-30), prochaine: addDays(0) },
  { id: "V-02", enfant: "Patient Démo G", antigene: "Antigène B (exemple)", dose: "Dose 1", faite: addDays(-3), prochaine: addDays(25) },
  { id: "V-03", enfant: "Patient Démo M", antigene: "Antigène A (exemple)", dose: "Dose 3", faite: addDays(-60), prochaine: addDays(-6) },
  { id: "V-04", enfant: "Patient Démo N", antigene: "Antigène C (exemple)", dose: "Dose 1", faite: addDays(-14), prochaine: addDays(5) },
  { id: "V-05", enfant: "Patient Démo O", antigene: "Antigène B (exemple)", dose: "Dose 2", faite: addDays(-28), prochaine: addDays(1) },
];

export const NUTRITION = [
  { id: "N-01", enfant: "Patient Démo D", age: "2 ans", poids: "00,0 kg", taille: "00,0 cm", perimetre: "00,0 cm", date: addDays(-5), suivi: "Suivi actif" },
  { id: "N-02", enfant: "Patient Démo I", age: "3 ans", poids: "00,0 kg", taille: "00,0 cm", perimetre: "00,0 cm", date: addDays(-7), suivi: "Suivi actif" },
  { id: "N-03", enfant: "Patient Démo P", age: "18 mois", poids: "00,0 kg", taille: "00,0 cm", perimetre: "00,0 cm", date: addDays(-2), suivi: "À revoir" },
  { id: "N-04", enfant: "Patient Démo Q", age: "4 ans", poids: "00,0 kg", taille: "00,0 cm", perimetre: "00,0 cm", date: addDays(-15), suivi: "Clôturé" },
];

export type StatutLabo = "Demandé" | "Prélevé" | "En analyse" | "Résultat disponible" | "Validé";
export const LABO: { id: string; patient: string; examen: string; demandeur: string; date: string; statut: StatutLabo }[] = [
  { id: "L-101", patient: "Patient Démo C", examen: "Examen type 1", demandeur: "Infirmier (démo)", date: addDays(0), statut: "Demandé" },
  { id: "L-102", patient: "Patient Démo A", examen: "Examen type 2", demandeur: "Maternité (démo)", date: addDays(0), statut: "Prélevé" },
  { id: "L-103", patient: "Patient Démo F", examen: "Examen type 3", demandeur: "Titulaire (démo)", date: addDays(-1), statut: "En analyse" },
  { id: "L-104", patient: "Patient Démo H", examen: "Examen type 1", demandeur: "Infirmier (démo)", date: addDays(-1), statut: "Résultat disponible" },
  { id: "L-105", patient: "Patient Démo E", examen: "Examen type 4", demandeur: "Maternité (démo)", date: addDays(-2), statut: "Validé" },
];

export interface Lot {
  lot: string;
  quantite: number;
  peremption: string;
}
export interface Article {
  id: string;
  nom: string;
  unite: string;
  seuil: number;
  lots: Lot[];
}
export const STOCK: Article[] = [
  { id: "P-01", nom: "Article A (démo)", unite: "boîtes", seuil: 20, lots: [{ lot: "LOT-A1", quantite: 12, peremption: addDays(25) }, { lot: "LOT-A2", quantite: 40, peremption: addDays(210) }] },
  { id: "P-02", nom: "Article B (démo)", unite: "flacons", seuil: 15, lots: [{ lot: "LOT-B1", quantite: 8, peremption: addDays(120) }] },
  { id: "P-03", nom: "Article C (démo)", unite: "plaquettes", seuil: 30, lots: [{ lot: "LOT-C1", quantite: 25, peremption: addDays(60) }, { lot: "LOT-C2", quantite: 50, peremption: addDays(15) }, { lot: "LOT-C3", quantite: 30, peremption: addDays(300) }] },
  { id: "P-04", nom: "Article D (démo)", unite: "unités", seuil: 50, lots: [{ lot: "LOT-D1", quantite: 200, peremption: addDays(400) }] },
  { id: "P-05", nom: "Article E (démo)", unite: "kits", seuil: 10, lots: [{ lot: "LOT-E1", quantite: 4, peremption: addDays(45) }] },
  { id: "P-06", nom: "Article F (démo)", unite: "boîtes", seuil: 10, lots: [{ lot: "LOT-F1", quantite: 18, peremption: addDays(-4) }, { lot: "LOT-F2", quantite: 22, peremption: addDays(180) }] },
];

export const RECO = [
  { id: "R-01", agent: "RECO Démo 1", quartier: "Katindo", menages: 12, references: 2, date: addDays(0), statut: "Rapport reçu" },
  { id: "R-02", agent: "RECO Démo 2", quartier: "Himbi", menages: 8, references: 0, date: addDays(-1), statut: "Rapport reçu" },
  { id: "R-03", agent: "RECO Démo 3", quartier: "Majengo", menages: 15, references: 3, date: addDays(-1), statut: "Référence à suivre" },
  { id: "R-04", agent: "RECO Démo 4", quartier: "Ndosho", menages: 0, references: 0, date: addDays(-6), statut: "Rapport en retard" },
];

// 4 modules de l'Académie Agora, tirés des documents fournis par le centre (contenus [À VALIDER] par les responsables de formation).
export const MODULES_FORMATION = [
  { id: "F-1", titre: "Katindo face au Supu : prévention de l'alcool frelaté", duree: "45 min", categorie: "Communautaire", progression: 100, public: "RECO, infirmiers", source: "Rapport CAC Carmel (mai 2026) et « L'alcool chez les gens »", objectif: "Comprendre les dégâts du Supu et de la Mandela à l'Avenue Carmel, écouter sans juger et orienter vers le centre." },
  { id: "F-2", titre: "La porte que tu m'as ouverte : les 15 Mamans Relais", duree: "30 min", categorie: "Maternité", progression: 40, public: "Sages-femmes, RECO", source: "Témoignage « La porte que tu m'as ouverte »", objectif: "Connaître le réseau des Mamans Relais qui accueillent la nuit les adolescentes enceintes et savoir les orienter." },
  { id: "F-3", titre: "Écouter et protéger les jeunes mères célibataires", duree: "40 min", categorie: "Protection", progression: 0, public: "Équipe soignante", source: "Guide témoignage JMC (V4)", objectif: "Recueillir un témoignage avec consentement éclairé, protéger la dignité et respecter le circuit PSEA." },
  { id: "F-4", titre: "Aider le parent à guider l'adolescent", duree: "35 min", categorie: "Famille", progression: 0, public: "Vaccinateurs, éducateurs, RECO", source: "Guides « 080 ados » et « Aide le parent pour guider les ados »", objectif: "Favoriser un dialogue parent-adolescent fait d'écoute, d'explication et de respect." },
];

export const JOURNAL = [
  { heure: "08:42", utilisateur: "Infirmier (démo)", action: "Consultation démarrée", cible: "Patient Démo A" },
  { heure: "08:30", utilisateur: "Pharmacie (démo)", action: "Sortie de stock (FEFO)", cible: "LOT-C2" },
  { heure: "08:15", utilisateur: "Laboratoire (démo)", action: "Prélèvement enregistré", cible: "L-102" },
  { heure: "08:02", utilisateur: "Titulaire (démo)", action: "Connexion", cible: "—" },
  { heure: "07:50", utilisateur: "RECO Démo 1", action: "Rapport de visite envoyé", cible: "Katindo" },
];

````

## src/lib/error-capture.ts

````ts
// Captures the original Error out-of-band so server.ts can recover the stack
// when h3 has already swallowed the throw into a generic 500 Response.

let lastCapturedError: { error: unknown; at: number } | undefined;
const TTL_MS = 5_000;

function record(error: unknown) {
  lastCapturedError = { error, at: Date.now() };
}

// h3's HTTPError serializes to {"status":500,"unhandled":true,"message":"HTTPError"} —
// no stack, no cause — so a plain console.error(error) reaches the log pipeline with
// the failure detail stripped. Expand Error-like args into a string that keeps the
// message, stack, and the full cause chain.
const CAUSE_DEPTH_LIMIT = 5;
const DESCRIPTION_LENGTH_LIMIT = 8_000;

export function describeError(error: unknown): string {
  const parts: string[] = [];
  let current: unknown = error;
  for (let depth = 0; depth < CAUSE_DEPTH_LIMIT && current != null; depth++) {
    if (!(current instanceof Error)) {
      parts.push(typeof current === "string" ? current : safeStringify(current));
      break;
    }
    const label = depth === 0 ? "" : "caused by: ";
    const status = describeStatus(current);
    parts.push(`${label}${current.stack ?? `${current.name}: ${current.message}`}${status}`);
    current = current.cause;
  }
  return parts.join("\n").slice(0, DESCRIPTION_LENGTH_LIMIT);
}

function describeStatus(error: Error): string {
  const { status, statusCode } = error as { status?: unknown; statusCode?: unknown };
  const value = status ?? statusCode;
  return typeof value === "number" ? ` (status ${value})` : "";
}

function safeStringify(value: unknown): string {
  try {
    return JSON.stringify(value) ?? String(value);
  } catch {
    return String(value);
  }
}

function isErrorLike(value: unknown): value is Error {
  return value instanceof Error;
}

// Wrap console.error so errors logged by any layer — including h3's internal
// unhandled-error logging, which this file cannot hook directly — are both
// recorded for consumeLastCapturedError and expanded before serialization.
const originalConsoleError = console.error.bind(console);
console.error = (...args: unknown[]) => {
  const expanded = args.map((arg) => {
    if (!isErrorLike(arg)) return arg;
    record(arg);
    return describeError(arg);
  });
  originalConsoleError(...expanded);
};

if (typeof globalThis.addEventListener === "function") {
  globalThis.addEventListener("error", (event) => record((event as ErrorEvent).error ?? event));
  globalThis.addEventListener("unhandledrejection", (event) =>
    record((event as PromiseRejectionEvent).reason),
  );
}

export function consumeLastCapturedError(): unknown {
  if (!lastCapturedError) return undefined;
  if (Date.now() - lastCapturedError.at > TTL_MS) {
    lastCapturedError = undefined;
    return undefined;
  }
  const { error } = lastCapturedError;
  lastCapturedError = undefined;
  return error;
}

````

## src/lib/error-page.ts

````ts
export function renderErrorPage(): string {
  return `<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>This page didn't load</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <style>
      body { font: 15px/1.5 system-ui, -apple-system, sans-serif; background: #fafafa; color: #111; display: grid; place-items: center; min-height: 100vh; margin: 0; padding: 1.5rem; }
      .card { max-width: 28rem; width: 100%; text-align: center; padding: 2rem; }
      h1 { font-size: 1.25rem; margin: 0 0 0.5rem; }
      p { color: #4b5563; margin: 0 0 1.5rem; }
      .actions { display: flex; gap: 0.5rem; justify-content: center; flex-wrap: wrap; }
      a, button { padding: 0.5rem 1rem; border-radius: 0.375rem; font: inherit; cursor: pointer; text-decoration: none; border: 1px solid transparent; }
      .primary { background: #111; color: #fff; }
      .secondary { background: #fff; color: #111; border-color: #d1d5db; }
    </style>
  </head>
  <body>
    <div class="card">
      <h1>This page didn't load</h1>
      <p>Something went wrong on our end. You can try refreshing or head back home.</p>
      <div class="actions">
        <button class="primary" onclick="location.reload()">Try again</button>
        <a class="secondary" href="/">Go home</a>
      </div>
    </div>
  </body>
</html>`;
}

````

## src/lib/lovable-error-reporting.ts

````ts
type LovableErrorOptions = {
  mechanism?: "manual" | "onerror" | "unhandledrejection" | "react_error_boundary";
  handled?: boolean;
  severity?: "error" | "warning" | "info";
};

type LovableEvents = {
  track?: (event: string, properties?: Record<string, unknown>) => string | null;
  captureException?: (
    error: unknown,
    context?: Record<string, unknown>,
    options?: LovableErrorOptions,
  ) => void;
};

declare global {
  interface Window {
    __lovableEvents?: LovableEvents;
    __lovableReportRuntimeError?: (payload: {
      message: string;
      stack?: string;
      filename?: string;
    }) => void;
  }
}

export function reportLovableError(error: unknown, context: Record<string, unknown> = {}) {
  if (typeof window === "undefined") return;
  window.__lovableEvents?.captureException?.(
    error,
    {
      source: "react_error_boundary",
      route: window.location.pathname,
      ...context,
    },
    {
      mechanism: "react_error_boundary",
      handled: false,
      severity: "error",
    },
  );
  // Prod React does not rethrow boundary-caught errors to window.onerror, so the
  // editor's telemetry never sees them. Forward to lovable.js's reporting hook,
  // which is present only inside the editor preview.
  const stack = error instanceof Error ? error.stack : undefined;
  window.__lovableReportRuntimeError?.({
    message: describeThrown(error),
    ...(stack !== undefined && { stack }),
    filename: window.location.pathname,
  });
}

const MAX_SERIALIZED_LENGTH = 2000;

// Loaders and server fns throw raw Responses and plain objects (a Supabase
// `{ message, code, details }`), which String() reduces to "[object ...]".
function describeThrown(error: unknown): string {
  if (error instanceof Response) {
    return `Response ${error.status}${error.url ? ` at ${error.url}` : ""}`;
  }
  if (error instanceof Error) return error.message;
  if (typeof error === "string") return error;
  const { message } = (error ?? {}) as { message?: unknown };
  if (typeof message === "string" && message.length > 0) return message;
  try {
    return JSON.stringify(error)?.slice(0, MAX_SERIALIZED_LENGTH) ?? String(error);
  } catch {
    return String(error);
  }
}

````

## src/lib/page-meta.ts

````ts
export function pageMeta(title: string, description: string) {
  const full = `${title} — Afia Katindo (prototype)`;
  return {
    meta: [
      { title: full },
      { name: "description", content: description },
      { property: "og:title", content: full },
      { property: "og:description", content: description },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  };
}

````

## src/lib/quiz.ts

````ts
// Règle AFIA Academy : le certificat exige au moins 80 % au quiz final.
export const SEUIL_REUSSITE = 80;

export type QuestionQuiz = {
  id: string;
  enonce: string;
  choix: string[];
  bonneReponse: number;
  explication: string;
};

export type ResultatQuiz = {
  score: number;
  total: number;
  pourcentage: number;
  reussi: boolean;
  erreurs: QuestionQuiz[];
};

export function corrigerQuiz(questions: QuestionQuiz[], reponses: Record<string, number>): ResultatQuiz {
  const erreurs = questions.filter((q) => reponses[q.id] !== q.bonneReponse);
  const total = questions.length;
  const score = total - erreurs.length;
  const pourcentage = total === 0 ? 0 : Math.round((score / total) * 100);
  return { score, total, pourcentage, reussi: total > 0 && pourcentage >= SEUIL_REUSSITE, erreurs };
}

// Quiz de démonstration (contenu pédagogique fictif, non clinique).
export const QUIZ_DEMO: QuestionQuiz[] = [
  { id: "q1", enonce: "Face à un jeune qui a consommé du « Supu », quelle est la première attitude ?", choix: ["Le juger publiquement", "L'écouter sans juger et l'orienter vers le centre", "L'ignorer"], bonneReponse: 1, explication: "L'écoute bienveillante et l'orientation vers le personnel qualifié créent la confiance." },
  { id: "q2", enonce: "Qui accueille les adolescentes enceintes la nuit à Katindo ?", choix: ["Les Mamans Relais", "Personne", "La police"], bonneReponse: 0, explication: "Le réseau des 15 Mamans Relais assure cet accueil de proximité." },
  { id: "q3", enonce: "Un témoignage de jeune mère peut être partagé…", choix: ["Sans demander son avis", "Uniquement avec son consentement éclairé", "Sur les réseaux sociaux librement"], bonneReponse: 1, explication: "Le consentement éclairé protège la dignité et la sécurité de la personne." },
  { id: "q4", enonce: "Un signalement PSEA doit être transmis…", choix: ["À tout le personnel", "Uniquement aux points focaux désignés", "À la famille"], bonneReponse: 1, explication: "La confidentialité impose un circuit fermé vers les points focaux." },
  { id: "q5", enonce: "Pour dialoguer avec un adolescent, le parent doit…", choix: ["Imposer sans expliquer", "Écouter, expliquer et respecter", "Éviter le sujet"], bonneReponse: 1, explication: "Le dialogue respectueux renforce le lien parent-adolescent." },
];

````

## src/lib/tuteur.functions.ts

````ts
import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";

// Tuteur Agora : feedback pédagogique uniquement, jamais de conseil médical.
const Entree = z.object({
  module: z.string().max(200),
  pourcentage: z.number().min(0).max(100),
  erreurs: z.array(z.object({ enonce: z.string().max(500), explication: z.string().max(500) })).max(20),
});

export const obtenirFeedbackTuteur = createServerFn({ method: "POST" })
  .inputValidator((d) => Entree.parse(d))
  .handler(async ({ data }): Promise<{ texte: string | null; erreur: string | null }> => {
    const cle = process.env["LOVABLE_API_KEY"];
    if (!cle) return { texte: null, erreur: "Tuteur indisponible pour le moment." };
    const points = data.erreurs.map((e) => `- ${e.enonce} (repère : ${e.explication})`).join("\n") || "Aucune erreur.";
    try {
      const rep = await fetch("https://ai.gateway.lovable.dev/v1/chat/completions", {
        method: "POST",
        headers: { Authorization: `Bearer ${cle}`, "Content-Type": "application/json" },
        body: JSON.stringify({
          model: "google/gemini-3-flash-preview",
          messages: [
            { role: "system", content: "Tu es le tuteur bienveillant de l'Agora Afia Katindo (Goma). Réponds en français simple, 120 mots maximum. Appuie-toi uniquement sur les repères fournis. Ne donne aucun diagnostic, traitement ni conseil médical. Encourage l'apprenant." },
            { role: "user", content: `Module : ${data.module}\nScore : ${data.pourcentage} % (seuil 80 %)\nPoints à revoir :\n${points}` },
          ],
        }),
      });
      if (rep.status === 429) return { texte: null, erreur: "Trop de demandes, réessayez dans un instant." };
      if (rep.status === 402) return { texte: null, erreur: "Crédits IA épuisés pour l'espace de travail." };
      if (!rep.ok) { console.error("Tuteur IA", rep.status); return { texte: null, erreur: "Tuteur indisponible pour le moment." }; }
      const json = (await rep.json()) as { choices?: { message?: { content?: string } }[] };
      return { texte: json.choices?.[0]?.message?.content ?? null, erreur: null };
    } catch (e) {
      console.error("Tuteur IA", e);
      return { texte: null, erreur: "Connexion impossible : les explications ci-dessus restent valables." };
    }
  });

````

## src/lib/utils.ts

````ts
import { clsx, type ClassValue } from "clsx";
import { twMerge } from "tailwind-merge";

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}

````

## src/routeTree.gen.ts

````ts
/* eslint-disable */

// @ts-nocheck

// noinspection JSUnusedGlobalSymbols

// This file was automatically generated by TanStack Router.
// You should NOT make any changes in this file as it will be overwritten.
// Additionally, you should also exclude this file from your linter and/or formatter to prevent it from being checked or modified.

import { Route as rootRouteImport } from './routes/__root'
import { Route as IndexRouteImport } from './routes/index'
import { Route as AdministrationRouteImport } from './routes/administration'
import { Route as ConsultationsRouteImport } from './routes/consultations'
import { Route as FormationRouteImport } from './routes/formation'
import { Route as LaboratoireRouteImport } from './routes/laboratoire'
import { Route as MaterniteRouteImport } from './routes/maternite'
import { Route as NutritionRouteImport } from './routes/nutrition'
import { Route as PatientsRouteImport } from './routes/patients'
import { Route as PharmacieRouteImport } from './routes/pharmacie'
import { Route as RecoRouteImport } from './routes/reco'
import { Route as SignalementsRouteImport } from './routes/signalements'
import { Route as VaccinationRouteImport } from './routes/vaccination'

const IndexRoute = IndexRouteImport.update({
  id: '/',
  path: '/',
  getParentRoute: () => rootRouteImport,
} as any)
const AdministrationRoute = AdministrationRouteImport.update({
  id: '/administration',
  path: '/administration',
  getParentRoute: () => rootRouteImport,
} as any)
const ConsultationsRoute = ConsultationsRouteImport.update({
  id: '/consultations',
  path: '/consultations',
  getParentRoute: () => rootRouteImport,
} as any)
const FormationRoute = FormationRouteImport.update({
  id: '/formation',
  path: '/formation',
  getParentRoute: () => rootRouteImport,
} as any)
const LaboratoireRoute = LaboratoireRouteImport.update({
  id: '/laboratoire',
  path: '/laboratoire',
  getParentRoute: () => rootRouteImport,
} as any)
const MaterniteRoute = MaterniteRouteImport.update({
  id: '/maternite',
  path: '/maternite',
  getParentRoute: () => rootRouteImport,
} as any)
const NutritionRoute = NutritionRouteImport.update({
  id: '/nutrition',
  path: '/nutrition',
  getParentRoute: () => rootRouteImport,
} as any)
const PatientsRoute = PatientsRouteImport.update({
  id: '/patients',
  path: '/patients',
  getParentRoute: () => rootRouteImport,
} as any)
const PharmacieRoute = PharmacieRouteImport.update({
  id: '/pharmacie',
  path: '/pharmacie',
  getParentRoute: () => rootRouteImport,
} as any)
const RecoRoute = RecoRouteImport.update({
  id: '/reco',
  path: '/reco',
  getParentRoute: () => rootRouteImport,
} as any)
const SignalementsRoute = SignalementsRouteImport.update({
  id: '/signalements',
  path: '/signalements',
  getParentRoute: () => rootRouteImport,
} as any)
const VaccinationRoute = VaccinationRouteImport.update({
  id: '/vaccination',
  path: '/vaccination',
  getParentRoute: () => rootRouteImport,
} as any)

export interface FileRoutesByFullPath {
  '/': typeof IndexRoute
  '/administration': typeof AdministrationRoute
  '/consultations': typeof ConsultationsRoute
  '/formation': typeof FormationRoute
  '/laboratoire': typeof LaboratoireRoute
  '/maternite': typeof MaterniteRoute
  '/nutrition': typeof NutritionRoute
  '/patients': typeof PatientsRoute
  '/pharmacie': typeof PharmacieRoute
  '/reco': typeof RecoRoute
  '/signalements': typeof SignalementsRoute
  '/vaccination': typeof VaccinationRoute
}
export interface FileRoutesByTo {
  '/': typeof IndexRoute
  '/administration': typeof AdministrationRoute
  '/consultations': typeof ConsultationsRoute
  '/formation': typeof FormationRoute
  '/laboratoire': typeof LaboratoireRoute
  '/maternite': typeof MaterniteRoute
  '/nutrition': typeof NutritionRoute
  '/patients': typeof PatientsRoute
  '/pharmacie': typeof PharmacieRoute
  '/reco': typeof RecoRoute
  '/signalements': typeof SignalementsRoute
  '/vaccination': typeof VaccinationRoute
}
export interface FileRoutesById {
  __root__: typeof rootRouteImport
  '/': typeof IndexRoute
  '/administration': typeof AdministrationRoute
  '/consultations': typeof ConsultationsRoute
  '/formation': typeof FormationRoute
  '/laboratoire': typeof LaboratoireRoute
  '/maternite': typeof MaterniteRoute
  '/nutrition': typeof NutritionRoute
  '/patients': typeof PatientsRoute
  '/pharmacie': typeof PharmacieRoute
  '/reco': typeof RecoRoute
  '/signalements': typeof SignalementsRoute
  '/vaccination': typeof VaccinationRoute
}
export interface FileRouteTypes {
  fileRoutesByFullPath: FileRoutesByFullPath
  fullPaths:
    | '/'
    | '/administration'
    | '/consultations'
    | '/formation'
    | '/laboratoire'
    | '/maternite'
    | '/nutrition'
    | '/patients'
    | '/pharmacie'
    | '/reco'
    | '/signalements'
    | '/vaccination'
  fileRoutesByTo: FileRoutesByTo
  to:
    | '/'
    | '/administration'
    | '/consultations'
    | '/formation'
    | '/laboratoire'
    | '/maternite'
    | '/nutrition'
    | '/patients'
    | '/pharmacie'
    | '/reco'
    | '/signalements'
    | '/vaccination'
  id:
    | '__root__'
    | '/'
    | '/administration'
    | '/consultations'
    | '/formation'
    | '/laboratoire'
    | '/maternite'
    | '/nutrition'
    | '/patients'
    | '/pharmacie'
    | '/reco'
    | '/signalements'
    | '/vaccination'
  fileRoutesById: FileRoutesById
}
export interface RootRouteChildren {
  IndexRoute: typeof IndexRoute
  AdministrationRoute: typeof AdministrationRoute
  ConsultationsRoute: typeof ConsultationsRoute
  FormationRoute: typeof FormationRoute
  LaboratoireRoute: typeof LaboratoireRoute
  MaterniteRoute: typeof MaterniteRoute
  NutritionRoute: typeof NutritionRoute
  PatientsRoute: typeof PatientsRoute
  PharmacieRoute: typeof PharmacieRoute
  RecoRoute: typeof RecoRoute
  SignalementsRoute: typeof SignalementsRoute
  VaccinationRoute: typeof VaccinationRoute
}

declare module '@tanstack/react-router' {
  interface FileRoutesByPath {
    '/': {
      id: '/'
      path: '/'
      fullPath: '/'
      preLoaderRoute: typeof IndexRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/administration': {
      id: '/administration'
      path: '/administration'
      fullPath: '/administration'
      preLoaderRoute: typeof AdministrationRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/consultations': {
      id: '/consultations'
      path: '/consultations'
      fullPath: '/consultations'
      preLoaderRoute: typeof ConsultationsRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/formation': {
      id: '/formation'
      path: '/formation'
      fullPath: '/formation'
      preLoaderRoute: typeof FormationRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/laboratoire': {
      id: '/laboratoire'
      path: '/laboratoire'
      fullPath: '/laboratoire'
      preLoaderRoute: typeof LaboratoireRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/maternite': {
      id: '/maternite'
      path: '/maternite'
      fullPath: '/maternite'
      preLoaderRoute: typeof MaterniteRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/nutrition': {
      id: '/nutrition'
      path: '/nutrition'
      fullPath: '/nutrition'
      preLoaderRoute: typeof NutritionRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/patients': {
      id: '/patients'
      path: '/patients'
      fullPath: '/patients'
      preLoaderRoute: typeof PatientsRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/pharmacie': {
      id: '/pharmacie'
      path: '/pharmacie'
      fullPath: '/pharmacie'
      preLoaderRoute: typeof PharmacieRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/reco': {
      id: '/reco'
      path: '/reco'
      fullPath: '/reco'
      preLoaderRoute: typeof RecoRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/signalements': {
      id: '/signalements'
      path: '/signalements'
      fullPath: '/signalements'
      preLoaderRoute: typeof SignalementsRouteImport
      parentRoute: typeof rootRouteImport
    }
    '/vaccination': {
      id: '/vaccination'
      path: '/vaccination'
      fullPath: '/vaccination'
      preLoaderRoute: typeof VaccinationRouteImport
      parentRoute: typeof rootRouteImport
    }
  }
}

const rootRouteChildren: RootRouteChildren = {
  IndexRoute: IndexRoute,
  AdministrationRoute: AdministrationRoute,
  ConsultationsRoute: ConsultationsRoute,
  FormationRoute: FormationRoute,
  LaboratoireRoute: LaboratoireRoute,
  MaterniteRoute: MaterniteRoute,
  NutritionRoute: NutritionRoute,
  PatientsRoute: PatientsRoute,
  PharmacieRoute: PharmacieRoute,
  RecoRoute: RecoRoute,
  SignalementsRoute: SignalementsRoute,
  VaccinationRoute: VaccinationRoute,
}
export const routeTree = rootRouteImport
  ._addFileChildren(rootRouteChildren)
  ._addFileTypes<FileRouteTypes>()

import type { getRouter } from './router.tsx'
import type { startInstance } from './start.ts'
declare module '@tanstack/react-start' {
  interface Register {
    ssr: true
    router: Awaited<ReturnType<typeof getRouter>>
    config: Awaited<ReturnType<typeof startInstance.getOptions>>
  }
}

````

## src/router.tsx

````tsx
import { QueryClient } from "@tanstack/react-query";
import { createRouter } from "@tanstack/react-router";
import { routeTree } from "./routeTree.gen";

export const getRouter = () => {
  // One client per request: a module-level QueryClient leaks cached data between SSR requests.
  const queryClient = new QueryClient();

  const router = createRouter({
    routeTree,
    context: { queryClient },
    scrollRestoration: true,
    // Lets Query own freshness; set caching defaults on the QueryClient, not the router.
    defaultPreloadStaleTime: 0,
  });

  return router;
};

````

## src/routes/README.md

````md
# Routes

TanStack Start uses **file-based routing**. Every `.tsx` file in this directory
defines a route. Do **not** create `src/pages/`, `src/routes/_app/index.tsx`, or
`app/layout.tsx` — those are Next.js / Remix conventions. The only root layout
is `src/routes/__root.tsx`.

## Conventions

| File | URL |
| --- | --- |
| `index.tsx` | `/` |
| `about.tsx` | `/about` |
| `users/index.tsx` | `/users` |
| `users/$id.tsx` | `/users/:id` (dynamic — bare `$`, no curly braces) |
| `posts/{-$category}.tsx` | `/posts/:category?` (optional segment) |
| `files/$.tsx` | `/files/*` (splat — read via `_splat` param, never `*`) |
| `_layout.tsx` | layout route (renders children via `<Outlet />`) |
| `__root.tsx` | app shell — wraps every page; preserve `<Outlet />` |

`routeTree.gen.ts` is auto-generated. Don't edit it by hand.

````

## src/routes/__root.tsx

````tsx
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import {
  Outlet,
  Link,
  createRootRouteWithContext,
  useRouter,
  HeadContent,
  Scripts,
  type ErrorComponentProps,
} from "@tanstack/react-router";
import { useEffect, type ReactNode } from "react";

import appCss from "../styles.css?url";
import { DemoProvider } from "../lib/demo-context";
import { AppShell } from "../components/demo/app-shell";
import { Toaster } from "../components/ui/sonner";
import { reportLovableError } from "../lib/lovable-error-reporting";

function NotFoundComponent() {
  return (
    <div className="flex min-h-screen items-center justify-center bg-background px-4">
      <div className="max-w-md text-center">
        <h1 className="text-7xl font-bold text-foreground">404</h1>
        <h2 className="mt-4 text-xl font-semibold text-foreground">Page introuvable</h2>
        <p className="mt-2 text-sm text-muted-foreground">
          Cette page n'existe pas dans le prototype.
        </p>
        <div className="mt-6">
          <Link
            to="/"
            className="inline-flex items-center justify-center rounded-md bg-primary px-4 py-2 text-sm font-medium text-primary-foreground transition-colors hover:bg-primary/90"
          >
            Retour à l'accueil
          </Link>
        </div>
      </div>
    </div>
  );
}

function ErrorComponent({ error, reset }: ErrorComponentProps) {
  console.error(error);
  const router = useRouter();
  useEffect(() => {
    reportLovableError(error, { boundary: "tanstack_root_error_component" });
  }, [error]);

  return (
    <div className="flex min-h-screen items-center justify-center bg-background px-4">
      <div className="max-w-md text-center">
        <h1 className="text-xl font-semibold tracking-tight text-foreground">
          La page n'a pas pu s'afficher
        </h1>
        <p className="mt-2 text-sm text-muted-foreground">
          Une erreur est survenue. Réessayez ou revenez à l'accueil.
        </p>
        <div className="mt-6 flex flex-wrap justify-center gap-2">
          <button
            onClick={() => {
              router.invalidate();
              reset();
            }}
            className="inline-flex items-center justify-center rounded-md bg-primary px-4 py-2 text-sm font-medium text-primary-foreground transition-colors hover:bg-primary/90"
          >
            Réessayer
          </button>
          <a
            href="/"
            className="inline-flex items-center justify-center rounded-md border border-input bg-background px-4 py-2 text-sm font-medium text-foreground transition-colors hover:bg-accent"
          >
            Retour à l'accueil
          </a>
        </div>
      </div>
    </div>
  );
}

export const Route = createRootRouteWithContext<{ queryClient: QueryClient }>()({
  head: () => ({
    // Replace these placeholders with the app's name and description when first building the app.
    // Each content route, / included, must still set its own head(). Never add og:image or
    // twitter:image here: every page without its own would inherit the root's preview image.
    meta: [
      { charSet: "utf-8" },
      { name: "viewport", content: "width=device-width, initial-scale=1" },
      { title: "Afia Katindo — Prototype Zéro-Papier" },
      { name: "description", content: "Prototype de démonstration du système de gestion intégré du Centre de Santé Afia Katindo, Goma." },
      { property: "og:title", content: "Afia Katindo — Prototype Zéro-Papier" },
      { property: "og:description", content: "Maquette navigable avec données fictives." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary_large_image" },
    ],
    links: [
      {
        rel: "stylesheet",
        href: appCss,
      },
      { rel: "icon", href: "/favicon.png", type: "image/png" },
      { rel: "preconnect", href: "https://fonts.googleapis.com" },
      { rel: "preconnect", href: "https://fonts.gstatic.com", crossOrigin: "anonymous" },
      {
        rel: "stylesheet",
        href: "https://fonts.googleapis.com/css2?family=Lexend:wght@500;600;700&family=Source+Sans+3:wght@400;600;700&display=swap",
      },
    ],
  }),
  shellComponent: RootShell,
  component: RootComponent,
  notFoundComponent: NotFoundComponent,
  errorComponent: ErrorComponent,
});

function RootShell({ children }: { children: ReactNode }) {
  return (
    <html lang="fr">
      <head>
        <HeadContent />
      </head>
      <body>
        {children}
        <Scripts />
      </body>
    </html>
  );
}

function RootComponent() {
  const { queryClient } = Route.useRouteContext();

  return (
    <QueryClientProvider client={queryClient}>
      {/* Required: nested routes render here. Removing <Outlet /> breaks all child routes. */}
      <DemoProvider>
        <AppShell>
          <Outlet />
        </AppShell>
        <Toaster position="top-center" />
      </DemoProvider>
    </QueryClientProvider>
  );
}

````

## src/routes/administration.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { toast } from "sonner";
import { Check, Minus } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Switch } from "@/components/ui/switch";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import { DataTable, Notice, PageHeader, Panel, RoleGate, td } from "@/components/demo/ui-bits";
import { fieldClass } from "@/components/demo/demo-form-dialog";
import { NAV } from "@/components/demo/app-shell";
import { ACCESS, JOURNAL, ROLES } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/administration")({
  head: () => pageMeta("Administration", "Maquette des rôles, journal d'activité fictif et paramètres généraux."),
  component: () => (
    <RoleGate module="administration">
      <Page />
    </RoleGate>
  ),
});

function Page() {
  return (
    <>
      <PageHeader title="Administration" description="Rôles, journal et paramètres — maquette, aucun compte réel n'est créé." />
      <Notice tone="warning">
        Cette matrice illustre l'interface uniquement. Les permissions réelles devront être imposées côté serveur et en base de données (règles RLS).
      </Notice>
      <Tabs defaultValue="roles">
        <TabsList>
          <TabsTrigger value="roles">Rôles</TabsTrigger>
          <TabsTrigger value="journal">Journal</TabsTrigger>
          <TabsTrigger value="parametres">Paramètres</TabsTrigger>
        </TabsList>
        <TabsContent value="roles">
          <Panel>
            <div className="overflow-x-auto rounded-lg border">
              <table className="w-full min-w-[820px] text-sm">
                <thead className="bg-muted/60 text-xs text-muted-foreground">
                  <tr>
                    <th className="px-3 py-2.5 text-left font-semibold">Module</th>
                    {ROLES.map((r) => <th key={r} className="px-2 py-2.5 font-semibold">{r}</th>)}
                  </tr>
                </thead>
                <tbody className="divide-y">
                  {NAV.map((n) => (
                    <tr key={n.module}>
                      <td className={td + " font-semibold"}>{n.label}</td>
                      {ROLES.map((r) => (
                        <td key={r} className="px-2 py-2.5 text-center">
                          {ACCESS[n.module].includes(r) ? (
                            <Check className="mx-auto h-4 w-4 text-success" aria-label="Accès" />
                          ) : (
                            <Minus className="mx-auto h-4 w-4 text-muted-foreground" aria-label="Pas d'accès" />
                          )}
                        </td>
                      ))}
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </Panel>
        </TabsContent>
        <TabsContent value="journal">
          <Panel>
            <DataTable head={["Heure", "Utilisateur", "Action", "Cible"]}>
              {JOURNAL.map((j, i) => (
                <tr key={i}>
                  <td className={td + " tabular-nums"}>{j.heure}</td>
                  <td className={td}>{j.utilisateur}</td>
                  <td className={td + " font-semibold"}>{j.action}</td>
                  <td className={td}>{j.cible}</td>
                </tr>
              ))}
            </DataTable>
          </Panel>
        </TabsContent>
        <TabsContent value="parametres">
          <Panel className="max-w-xl">
            <form
              className="grid gap-4"
              onSubmit={(e) => {
                e.preventDefault();
                toast.success("Paramètres de démonstration enregistrés", { description: "Rien n'a été modifié durablement." });
              }}
            >
              <label className="grid gap-1">
                <span className="text-xs font-semibold text-muted-foreground">Nom de l'établissement</span>
                <input className={fieldClass} defaultValue="Centre de Santé Afia Katindo" />
              </label>
              <label className="grid gap-1">
                <span className="text-xs font-semibold text-muted-foreground">Localisation</span>
                <input className={fieldClass} defaultValue="Goma, Nord-Kivu, RDC" />
              </label>
              <label className="grid gap-1">
                <span className="text-xs font-semibold text-muted-foreground">Format de date</span>
                <select className={fieldClass} defaultValue="jj/mm/aaaa"><option>jj/mm/aaaa</option></select>
              </label>
              <label className="flex items-center justify-between rounded-md border p-3 text-sm">
                Notifications de stock bas (démo)
                <Switch defaultChecked />
              </label>
              <Button type="submit" className="justify-self-start">Enregistrer la démo</Button>
            </form>
          </Panel>
        </TabsContent>
      </Tabs>
    </>
  );
}

````

## src/routes/consultations.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { EmptyState, Notice, PageHeader, Panel, Pill, RoleGate, SelectFilter, type Tone } from "@/components/demo/ui-bits";
import { fieldClass } from "@/components/demo/demo-form-dialog";
import { useDemo } from "@/lib/demo-context";
import { CONSULTATIONS, type Consultation, type StatutConsult } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/consultations")({
  head: () => pageMeta("Consultations", "File d'attente fictive et notes de démonstration non cliniques."),
  component: () => (
    <RoleGate module="consultations">
      <ConsultationsPage />
    </RoleGate>
  ),
});

const TONE: Record<StatutConsult, Tone> = { "en attente": "warning", "en cours": "info", terminé: "success" };
const NEXT: Record<StatutConsult, StatutConsult | null> = { "en attente": "en cours", "en cours": "terminé", terminé: null };

function ConsultationsPage() {
  const { demoMode } = useDemo();
  const [queue, setQueue] = useState<Consultation[]>(CONSULTATIONS);
  const [statut, setStatut] = useState("");
  const [activeId, setActiveId] = useState<string>("C-02");
  const [notes, setNotes] = useState("");
  const active = queue.find((c) => c.id === activeId);
  const filtered = queue.filter((c) => !statut || c.statut === statut);

  const advance = (id: string) =>
    setQueue((q) =>
      q.map((c) => {
        if (c.id !== id) return c;
        const n = NEXT[c.statut];
        if (n) toast.info(`${c.patient} : ${n}`);
        return n ? { ...c, statut: n } : c;
      }),
    );

  return (
    <>
      <PageHeader title="Consultations" description="File d'attente du jour (fictive) et notes administratives de démonstration." />
      {demoMode && (
        <Notice tone="warning">
          Les notes saisies ici sont non cliniques et ne sont pas conservées. Toute décision médicale relève du personnel qualifié.
        </Notice>
      )}
      <div className="grid gap-6 lg:grid-cols-5">
        <Panel className="lg:col-span-3">
          <div className="mb-4 flex flex-wrap items-center justify-between gap-2">
            <h2 className="text-lg font-semibold">File d'attente</h2>
            <SelectFilter label="Statut" value={statut} onChange={setStatut} options={["en attente", "en cours", "terminé"]} />
          </div>
          {filtered.length === 0 ? (
            <EmptyState title="Aucune consultation avec ce statut" onReset={() => setStatut("")} />
          ) : (
            <ul className="space-y-2">
              {filtered.map((c) => (
                <li
                  key={c.id}
                  className={
                    "flex flex-wrap items-center gap-3 rounded-lg border p-3 " +
                    (c.id === activeId ? "border-teal bg-accent/40" : "bg-card")
                  }
                >
                  <span className="w-12 font-semibold tabular-nums text-muted-foreground">{c.arrivee}</span>
                  <button className="min-w-0 flex-1 text-left" onClick={() => setActiveId(c.id)}>
                    <p className="font-semibold">{c.patient}</p>
                    <p className="text-xs text-muted-foreground">{c.motif}</p>
                  </button>
                  <Pill tone={TONE[c.statut]}>{c.statut}</Pill>
                  {NEXT[c.statut] && (
                    <Button size="sm" variant="outline" onClick={() => advance(c.id)}>
                      {c.statut === "en attente" ? "Démarrer" : "Terminer"}
                    </Button>
                  )}
                </li>
              ))}
            </ul>
          )}
        </Panel>
        <Panel className="lg:col-span-2">
          <h2 className="text-lg font-semibold">Notes de démonstration</h2>
          <p className="mb-3 text-sm text-muted-foreground">
            {active ? `${active.patient} · arrivée ${active.arrivee}` : "Sélectionnez un patient dans la file."}
          </p>
          <form
            className="grid gap-3"
            onSubmit={(e) => {
              e.preventDefault();
              toast.success("Démo enregistrée", { description: "Les notes n'ont pas été conservées." });
              setNotes("");
            }}
          >
            <label className="grid gap-1">
              <span className="text-xs font-semibold text-muted-foreground">Orientation (exemple)</span>
              <select className={fieldClass} defaultValue="">
                <option value="" disabled>
                  Choisir…
                </option>
                <option>Retour à domicile</option>
                <option>Orientation vers un autre service</option>
                <option>Rendez-vous de suivi</option>
              </select>
            </label>
            <label className="grid gap-1">
              <span className="text-xs font-semibold text-muted-foreground">Notes administratives (non cliniques)</span>
              <textarea
                rows={5}
                value={notes}
                onChange={(e) => setNotes(e.target.value)}
                className={fieldClass}
                placeholder="Ex. : patient accompagné, documents remis…"
              />
            </label>
            <Button type="submit" disabled={!active}>
              Enregistrer la démo
            </Button>
          </form>
        </Panel>
      </div>
    </>
  );
}

````

## src/routes/formation.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { useState } from "react";
import { toast } from "sonner";
import { Clock } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Progress } from "@/components/ui/progress";
import { EmptyState, PageHeader, Panel, Pill, SearchInput, SelectFilter } from "@/components/demo/ui-bits";
import { MODULES_FORMATION } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";
import { QuizDialog } from "@/components/demo/quiz-dialog";

export const Route = createFileRoute("/formation")({
  head: () => pageMeta("Agora / Formation", "Catalogue de modules de formation fictifs et progression de démonstration."),
  component: Page,
});

function Page() {
  const [mods, setMods] = useState(MODULES_FORMATION);
  const [q, setQ] = useState("");
  const [cat, setCat] = useState("");
  const cats = [...new Set(MODULES_FORMATION.map((m) => m.categorie))];
  const list = mods.filter((m) => m.titre.toLowerCase().includes(q.toLowerCase()) && (!cat || m.categorie === cat));
  const avg = Math.round(mods.reduce((s, m) => s + m.progression, 0) / mods.length);

  const progress = (id: string) =>
    setMods((ms) =>
      ms.map((m) => {
        if (m.id !== id) return m;
        const p = Math.min(100, m.progression + 25);
        toast.success(p === 100 ? "Module terminé (démo)" : `Progression : ${p} %`);
        return { ...m, progression: p };
      }),
    );

  return (
    <>
      <PageHeader title="Agora / Formation" description="Modules de formation continue (contenus issus des documents du centre, à valider)." />
      <Panel className="mb-4">
        <div className="flex items-center justify-between text-sm"><span className="font-semibold">Progression globale (démo)</span><span>{avg} %</span></div>
        <Progress value={avg} className="mt-2" />
      </Panel>
      <div className="mb-4 flex flex-col gap-2 sm:flex-row">
        <SearchInput value={q} onChange={setQ} placeholder="Rechercher un module" />
        <SelectFilter label="Catégorie" value={cat} onChange={setCat} options={cats} />
      </div>
      {list.length === 0 ? (
        <EmptyState title="Aucun module trouvé" onReset={() => { setQ(""); setCat(""); }} />
      ) : (
        <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-3">
          {list.map((m) => (
            <Panel key={m.id} className="flex flex-col">
              <div className="flex items-center justify-between">
                <Pill tone="teal">{m.categorie}</Pill>
                <span className="flex items-center gap-1 text-xs text-muted-foreground"><Clock className="h-3.5 w-3.5" />{m.duree}</span>
              </div>
              <h2 className="mt-3 font-semibold">{m.titre}</h2>
              <p className="mt-1 flex-1 text-sm text-muted-foreground">{m.objectif}</p>
              <p className="mt-2 text-xs text-muted-foreground">Public : {m.public} · Source : {m.source}</p>
              <Progress value={m.progression} className="mt-4" />
              <div className="mt-3 flex items-center justify-between">
                <span className="text-sm text-muted-foreground">{m.progression} %</span>
                {m.progression === 100 && <QuizDialog titreModule={m.titre} />}
                <Button size="sm" variant={m.progression === 100 ? "outline" : "default"} disabled={m.progression === 100} onClick={() => progress(m.id)}>
                  {m.progression === 0 ? "Commencer" : m.progression === 100 ? "Terminé" : "Continuer"}
                </Button>
              </div>
            </Panel>
          ))}
        </div>
      )}
    </>
  );
}

````

## src/routes/index.tsx

````tsx
import { createFileRoute, Link } from "@tanstack/react-router";
import { Users, Stethoscope, Baby, Syringe, FlaskConical, PackageX, CheckCircle2, Circle } from "lucide-react";
import { useState } from "react";
import { PageHeader, Panel, Pill, Notice } from "@/components/demo/ui-bits";
import { useDemo } from "@/lib/demo-context";
import { CONSULTATIONS, CPN, JOURNAL, LABO, STOCK, VACCINS, daysFromToday } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/")({
  head: () => pageMeta("Tableau de bord", "Indicateurs fictifs du jour, activité récente et tâches à suivre."),
  component: Dashboard,
});

function Dashboard() {
  const { demoMode, role } = useDemo();
  const stockAlerts = STOCK.filter(
    (a) =>
      a.lots.reduce((s, l) => s + l.quantite, 0) < a.seuil || a.lots.some((l) => daysFromToday(l.peremption) <= 30),
  ).length;

  const kpis = [
    { label: "Patients reçus", value: 42, icon: Users, to: "/patients" },
    { label: "Consultations", value: CONSULTATIONS.length + 23, icon: Stethoscope, to: "/consultations" },
    { label: "CPN", value: CPN.length + 4, icon: Baby, to: "/maternite" },
    { label: "Vaccinations", value: VACCINS.length + 11, icon: Syringe, to: "/vaccination" },
    { label: "Examens labo", value: LABO.length + 7, icon: FlaskConical, to: "/laboratoire" },
    { label: "Alertes de stock", value: stockAlerts, icon: PackageX, to: "/pharmacie", alert: true },
  ] as const;

  const [tasks, setTasks] = useState([
    { id: 1, label: "Vérifier les lots proches de péremption", done: false },
    { id: 2, label: "Relancer les rendez-vous CPN manqués", done: false },
    { id: 3, label: "Valider les résultats de laboratoire disponibles", done: true },
    { id: 4, label: "Recevoir le rapport du RECO en retard (Ndosho)", done: false },
  ]);

  return (
    <>
      <PageHeader
        title="Tableau de bord"
        description={`Vue d'ensemble de la journée — indicateurs fictifs. Connecté en tant que « ${role} » (démo).`}
      />
      {demoMode && (
        <Notice>
          Chiffres d'exemple uniquement. Cliquez sur un indicateur pour ouvrir le module correspondant.
        </Notice>
      )}
      <div className="grid grid-cols-2 gap-3 md:grid-cols-3 xl:grid-cols-6">
        {kpis.map((k) => (
          <Link
            key={k.label}
            to={k.to}
            className="group rounded-xl border bg-card p-4 shadow-card transition-colors hover:border-teal"
          >
            <div className="flex items-center justify-between">
              <k.icon className={"h-5 w-5 " + ("alert" in k ? "text-destructive" : "text-teal")} aria-hidden />
              <span className="text-[10px] font-semibold uppercase text-muted-foreground">Aujourd'hui</span>
            </div>
            <p className="mt-3 font-display text-3xl font-semibold">{k.value}</p>
            <p className="text-sm text-muted-foreground group-hover:text-foreground">{k.label}</p>
          </Link>
        ))}
      </div>

      <div className="mt-6 grid gap-6 lg:grid-cols-5">
        <Panel className="lg:col-span-3">
          <h2 className="mb-3 text-lg font-semibold">Activité récente</h2>
          <ul className="divide-y">
            {JOURNAL.map((j, i) => (
              <li key={i} className="flex items-start gap-3 py-2.5 text-sm">
                <span className="w-12 shrink-0 font-semibold tabular-nums text-muted-foreground">{j.heure}</span>
                <div className="min-w-0">
                  <p className="font-semibold">{j.action}</p>
                  <p className="text-muted-foreground">
                    {j.utilisateur} · {j.cible}
                  </p>
                </div>
              </li>
            ))}
          </ul>
        </Panel>
        <Panel className="lg:col-span-2">
          <div className="mb-3 flex items-center justify-between">
            <h2 className="text-lg font-semibold">Tâches à suivre</h2>
            <Pill tone="info">{tasks.filter((t) => !t.done).length} ouvertes</Pill>
          </div>
          <ul className="space-y-1">
            {tasks.map((t) => (
              <li key={t.id}>
                <button
                  onClick={() => setTasks((ts) => ts.map((x) => (x.id === t.id ? { ...x, done: !x.done } : x)))}
                  className="flex w-full items-start gap-3 rounded-md px-2 py-2 text-left text-sm hover:bg-muted"
                  aria-pressed={t.done}
                >
                  {t.done ? (
                    <CheckCircle2 className="mt-0.5 h-4 w-4 shrink-0 text-success" />
                  ) : (
                    <Circle className="mt-0.5 h-4 w-4 shrink-0 text-muted-foreground" />
                  )}
                  <span className={t.done ? "text-muted-foreground line-through" : ""}>{t.label}</span>
                </button>
              </li>
            ))}
          </ul>
          <h3 className="mb-2 mt-5 text-sm font-semibold text-muted-foreground">File de consultation</h3>
          <div className="flex flex-wrap gap-2">
            <Pill tone="warning">{CONSULTATIONS.filter((c) => c.statut === "en attente").length} en attente</Pill>
            <Pill tone="info">{CONSULTATIONS.filter((c) => c.statut === "en cours").length} en cours</Pill>
            <Pill tone="success">{CONSULTATIONS.filter((c) => c.statut === "terminé").length} terminé</Pill>
          </div>
        </Panel>
      </div>
    </>
  );
}

````

## src/routes/laboratoire.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { useState } from "react";
import { toast } from "sonner";
import { FilePlus2 } from "lucide-react";
import { Button } from "@/components/ui/button";
import { DataTable, EmptyState, Notice, PageHeader, Panel, Pill, RoleGate, SearchInput, SelectFilter, td, type Tone } from "@/components/demo/ui-bits";
import { DemoFormDialog } from "@/components/demo/demo-form-dialog";
import { LABO, fmtDate, type StatutLabo } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/laboratoire")({
  head: () => pageMeta("Laboratoire", "Demandes et résultats d'examens fictifs avec statuts."),
  component: () => (
    <RoleGate module="laboratoire">
      <Page />
    </RoleGate>
  ),
});

const STATUTS: StatutLabo[] = ["Demandé", "Prélevé", "En analyse", "Résultat disponible", "Validé"];
const TONE: Record<StatutLabo, Tone> = { Demandé: "neutral", Prélevé: "info", "En analyse": "warning", "Résultat disponible": "teal", Validé: "success" };

function Page() {
  const [rows, setRows] = useState(LABO);
  const [q, setQ] = useState("");
  const [statut, setStatut] = useState("");
  const list = rows.filter(
    (r) => (r.patient + r.id + r.examen).toLowerCase().includes(q.toLowerCase()) && (!statut || r.statut === statut),
  );
  const advance = (id: string) => {
    const row = rows.find((r) => r.id === id);
    if (!row) return;
    const next = STATUTS[STATUTS.indexOf(row.statut) + 1];
    if (!next || row.statut === "Validé") return;
    setRows((rs) => rs.map((r) => r.id === id ? { ...r, statut: next } : r));
    toast.info(`${id} : ${next}`);
  };
  return (
    <>
      <PageHeader
        title="Laboratoire"
        description="Suivi des demandes d'examens (données fictives)."
        actions={
          <DemoFormDialog
            title="Nouvelle demande d'examen (démo)"
            fields={[
              { name: "patient", label: "Patient (fictif)", required: true },
              { name: "examen", label: "Type d'examen", type: "select", options: ["Examen type 1", "Examen type 2", "Examen type 3", "Examen type 4"], required: true },
              { name: "note", label: "Note administrative", type: "textarea" },
            ]}
            trigger={<Button><FilePlus2 className="h-4 w-4" /> Nouvelle demande</Button>}
          />
        }
      />
      <Notice>Aucune valeur de résultat réelle n'est affichée. La validation reste humaine et faite par le personnel du laboratoire.</Notice>
      <Panel>
        <div className="mb-4 flex flex-col gap-2 sm:flex-row">
          <SearchInput value={q} onChange={setQ} placeholder="Rechercher (patient, n°, examen)" />
          <SelectFilter label="Statut" value={statut} onChange={setStatut} options={STATUTS} />
        </div>
        {list.length === 0 ? (
          <EmptyState title="Aucune demande trouvée" onReset={() => { setQ(""); setStatut(""); }} />
        ) : (
          <DataTable head={["N°", "Patient", "Examen", "Demandeur", "Date", "Statut", ""]}>
            {list.map((r) => (
              <tr key={r.id}>
                <td className={td + " font-mono text-xs"}>{r.id}</td>
                <td className={td + " font-semibold"}>{r.patient}</td>
                <td className={td}>{r.examen}</td>
                <td className={td}>{r.demandeur}</td>
                <td className={td}>{fmtDate(r.date)}</td>
                <td className={td}><Pill tone={TONE[r.statut]}>{r.statut}</Pill></td>
                <td className={td + " text-right"}>
                  {r.statut !== "Validé" && (
                    <Button size="sm" variant="outline" onClick={() => advance(r.id)}>Étape suivante</Button>
                  )}
                </td>
              </tr>
            ))}
          </DataTable>
        )}
      </Panel>
    </>
  );
}

````

## src/routes/maternite.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { useState } from "react";
import { CalendarPlus } from "lucide-react";
import { Button } from "@/components/ui/button";
import { DataTable, EmptyState, Notice, PageHeader, Panel, Pill, RoleGate, SearchInput, SelectFilter, td, type Tone } from "@/components/demo/ui-bits";
import { DemoFormDialog } from "@/components/demo/demo-form-dialog";
import { useDemo } from "@/lib/demo-context";
import { CPN, fmtDate } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/maternite")({
  head: () => pageMeta("Maternité et CPN", "Suivi fictif des rendez-vous et visites prénatales."),
  component: () => (
    <RoleGate module="maternite">
      <Page />
    </RoleGate>
  ),
});

const TONE: Record<string, Tone> = { Planifié: "info", Manqué: "danger", "À confirmer": "warning", "Aujourd'hui": "teal" };

function Page() {
  const { demoMode } = useDemo();
  const [q, setQ] = useState("");
  const [statut, setStatut] = useState("");
  const rows = CPN.filter((r) => r.patiente.toLowerCase().includes(q.toLowerCase()) && (!statut || r.statut === statut));
  return (
    <>
      <PageHeader
        title="Maternité et CPN"
        description="Tableau de suivi des visites prénatales (données fictives)."
        actions={
          <DemoFormDialog
            title="Planifier un rendez-vous CPN (démo)"
            fields={[
              { name: "patiente", label: "Patiente (fictive)", required: true },
              { name: "visite", label: "Visite", type: "select", options: ["Visite 1", "Visite 2", "Visite 3", "Visite 4"], required: true },
              { name: "date", label: "Date du rendez-vous", type: "date", required: true },
              { name: "note", label: "Note administrative", type: "textarea" },
            ]}
            trigger={
              <Button>
                <CalendarPlus className="h-4 w-4" /> Planifier un rendez-vous
              </Button>
            }
          />
        }
      />
      {demoMode && <Notice>Aucun calcul médical ni recommandation clinique : les dates sont saisies et confirmées par le personnel.</Notice>}
      <Panel>
        <div className="mb-4 flex flex-col gap-2 sm:flex-row">
          <SearchInput value={q} onChange={setQ} placeholder="Rechercher une patiente" />
          <SelectFilter label="Statut" value={statut} onChange={setStatut} options={Object.keys(TONE)} />
        </div>
        {rows.length === 0 ? (
          <EmptyState title="Aucun suivi trouvé" onReset={() => { setQ(""); setStatut(""); }} />
        ) : (
          <DataTable head={["Patiente", "Visite", "Dernière visite", "Prochain rendez-vous", "Statut"]}>
            {rows.map((r) => (
              <tr key={r.id}>
                <td className={td + " font-semibold"}>{r.patiente}</td>
                <td className={td}>{r.visite}</td>
                <td className={td}>{fmtDate(r.derniere)}</td>
                <td className={td}>{fmtDate(r.prochain)}</td>
                <td className={td}><Pill tone={TONE[r.statut] ?? "neutral"}>{r.statut}</Pill></td>
              </tr>
            ))}
          </DataTable>
        )}
      </Panel>
    </>
  );
}

````

## src/routes/nutrition.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { useState } from "react";
import { Ruler } from "lucide-react";
import { Button } from "@/components/ui/button";
import { DataTable, EmptyState, Notice, PageHeader, Panel, Pill, RoleGate, SearchInput, SelectFilter, td, type Tone } from "@/components/demo/ui-bits";
import { DemoFormDialog } from "@/components/demo/demo-form-dialog";
import { NUTRITION, fmtDate } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/nutrition")({
  head: () => pageMeta("Nutrition", "Liste de suivi nutritionnel fictive, mesures affichées à titre d'exemple."),
  component: () => (
    <RoleGate module="nutrition">
      <Page />
    </RoleGate>
  ),
});

const TONE: Record<string, Tone> = { "Suivi actif": "info", "À revoir": "warning", Clôturé: "neutral" };

function Page() {
  const [q, setQ] = useState("");
  const [suivi, setSuivi] = useState("");
  const rows = NUTRITION.filter((r) => r.enfant.toLowerCase().includes(q.toLowerCase()) && (!suivi || r.suivi === suivi));
  return (
    <>
      <PageHeader
        title="Nutrition"
        description="Suivi des enfants (données fictives)."
        actions={
          <DemoFormDialog
            title="Saisir des mesures (démo)"
            fields={[
              { name: "enfant", label: "Enfant (fictif)", required: true },
              { name: "date", label: "Date", type: "date", required: true },
              { name: "poids", label: "Poids (kg)", type: "number" },
              { name: "taille", label: "Taille (cm)", type: "number" },
              { name: "perimetre", label: "Périmètre brachial (cm)", type: "number" },
            ]}
            trigger={<Button><Ruler className="h-4 w-4" /> Saisir des mesures</Button>}
          />
        }
      />
      <Notice tone="warning">
        Les mesures sont des exemples (« 00,0 »). Aucun seuil ni interprétation n'est appliqué : ils devront être définis et validés par le centre.
      </Notice>
      <Panel>
        <div className="mb-4 flex flex-col gap-2 sm:flex-row">
          <SearchInput value={q} onChange={setQ} placeholder="Rechercher un enfant" />
          <SelectFilter label="Suivi" value={suivi} onChange={setSuivi} options={Object.keys(TONE)} />
        </div>
        {rows.length === 0 ? (
          <EmptyState title="Aucun enfant trouvé" onReset={() => { setQ(""); setSuivi(""); }} />
        ) : (
          <DataTable head={["Enfant", "Âge", "Poids", "Taille", "Périmètre brachial", "Dernière mesure", "Suivi"]}>
            {rows.map((r) => (
              <tr key={r.id}>
                <td className={td + " font-semibold"}>{r.enfant}</td>
                <td className={td}>{r.age}</td>
                <td className={td + " text-muted-foreground"}>{r.poids}</td>
                <td className={td + " text-muted-foreground"}>{r.taille}</td>
                <td className={td + " text-muted-foreground"}>{r.perimetre}</td>
                <td className={td}>{fmtDate(r.date)}</td>
                <td className={td}><Pill tone={TONE[r.suivi] ?? "neutral"}>{r.suivi}</Pill></td>
              </tr>
            ))}
          </DataTable>
        )}
      </Panel>
    </>
  );
}

````

## src/routes/patients.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { useMemo, useState } from "react";
import { UserPlus } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle } from "@/components/ui/dialog";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import { DataTable, EmptyState, Notice, PageHeader, Panel, Pill, RoleGate, SearchInput, SelectFilter, td } from "@/components/demo/ui-bits";
import { DemoFormDialog } from "@/components/demo/demo-form-dialog";
import { useDemo } from "@/lib/demo-context";
import { PATIENTS, QUARTIERS, addDays, fmtDate, type Patient } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/patients")({
  head: () => pageMeta("Patients", "Liste fictive de patients, recherche, filtres et fiche de démonstration."),
  component: () => (
    <RoleGate module="patients">
      <PatientsPage />
    </RoleGate>
  ),
});

const PROGRAMMES = ["Général", "CPN", "Vaccination", "Nutrition"];

function PatientsPage() {
  const { demoMode } = useDemo();
  const [list, setList] = useState<Patient[]>(PATIENTS);
  const [q, setQ] = useState("");
  const [quartier, setQuartier] = useState("");
  const [programme, setProgramme] = useState("");
  const [selected, setSelected] = useState<Patient | null>(null);

  const filtered = useMemo(() => {
    const s = q.trim().toLowerCase();
    return list.filter(
      (p) =>
        (!s || p.nom.toLowerCase().includes(s) || p.id.toLowerCase().includes(s)) &&
        (!quartier || p.quartier === quartier) &&
        (!programme || p.programme === programme),
    );
  }, [list, q, quartier, programme]);

  const reset = () => {
    setQ("");
    setQuartier("");
    setProgramme("");
  };

  return (
    <>
      <PageHeader
        title="Patients"
        description="Registre de démonstration. Aucun patient réel."
        actions={
          <DemoFormDialog
            title="Ajouter un patient (démo)"
            submitLabel="Ajouter à la démo"
            fields={[
              { name: "nom", label: "Nom (fictif)", required: true, placeholder: "Patient Démo …" },
              { name: "sexe", label: "Sexe", type: "select", options: ["F", "M"], required: true },
              { name: "age", label: "Âge", type: "number", required: true },
              { name: "quartier", label: "Quartier", type: "select", options: QUARTIERS, required: true },
              { name: "programme", label: "Programme", type: "select", options: PROGRAMMES, required: true },
              { name: "telephone", label: "Téléphone (fictif)", placeholder: "+243 000 000 000" },
            ]}
            onSubmit={(v) =>
              setList((l) => [
                {
                  id: `DEMO-${String(l.length + 1).padStart(4, "0")}`,
                   nom: v["nom"] ?? "",
                   sexe: v["sexe"] as Patient["sexe"],
                   age: Number(v["age"]) || 0,
                   quartier: v["quartier"] ?? "",
                   telephone: v["telephone"] || "—",
                  derniereVisite: addDays(0),
                   programme: v["programme"] as Patient["programme"],
                },
                ...l,
              ])
            }
            note={<p className="rounded-md bg-muted p-2 text-xs text-muted-foreground">L'ajout est temporaire : il disparaîtra au rechargement de la page.</p>}
            trigger={
              <Button>
                <UserPlus className="h-4 w-4" /> Ajouter un patient
              </Button>
            }
          />
        }
      />
      {demoMode && <Notice>Cliquez sur une ligne pour ouvrir la fiche patient de démonstration.</Notice>}
      <Panel>
        <div className="mb-4 flex flex-col gap-2 sm:flex-row sm:flex-wrap">
          <SearchInput value={q} onChange={setQ} placeholder="Rechercher par nom ou identifiant" />
          <SelectFilter label="Quartier" value={quartier} onChange={setQuartier} options={QUARTIERS} />
          <SelectFilter label="Programme" value={programme} onChange={setProgramme} options={PROGRAMMES} />
          <span className="self-center text-sm text-muted-foreground sm:ml-auto">{filtered.length} résultat(s)</span>
        </div>
        {filtered.length === 0 ? (
          <EmptyState title="Aucun patient ne correspond" hint="Modifiez la recherche ou les filtres." onReset={reset} />
        ) : (
          <DataTable head={["Identifiant", "Nom", "Sexe / Âge", "Quartier", "Programme", "Dernière visite"]}>
            {filtered.map((p) => (
              <tr key={p.id} onClick={() => setSelected(p)} className="cursor-pointer hover:bg-muted/50">
                <td className={td + " font-mono text-xs"}>{p.id}</td>
                <td className={td + " font-semibold"}>
                  <button className="text-left hover:underline" onClick={() => setSelected(p)}>
                    {p.nom}
                  </button>
                </td>
                <td className={td}>
                  {p.sexe} · {p.age} an(s)
                </td>
                <td className={td}>{p.quartier}</td>
                <td className={td}>
                  <Pill tone="teal">{p.programme}</Pill>
                </td>
                <td className={td}>{fmtDate(p.derniereVisite)}</td>
              </tr>
            ))}
          </DataTable>
        )}
      </Panel>
      <PatientSheet patient={selected} onClose={() => setSelected(null)} />
    </>
  );
}

function PatientSheet({ patient, onClose }: { patient: Patient | null; onClose: () => void }) {
  return (
    <Dialog open={!!patient} onOpenChange={(o) => !o && onClose()}>
      <DialogContent className="max-h-[90vh] overflow-y-auto sm:max-w-xl">
        {patient && (
          <>
            <DialogHeader>
              <DialogTitle>{patient.nom}</DialogTitle>
              <DialogDescription>Fiche de démonstration · {patient.id} · données fictives</DialogDescription>
            </DialogHeader>
            <Tabs defaultValue="identite">
              <TabsList className="grid w-full grid-cols-3">
                <TabsTrigger value="identite">Identité</TabsTrigger>
                <TabsTrigger value="visites">Visites</TabsTrigger>
                <TabsTrigger value="historique">Historique</TabsTrigger>
              </TabsList>
              <TabsContent value="identite">
                <dl className="grid grid-cols-2 gap-3 text-sm">
                  {[
                    ["Identifiant", patient.id],
                    ["Sexe", patient.sexe === "F" ? "Féminin" : "Masculin"],
                    ["Âge", `${patient.age} an(s)`],
                    ["Quartier", patient.quartier],
                    ["Téléphone", patient.telephone],
                    ["Programme", patient.programme],
                  ].map(([k, v]) => (
                    <div key={k} className="rounded-md bg-muted/60 p-2.5">
                      <dt className="text-xs text-muted-foreground">{k}</dt>
                      <dd className="font-semibold">{v}</dd>
                    </div>
                  ))}
                </dl>
              </TabsContent>
              <TabsContent value="visites">
                <ul className="divide-y text-sm">
                  {[0, -14, -45].map((d, i) => (
                    <li key={d} className="flex justify-between py-2">
                      <span>{i === 0 ? "Visite du jour (démo)" : `Visite de suivi ${i} (démo)`}</span>
                      <span className="text-muted-foreground">{fmtDate(addDays(d))}</span>
                    </li>
                  ))}
                </ul>
              </TabsContent>
              <TabsContent value="historique">
                <ul className="space-y-2 text-sm">
                  <li className="rounded-md border p-2.5">Dossier créé (démo) — {fmtDate(addDays(-90))}</li>
                  <li className="rounded-md border p-2.5">Inscription au programme {patient.programme} (démo)</li>
                  <li className="rounded-md border p-2.5">Dernière visite — {fmtDate(patient.derniereVisite)}</li>
                </ul>
                <p className="mt-3 text-xs text-muted-foreground">Aucune information clinique réelle n'est affichée.</p>
              </TabsContent>
            </Tabs>
          </>
        )}
      </DialogContent>
    </Dialog>
  );
}

````

## src/routes/pharmacie.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { useState } from "react";
import { PackageMinus, TriangleAlert, CalendarClock } from "lucide-react";
import { Button } from "@/components/ui/button";
import { EmptyState, Notice, PageHeader, Panel, Pill, RoleGate, SearchInput, SelectFilter } from "@/components/demo/ui-bits";
import { DemoFormDialog } from "@/components/demo/demo-form-dialog";
import { STOCK, daysFromToday, fmtDate, type Article } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/pharmacie")({
  head: () => pageMeta("Pharmacie", "Stock fictif, lots, péremptions et exemple du principe FEFO."),
  component: () => (
    <RoleGate module="pharmacie">
      <Page />
    </RoleGate>
  ),
});

const total = (a: Article) => a.lots.reduce((s, l) => s + l.quantite, 0);
const isLow = (a: Article) => total(a) < a.seuil;
const nearExpiry = (a: Article) => a.lots.some((l) => daysFromToday(l.peremption) <= 30);
const FILTRES = ["Stock bas", "Péremption ≤ 30 jours"];

function Page() {
  const [q, setQ] = useState("");
  const [f, setF] = useState("");
  const list = STOCK.filter(
    (a) =>
      a.nom.toLowerCase().includes(q.toLowerCase()) &&
      (!f || (f === "Stock bas" ? isLow(a) : nearExpiry(a))),
  );
  return (
    <>
      <PageHeader
        title="Pharmacie"
        description="Gestion de stock de démonstration (articles fictifs)."
        actions={
          <DemoFormDialog
            title="Sortie de stock (démo)"
            description="Le lot proposé suit le principe FEFO : premier lot à expirer, premier sorti."
            fields={[
              { name: "article", label: "Article", type: "select", options: STOCK.map((a) => a.nom), required: true },
              { name: "quantite", label: "Quantité", type: "number", required: true },
              { name: "motif", label: "Motif administratif", type: "textarea" },
            ]}
            trigger={<Button><PackageMinus className="h-4 w-4" /> Sortie de stock</Button>}
          />
        }
      />
      <Notice>
        Exemple FEFO (« First Expired, First Out ») : les lots sont triés par date de péremption, le premier à sortir est mis en évidence. Ce module ne suggère aucun traitement.
      </Notice>
      <div className="mb-4 grid gap-3 sm:grid-cols-2">
        <Panel className="flex items-center gap-3">
          <TriangleAlert className="h-6 w-6 text-destructive" />
          <div><p className="font-display text-2xl font-semibold">{STOCK.filter(isLow).length}</p><p className="text-sm text-muted-foreground">articles sous le seuil</p></div>
        </Panel>
        <Panel className="flex items-center gap-3">
          <CalendarClock className="h-6 w-6 text-warning" />
          <div><p className="font-display text-2xl font-semibold">{STOCK.filter(nearExpiry).length}</p><p className="text-sm text-muted-foreground">articles avec un lot ≤ 30 jours ou périmé</p></div>
        </Panel>
      </div>
      <Panel>
        <div className="mb-4 flex flex-col gap-2 sm:flex-row">
          <SearchInput value={q} onChange={setQ} placeholder="Rechercher un article" />
          <SelectFilter label="Alerte" value={f} onChange={setF} options={FILTRES} />
        </div>
        {list.length === 0 ? (
          <EmptyState title="Aucun article trouvé" onReset={() => { setQ(""); setF(""); }} />
        ) : (
          <div className="grid gap-4 md:grid-cols-2">
            {list.map((a) => {
              const lots = [...a.lots].sort((x, y) => x.peremption.localeCompare(y.peremption));
              const firstValid = lots.find((l) => daysFromToday(l.peremption) >= 0);
              return (
                <article key={a.id} className="rounded-lg border p-4">
                  <div className="flex flex-wrap items-center gap-2">
                    <h3 className="flex-1 font-semibold">{a.nom}</h3>
                    {isLow(a) && <Pill tone="danger">Stock bas</Pill>}
                    {nearExpiry(a) && <Pill tone="warning">Péremption proche</Pill>}
                  </div>
                  <p className="text-sm text-muted-foreground">
                    Total : {total(a)} {a.unite} · Seuil : {a.seuil}
                  </p>
                  <ul className="mt-3 space-y-1.5 text-sm">
                    {lots.map((l) => {
                      const d = daysFromToday(l.peremption);
                      const fefo = l === firstValid;
                      return (
                        <li key={l.lot} className={"flex flex-wrap items-center gap-2 rounded-md px-2 py-1.5 " + (fefo ? "bg-accent" : "bg-muted/50")}>
                          <span className="font-mono text-xs">{l.lot}</span>
                          <span className="flex-1">{l.quantite} {a.unite}</span>
                          <span className="text-xs text-muted-foreground">exp. {fmtDate(l.peremption)}</span>
                          {d < 0 ? <Pill tone="danger">Périmé — à isoler</Pill> : d <= 30 ? <Pill tone="warning">{d} j</Pill> : null}
                          {fefo && <Pill tone="teal">Sortir en premier</Pill>}
                        </li>
                      );
                    })}
                  </ul>
                </article>
              );
            })}
          </div>
        )}
      </Panel>
    </>
  );
}

````

## src/routes/reco.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { useState } from "react";
import { HousePlus } from "lucide-react";
import { Button } from "@/components/ui/button";
import { DataTable, EmptyState, PageHeader, Panel, Pill, RoleGate, SelectFilter, td, type Tone } from "@/components/demo/ui-bits";
import { DemoFormDialog } from "@/components/demo/demo-form-dialog";
import { QUARTIERS, RECO, fmtDate } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/reco")({
  head: () => pageMeta("RECO", "Suivi fictif des visites communautaires et des références."),
  component: () => (
    <RoleGate module="reco">
      <Page />
    </RoleGate>
  ),
});

const TONE: Record<string, Tone> = { "Rapport reçu": "success", "Référence à suivre": "warning", "Rapport en retard": "danger" };

function Page() {
  const [quartier, setQuartier] = useState("");
  const [statut, setStatut] = useState("");
  const rows = RECO.filter((r) => (!quartier || r.quartier === quartier) && (!statut || r.statut === statut));
  return (
    <>
      <PageHeader
        title="RECO — Relais communautaires"
        description="Visites à domicile et références vers le centre (données fictives)."
        actions={
          <DemoFormDialog
            title="Rapport de visite (démo)"
            fields={[
              { name: "agent", label: "RECO", type: "select", options: RECO.map((r) => r.agent), required: true },
              { name: "quartier", label: "Quartier", type: "select", options: QUARTIERS, required: true },
              { name: "menages", label: "Ménages visités", type: "number" },
              { name: "references", label: "Références vers le centre", type: "number" },
              { name: "note", label: "Observations administratives", type: "textarea" },
            ]}
            trigger={<Button><HousePlus className="h-4 w-4" /> Nouveau rapport</Button>}
          />
        }
      />
      <div className="mb-4 grid grid-cols-3 gap-3">
        {[
          ["Ménages visités", RECO.reduce((s, r) => s + r.menages, 0)],
          ["Références", RECO.reduce((s, r) => s + r.references, 0)],
          ["RECO actifs", RECO.length],
        ].map(([l, v]) => (
          <Panel key={l}><p className="font-display text-2xl font-semibold">{v}</p><p className="text-sm text-muted-foreground">{l}</p></Panel>
        ))}
      </div>
      <Panel>
        <div className="mb-4 flex flex-col gap-2 sm:flex-row">
          <SelectFilter label="Quartier" value={quartier} onChange={setQuartier} options={QUARTIERS} />
          <SelectFilter label="Statut" value={statut} onChange={setStatut} options={Object.keys(TONE)} />
        </div>
        {rows.length === 0 ? (
          <EmptyState title="Aucun rapport pour ces filtres" onReset={() => { setQuartier(""); setStatut(""); }} />
        ) : (
          <DataTable head={["RECO", "Quartier", "Ménages", "Références", "Dernier rapport", "Statut"]}>
            {rows.map((r) => (
              <tr key={r.id}>
                <td className={td + " font-semibold"}>{r.agent}</td>
                <td className={td}>{r.quartier}</td>
                <td className={td}>{r.menages}</td>
                <td className={td}>{r.references}</td>
                <td className={td}>{fmtDate(r.date)}</td>
                <td className={td}><Pill tone={TONE[r.statut] ?? "neutral"}>{r.statut}</Pill></td>
              </tr>
            ))}
          </DataTable>
        )}
      </Panel>
    </>
  );
}

````

## src/routes/signalements.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { ShieldAlert, Lock } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Notice, PageHeader, Panel, Pill, RoleGate } from "@/components/demo/ui-bits";
import { DemoFormDialog } from "@/components/demo/demo-form-dialog";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/signalements")({
  head: () => pageMeta("Signalements / PSEA", "Maquette prudente d'un espace de signalement confidentiel, sans collecte réelle."),
  component: () => (
    <RoleGate module="signalements">
      <Page />
    </RoleGate>
  ),
});

function Page() {
  return (
    <>
      <PageHeader
        title="Signalements / PSEA"
        description="Protection contre l'exploitation et les abus sexuels — maquette d'écran."
        actions={
          <DemoFormDialog
            title="Formulaire de signalement (démonstration)"
            description="Ce formulaire ne transmet et ne conserve rien. Ne saisissez aucune information réelle."
            submitLabel="Simuler l'envoi"
            note={
              <p className="rounded-md bg-danger-soft p-2.5 text-xs font-semibold text-destructive">
                Démonstration uniquement : pour un vrai signalement, utilisez les canaux officiels définis par le centre.
              </p>
            }
            fields={[
              { name: "type", label: "Catégorie (exemple)", type: "select", options: ["Catégorie A", "Catégorie B", "Autre"] },
              { name: "anonyme", label: "Signalement anonyme", type: "select", options: ["Oui", "Non"] },
              { name: "texte", label: "Description (texte fictif uniquement)", type: "textarea" },
            ]}
            trigger={<Button><ShieldAlert className="h-4 w-4" /> Formulaire de démonstration</Button>}
          />
        }
      />
      <Notice tone="warning">
        Accès restreint simulé : seul le rôle « Titulaire » voit cet écran dans la démo. Le système réel exigera un accès strictement limité, un chiffrement et une procédure validée — rien de cela n'est implémenté ici.
      </Notice>
      <div className="grid gap-4 md:grid-cols-3">
        {[
          ["Confidentialité", "Les informations ne seront visibles que par les personnes désignées par la procédure du centre."],
          ["Non-représailles", "Toute personne qui signale de bonne foi doit être protégée."],
          ["Orientation", "Les survivants doivent être orientés vers des services adaptés, selon le circuit validé."],
        ].map(([t, d]) => (
          <Panel key={t}>
            <Lock className="mb-2 h-5 w-5 text-teal" />
            <h2 className="font-semibold">{t}</h2>
            <p className="mt-1 text-sm text-muted-foreground">{d}</p>
          </Panel>
        ))}
      </div>
      <Panel className="mt-4">
        <h2 className="mb-2 font-semibold">Registre des signalements</h2>
        <div className="flex flex-col items-center gap-2 rounded-lg border border-dashed bg-muted/40 py-10 text-center">
          <Pill tone="neutral">Aucune donnée</Pill>
          <p className="max-w-md text-sm text-muted-foreground">
            Par prudence, ce prototype n'affiche aucun signalement, même fictif.
          </p>
        </div>
      </Panel>
    </>
  );
}

````

## src/routes/vaccination.tsx

````tsx
import { createFileRoute } from "@tanstack/react-router";
import { useState } from "react";
import { Syringe } from "lucide-react";
import { Button } from "@/components/ui/button";
import { DataTable, EmptyState, Notice, PageHeader, Panel, Pill, RoleGate, SearchInput, SelectFilter, td } from "@/components/demo/ui-bits";
import { DemoFormDialog } from "@/components/demo/demo-form-dialog";
import { VACCINS, daysFromToday, fmtDate } from "@/lib/demo-data";
import { pageMeta } from "@/lib/page-meta";

export const Route = createFileRoute("/vaccination")({
  head: () => pageMeta("Vaccination", "Calendrier de suivi fictif des doses, dates à confirmer par le personnel."),
  component: () => (
    <RoleGate module="vaccination">
      <Page />
    </RoleGate>
  ),
});

function etat(d: number) {
  if (d < 0) return { label: "En retard", tone: "danger" as const };
  if (d === 0) return { label: "Aujourd'hui", tone: "teal" as const };
  if (d <= 7) return { label: "Cette semaine", tone: "warning" as const };
  return { label: "À venir", tone: "info" as const };
}

function Page() {
  const [q, setQ] = useState("");
  const [dose, setDose] = useState("");
  const rows = VACCINS.filter((r) => r.enfant.toLowerCase().includes(q.toLowerCase()) && (!dose || r.dose === dose));
  return (
    <>
      <PageHeader
        title="Vaccination"
        description="Suivi des doses (libellés génériques, données fictives)."
        actions={
          <DemoFormDialog
            title="Enregistrer une dose (démo)"
            fields={[
              { name: "enfant", label: "Enfant (fictif)", required: true },
              { name: "dose", label: "Dose", type: "select", options: ["Dose 1", "Dose 2", "Dose 3", "Dose 4"], required: true },
              { name: "date", label: "Date d'administration", type: "date", required: true },
              { name: "prochaine", label: "Prochaine date (à confirmer)", type: "date" },
            ]}
            trigger={<Button><Syringe className="h-4 w-4" /> Enregistrer une dose</Button>}
          />
        }
      />
      <Notice tone="warning">
        Aucun protocole vaccinal n'est intégré. Les prochaines dates sont indicatives et doivent être confirmées par le personnel qualifié.
      </Notice>
      <Panel>
        <div className="mb-4 flex flex-col gap-2 sm:flex-row">
          <SearchInput value={q} onChange={setQ} placeholder="Rechercher un enfant" />
          <SelectFilter label="Dose" value={dose} onChange={setDose} options={["Dose 1", "Dose 2", "Dose 3"]} />
        </div>
        {rows.length === 0 ? (
          <EmptyState title="Aucune dose trouvée" onReset={() => { setQ(""); setDose(""); }} />
        ) : (
          <DataTable head={["Enfant", "Antigène", "Dose", "Dernière dose", "Prochaine date (à confirmer)", "État"]}>
            {rows.map((r) => {
              const e = etat(daysFromToday(r.prochaine));
              return (
                <tr key={r.id}>
                  <td className={td + " font-semibold"}>{r.enfant}</td>
                  <td className={td}>{r.antigene}</td>
                  <td className={td}>{r.dose}</td>
                  <td className={td}>{fmtDate(r.faite)}</td>
                  <td className={td}>{fmtDate(r.prochaine)}</td>
                  <td className={td}><Pill tone={e.tone}>{e.label}</Pill></td>
                </tr>
              );
            })}
          </DataTable>
        )}
      </Panel>
    </>
  );
}

````

## src/server.ts

````ts
import "./lib/error-capture";

import { consumeLastCapturedError } from "./lib/error-capture";
import { renderErrorPage } from "./lib/error-page";

type ServerEntry = {
  fetch: (request: Request, env: unknown, ctx: unknown) => Promise<Response> | Response;
};

let serverEntryPromise: Promise<ServerEntry> | undefined;

async function getServerEntry(): Promise<ServerEntry> {
  if (!serverEntryPromise) {
    serverEntryPromise = import("@tanstack/react-start/server-entry").then(
      (m) => (m.default ?? m) as ServerEntry,
    );
  }
  return serverEntryPromise;
}

// h3 swallows in-handler throws into a normal 500 Response with body
// {"unhandled":true,"message":"HTTPError"} — try/catch alone never fires for those.
async function normalizeCatastrophicSsrResponse(response: Response): Promise<Response> {
  if (response.status < 500) return response;
  const contentType = response.headers.get("content-type") ?? "";
  if (!contentType.includes("application/json")) return response;

  const body = await response.clone().text();
  if (!isH3SwallowedErrorBody(body)) return response;

  console.error(consumeLastCapturedError() ?? new Error(`h3 swallowed SSR error: ${body}`));
  return new Response(renderErrorPage(), {
    status: 500,
    headers: { "content-type": "text/html; charset=utf-8" },
  });
}

function isH3SwallowedErrorBody(body: string): boolean {
  try {
    const payload = JSON.parse(body) as { unhandled?: unknown; message?: unknown };
    return payload.unhandled === true && payload.message === "HTTPError";
  } catch {
    return false;
  }
}

// Hosting compresses every response at the edge. Never compress a body (gzip, brotli,
// CompressionStream) or set content-encoding here or in a server route: the body gets encoded
// twice and renders garbled.
export default {
  async fetch(request: Request, env: unknown, ctx: unknown) {
    try {
      const handler = await getServerEntry();
      const response = await handler.fetch(request, env, ctx);
      return await normalizeCatastrophicSsrResponse(response);
    } catch (error) {
      console.error(error);
      return new Response(renderErrorPage(), {
        status: 500,
        headers: { "content-type": "text/html; charset=utf-8" },
      });
    }
  },
};

````

## src/start.ts

````ts
import { createStart, createCsrfMiddleware, createMiddleware } from "@tanstack/react-start";

import { renderErrorPage } from "./lib/error-page";
import { attachSupabaseAuth } from "@/integrations/supabase/auth-attacher";

const errorMiddleware = createMiddleware().server(async ({ next }) => {
  try {
    return await next();
  } catch (error) {
    if (error != null && typeof error === "object" && "statusCode" in error) {
      throw error;
    }
    console.error(error);
    return new Response(renderErrorPage(), {
      status: 500,
      headers: { "content-type": "text/html; charset=utf-8" },
    });
  }
});

// Start installs this automatically when src/start.ts is absent; defining the
// file opts out, so re-add it explicitly to keep server functions protected
// from cross-site requests.
const csrfMiddleware = createCsrfMiddleware({
  filter: (ctx) => ctx.handlerType === "serverFn",
});

// requestMiddleware runs on every request; functionMiddleware only on server functions, where
// client sendContext is unvalidated input. Append to these arrays, never replace them.
// Enabling Lovable Cloud adds functionMiddleware: [attachSupabaseAuth], the bearer token that
// requireSupabaseAuth server functions need. Add it by hand only if Lovable Cloud or a
// user-managed Supabase project is connected, no middleware here sets Authorization, and the
// project did not intentionally replace it.
export const startInstance = createStart(() => ({
  functionMiddleware: [attachSupabaseAuth],
  requestMiddleware: [errorMiddleware, csrfMiddleware],
}));

````

## src/styles.css

````css
/*
 * Tailwind v4 entry: config lives here, with no tailwind.config.js or PostCSS plugin.
 * - Keep every @import in this top block, above @theme and the rest of the file. Install an
 *   npm package before @importing its CSS. Never @import a remote URL (web fonts, CDN CSS): the
 *   build resolves @import from the filesystem. Load those with a <link> in the head() of
 *   src/routes/__root.tsx and name the family in a --font-* token in @theme inline below.
 */
@import "tailwindcss" source(none);
@source "../src";
@import "tw-animate-css";

@custom-variant dark (&:is(.dark *));

/*
 * Design system definition.
 *
 * The design lives in this file: oklch color tokens on the shadcn variables
 * (--background, --foreground, --primary, --secondary, --muted, --accent, ...) plus
 * new tokens as needed, font tokens, and custom styles and animations.
 *
 * The @theme inline block maps CSS custom properties to Tailwind utility
 * classes (e.g. --color-primary -> bg-primary, text-primary).
 *
 * The :root and .dark blocks define the actual color values using oklch.
 * All colors MUST use oklch format.
 *
 * To add a new semantic color:
 * 1. Add the variable to :root (light value) and .dark (dark value)
 * 2. Register it in @theme inline as --color-<name>: var(--<name>)
 */

@theme inline {
  --radius-sm: calc(var(--radius) - 4px);
  --radius-md: calc(var(--radius) - 2px);
  --radius-lg: var(--radius);
  --radius-xl: calc(var(--radius) + 4px);
  --radius-2xl: calc(var(--radius) + 8px);
  --radius-3xl: calc(var(--radius) + 12px);
  --radius-4xl: calc(var(--radius) + 16px);
  --color-background: var(--background);
  --color-foreground: var(--foreground);
  --color-card: var(--card);
  --color-card-foreground: var(--card-foreground);
  --color-popover: var(--popover);
  --color-popover-foreground: var(--popover-foreground);
  --color-primary: var(--primary);
  --color-primary-foreground: var(--primary-foreground);
  --color-secondary: var(--secondary);
  --color-secondary-foreground: var(--secondary-foreground);
  --color-muted: var(--muted);
  --color-muted-foreground: var(--muted-foreground);
  --color-accent: var(--accent);
  --color-accent-foreground: var(--accent-foreground);
  --color-destructive: var(--destructive);
  --color-destructive-foreground: var(--destructive-foreground);
  --color-border: var(--border);
  --color-input: var(--input);
  --color-ring: var(--ring);
  --color-ring-offset-background: var(--background);
  --color-chart-1: var(--chart-1);
  --color-chart-2: var(--chart-2);
  --color-chart-3: var(--chart-3);
  --color-chart-4: var(--chart-4);
  --color-chart-5: var(--chart-5);
  --color-sidebar: var(--sidebar);
  --color-sidebar-foreground: var(--sidebar-foreground);
  --color-sidebar-primary: var(--sidebar-primary);
  --color-sidebar-primary-foreground: var(--sidebar-primary-foreground);
  --color-sidebar-accent: var(--sidebar-accent);
  --color-sidebar-accent-foreground: var(--sidebar-accent-foreground);
  --color-sidebar-border: var(--sidebar-border);
  --color-sidebar-ring: var(--sidebar-ring);
  --color-success: var(--success);
  --color-success-foreground: var(--success-foreground);
  --color-success-soft: var(--success-soft);
  --color-warning: var(--warning);
  --color-warning-soft: var(--warning-soft);
  --color-warning-foreground: var(--warning-foreground);
  --color-danger-soft: var(--danger-soft);
  --color-info-soft: var(--info-soft);
  --color-teal: var(--teal);
  --font-sans: "Source Sans 3", ui-sans-serif, system-ui, sans-serif;
  --font-display: "Lexend", ui-sans-serif, system-ui, sans-serif;
  --shadow-card: var(--shadow-card);
}

:root {
  --radius: 0.625rem;
  --background: oklch(0.975 0.004 240);
  --foreground: oklch(0.24 0.05 255);
  --card: oklch(1 0 0);
  --card-foreground: oklch(0.24 0.05 255);
  --popover: oklch(1 0 0);
  --popover-foreground: oklch(0.24 0.05 255);
  --primary: oklch(0.38 0.11 255);
  --primary-foreground: oklch(0.98 0.005 240);
  --secondary: oklch(0.94 0.02 200);
  --secondary-foreground: oklch(0.3 0.08 240);
  --muted: oklch(0.95 0.006 240);
  --muted-foreground: oklch(0.48 0.03 250);
  --accent: oklch(0.93 0.04 185);
  --accent-foreground: oklch(0.32 0.08 190);
  --destructive: oklch(0.56 0.2 27);
  --destructive-foreground: oklch(0.98 0 0);
  --success: oklch(0.58 0.12 170);
  --success-foreground: oklch(0.98 0.01 170);
  --success-soft: oklch(0.94 0.04 170);
  --warning: oklch(0.72 0.15 70);
  --warning-soft: oklch(0.96 0.05 85);
  --warning-foreground: oklch(0.4 0.09 60);
  --danger-soft: oklch(0.95 0.03 25);
  --info-soft: oklch(0.94 0.03 250);
  --teal: oklch(0.6 0.11 190);
  --border: oklch(0.91 0.01 240);
  --input: oklch(0.89 0.012 240);
  --ring: oklch(0.6 0.11 190);
  --chart-1: oklch(0.38 0.11 255);
  --chart-2: oklch(0.6 0.11 190);
  --chart-3: oklch(0.58 0.12 170);
  --chart-4: oklch(0.72 0.15 70);
  --chart-5: oklch(0.56 0.2 27);
  --sidebar: oklch(0.27 0.08 255);
  --sidebar-foreground: oklch(0.9 0.02 240);
  --sidebar-primary: oklch(0.72 0.12 185);
  --sidebar-primary-foreground: oklch(0.2 0.05 255);
  --sidebar-accent: oklch(0.33 0.08 255);
  --sidebar-accent-foreground: oklch(0.98 0.005 240);
  --sidebar-border: oklch(0.35 0.07 255);
  --sidebar-ring: oklch(0.72 0.12 185);
  --gradient-brand: linear-gradient(135deg, oklch(0.38 0.11 255), oklch(0.6 0.11 190));
  --shadow-card: 0 1px 2px oklch(0.24 0.05 255 / 0.05), 0 4px 16px -8px oklch(0.24 0.05 255 / 0.12);
}

@layer base {
  * {
    border-color: var(--color-border);
  }

  body {
    background-color: var(--color-background);
    color: var(--color-foreground);
  }
}

@utility bg-brand {
  background-image: var(--gradient-brand);
}
@utility shadow-card {
  box-shadow: var(--shadow-card);
}
@layer base {
  h1, h2, h3 { font-family: var(--font-display); letter-spacing: -0.01em; }
}

````

## src/test/app-routing.test.tsx

````tsx
import { QueryClient } from "@tanstack/react-query";
import { createRouter, rootRouteId } from "@tanstack/react-router";
import { describe, expect, it } from "vitest";

import { routeTree } from "@/routeTree.gen";

// Match routes without running loaders or rendering: loaders may need a server or
// network the test run lacks, and jsdom never loads the stylesheets React waits on.
describe("App routing", () => {
  it("matches a page for / instead of falling back to not found", () => {
    const router = createRouter({ routeTree, context: { queryClient: new QueryClient() } });

    const matches = router.matchRoutes("/");

    expect(matches.at(-1)?.routeId).not.toBe(rootRouteId);
  });
});

````

## src/test/demo-flows.test.tsx

````tsx
import { fireEvent, render, screen, within, cleanup } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { DemoProvider } from "@/lib/demo-context";
import { Route as PatientsRoute } from "@/routes/patients";
import { Route as LabRoute } from "@/routes/laboratoire";
import type { ComponentType } from "react";

vi.mock("sonner", () => ({ toast: { success: vi.fn(), info: vi.fn() } }));
afterEach(cleanup);

function renderPage(component: unknown) {
  const Page = component as ComponentType;
  render(<DemoProvider><Page /></DemoProvider>);
}

describe("Demo flows", () => {
  it("adds the submitted patient to the in-memory register", () => {
    renderPage(PatientsRoute.options.component);
    fireEvent.click(screen.getByRole("button", { name: "Ajouter un patient" }));
    const dialog = screen.getByRole("dialog");
    const form = dialog.querySelector("form");
    if (!form) throw new Error("Missing patient form");
    const values = { nom: "Patient Test Temporaire", sexe: "F", age: "27", quartier: "Katindo", programme: "CPN" };
    for (const [name, value] of Object.entries(values)) {
      const field = form.querySelector(`[name="${name}"]`);
      if (!field) throw new Error(`Missing field ${name}`);
      fireEvent.change(field, { target: { value } });
    }
    fireEvent.submit(form);
    const row = screen.getByText("Patient Test Temporaire").closest("tr");
    if (!row) throw new Error("Missing submitted patient");
    expect(within(row).getByText("DEMO-0011")).toBeInTheDocument();
    expect(within(row).getByText("F · 27 an(s)")).toBeInTheDocument();
    expect(within(row).getByText("CPN")).toBeInTheDocument();
  });

  it("advances one laboratory request to the final step without changing other requests", () => {
    renderPage(LabRoute.options.component);
    const row = screen.getByText("L-101").closest("tr");
    if (!row) throw new Error("Missing laboratory request");
    for (const status of ["Prélevé", "En analyse", "Résultat disponible", "Validé"]) {
      fireEvent.click(within(row).getByRole("button", { name: "Étape suivante" }));
      expect(within(row).getByText(status)).toBeInTheDocument();
    }
    expect(within(row).queryByRole("button")).toBeNull();
    const other = screen.getByText("L-102").closest("tr");
    if (!other) throw new Error("Missing second request");
    expect(within(other).getByText("Prélevé")).toBeInTheDocument();
  });
});
````

## src/test/quiz.test.ts

````ts
import { describe, expect, it } from "vitest";
import { corrigerQuiz, QUIZ_DEMO } from "@/lib/quiz";

const toutJuste = Object.fromEntries(QUIZ_DEMO.map((q) => [q.id, q.bonneReponse]));

describe("seuil de réussite 80 %", () => {
  it("4/5 (80 %) réussit", () => {
    expect(corrigerQuiz(QUIZ_DEMO, { ...toutJuste, q1: 99 }).reussi).toBe(true);
  });
  it("3/5 (60 %) échoue", () => {
    expect(corrigerQuiz(QUIZ_DEMO, { ...toutJuste, q1: 99, q2: 99 }).reussi).toBe(false);
  });
});

````

## src/test/setup.ts

````ts
import "@testing-library/jest-dom/vitest";

Object.defineProperty(window, "scrollTo", {
  writable: true,
  value: () => {},
});

Object.defineProperty(window, "matchMedia", {
  writable: true,
  value: (query: string) => ({
    matches: false,
    media: query,
    onchange: null,
    addListener: () => {},
    removeListener: () => {},
    addEventListener: () => {},
    removeEventListener: () => {},
    dispatchEvent: () => {},
  }),
});

````

## supabase/config.toml

````toml
project_id = "ejzbxuqcurqrpwavadpf"
````

## supabase/schema.sql

````sql
-- =====================================================================
-- Centre de Santé Afia Katindo (Goma, RDC) — Schéma de base de données
-- À exécuter une seule fois dans Supabase > SQL Editor.
-- Tables, droits d'accès (GRANT), sécurité par ligne (RLS) et rôles.
-- =====================================================================

-- 1. Rôles applicatifs (stockés dans une table séparée, jamais sur le profil)
create type public.app_role as enum
  ('titulaire','infirmier','maternite','laboratoire','pharmacie','reco','administration');

create table public.user_roles (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  role public.app_role not null,
  unique (user_id, role)
);
grant select on public.user_roles to authenticated;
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

create policy "Lire ses propres rôles" on public.user_roles
  for select to authenticated using (user_id = auth.uid() or public.has_role(auth.uid(),'titulaire'));
create policy "Titulaire gère les rôles" on public.user_roles
  for all to authenticated using (public.has_role(auth.uid(),'titulaire'))
  with check (public.has_role(auth.uid(),'titulaire'));

-- 2. Profils du personnel
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  nom_complet text not null default '',
  fonction text,
  created_at timestamptz not null default now()
);
grant select, insert, update on public.profiles to authenticated;
grant all on public.profiles to service_role;
alter table public.profiles enable row level security;
create policy "Personnel lit les profils" on public.profiles for select to authenticated using (true);
create policy "Modifier son profil" on public.profiles for update to authenticated using (id = auth.uid());
create policy "Créer son profil" on public.profiles for insert to authenticated with check (id = auth.uid());

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, nom_complet)
  values (new.id, coalesce(new.raw_user_meta_data->>'nom_complet', new.email));
  return new;
end $$;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.handle_new_user();

-- Horodatage automatique
create or replace function public.set_updated_at()
returns trigger language plpgsql as $$ begin new.updated_at = now(); return new; end $$;

-- 3. Patients
create table public.patients (
  id uuid primary key default gen_random_uuid(),
  code text unique not null,                -- ex. AK-2026-0001
  nom text not null,
  sexe text not null check (sexe in ('F','M')),
  date_naissance date,
  telephone text,
  quartier text,
  responsable text,
  antecedents text,
  created_by uuid references auth.users(id) default auth.uid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create trigger patients_updated before update on public.patients for each row execute function public.set_updated_at();

-- 4. Consultations
create table public.consultations (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  date_consultation timestamptz not null default now(),
  motif text not null,
  temperature numeric(4,1),
  tension text,
  poids_kg numeric(5,2),
  diagnostic text,
  traitement text,
  statut text not null default 'En attente' check (statut in ('En attente','En cours','Terminée','Référée')),
  soignant_id uuid references auth.users(id) default auth.uid(),
  created_at timestamptz not null default now()
);

-- 5. Maternité (CPN / accouchements)
create table public.maternite_suivis (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  type_visite text not null check (type_visite in ('CPN1','CPN2','CPN3','CPN4','Accouchement','Post-natal')),
  date_visite date not null default current_date,
  semaines_grossesse int,
  date_prevue_accouchement date,
  risque text not null default 'Normal' check (risque in ('Normal','À surveiller','Élevé')),
  observations text,
  created_at timestamptz not null default now()
);

-- 6. Vaccinations
create table public.vaccinations (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  vaccin text not null,
  dose text,
  lot text,
  date_administration date,
  date_prochaine date,
  statut text not null default 'Prévu' check (statut in ('Prévu','Fait','En retard')),
  created_at timestamptz not null default now()
);

-- 7. Nutrition
create table public.nutrition_suivis (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  date_mesure date not null default current_date,
  poids_kg numeric(5,2),
  taille_cm numeric(5,1),
  pb_mm int,                                  -- périmètre brachial (MUAC)
  classification text check (classification in ('Normal','MAM','MAS')),
  prise_en_charge text,
  created_at timestamptz not null default now()
);

-- 8. Laboratoire
create table public.examens_labo (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.patients(id) on delete cascade,
  examen text not null,
  demande_le timestamptz not null default now(),
  statut text not null default 'Demandé' check (statut in ('Demandé','Prélevé','En analyse','Résultat disponible')),
  resultat text,
  urgent boolean not null default false,
  technicien_id uuid references auth.users(id),
  created_at timestamptz not null default now()
);

-- 9. Pharmacie (lots, FEFO, mouvements)
create table public.produits (
  id uuid primary key default gen_random_uuid(),
  nom text not null unique,
  forme text,
  unite text,
  seuil_alerte int not null default 0
);
create table public.lots (
  id uuid primary key default gen_random_uuid(),
  produit_id uuid not null references public.produits(id) on delete cascade,
  numero_lot text not null,
  date_peremption date not null,
  quantite int not null check (quantite >= 0),
  unique (produit_id, numero_lot)
);
create table public.mouvements_stock (
  id uuid primary key default gen_random_uuid(),
  lot_id uuid not null references public.lots(id) on delete cascade,
  type text not null check (type in ('Entrée','Sortie','Ajustement')),
  quantite int not null,
  motif text,
  auteur_id uuid references auth.users(id) default auth.uid(),
  created_at timestamptz not null default now()
);
-- Vue FEFO : lots disponibles triés par date de péremption la plus proche
create view public.v_stock_fefo with (security_invoker = true) as
  select p.nom, p.seuil_alerte, l.numero_lot, l.date_peremption, l.quantite,
         (l.date_peremption - current_date) as jours_avant_peremption
  from public.lots l join public.produits p on p.id = l.produit_id
  where l.quantite > 0
  order by p.nom, l.date_peremption;

-- 10. RECO (relais communautaires)
create table public.reco_visites (
  id uuid primary key default gen_random_uuid(),
  reco_id uuid references auth.users(id) default auth.uid(),
  aire text,
  menage text,
  date_visite date not null default current_date,
  observation text,
  reference_cs boolean not null default false,
  created_at timestamptz not null default now()
);

-- 11. Signalements (surveillance épidémiologique)
create table public.signalements (
  id uuid primary key default gen_random_uuid(),
  maladie text not null,
  nombre_cas int not null default 1,
  aire text,
  date_signalement date not null default current_date,
  statut text not null default 'Nouveau' check (statut in ('Nouveau','En investigation','Clôturé')),
  auteur_id uuid references auth.users(id) default auth.uid(),
  created_at timestamptz not null default now()
);

-- 12. Formation
create table public.formations (
  id uuid primary key default gen_random_uuid(),
  titre text not null,
  description text,
  duree_min int,
  created_at timestamptz not null default now()
);
create table public.formation_progressions (
  user_id uuid not null references auth.users(id) on delete cascade,
  formation_id uuid not null references public.formations(id) on delete cascade,
  progression int not null default 0 check (progression between 0 and 100),
  primary key (user_id, formation_id)
);

-- 13. Journal d'audit
create table public.journal_audit (
  id bigserial primary key,
  user_id uuid references auth.users(id) default auth.uid(),
  action text not null,
  cible text,
  created_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------
-- Droits d'accès (aucun accès anonyme : données médicales)
-- ---------------------------------------------------------------------
do $$
declare t text;
begin
  foreach t in array array['patients','consultations','maternite_suivis','vaccinations',
    'nutrition_suivis','examens_labo','produits','lots','mouvements_stock','reco_visites',
    'signalements','formations','formation_progressions','journal_audit']
  loop
    execute format('grant select, insert, update, delete on public.%I to authenticated', t);
    execute format('grant all on public.%I to service_role', t);
    execute format('alter table public.%I enable row level security', t);
  end loop;
end $$;
grant select on public.v_stock_fefo to authenticated;
grant usage, select on sequence public.journal_audit_id_seq to authenticated;

-- ---------------------------------------------------------------------
-- Politiques RLS par rôle (reprennent la matrice d'accès du prototype)
-- ---------------------------------------------------------------------
create policy "patients_rw" on public.patients for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','infirmier','maternite','laboratoire','administration']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','infirmier','maternite','administration']::public.app_role[]));

create policy "consultations_rw" on public.consultations for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','infirmier']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','infirmier']::public.app_role[]));

create policy "maternite_rw" on public.maternite_suivis for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','maternite','infirmier']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','maternite','infirmier']::public.app_role[]));

create policy "vaccinations_rw" on public.vaccinations for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','infirmier','maternite']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','infirmier','maternite']::public.app_role[]));

create policy "nutrition_rw" on public.nutrition_suivis for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','infirmier','reco']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','infirmier','reco']::public.app_role[]));

create policy "labo_rw" on public.examens_labo for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','laboratoire','infirmier']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','laboratoire','infirmier']::public.app_role[]));

create policy "produits_rw" on public.produits for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','pharmacie']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','pharmacie']::public.app_role[]));
create policy "lots_rw" on public.lots for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','pharmacie']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','pharmacie']::public.app_role[]));
create policy "mouvements_rw" on public.mouvements_stock for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','pharmacie']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','pharmacie']::public.app_role[]));

create policy "reco_rw" on public.reco_visites for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','reco','infirmier']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','reco','infirmier']::public.app_role[]));

create policy "signalements_read" on public.signalements for select to authenticated
  using (public.has_role(auth.uid(),'titulaire'));
create policy "signalements_write" on public.signalements for insert to authenticated
  with check (public.has_any_role(auth.uid(), array['titulaire','reco','infirmier']::public.app_role[]));
create policy "signalements_update" on public.signalements for update to authenticated
  using (public.has_role(auth.uid(),'titulaire'));

create policy "formations_read" on public.formations for select to authenticated using (true);
create policy "formations_admin" on public.formations for all to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','administration']::public.app_role[]))
  with check (public.has_any_role(auth.uid(), array['titulaire','administration']::public.app_role[]));
create policy "progression_own" on public.formation_progressions for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

create policy "audit_insert" on public.journal_audit for insert to authenticated with check (user_id = auth.uid());
create policy "audit_read" on public.journal_audit for select to authenticated
  using (public.has_any_role(auth.uid(), array['titulaire','administration']::public.app_role[]));

````

## supabase/seed.sql

````sql
-- Données FICTIVES de démonstration. Ne jamais charger en production réelle.
insert into public.patients (code, nom, sexe, date_naissance, telephone, quartier) values
  ('AK-2026-0001','Patient Démo A','F','1994-03-12','+243 000 000 001','Katindo'),
  ('AK-2026-0002','Patient Démo B','M','1988-07-30','+243 000 000 002','Himbi'),
  ('AK-2026-0003','Patient Démo C','F','2023-01-05',null,'Mabanga'),
  ('AK-2026-0004','Patient Démo D','M','2021-09-18',null,'Katoyi');

insert into public.produits (nom, forme, unite, seuil_alerte) values
  ('Paracétamol 500 mg','Comprimé','cp',500),
  ('Amoxicilline 250 mg','Gélule','gél',300),
  ('SRO','Sachet','sachet',100),
  ('ATPE (Plumpy''Nut)','Sachet','sachet',150);

insert into public.lots (produit_id, numero_lot, date_peremption, quantite)
select id, 'LOT-PA-01', current_date + 40, 800 from public.produits where nom like 'Paracétamol%'
union all select id, 'LOT-PA-02', current_date + 300, 1200 from public.produits where nom like 'Paracétamol%'
union all select id, 'LOT-AM-01', current_date + 20, 120 from public.produits where nom like 'Amoxicilline%'
union all select id, 'LOT-SRO-01', current_date + 200, 90 from public.produits where nom = 'SRO'
union all select id, 'LOT-ATPE-01', current_date + 150, 400 from public.produits where nom like 'ATPE%';

insert into public.formations (titre, description, duree_min) values
  ('Prise en main du dossier patient','Créer et rechercher un patient',20),
  ('Gestion FEFO en pharmacie','Sortir d''abord le lot qui périme le plus tôt',25),
  ('Surveillance communautaire','Signaler un cas suspect',15);

````

## tsconfig.json

````json
{
  "include": [
    "src/**/*.ts",
    "src/**/*.tsx",
    "vite.config.ts",
    "vitest.config.ts",
    "eslint.config.js"
  ],
  "compilerOptions": {
    "target": "ES2022",
    "jsx": "react-jsx",
    "module": "ESNext",
    "lib": ["ES2022", "DOM", "DOM.Iterable"],
    "types": ["vite/client", "vitest/globals"],

    "moduleResolution": "Bundler",
    "allowImportingTsExtensions": true,
    "verbatimModuleSyntax": false,
    "noEmit": true,

    "skipLibCheck": true,
    "strict": true,
    "noUnusedLocals": false,
    "noUnusedParameters": false,
    "noFallthroughCasesInSwitch": true,
    "noImplicitOverride": true,
    "noImplicitReturns": true,
    "noPropertyAccessFromIndexSignature": true,
    "noUncheckedIndexedAccess": true,
    "exactOptionalPropertyTypes": true,
    "noUncheckedSideEffectImports": true,
    "paths": {
      "@/*": ["./src/*"]
    }
  }
}

````

## vite.config.ts

````ts
// @lovable.dev/vite-tanstack-config already includes the following — do NOT add them manually
// or the app will break with duplicate plugins:
//   - TanStack devtools (dev-only, first), tanstackStart, viteReact, tailwindcss, tsConfigPaths,
//     nitro (build-only using cloudflare as a default target), VITE_* env injection, @ path alias,
//     React/TanStack dedupe, error logger plugins, and sandbox detection (port/host/strictPort).
// Never set ssr.external or resolve.external: the Worker has no runtime module resolution, so
// the build fails. Never add compression (compressPublicAssets, vite-plugin-compression):
// hosting already compresses at the edge.
// You can pass additional config via defineConfig({ vite: { ... }, etc... }) if needed.
import { defineConfig } from "@lovable.dev/vite-tanstack-config";

export default defineConfig({
  tanstackStart: {
    // Redirect TanStack Start's bundled server entry to src/server.ts (our SSR error wrapper).
    // nitro/vite builds from this
    server: { entry: "server" },
  },
});

````

## vitest.config.ts

````ts
import { defineConfig } from "vitest/config";
import react from "@vitejs/plugin-react";
import path from "node:path";

export default defineConfig({
  plugins: [react()],
  test: {
    environment: "jsdom",
    globals: true,
    setupFiles: ["./src/test/setup.ts"],
    include: ["src/**/*.{test,spec}.{ts,tsx}"],
  },
  resolve: {
    alias: { "@": path.resolve(__dirname, "./src") },
  },
});

````

