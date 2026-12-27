#!/bin/bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLEAN_FILE="$BASE_DIR/data/clean/rates_clean.csv"
DB_FILE="$BASE_DIR/database/kurs.db"
LOG_FILE="$BASE_DIR/logs/pipeline.log"

echo "[$(date)] [LOAD] Memulai insert ke SQLite..." >> "$LOG_FILE"

if [ ! -s "$CLEAN_FILE" ]; then
    echo "[$(date)] [LOAD] ERROR: File CSV kosong!" >> "$LOG_FILE"
    exit 1
fi

sqlite3 "$DB_FILE" << SQL
CREATE TABLE IF NOT EXISTS exchange_rates (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tanggal TEXT NOT NULL,
    waktu_tarik TEXT NOT NULL,
    base TEXT NOT NULL,
    currency TEXT NOT NULL,
    rate REAL NOT NULL,
    UNIQUE(tanggal, base, currency)
);

CREATE TEMP TABLE temp_rates (
    tanggal TEXT,
    waktu_tarik TEXT,
    base TEXT,
    currency TEXT,
    rate REAL
);

.mode csv
.import --skip 1 $CLEAN_FILE temp_rates

INSERT OR IGNORE INTO exchange_rates (tanggal, waktu_tarik, base, currency, rate)
SELECT tanggal, waktu_tarik, base, currency, rate FROM temp_rates;

DROP TABLE temp_rates;
SQL

echo "[$(date)] [LOAD] Data masuk ke $DB_FILE" >> "$LOG_FILE"
