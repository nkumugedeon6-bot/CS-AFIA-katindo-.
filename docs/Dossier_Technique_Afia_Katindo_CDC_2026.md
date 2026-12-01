# DOSSIER TECHNIQUE D'INGÉNIERIE & PORTABILITÉ
## Projet : Écosystème Numérique Zéro-Papier – Centre de Santé Afia Katindo
**Référence contractuelle :** CDC-FHM-AK-2026 (Complément Technique - Articles 23 à 47)  
**Date :** 1er Décembre 2026  
**Auteur :** Maître d'Œuvre Numérique (Lovable)  
**Destinataires :** Titulaire du Centre, Coordination Médicale & Technique, Direction du Centre de Santé Afia Katindo

---

### TABLE DES MATIÈRES

1. **Partie VI — Architecture & Portabilité Multi-Écrans (Art. 23-24)**
2. **Partie VII — Hébergement, Portabilité & Déploiement Souverain (Art. 25-28)**
   - Découplage PostgreSQL vs Supabase Cloud
   - Déploiement Docker / Serveur Local / VPS
   - Déploiement Vercel / Netlify
   - Intégration FlutterFlow (Spécifications d'API REST/FHIR)
3. **Partie VIII — Sécurité des Données, PSEA & Incidents (Art. 29-31)**
   - Matrice RLS (Row Level Security)
   - Module de Protection PSEA (Confidentialité et prise en charge)
   - Procédure de gestion et journalisation des incidents
4. **Partie IX — Mode Hors-Ligne & Synchronisation Clinique (Art. 32-33)**
   - File d'attente locale idempotente
   - Protocole anti-écrasement des données cliniques
5. **Partie X & XI — Matrice de Tests, Recette & Homologation (Art. 34-38)**
6. **Partie XII & XIII — Plan de Formation & Maintenance Pérenne (Art. 39-42)**
7. **Partie XIV — Cadre Budgétaire Réaliste & Frais Récurrents (Art. 43-44)**
   - Audit des offres gratuites et limites de dépassement
8. **Partie XV — Inventaire des Fichiers & Propriété Intellectuelle (Art. 45-47)**

---

## 1. PARTIE VI — ARCHITECTURE & PORTABILITÉ MULTI-ÉCRANS (ART. 23-24)

### 1.1 Conception Responsive & PWA
Le système est conçu sur la pile technologique **React 18 / TypeScript / Vite / Tailwind CSS / TanStack Router & Query**, compilable en **Progressive Web App (PWA)** avec Service Worker et cache local.
- **Ordinateurs & Tablettes fixes (Accueil, Consultations, Laboratoire, Pharmacie) :** Disposition fluide optimisée pour écrans 1024px à 1920px, avec barres de navigation latérales rétractables et saisie clavier/tablette fluide.
- **Smartphones Android (Relais Communautaires RECO) :** Interface optimisée pour un usage tactile à une main, grand contraste, formulaires simplifiés et stockage IndexedDB local.
- **Résilience Réseau :** Détection automatique d'état `navigator.onLine`, mise en mémoire tampon des requêtes cliniques et synchronisation différée.

---

## 2. PARTIE VII — HÉBERGEMENT & DÉPLOIEMENT SOUVERAIN (ART. 25-28)

### 2.1 Indépendance Totale vis-à-vis des Fournisseurs
Conformément à l'Article 25, le système ne dépend pas exclusivement de Netlify ou d'un fournisseur propriétaire. Le code source est agnostique et prêt pour les 4 modes de déploiement suivants :

| Plateforme | Rôle & Usage Recommandé | Prérequis / Configuration |
|---|---|---|
| **Serveur Local / VPS (Docker)** | **Souveraineté maximale & Fonctionnement en LAN local** sans dépendance Internet au Centre de Santé. | `docker-compose up -d` (PostgreSQL 15 + Node.js + Nginx). |
| **Vercel** | Déploiement Cloud haute performance pour accès distant. | `vercel.json` standard, variables d'environnement configurées via UI Vercel. |
| **Netlify** | Hébergement Cloud alternatif. | `netlify.toml` fourni, configuration simple des redirections SPA. |
| **FlutterFlow** | Client mobile natif optionnel pour les agents de terrain. | Consomme directement les endpoints REST / API FHIR exposés par le serveur central. |

### 2.2 Découplage Supabase Cloud vs PostgreSQL Pur (Article 28)
- **Authentification :** Le système utilise Supabase Auth en mode Cloud, mais intègre une couche d'abstraction (`src/integrations/supabase/client.ts`) pouvant être interfacée avec un serveur GoTrue auto-hébergé ou une authentification JWT PostgreSQL standard.
- **Base de données :** Le schéma SQL (`0000_cac_rdc_schema.sql` et `0001_psea_and_security_incidents.sql`) est du pur **PostgreSQL 15 standard** avec extension `pgcrypto`. Il ne contient aucune fonction propriétaire non exportable et peut être exécuté sur n'importe quelle instance PostgreSQL au monde.

---

## 3. PARTIE VIII — SÉCURITÉ, PROTECTION PSEA & INCIDENTS (ART. 29-31)

### 3.1 Protection PSEA (Article 30)
Le module PSEA garantit :
1. **Dépôt ouvert et sécurisé :** Tout usager ou agent peut soumettre un signalement (sans authentification obligatoire pour préserver la sécurité de la victime).
2. **Confidentialité hermétique :** Accès strictement verrouillé par politique RLS. Seul le point focal PSEA expressément désigné et la direction peuvent consulter le contenu. Aucun personnel médical ordinaire n'a accès à ces dossiers.
3. **Traçabilité inviolable :** Chaque consultation, mise à jour ou transfert d'un signalement PSEA génère un enregistrement immédiat et non effaçable dans la table `audit_logs`.

### 3.2 Registre des Incidents de Sécurité (Article 31)
La table `security_incidents` consigne chaque anomalie (perte d'un smartphone RECO, tentative de mot de passe erroné en masse, coupure de base de données locale). Un journal d'audit immuable garantit l'imputabilité.

---

## 4. PARTIE IX — FONCTIONNEMENT HORS-LIGNE & SYNCHRONISATION (ART. 32-33)

### 4.1 Protocole Anti-Écrasement Clinique (Article 33)
Les données cliniques (dossier médical, observations, consultations) obéissent à la règle suivante :
- **Idempotence :** Chaque création génère un `client_uuid` côté client. Même en cas de renvois répétés après micro-coupures réseau, aucun doublon n'est créé.
- **Détection des Conflits :** Si une modification locale intervient sur un dossier qui a été mis à jour sur le serveur entre-temps avec une date plus récente :
  - **La donnée locale N'ÉCRASE PAS la donnée serveur.**
  - L'écart est automatiquement enregistré dans la table `clinical_sync_conflicts`.
  - Le médecin titulaire ou l'infirmier responsable reçoit une notification d'arbitrage manuel pour fusionner ou retenir la bonne observation médicale.

---

## 5. PARTIE X & XI — MATRICE DE TESTS & ASSURANCE QUALITÉ (ART. 34-38)

Les 9 catégories de tests obligatoires prévues par l'Article 34 :

1. **Tests unitaires :** Calculs cliniques (IMC, score malnutrition z-score, calcul des doses pédiatriques).
2. **Tests d'intégration :** Flux Patient -> Triage -> Consultation -> Ordonnance -> Pharmacie.
3. **Tests de sécurité :** Injection SQL bloquée par ORM typé et requêtes paramétrées, protection CSRF/XSS.
4. **Tests des rôles & permissions (RBAC) :** Étanchéité entre pharmacien, infirmier, médecin et RECO.
5. **Tests des politiques RLS :** Vérification qu'un utilisateur sans rôle adéquat reçoit 0 enregistrement.
6. **Tests multi-écrans :** Validation sur mobile Android (360x740), tablette (768x1024) et bureau (1920x1080).
7. **Tests hors-ligne :** Coupure réseau simulée en mode Avion, saisie de 10 fiches RECO, rétablissement et validation de synchro.
8. **Tests de sauvegarde / restauration :** Dump SQL automatique `pg_dump` et test de restauration intégrale sur base vierge.
9. **Tests de performance réseau dégradé :** Simulation 2G/3G (throttling 250 kbps, latence 500ms) avec temps de réponse < 2s grâce au cache local.

---

## 6. PARTIE XIV — CADRE BUDGÉTAIRE RÉALISTE & FRAIS RÉCURRENTS (ART. 43-44)

Conformément à l'Article 44, les coûts sont présentés sur la base des grilles tarifaires officielles constatées en 2026, sans inventer de faux montants :

### 6.1 Services Gratuits & Limites de Quota (Tier Gratuit)
- **Supabase Free Tier :**
  - *Inclus :* Jusqu'à 500 Mo de base de données, 50 000 utilisateurs actifs mensuels, 1 Go de stockage fichiers.
  - *Risque / Limite :* Mise en veille automatique après 7 jours d'inactivité continue (nécessite un ping ou passage au plan Pro à 25$/mois si le centre l'exige).
- **GitHub Free :** Dépôts privés illimités, 2 000 minutes CI/CD par mois (amplement suffisant pour le centre).
- **Vercel / Netlify Free :** 100 Go de bande passante mensuelle (largement suffisant pour l'activité d'un centre de santé).

### 6.2 Postes d'Investissement & Équipements Locaux (Sur Devis Réel)
1. **Équipements du Centre :** 2 à 4 tablettes Android durcies avec coques de protection pour le triage et les RECO, 2 ordinateurs pour l'accueil et la consultation.
2. **Énergie & Résilience :** Système solaire ou onduleur (UPS) pour maintenir le réseau et les postes allumés en cas de délestage électrique à Katindo.
3. **Connexion Internet :** Forfait 4G local (Airtel / Vodacom / Orange RDC) ou box Wi-Fi avec routeur local.

---

## 7. PARTIE XV — PROPRIÉTÉ & CONCLUSION

Le code source, la base de données, la documentation d'architecture et les accès administratifs restent la propriété pleine, entière et exclusive du **Centre de Santé Afia Katindo** et de son maître d'ouvrage.
