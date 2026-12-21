# Упаковка в Docker Compose

[![hexlet-check](https://github.com/Nazver/devops-for-developers-project-74/actions/workflows/hexlet-check.yml/badge.svg)](https://github.com/Nazver/devops-for-developers-project-74/actions)
[![push](https://github.com/Nazver/devops-for-developers-project-74/actions/workflows/push.yml/badge.svg)](https://github.com/Nazver/devops-for-developers-project-74/actions/workflows/push.yml)

Автоматизация развертывания и обновления локального окружения с помощью Docker Compose, Github Actions (CI), Makefile.

Учебный проект Хекслета: https://ru.hexlet.io/programs/devops-for-developers
Как это должно работать: https://asciinema.org/a/zVrFYtslVReMsTyqEEetdWUY5

## Требования

- Docker с плагином Docker Compose версии 2 или новее. Проверка: `docker compose version`.

## Стек

- Docker, Docker Compose версии 2, Makefile, GitHub Actions
- Node.js 26, pnpm 12.6.0, Fastify
- PostgreSQL 18, Caddy 2

## Установка

```bash
git clone https://github.com/Nazver/devops-for-developers-project-74.git
cd devops-for-developers-project-74
make setup
```

`make setup` создаёт `.env` из `.env.example`, ставит зависимости и собирает ассеты внутри контейнера. Устанавливать что-либо на хост-машину не нужно.

## Использование

```bash
make start
```

Откройте <https://localhost> и примите самоподписной сертификат Caddy. HTTP `http://localhost` перенаправляется на HTTPS. Запросы идут через Caddy в приложение: `browser => caddy => fastify`.

Приложение конфигурируется переменными окружения из `.env`: `DATABASE_HOST`, `DATABASE_NAME`, `DATABASE_USERNAME`, `DATABASE_PASSWORD`. Данные PostgreSQL хранятся в именованном томе и сохраняются после `docker compose down`. Команда `docker compose down -v` удаляет тома вместе с данными.

## Тесты

```bash
make ci
```

Тесты запускаются в отдельном проекте Compose `blog-test` по файлу `docker-compose.yml` с собственным томом PostgreSQL. После прогона том удаляется, данные проекта разработки не изменяются. Код завершения тестов возвращается командой `make ci`, поэтому упавший тест делает workflow красным.

## Команды

| Команда | Назначение |
| --- | --- |
| `make setup` | Подготовка окружения, установка зависимостей и сборка ассетов |
| `make start` | Запуск приложения, Caddy и базы данных |
| `make down` | Остановка контейнеров без удаления томов |
| `make ci` | Тесты в отдельном проекте Compose с очисткой его томов |

## Образ

Образ публикуется на Docker Hub: `nazver/devops-for-developers-project-74`. Помимо `latest`, каждый успешный запуск workflow публикует тег с полным идентификатором коммита (`github.sha`). По этому тегу видно, из каких исходников собран образ. Digest опубликованного образа выводится в сводке запуска GitHub Actions и совпадает с указанным на Docker Hub для тега коммита.

```bash
COMMIT=$(git rev-parse HEAD)
docker buildx imagetools inspect "nazver/devops-for-developers-project-74:$COMMIT"
```

---

<details>
<summary>Автоматические тесты Хекслета</summary>

Тесты запускаются на каждый коммит. За запуск отвечает файл `.github/workflows/hexlet-check.yml` — не удаляйте и не переименовывайте ни его, ни репозиторий.

</details>

## О Хекслете

[Хекслет](https://ru.hexlet.io/) — школа программирования: авторские программы обучения с практикой, поддержкой наставников и реальными проектами, которые остаются в резюме. Этот репозиторий — один из таких проектов.
