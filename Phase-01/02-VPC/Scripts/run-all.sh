#!/usr/bin/env bash
set -euo pipefail

TOPIC_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SCRIPTS_DIR="$TOPIC_DIR/Scripts"

CLEANUP=false
for arg in "$@"; do
  case "$arg" in
    --delete|--cleanup)
      CLEANUP=true
      ;;
    -h|--help)
      echo "Usage: $(basename "$0") [--delete]"
      echo "  Runs steps 01-04 of Topic 02 (VPC)."
      echo "  Pass --delete (or --cleanup) to also run 05-delete-vpc.sh at the end."
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      echo "Usage: $(basename "$0") [--delete]" >&2
      exit 1
      ;;
  esac
done

"$SCRIPTS_DIR/01-create-vpc.sh"
echo ""
"$SCRIPTS_DIR/02-create-subnets.sh"
echo ""
"$SCRIPTS_DIR/03-create-routing.sh"
echo ""
"$SCRIPTS_DIR/04-create-security-group.sh"

if [[ "$CLEANUP" == "true" ]]; then
  echo ""
  "$SCRIPTS_DIR/05-delete-vpc.sh"
else
  echo ""
  echo "============================================================"
  echo "Topic 02 (VPC) Steps 1-4 complete!"
  echo "When you are ready to clean up, run:"
  echo "  $SCRIPTS_DIR/05-delete-vpc.sh"
  echo "============================================================"
fi
