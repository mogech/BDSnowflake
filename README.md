# Отчёт о выполненной работе — BigDataSnowflake

## 1. Загрузка CSV в PostgreSQL

Запуск из папки проекта — `docker compose up -d`. При первом запуске [01_import.sql](init/01_import.sql) загружает 10 CSV в `lab1.mock_data` (10 000 строк).

## 2. Создание таблиц (DDL)

[02_schema.sql](init/02_schema.sql) создаёт таблицу продаж и измерения по схеме «снежинка».

## 3. Заполнение таблиц (DML)

[03_load.sql](init/03_load.sql) заполняет измерения и таблицу продаж.

[04_verify.sql](init/04_verify.sql) проверяет итог — 10 000 продаж до и после переноса.
