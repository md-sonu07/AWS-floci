#!/usr/bin/env bash
set -euo pipefail

LESSON_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$LESSON_DIR"

ACCOUNT_ID="${ACCOUNT_ID:-000000000000}"
ROLE_NAME="${ROLE_NAME:-app-role}"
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
echo "Step 3: Create IAM Role ($ROLE_NAME) & Attach Policy"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

if aws iam get-role --role-name "$ROLE_NAME" >/dev/null 2>&1; then
  echo "Role '$ROLE_NAME' already exists — skipping creation."
else
  aws iam create-role \
    --role-name "$ROLE_NAME" \
    --assume-role-policy-document file://Policies/lambda-trust.json
fi

echo "Attaching '$POLICY_NAME' to role '$ROLE_NAME':"
aws iam attach-role-policy \
  --role-name "$ROLE_NAME" \
  --policy-arn "$POLICY_ARN"

echo ""
echo "Roles:"
aws iam list-roles
