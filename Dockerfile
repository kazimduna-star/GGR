
FROM node:20-alpine

RUN apk add --no-cache ffmpeg

WORKDIR /app

COPY package.json package-lock.json* bun.lock* ./
RUN npm install --legacy-peer-deps --no-audit --no-fund

COPY . .

RUN npm run build && npm prune --omit=dev && mkdir -p /app/.data

ENV NODE_ENV=production
ENV PORT=3000
ENV DATA_DIR=/app/.data

EXPOSE 3000

CMD ["node", "dist/server.cjs"]
