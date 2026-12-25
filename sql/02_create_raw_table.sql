-- 02_create_raw_table.sql
-- Raw layer: an exact copy of the source CSV. Never modified after import.
-- All columns are TEXT on purpose, so that no source value can be rejected
-- or silently altered during import.

USE layoffs;

DROP TABLE IF EXISTS layoffs_raw;

CREATE TABLE layoffs_raw (
    company             TEXT,
    location            TEXT,
    total_laid_off      TEXT,
    `date`              TEXT,
    percentage_laid_off TEXT,
    industry            TEXT,
    source              TEXT,
    stage               TEXT,
    funds_raised        TEXT,
    country             TEXT,
    date_added          TEXT
);