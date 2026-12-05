FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    POETRY_NO_INTERACTION=1 \
    POETRY_VIRTUALENVS_CREATE=false

WORKDIR /app

# Установка системных зависимостей и Poetry
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libpq-dev \
    && pip install --no-cache-dir "poetry>=2.0.0" \
    && rm -rf /var/lib/apt/lists/*

# Копирование файлов зависимостей и их установка (без dev/lint групп)
COPY pyproject.toml poetry.lock* ./
RUN poetry install --without dev,lint --no-root

# Копирование исходного кода проекта
COPY . .
