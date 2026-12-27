#!/bin/bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW_DIR="$BASE_DIR/data/raw"
CLEAN_DIR="$BASE_DIR/data/clean"
LOG_FILE="$BASE_DIR/logs/pipeline.log"

LATEST_FILE=$(cat "$RAW_DIR/latest_file.txt")
CLEAN_FILE="$CLEAN_DIR/rates_clean.csv"
WAKTU_TARIK=$(date +"%Y-%m-%d %H:%M:%S")

echo "[$(date)] [CLEAN] Memproses $LATEST_FILE..." >> "$LOG_FILE"

echo "tanggal,waktu_tarik,base,currency,rate" > "$CLEAN_FILE"

jq -r --arg wt "$WAKTU_TARIK" '
  .date as $tgl |
  .base as $base |
  .rates | to_entries[] |
  [$tgl, $wt, $base, .key, .value] | @csv
' "$LATEST_FILE" | tr -d '"' >> "$CLEAN_FILE"

echo "[$(date)] [CLEAN] Selesai -> $CLEAN_FILE" >> "$LOG_FILE"
