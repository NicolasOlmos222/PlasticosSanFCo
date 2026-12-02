# Etapa 1: compilar el frontend (Vue 3 + Vite)
FROM node:22-bookworm-slim AS builder
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npx vite build

# Etapa 2: servidor Express (API + frontend compilado)
FROM node:22-bookworm-slim AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=3000
ENV DATA_DIR=/app/data
COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force
COPY --from=builder /app/dist ./dist
COPY server.js db.js ./
COPY init-db ./init-db
RUN mkdir -p /app/data /app/tmp_uploads
EXPOSE 3000
CMD ["node", "server.js"]
