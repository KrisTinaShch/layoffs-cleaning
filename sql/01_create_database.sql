-- 01_create_database.sql
-- Creates the project database. Run first.
--
-- utf8mb4: full Unicode. The current snapshot is pure ASCII, but the dataset
-- is updated daily and non-ASCII company names may appear later.
-- utf8mb4_0900_ai_ci: case- and accent-insensitive comparison (MySQL 8 default).

CREATE DATABASE IF NOT EXISTS layoffs
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;
