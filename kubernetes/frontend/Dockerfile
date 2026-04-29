FROM node:16 AS build
WORKDIR /usr/src/app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build

FROM nginx:latest

COPY nginx.tmpl /app/nginx.tmpl
COPY --from=builder /usr/src/app/dist/frontend /usr/share/nginx/html/
 
EXPOSE 8080
