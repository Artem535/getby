#!/usr/bin/env bash
# Runs Open Design from a local source checkout (see https://opendesigner.io/quickstart).
# UI: http://localhost:7456, daemon: http://127.0.0.1:7457
#
# Usage:
#   ./run.sh          # foreground web UI
#   ./run.sh start    # background web UI
#   ./run.sh stop
#   ./run.sh status
#   ./run.sh logs
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
app="$here/app"

# Open Design 0.27.x requires OpenCode v1. OpenCode v2 removed --dir/--pure.
opencode_v1="${OD_OPENCODE_V1_HOME:-$HOME/.local/share/open-design/opencode-v1}"

# The project requires Node ~24; the system Node 26 may not work.
export PATH="$opencode_v1/node_modules/.bin:$HOME/.local/node24/bin:$PATH"
export XDG_CONFIG_HOME="$opencode_v1/xdg-config"
export XDG_DATA_HOME="$opencode_v1/xdg-data"

cd "$app"

command="${1:-run}"
shift || true

case "$command" in
    run|start|restart)
        exec pnpm tools-dev "$command" web --daemon-port 7457 --web-port 7456 "$@"
        ;;
    *)
        exec pnpm tools-dev "$command" "$@"
        ;;
esac
