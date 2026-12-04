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
