# LMS DRF (Learning Management System)

Бэкенд-платформа для системы управления обучением (LMS), разработанная на **Python 3.12**, **Django 6** и **Django REST Framework**. Проект включает управление курсами и уроками, систему подписок на обновления, прием платежей через Stripe, JWT-авторизацию, а также фоновые и периодические задачи.

## Стек технологий
* **Python 3.12 / Django 6.0 / Django REST Framework**
* **Poetry** — управление зависимостями
* **PostgreSQL** — основная база данных
* **Redis** — брокер сообщений и бэкенд результатов
* **Celery & Django Celery Beat** — асинхронная отправка уведомлений и периодические задачи
* **Stripe API** — обработка платежей
* **drf-yasg** — автогенерация документации (Swagger / ReDoc)
* **Docker & Docker Compose** — контейнеризация и оркестрация

## Структура проекта
* `materials/` — курсы, уроки, подписки на обновления, пагинация, кастомные валидаторы и права доступа.
* `users/` — кастомная модель пользователя (авторизация по email), профили, история платежей, интеграция со Stripe, JWT-аутентификация.
* `config/` — настройки Django, корневая маршрутизация и конфигурация Celery.

---

## Запуск проекта через Docker Compose

### 1. Клонирование репозитория
```bash
git clone https://github.com/dmitryshvarev/lms_drf.git
cd lms_drf
```

### 2. Настройка переменных окружения
Создайте файл `.env` в корне проекта и заполните его по шаблону ниже:

> **Важно для работы в Docker:** в качестве `DB_HOST` и в URL-адресах `CELERY_*` указывайте имена сервисов из `docker-compose.yml` (`db` и `redis`), а не `localhost` / `127.0.0.1`.

```env
SECRET_KEY=your_django_secret_key

DB_NAME=lms_drf
DB_USER=postgres
DB_PASSWORD=your_db_password
DB_HOST=db
DB_PORT=5432

ADMIN_EMAIL=admin@example.com
ADMIN_PASSWORD=your_admin_password

STRIPE_API_KEY=sk_test_your_stripe_key

EMAIL_USER=your_email@yandex.ru
EMAIL_PASSWORD=your_email_app_password

CELERY_BROKER_URL=redis://redis:6379/0
CELERY_RESULT_BACKEND=redis://redis:6379/0
```

### 3. Сборка и запуск всех сервисов
Запустите все компоненты проекта (Django, PostgreSQL, Redis, Celery Worker, Celery Beat) единой командой:
```bash
docker-compose up --build -d
```
При старте контейнера `web` автоматически применятся миграции базы данных. API станет доступно по адресу: `http://localhost:8000/`.

### 4. Создание суперпользователя
Для создания администратора выполните команду (или вашу кастомную management-команду, если она настроена под `ADMIN_EMAIL` / `ADMIN_PASSWORD`):
```bash
docker-compose exec web python manage.py createsuperuser
```

---

## Полезные команды
* **Просмотр логов всех сервисов:**
  ```bash
  docker-compose logs -f
  ```
* **Запуск тестов и проверка покрытия (`coverage`):**
  ```bash
  docker-compose exec web coverage run --source='.' manage.py test
  docker-compose exec web coverage report
  ```
* **Остановка контейнеров:**
  ```bash
  docker-compose down
  ```
* **Остановка с удалением данных БД (volumes):**
  ```bash
  docker-compose down -v
  ```

---

## Документация API
После запуска контейнеров документация доступна по следующим адресам:
* **Swagger UI:** `http://localhost:8000/swagger/`
* **ReDoc:** `http://localhost:8000/redoc/`

---

## Автор
**Dmitry Shvarev** — [dima.dreadman@gmail.com](mailto:dima.dreadman@gmail.com)
