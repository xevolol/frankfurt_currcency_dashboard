#!/bin/bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DB_FILE="$BASE_DIR/database/kurs.db"
OUT_JSON="$BASE_DIR/dashboard/rates.json"

sqlite3 -json "$DB_FILE" "SELECT tanggal, base, currency, rate, waktu_tarik FROM exchange_rates ORDER BY tanggal DESC, currency ASC LIMIT 40;" > "$OUT_JSON"
