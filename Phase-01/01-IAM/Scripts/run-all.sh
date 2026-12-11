#!/usr/bin/env bash
set -euo pipefail

LESSON_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SCRIPTS_DIR="$LESSON_DIR/Scripts"

CLEANUP=false
for arg in "$@"; do
  case "$arg" in
    --delete|--cleanup)
      CLEANUP=true
      ;;
    -h|--help)
      echo "Usage: $(basename "$0") [--delete]"
      echo "  Runs steps 01-04 of Lesson 01 (IAM)."
      echo "  Pass --delete (or --cleanup) to also run 05-delete-iam.sh at the end."
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      echo "Usage: $(basename "$0") [--delete]" >&2
      exit 1
      ;;
  esac
done

"$SCRIPTS_DIR/01-create-user.sh"
echo ""
"$SCRIPTS_DIR/02-create-policy.sh"
echo ""
"$SCRIPTS_DIR/03-create-role.sh"
echo ""
"$SCRIPTS_DIR/04-inspect-iam.sh"

if [[ "$CLEANUP" == "true" ]]; then
  echo ""
  "$SCRIPTS_DIR/05-delete-iam.sh"
else
  echo ""
  echo "============================================================"
  echo "Lesson 01 Steps 1-4 complete!"
  echo "Open http://localhost:4566 -> IAM to inspect your resources."
  echo "When you are ready to clean up, run:"
  echo "  $SCRIPTS_DIR/05-delete-iam.sh"
  echo "============================================================"
fi
