#!/bin/bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_FILE="$BASE_DIR/logs/pipeline.log"

echo "========================================" >> "$LOG_FILE"
echo "[$(date)] [PIPELINE] START" >> "$LOG_FILE"

bash "$BASE_DIR/scripts/01_fetch.sh"
bash "$BASE_DIR/scripts/02_clean.sh"
bash "$BASE_DIR/scripts/03_load_db.sh"
bash "$BASE_DIR/scripts/04_export_json.sh"

echo "[$(date)] [PIPELINE] SELESAI" >> "$LOG_FILE"
