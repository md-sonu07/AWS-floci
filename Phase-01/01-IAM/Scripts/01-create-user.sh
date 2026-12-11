#!/usr/bin/env bash
set -euo pipefail

LESSON_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$LESSON_DIR"

USER_NAME="${USER_NAME:-dev-user}"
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
echo "Step 1: Create IAM User ($USER_NAME) & Group ($GROUP_NAME)"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

if aws iam get-user --user-name "$USER_NAME" >/dev/null 2>&1; then
  echo "User '$USER_NAME' already exists — skipping creation."
else
  aws iam create-user --user-name "$USER_NAME"
fi

if aws iam get-group --group-name "$GROUP_NAME" >/dev/null 2>&1; then
  echo "Group '$GROUP_NAME' already exists — skipping creation."
else
  aws iam create-group --group-name "$GROUP_NAME"
fi

echo "Adding '$USER_NAME' to '$GROUP_NAME':"
aws iam add-user-to-group --group-name "$GROUP_NAME" --user-name "$USER_NAME"

echo ""
echo "Users:"
aws iam list-users
echo ""
echo "Groups:"
aws iam list-groups
