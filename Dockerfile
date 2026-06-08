FROM node:23-alpine AS builder
WORKDIR /app
COPY package.json ./
RUN corepack enable && yarn install --frozen-lockfile 2>/dev/null || npm install --legacy-peer-deps
COPY . .
RUN npm run build

FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
