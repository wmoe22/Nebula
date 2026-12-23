#!/usr/bin/env bash
# One launch runs the scan, repair decisions, PDF checks and candidate assembly.
set -euo pipefail
umask 077
cd "$(dirname "$(realpath "$0")")/../.."
out=work/ged-cleaner
if [[ -L work || -L "$out" ]]; then echo "Refusing redirected report folder" >&2; exit 1; fi
mkdir -p "$out"
case "${1:-run}" in
  verify-github)
    exec uv run --no-project --python /usr/bin/python3 --with modal==1.7.0 python -c 'from scripts.ged_data_cleaner.fetch import check; check()' ;;
  status)
    python3 -m scripts.ged_data_cleaner.runner --status
    if [[ -e "$out/manifest.json" ]] && python3 -c 'import json; s=json.load(open("work/ged-cleaner/manifest.json"))["sections"]; exit(bool(s["pending"]+s["rejected"]))'; then
      python3 -m scripts.ged_data_cleaner.repair
    fi
    exit 0 ;;
  local)
    exec python3 -m scripts.ged_data_cleaner.runner ;;
  start)
    log=$(mktemp "$out/background-XXXXXX.log")
    nohup bash scripts/clean_ged.sh run >"$log" 2>&1 </dev/null &
    echo "Launcher PID $! · $log"
    echo "Check progress with scripts/clean_ged.sh status"
    exit 0 ;;
  run|build) ;;
  *) echo "Usage: scripts/clean_ged.sh [run|start|status|local|build|verify-github]" >&2; exit 2 ;;
esac

exec 9>>"$out/launch.lock"
if ! flock -n 9; then
  echo "A local GED scan is already running. No new job started."
  exit 1
fi
run_modal_stage() {
  local log
  log=$(mktemp "$out/modal-XXXXXX.log")
  echo "Starting one paid Modal batch (one A100, 25-minute invocation limit)."
  echo "Detailed log: $log"
  if ! uv run --no-project --python /usr/bin/python3 --with modal==1.7.0 python -m "$@" 2>&1 |
    tee "$log" | grep --line-buffered -E '^(Sending |Verified shard|Progress |Rejected |https://modal.com/|.*pending.*flags,|Local run allowance)'; then
    echo "Stopped early. Check $log and run scripts/clean_ged.sh status." >&2
    exit 1
  fi
}

python3 scripts/index_ged_reference_visuals.py --check
if [[ "${1:-run}" != build ]]; then
  python3 -m scripts.ged_data_cleaner.runner
  pending=$(python3 -c 'import json; s=json.load(open("work/ged-cleaner/manifest.json"))["sections"]; print(s["pending"]+s["retryable"])')
  if [[ "$pending" != 0 ]]; then
    run_modal_stage scripts.ged_data_cleaner.runner --modal all
  fi
  pending=$(python3 -m scripts.ged_data_cleaner.repair --pending)
  if [[ "$pending" != 0 ]]; then
    run_modal_stage scripts.ged_data_cleaner.repair --model
  else
    echo "All repair decisions saved. No repair GPU requested."
  fi
fi
python3 -m scripts.ged_data_cleaner.repair --build
python3 scripts/index_ged_reference_visuals.py --check
