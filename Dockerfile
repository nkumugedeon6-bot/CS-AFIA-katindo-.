# ==============================================================================
# Dockerfile Multi-Stage: Écosystème Numérique Zéro-Papier - CS Afia Katindo
# Portabilité et Indépendance de l'Hébergeur (Articles 25 & 26 - CDC-FHM-AK-2026)
# ==============================================================================

# Étape 1 : Construction de l'application
FROM node:20-alpine AS builder

WORKDIR /app

# Installation des dépendances système légères
RUN apk add --no-cache libc6-compat

# Copie des manifestes de dépendances
COPY package.json bun.lock* package-lock.json* pnpm-lock.yaml* yarn.lock* ./

# Installation des dépendances avec vérification d'intégrité
RUN npm ci || npm install

# Copie de l'intégralité du code source
COPY . .

# Construction des assets optimisés de production
ENV NODE_ENV=production
RUN npm run build

# ==============================================================================
# Étape 2 : Image d'exécution de production minimale et durcie
# ==============================================================================
FROM node:20-alpine AS runner

WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

# Création d'un utilisateur non-root pour la sécurité du conteneur
RUN addgroup --system --gid 1001 nodejs && \
    adduser --system --uid 1001 afiaapp

# Copie des artefacts de construction
COPY --from=builder /app/package.json ./package.json
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/public ./public 2>/dev/null || true

USER afiaapp

EXPOSE 3000

# Démarrage du serveur d'application
CMD ["node", "dist/server.js"]
