# ⚽ Spurs Data Lab

Analiza danych Premier League ze szczególnym uwzględnieniem Tottenhamu Hotspur. Projekt rozwijam etapami: SQL, model xG, pipeline danych, skauting.

## Status
- [ ] **v1:** wyniki PL z 5+ sezonów w DuckDB, analizy SQL (tabela ligowa, forma, dom kontra wyjazd)
- [ ] **v2:** własny model xG (StatsBomb Open Data) i dashboard w Streamlit
- [ ] **v3:** automatyczny pipeline (Airflow, dbt, Docker, chmura)
- [ ] **v4:** skauting zawodników (PCA, klastrowanie)

## Dane
- Wyniki i statystyki meczowe: [football-data.co.uk](https://www.football-data.co.uk/)
- (v2) [StatsBomb Open Data](https://github.com/statsbomb/open-data)

## Jak uruchomić
```bash
conda env create -f environment.yml
conda activate spurs
bash scripts/pobierz_dane.sh
```

## Wnioski
_(tu wykresy i najciekawsze odkrycia)_
