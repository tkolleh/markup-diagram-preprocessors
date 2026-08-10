#!/bin/sh
# Converts a Markdown document to an HTML fragment.
# Pipes stdin through the D2+Mermaid preprocessors then pandoc.
# Raw HTML blocks (e.g. inline SVG from diagram preprocessors) pass through untouched.
#
# Usage: process-markdown.sh [-v]
#   -v  Verbose mode (forwarded to process-markup.sh)
#
# Input:  stdin  (Markdown)
# Output: stdout (HTML fragment, no <html>/<head> wrapper)

export PATH="/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin:$PATH"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ORCH="$SCRIPT_DIR/process-markup.sh"

if [ ! -f "$ORCH" ]; then
  echo "[process-markdown] ERROR: process-markup.sh not found at: $ORCH" >&2
  exit 1
fi

command -v pandoc >/dev/null 2>&1 || {
  echo "[process-markdown] ERROR: pandoc not found on PATH" >&2
  exit 1
}

VERBOSE=""
while [ $# -gt 0 ]; do
  case "$1" in
    -v) VERBOSE="-v"; shift ;;
    *)  shift ;;
  esac
done

"$ORCH" -f md $VERBOSE | pandoc --from=markdown --to=html5
