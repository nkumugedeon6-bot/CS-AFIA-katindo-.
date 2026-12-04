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
