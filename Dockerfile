FROM node:bookworm-slim
ENV NODE_ENV=production
ENV PORT=8080
ENV HOST=0.0.0.0

WORKDIR /app

RUN npm install -g pnpm

COPY ["package.json", "pnpm-lock.yaml*", "./"]

RUN pnpm install --config.dangerouslyAllowAllBuilds=true

COPY . .

RUN pnpm build

EXPOSE 8080

CMD ["npx", "tsx", "index.ts"]
