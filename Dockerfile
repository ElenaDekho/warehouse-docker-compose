# Базовый образ Python
FROM python:3.12-slim

# Отключаем создание .pyc файлов и буферизацию вывода
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Рабочая директория
WORKDIR /app

# Копируем зависимости
COPY stocks_products/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
RUN pip install gunicorn psycopg2-binary

# Копируем код проекта
COPY stocks_products/ .

# Запуск Gunicorn (команда может быть переопределена в docker-compose)
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "stocks_products.wsgi:application"]