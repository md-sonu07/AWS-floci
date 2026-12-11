#!/usr/bin/env bash
set -euo pipefail

LESSON_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$LESSON_DIR"

GROUP_NAME="${GROUP_NAME:-developers}"

# Load Floci AWS environment variables for this shell
if ! FLOCI_ENV="$(floci aws env -o text)"; then
  echo "Error: Failed to load Floci environment. Make sure Floci AWS is running:" >&2
  echo "  floci aws start --detach && floci aws wait --timeout 2m" >&2
  exit 1
fi
eval "$FLOCI_ENV"

# Safety check: verify we are talking to local Floci, never real AWS
if [[ ! "${AWS_ENDPOINT_URL:-}" =~ ^https?://(localhost|127\.0\.0\.1|localhost\.floci\.io)(:[0-9]+)?(/|$) ]]; then
  echo "Error: Refusing to run — AWS_ENDPOINT_URL ('${AWS_ENDPOINT_URL:-unset}') is not local." >&2
  exit 1
fi

echo "============================================================"
echo "Step 4: Inspect Local IAM & STS State"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

echo "1) Caller identity (STS):"
aws sts get-caller-identity

echo ""
echo "2) Users:"
aws iam list-users

echo ""
echo "3) Groups:"
aws iam list-groups

echo ""
echo "4) Custom policies:"
aws iam list-policies --scope Local

echo ""
echo "5) Roles:"
aws iam list-roles

echo ""
echo "6) Policies attached to '$GROUP_NAME':"
if aws iam get-group --group-name "$GROUP_NAME" >/dev/null 2>&1; then
  aws iam list-attached-group-policies --group-name "$GROUP_NAME"
else
  echo "Group '$GROUP_NAME' does not exist."
fi
