#!/usr/bin/env bash
# Launch the Salt Lake traffic simulation in SUMO-GUI.

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$script_dir"

python_bin="$script_dir/.venv/bin/python"
if [[ ! -x "$python_bin" ]]; then
    echo "Missing virtual-environment Python: $python_bin" >&2
    echo "Create the environment and install dependencies before running this launcher." >&2
    exit 1
fi

exec "$python_bin" run_traffic.py --gui --mode baseline --steps 9000
