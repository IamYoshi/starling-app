FROM node:18-alpine

ENV NODE_ENV=production
ARG PNPM_BUILD="pnpm install --prod --frozen-lockfile"
EXPOSE 8080/tcp

LABEL maintainer="Mercury Workshop"
LABEL summary="Scramjet Demo Image"
LABEL description="Example application of Scramjet"

WORKDIR /app

RUN corepack enable && corepack prepare pnpm@10.18.3 --activate

COPY ["package.json", "pnpm-lock.yaml", "./"]
RUN apk add --upgrade --no-cache python3 make g++
RUN $PNPM_BUILD

COPY . .

ENTRYPOINT [ "node" ]
CMD ["src/index.js"]
