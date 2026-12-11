#!/usr/bin/env bash
set -euo pipefail

LESSON_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$LESSON_DIR"

ACCOUNT_ID="${ACCOUNT_ID:-000000000000}"
GROUP_NAME="${GROUP_NAME:-developers}"
POLICY_NAME="${POLICY_NAME:-s3-read-only}"
POLICY_ARN="arn:aws:iam::${ACCOUNT_ID}:policy/${POLICY_NAME}"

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
echo "Step 2: Create Policy ($POLICY_NAME) & Attach to $GROUP_NAME"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

if aws iam get-policy --policy-arn "$POLICY_ARN" >/dev/null 2>&1; then
  echo "Policy '$POLICY_NAME' already exists — skipping creation."
else
  aws iam create-policy \
    --policy-name "$POLICY_NAME" \
    --policy-document file://Policies/s3-read-only.json
fi

echo "Attaching '$POLICY_NAME' to group '$GROUP_NAME':"
aws iam attach-group-policy \
  --group-name "$GROUP_NAME" \
  --policy-arn "$POLICY_ARN"

echo ""
echo "Attached policies for '$GROUP_NAME':"
aws iam list-attached-group-policies --group-name "$GROUP_NAME"
