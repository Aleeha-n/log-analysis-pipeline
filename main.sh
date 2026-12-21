#!/bin/bash

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$BASE_DIR" || exit 1

echo "======================================"
echo "       LOG ANALYSIS PIPELINE"
echo "======================================"

mkdir -p output

echo ""
echo "[1/5] Validating Log File..."
bash scripts/validate_logs.sh || exit 1

echo ""
echo "[2/5] Running Top IP Analysis..."
bash scripts/top_ips.sh || exit 1

echo ""
echo "[3/5] Running HTTP Error Analysis..."
bash scripts/error_analysis.sh || exit 1

echo ""
echo "[4/5] Running Response Time Analysis..."
bash scripts/response_time.sh || exit 1

echo ""
echo "[5/5] Generating Combined CSV Report..."
bash scripts/generate_report.sh || exit 1

echo ""
echo "======================================"
echo "       PIPELINE COMPLETED"
echo "======================================"

echo "All generated reports:"
ls -1 output/*.csv
