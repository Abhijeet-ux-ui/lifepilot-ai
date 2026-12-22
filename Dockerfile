# Optional container build for direct Google Cloud Run deployment
# (Node 24 LTS supports node:sqlite out of the box with zero flags)
FROM node:24-slim AS builder
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY index.html tsconfig.json vite.config.ts ./
COPY public ./public
COPY src ./src
RUN npm run build

FROM node:24-slim AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=8080
ENV DB_PATH=/tmp/lifepilot.db

COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force
COPY --from=builder /app/dist ./dist
COPY server ./server

USER node
EXPOSE 8080
CMD ["node", "server/index.js"]
