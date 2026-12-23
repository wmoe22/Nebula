#!/usr/bin/env bash
set -euo pipefail
umask 077
cd "$(dirname "$(realpath "$0")")/../.."
out=work/ged-pdf-40/followup
for folder in work work/ged-pdf-40 "$out"; do
  [[ ! -L "$folder" ]] || exit 1
done
mkdir -p "$out"
case "${1:-status}" in
  start)
    log=$(mktemp "$out/background-XXXXXX.log")
    nohup bash scripts/improve_ged.sh run >"$log" 2>&1 </dev/null &
    echo "Launcher PID $! · $log" ;;
  status|plan) exec python3 -m scripts.ged_pdf_trial.loop "${1:-status}" ;;
  run)
    if [[ -f "$out/done.json" ]]; then
      python3 -m scripts.ged_pdf_trial.loop run
    else
      uv run --no-project --python /usr/bin/python3 --with modal==1.7.0 python -m scripts.ged_pdf_trial.loop run
    fi
    python3 -m scripts.ged_pdf_trial.report
    python3 -m scripts.ged_pdf_trial.flags ;;
  report) exec python3 -m scripts.ged_pdf_trial.report ;;
  *) echo "Usage: scripts/improve_ged.sh [plan|run|start|status|report]" >&2; exit 2 ;;
esac
