#!/usr/bin/env bash
set -euo pipefail

LESSON_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$LESSON_DIR"

BUCKET="${BUCKET:-learning-s3-bucket}"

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
echo "Step 4: Delete Objects & Remove Bucket (s3://$BUCKET)"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

if ! aws s3api head-bucket --bucket "$BUCKET" >/dev/null 2>&1; then
  echo "Bucket 's3://$BUCKET' does not exist — nothing to clean up."
  exit 0
fi

echo "Deleting a single object (hello.txt):"
echo "Running: aws s3 rm s3://$BUCKET/hello.txt"
aws s3 rm "s3://$BUCKET/hello.txt"

echo ""
echo "Removing bucket and all remaining objects:"
echo "Running: aws s3 rb s3://$BUCKET --force"
aws s3 rb "s3://$BUCKET" --force

echo ""
echo "Remaining buckets:"
echo "Running: aws s3 ls"
aws s3 ls
