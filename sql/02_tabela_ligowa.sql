-- Tabela ligowa Premier League dla wybranego sezonu (tu 2025/26).
-- Każdy mecz rozbijam na dwa wiersze (gospodarz i gość), potem sumuję punkty i gole dla każdej drużyny.
-- Uruchom z katalogu projektu:  duckdb spurs.duckdb < sql/02_tabela_ligowa.sql
select HomeTeam as druzyna, count(date)  as mecze, sum( CASE
        when FTHG > FTAG then 3
        when FTHG = FTAG then 1
        else 0
        end) as punkty , sum(FTHG) as zdobyte_gole, sum(FTAG) as stracone_gole, sum(FTHG) - sum(FTAG) as bilans 
        from (Select HomeTeam, FTHG, FTAG, date from mecze
                        where sezon = '2526'
                UNION All
                select AwayTeam, FTAG, FTHG, date from mecze
                        where sezon = '2526')
        group by druzyna
        order by punkty DESC, bilans DESC, zdobyte_gole DESC;