FROM node:24-alpine AS build

WORKDIR /app
# COPY package*.json quasar.config.ts .
COPY . .
RUN npm ci
RUN npx quasar build


FROM nginxinc/nginx-unprivileged
COPY --from=build /app/dist/spa /usr/share/nginx/html
EXPOSE 8080
