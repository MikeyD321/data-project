#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
PY="${PYTHON:-python3}"

echo "=== IN014 Pipeline ==="
for s in \
  scripts/01_clean_data.py \
  scripts/02_fix_quality.py \
  scripts/03_dashboard.py \
  scripts/04_time_analysis.py \
  scripts/05_csat_model.py \
  scripts/06_resolution_prediction.py \
  scripts/07_sentiment_classifier.py \
  scripts/08_agent_reply_demo.py \
  scripts/generate_report.py
do
  echo ">>> $s"
  "$PY" "$s"
  echo
done
echo "Done. Open report.md and outputs/charts/dashboard.html"
