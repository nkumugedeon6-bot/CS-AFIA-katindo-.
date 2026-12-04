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
