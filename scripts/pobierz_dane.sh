#!/usr/bin/env bash
# Pobiera wyniki Premier League (football-data.co.uk) dla kilku sezonów do data/raw/.
# Uruchom z katalogu projektu: bash scripts/pobierz_dane.sh
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p data/raw

for s in 2122 2223 2324 2425 2526 2627; do
  out="data/raw/E0_${s}.csv"
  echo "Pobieram sezon ${s:0:2}/${s:2:2} -> $out"
  curl -sfL -o "$out" "https://www.football-data.co.uk/mmz4281/${s}/E0.csv"
done

echo "Gotowe. Liczba meczów w plikach:"
for f in data/raw/E0_*.csv; do echo "  $f: $(( $(wc -l < "$f") - 1 ))"; done
