# СРБД - Доставка журналів

## Налаштування та запуск

Запустимо PostgreSQL:

```sh
docker compose up -d
```

Підключимося до основної БД:

```sh
docker exec -it primary-postgres psql -U postgres -d chinook
```

Підключимося до резервної БД:

```sh
docker exec -it standby-postgres psql -U postgres -d chinook
```

## Сценарії використання

> [!NOTE]
> Перед виконанням команд потрібно підключитися до відповідного сервера, використовуючи одну з наведених вище команд

Оновлення тестових даних на основному сервері:

```sql
UPDATE "Album" a
SET "Title" = 'Some Awesome Updated Title'
WHERE a."AlbumId" = 1;
```

Перевірка їх наявності на резервному сервері:

```sql
SELECT *
FROM "Album" a
WHERE a."AlbumId" = 1;
```
