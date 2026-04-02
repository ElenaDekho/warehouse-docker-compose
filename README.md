# Warehouse API — Docker Compose

Контейнеризация Django REST API проекта "Склады и товары" с использованием Docker Compose. Проект состоит из трёх сервисов: backend (Django + Gunicorn), база данных (PostgreSQL), прокси (nginx).

## Содержимое

- `Dockerfile` — сборка образа backend
- `docker-compose.yml` — оркестрация трёх контейнеров
- `nginx.conf` — настройки прокси для nginx
- `.dockerignore` — исключение ненужных файлов из образа
- `stocks_products/` — код Django проекта

## Запуск

docker-compose up --build

После запуска API доступно по адресу: http://localhost/api/v1/products/

## Остановка

docker-compose down

## Остановка с удалением томов (базы данных):

docker-compose down -v

## Эндпойнты

### Товары

GET /api/v1/products/ — список товаров (пагинация)

POST /api/v1/products/ — создание товара

GET /api/v1/products/{id}/ — детали товара

PUT /api/v1/products/{id}/ — обновление товара

DELETE /api/v1/products/{id}/ — удаление товара

GET /api/v1/products/?search=... — поиск по названию/описанию

### Склады

GET /api/v1/stocks/ — список складов

POST /api/v1/stocks/ — создание склада с позициями товаров

GET /api/v1/stocks/{id}/ — детали склада

PUT /api/v1/stocks/{id}/ — обновление склада

DELETE /api/v1/stocks/{id}/ — удаление склада

GET /api/v1/stocks/?products=... — фильтрация по id товара

GET /api/v1/stocks/?search=... — поиск складов по названию/описанию товара

## Технологии

Python 3.12

Django 6

Django REST Framework

PostgreSQL 15

Gunicorn

nginx

Docker / Docker Compose

## Переменные окружения

Для подключения к базе данных используются переменные:

DB_NAME=postgres

DB_USER=postgres

DB_PASSWORD=mypassword

DB_HOST=db

DB_PORT=5432

В учебном проекте прописаны явно в docker-compose.yml.

