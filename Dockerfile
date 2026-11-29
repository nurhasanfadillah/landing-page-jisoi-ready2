FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci --fetch-retries=6 --fetch-retry-mintimeout=20000 --fetch-timeout=120000 --maxsockets=3
COPY . .
RUN npm run build

FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
