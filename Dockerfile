FROM node:26-alpine AS build-stage

WORKDIR /app
RUN npm config set registry https://registry.npmmirror.com

RUN npm install -g pnpm@latest-12

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile

COPY . .
RUN pnpm build

FROM nginx:stable-alpine AS production-stage

COPY --from=build-stage /app/dist /usr/share/nginx/html
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]