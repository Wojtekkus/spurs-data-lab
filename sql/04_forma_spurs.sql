-- Zapytanie pokazuje forme Tottenhamu, sume punktow uzyskana w obecnym i 4 poprzednich meczach.
-- Uruchom z katalogu projektu:  duckdb spurs.duckdb < sql/04_forma_spurs.sql
with allmatches as (
        Select HomeTeam, Case
        when FTHG > FTAG then 3
        when FTHG = FTAG then 1
        else 0
        end as punkty, sezon, date from mecze
        where sezon = '2526' and  HomeTeam = 'Tottenham'
        UNION All
        Select AwayTeam, Case
        when FTHG > FTAG then 0
        when FTHG = FTAG then 1
        else 3
        end as punkty, sezon, date from mecze
        where sezon = '2526' and AwayTeam = 'Tottenham'
        )
select date, punkty, sum(punkty) over (
        order by date
        rows between 4 preceding
        and current row) as forma from allmatches
        order by date;