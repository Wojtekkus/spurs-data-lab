-- Ładuje wszystkie sezony Premier League z data/raw/ do jednej tabeli `mecze`.
-- Uruchom z katalogu projektu:  duckdb spurs.duckdb < sql/01_zaladuj.sql
-- Format daty w plikach: dd/mm/yyyy. Sezon wyciągamy z nazwy pliku (np. E0_2526.csv -> '2526').

CREATE OR REPLACE TABLE mecze AS
SELECT
    regexp_extract(filename, 'E0_(\d+)', 1) AS sezon,
    *
FROM read_csv('data/raw/E0_*.csv', union_by_name = true, filename = true, dateformat = '%d/%m/%Y');

SELECT sezon, count(*) AS mecze, min(Date) AS od, max(Date) AS do
FROM mecze
GROUP BY sezon
ORDER BY sezon;
