-- 03_load_raw.sql
-- Loads data/layoffs.csv into layoffs_raw.
--
-- Run from the project root:
--   mysql --local-infile=1 -u root -p layoffs < sql/03_load_raw.sql
--
-- Requires on the server: SET GLOBAL local_infile = 1;

USE layoffs;

TRUNCATE TABLE layoffs_raw;

LOAD DATA LOCAL INFILE 'data/layoffs.csv'
INTO TABLE layoffs_raw
FIELDS TERMINATED BY ','
       OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;