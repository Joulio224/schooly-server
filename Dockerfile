FROM node:20-alpine
WORKDIR /app

COPY package*.json ./
RUN npm install --no-audit --no-fund

COPY server ./server
COPY web ./web

ENV NODE_ENV=production \
    HOST=0.0.0.0 \
    PORT=3000 \
    NODE_OPTIONS=--max-old-space-size=96
EXPOSE 3000

USER node
# SESSION_SECRET et PROXY_SECRET sont fournis par l'hébergeur (variables d'environnement), jamais dans l'image.
CMD ["node_modules/.bin/tsx", "server/src/api.ts"]
