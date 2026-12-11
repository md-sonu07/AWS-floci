#!/usr/bin/env bash
set -euo pipefail

TOPIC_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$TOPIC_DIR"
STATE_FILE="$TOPIC_DIR/.state.env"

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

[[ -f "$STATE_FILE" ]] && source "$STATE_FILE"
VPC_ID="${VPC_ID:-}"

echo "============================================================"
echo "Step 1: Create VPC (10.0.0.0/16)"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

if [[ -n "$VPC_ID" ]] && aws ec2 describe-vpcs --vpc-ids "$VPC_ID" >/dev/null 2>&1; then
  echo "VPC '$VPC_ID' already exists — skipping creation."
else
  VPC_ID="$(aws ec2 create-vpc --cidr-block 10.0.0.0/16 --query 'Vpc.VpcId' --output text)"
  aws ec2 create-tags --resources "$VPC_ID" --tags Key=Name,Value=learning-vpc
  echo "Created VPC: $VPC_ID"
fi

cat > "$STATE_FILE" <<EOF
VPC_ID="$VPC_ID"
PUB_SUBNET_ID="${PUB_SUBNET_ID:-}"
PRIV_SUBNET_ID="${PRIV_SUBNET_ID:-}"
IGW_ID="${IGW_ID:-}"
RTB_ID="${RTB_ID:-}"
ASSOC_ID="${ASSOC_ID:-}"
SG_ID="${SG_ID:-}"
EOF

echo ""
aws ec2 describe-vpcs --vpc-ids "$VPC_ID"
