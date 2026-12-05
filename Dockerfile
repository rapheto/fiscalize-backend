# Created by AI.
FROM node:22.14.0-bookworm-slim

WORKDIR /app

COPY package.json ./
RUN npm install --include=dev

COPY prisma ./prisma
COPY prisma.config.ts tsconfig.json ./
COPY src ./src

RUN DATABASE_URL=postgresql://build:build@localhost:5432/build npm run build

ENV NODE_ENV=production

USER node

EXPOSE 3000

CMD ["npm", "start"]
