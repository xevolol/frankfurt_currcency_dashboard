#!/bin/bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW_DIR="$BASE_DIR/data/raw"
LOG_FILE="$BASE_DIR/logs/pipeline.log"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
OUT_FILE="$RAW_DIR/rates_${TIMESTAMP}.json"

API_URL="https://api.frankfurter.dev/v1/latest?base=USD&symbols=IDR,SGD,EUR,JPY"

echo "[$(date)] [FETCH] Menarik data dari Frankfurter API..." >> "$LOG_FILE"

if curl -sf --max-time 15 -A "Mozilla/5.0" "$API_URL" -o "$OUT_FILE"; then
    if [ -s "$OUT_FILE" ]; then
        echo "[$(date)] [FETCH] Berhasil disimpan ke $OUT_FILE" >> "$LOG_FILE"
        echo "$OUT_FILE" > "$RAW_DIR/latest_file.txt"
    else
        echo "[$(date)] [FETCH] ERROR: File JSON kosong!" >> "$LOG_FILE"
        rm -f "$OUT_FILE"
        exit 1
    fi
else
    echo "[$(date)] [FETCH] ERROR: Gagal menghubungi API" >> "$LOG_FILE"
    exit 1
fi
