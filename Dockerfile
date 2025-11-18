# --------- СТЕЙДЖ 1: СБОРКА ---------

#указываем конкретную версию Node, на которой будет собираться приложение.
#Alpine — облегчённый дистрибутив Linux
FROM node:20.19.0-alpine AS build
WORKDIR /app

# 1) Копируем манифесты зависимостей.
COPY package.json package-lock.json ./

# 2) Устанавливаем зависимости строго по lock-файлу (clean install - быстрее и надёжнее, чем npm install).
# Если используется yarn:
    #COPY package.json yarn.lock ./
    #RUN yarn install --frozen-lockfile
RUN npm ci

# 3) Копируем весь проект (src, public, vite.config.js, и т.д.) в /app.
# Левая точка — из контекста сборки (локальный репо), правая — текущий WORKDIR (/app).
COPY . .
RUN npm run build


# --------- СТЕЙДЖ 2: РАЗДАЧА СТАТИКИ ---------
FROM nginx:1.27-alpine

# Подменяем дефолтный конфиг, чтобы SPA работала по history-mode
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Кладём артефакты сборки
COPY --from=build /app/dist /usr/share/nginx/html

#объявляем порт, на котором слушает Nginx внутри контейнера
EXPOSE 80
#запускаем Nginx и не даём ему “отцепиться” в фон
#контейнер живёт, пока работает Nginx
CMD ["nginx", "-g", "daemon off;"]
