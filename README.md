## rickandmortycatalog

Одностраничное приложение (SPA) на **Vue 3 + Vite** для просмотра персонажей из вселенной **Rick and Morty**.  
Проект упакован в Docker и готов к запуску как в режиме разработки, так и в продакшн-режиме за Nginx.

### Основной стек

- **Фронтенд**: Vue 3, Vite
- **Язык**: JavaScript (ES Modules)
- **HTTP-клиент**: Axios
- **UI/UX**: собственные компоненты + `vue-content-loader` для скелетонов
- **Сборка**: Vite
- **Продакшн-сервер**: Nginx (многостейдж Dockerfile)
- **Оркестрация**: Docker Compose (профили `dev` и `prod`)

### Требования

- **Node.js**: \\(^\*\\) рекомендовано \\(>= 20.19.0\\) (как указано в `package.json`)
- **npm**: 10+
- **Docker** и **Docker Compose v2** (команда `docker compose ...`)

---

## Структура проекта (кратко)

- `src/` – исходный код приложения
  - `App.vue` – корневой компонент
  - `components/` – основные UI-компоненты (`CharacterGrid`, `CharacterCard`, `CharacterModal`, `ControlsPanel` и т.д.)
- `public/` – статика
- `Dockerfile` – многостейдж сборка (build + Nginx)
- `docker-compose.yml` – сервисы `vue-dev` (dev) и `vue-spa` (prod)
- `nginx.conf` – конфигурация Nginx для SPA

---

## Локальный запуск без Docker

### 1. Установка зависимостей

```bash
npm ci
```

или, если lock-файл только что создан:

```bash
npm install
```

### 2. Режим разработки (Vite dev server)

```bash
npm run dev
```

По умолчанию приложение будет доступно по адресу `http://localhost:5173/`.

### 3. Сборка и предпросмотр продакшн-сборки

```bash
npm run build
npm run preview
```

По умолчанию предпросмотр доступен на `http://localhost:4173/`.

---

## Запуск через Docker / Docker Compose

Проект уже настроен под **Docker** и **Docker Compose** и использует два профиля:

- **`dev`** – режим разработки, Vite dev server внутри контейнера (`node:22-alpine`)
- **`prod`** – продакшн-режим, статическая сборка, отдаваемая через Nginx

> Все нижеописанные команды выполняются из корня проекта.

### Dev-профиль (vue-dev, hot reload)

Поднимает дев-сервер Vite с живой перезагрузкой и монтированием кода с хоста.

- **Запуск dev-контейнера**:

```bash
docker compose --profile dev up
```

или в фоне:

```bash
docker compose --profile dev up -d
```

После старта приложение будет доступно по адресу:  
**`http://localhost:5173/`**

- **Остановка dev-контейнера**:

```bash
docker compose --profile dev down
```

При необходимости удалить анонимные тома:

```bash
docker compose --profile dev down -v
```

### Prod-профиль (vue-spa, Nginx)

Этот профиль:

1. Собирает production-образ на основе `Dockerfile` (многостейдж: Node для сборки + Nginx для отдачи статики).
2. Запускает контейнер с Nginx, пробрасывая порт `8080` хоста на `80` внутри контейнера.

- **Сборка и запуск prod через Docker Compose**:

```bash
VERSION=latest docker compose --profile prod up --build
```

или в фоне:

```bash
VERSION=latest docker compose --profile prod up --build -d
```

После запуска приложение доступно по адресу:  
**`http://localhost:8080/`**

- **Остановка prod-контейнера**:

```bash
docker compose --profile prod down
```

При необходимости удалить связанные тома:

```bash
docker compose --profile prod down -v
```

### Альтернативный прод-запуск через чистый Docker

Если нужно обойтись без Docker Compose:

1. **Сбилдить образ**:

```bash
docker build -t rickandmortycatalog:latest .
```

2. **Запустить контейнер**:

```bash
docker run --name rickandmorty-spa -p 8080:80 --rm rickandmortycatalog:latest
```

После старта приложение доступно по адресу `http://localhost:8080/`.

---

## Полезные npm-скрипты

- **Установка зависимостей**:

```bash
npm ci
```

- **Dev-сервер**:

```bash
npm run dev
```

- **Сборка**:

```bash
npm run build
```

- **Предпросмотр сборки**:

```bash
npm run preview
```

- **Линтинг**:

```bash
npm run lint
```

- **Форматирование кода (Prettier)**:

```bash
npm run format
```

---
