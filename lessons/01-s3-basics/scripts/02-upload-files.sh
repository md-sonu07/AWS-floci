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
echo "Step 2: Upload Single Files & Sync a Folder to s3://$BUCKET"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

echo "Uploading single text file:"
echo "Running: aws s3 cp sample-files/hello.txt s3://$BUCKET/hello.txt"
aws s3 cp sample-files/hello.txt "s3://$BUCKET/hello.txt"

echo ""
echo "Uploading single JSON file:"
echo "Running: aws s3 cp sample-files/profile.json s3://$BUCKET/profile.json"
aws s3 cp sample-files/profile.json "s3://$BUCKET/profile.json"

echo ""
echo "Syncing entire sample-files/ directory under backup/ prefix:"
echo "Running: aws s3 sync sample-files/ s3://$BUCKET/backup/"
aws s3 sync sample-files/ "s3://$BUCKET/backup/"

echo ""
echo "Upload complete!"
