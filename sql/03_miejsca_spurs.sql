-- Zapytanie pokazuje miejsca Tottenhamu na koniec kazdego sezonu w Premier League.
-- Wykorzystuje zbiór wyników wszystkich druzyn we wszystkich sezonach, a nastepnie wykorzystuje funkcje okienkowe oraz rank(), aby uzyskac kolejne miejsca Tottenhamu.
-- W niektórych sezonach mialo miejsce odjecie punktow na start ale nie wplywa to na miejsce Tottenhamu.
-- Uruchom z katalogu projektu:  duckdb spurs.duckdb < sql/03_miejsca_spurs.sql
with allmatches as (
        Select HomeTeam, FTHG, FTAG, sezon, date from mecze
        where sezon != '2627'
        UNION All
        Select AwayTeam, FTAG, FTHG, sezon, date from mecze
        where sezon != '2627'
                ),
alltables as (
        Select HomeTeam as druzyna, sezon, count(date)  as mecze, sum( CASE
                        when FTHG > FTAG then 3
                        when FTHG = FTAG then 1
                        else 0
                        end) as punkty , sum(FTHG) as zdobyte_gole, sum(FTAG) as stracone_gole, sum(FTHG) - sum(FTAG) as bilans 
                        from allmatches 
                        group by druzyna, sezon 
                        
),
allplaces as(
        select sezon, druzyna, RANK() over (partition by sezon order by punkty DESC, bilans DESC, zdobyte_gole DESC) as miejsce
                from alltables
)
select sezon, miejsce from allplaces 
        where druzyna = 'Tottenham'
        order by sezon DESC;