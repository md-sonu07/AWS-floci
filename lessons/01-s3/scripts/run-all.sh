#!/usr/bin/env bash
set -euo pipefail

LESSON_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SCRIPTS_DIR="$LESSON_DIR/scripts"

CLEANUP=false
for arg in "$@"; do
  case "$arg" in
    --delete|--cleanup)
      CLEANUP=true
      ;;
    -h|--help)
      echo "Usage: $(basename "$0") [--delete]"
      echo "  Runs steps 01-03 of Lesson 01 (S3)."
      echo "  Pass --delete (or --cleanup) to also run 04-delete-bucket.sh at the end."
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      echo "Usage: $(basename "$0") [--delete]" >&2
      exit 1
      ;;
  esac
done

"$SCRIPTS_DIR/01-create-bucket.sh"
echo ""
"$SCRIPTS_DIR/02-upload-files.sh"
echo ""
"$SCRIPTS_DIR/03-download-files.sh"

if [[ "$CLEANUP" == "true" ]]; then
  echo ""
  "$SCRIPTS_DIR/04-delete-bucket.sh"
else
  echo ""
  echo "============================================================"
  echo "Lesson 01 Steps 1-3 complete!"
  echo "Open http://localhost:4566 -> Floci UI to inspect your bucket."
  echo "When you are ready to clean up, run:"
  echo "  $SCRIPTS_DIR/04-delete-bucket.sh"
  echo "============================================================"
fi
