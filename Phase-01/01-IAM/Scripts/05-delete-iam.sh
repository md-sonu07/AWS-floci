#!/usr/bin/env bash
set -euo pipefail

LESSON_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$LESSON_DIR"

ACCOUNT_ID="${ACCOUNT_ID:-000000000000}"
USER_NAME="${USER_NAME:-dev-user}"
GROUP_NAME="${GROUP_NAME:-developers}"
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
echo "Step 5: Delete IAM Resources (Clean Order)"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

if aws iam get-user --user-name "$USER_NAME" >/dev/null 2>&1; then
  for key_id in $(aws iam list-access-keys --user-name "$USER_NAME" --query 'AccessKeyMetadata[].AccessKeyId' --output text); do
    if [[ -n "$key_id" && "$key_id" != "None" ]]; then
      echo "Deleting access key '$key_id' for '$USER_NAME':"
      aws iam delete-access-key --user-name "$USER_NAME" --access-key-id "$key_id"
    fi
  done

  if aws iam get-group --group-name "$GROUP_NAME" >/dev/null 2>&1; then
    aws iam remove-user-from-group --group-name "$GROUP_NAME" --user-name "$USER_NAME" >/dev/null 2>&1 || true
  fi
  echo "Deleting user '$USER_NAME':"
  aws iam delete-user --user-name "$USER_NAME"
fi

if aws iam get-group --group-name "$GROUP_NAME" >/dev/null 2>&1; then
  aws iam detach-group-policy --group-name "$GROUP_NAME" --policy-arn "$POLICY_ARN" >/dev/null 2>&1 || true
  echo "Deleting group '$GROUP_NAME':"
  aws iam delete-group --group-name "$GROUP_NAME"
fi

if aws iam get-role --role-name "$ROLE_NAME" >/dev/null 2>&1; then
  aws iam detach-role-policy --role-name "$ROLE_NAME" --policy-arn "$POLICY_ARN" >/dev/null 2>&1 || true
  echo "Deleting role '$ROLE_NAME':"
  aws iam delete-role --role-name "$ROLE_NAME"
fi

if aws iam get-policy --policy-arn "$POLICY_ARN" >/dev/null 2>&1; then
  echo "Deleting policy '$POLICY_NAME':"
  aws iam delete-policy --policy-arn "$POLICY_ARN"
fi

echo ""
echo "Remaining users and roles:"
aws iam list-users
aws iam list-roles
