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
echo "Step 3: List Objects, Inspect Metadata & Download Files"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

echo "Listing all objects recursively:"
echo "Running: aws s3 ls s3://$BUCKET/ --recursive --human-readable --summarize"
aws s3 ls "s3://$BUCKET/" --recursive --human-readable --summarize

echo ""
echo "Inspecting low-level object metadata for hello.txt:"
echo "Running: aws s3api head-object --bucket $BUCKET --key hello.txt"
aws s3api head-object --bucket "$BUCKET" --key hello.txt

echo ""
echo "Streaming hello.txt content directly to terminal:"
echo "Running: aws s3 cp s3://$BUCKET/hello.txt -"
aws s3 cp "s3://$BUCKET/hello.txt" -

echo ""
echo "Downloading hello.txt and profile.json into downloads/:"
mkdir -p downloads
aws s3 cp "s3://$BUCKET/hello.txt" downloads/hello.txt
aws s3 cp "s3://$BUCKET/profile.json" downloads/profile.json

echo ""
echo "Downloaded files in $LESSON_DIR/downloads:"
ls -lh downloads/
