#!/usr/bin/env bash
set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$0")" && pwd)"

usage() {
    cat >&2 <<'EOF'
Usage:
  ./run-handler.sh list <directory>
  ./run-handler.sh read <file>
  ./run-handler.sh write <new-file> <text>
  ./run-handler.sh mkdir <new-directory>
EOF
}

if [[ $# -lt 2 ]]; then
    usage
    exit 2
fi

if ! command -v wine >/dev/null 2>&1 || ! command -v winepath >/dev/null 2>&1; then
    echo "Error: Wine and winepath are required. Install them with: sudo apt install wine" >&2
    exit 127
fi

operation=$1
shift
linux_path=$1
shift

case "$operation" in
    list|read|write|mkdir) ;;
    *) usage; exit 2 ;;
esac

if [[ "$operation" == "write" && $# -ne 1 ]]; then
    usage
    exit 2
elif [[ "$operation" != "write" && $# -ne 0 ]]; then
    usage
    exit 2
fi

handler_path="$(winepath -w "$SCRIPT_DIR/handler.vbs")"
windows_path="$(winepath -w "$linux_path")"
exec wine cscript.exe //nologo "$handler_path" "$operation" "$windows_path" "$@"
