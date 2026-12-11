#!/usr/bin/env bash
set -euo pipefail

TOPIC_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$TOPIC_DIR"
STATE_FILE="$TOPIC_DIR/.state.env"

if ! FLOCI_ENV="$(floci aws env -o text)"; then
  echo "Error: Failed to load Floci environment. Make sure Floci AWS is running:" >&2
  echo "  floci aws start --detach && floci aws wait --timeout 2m" >&2
  exit 1
fi
eval "$FLOCI_ENV"

if [[ ! "${AWS_ENDPOINT_URL:-}" =~ ^https?://(localhost|127\.0\.0\.1|localhost\.floci\.io)(:[0-9]+)?(/|$) ]]; then
  echo "Error: Refusing to run — AWS_ENDPOINT_URL ('${AWS_ENDPOINT_URL:-unset}') is not local." >&2
  exit 1
fi

[[ -f "$STATE_FILE" ]] && source "$STATE_FILE"
if [[ -z "${VPC_ID:-}" ]]; then
  echo "Error: No VPC_ID found. Run 01-create-vpc.sh first." >&2
  exit 1
fi

PUB_SUBNET_ID="${PUB_SUBNET_ID:-}"
PRIV_SUBNET_ID="${PRIV_SUBNET_ID:-}"

echo "============================================================"
echo "Step 2: Create Public & Private Subnets in $VPC_ID"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

if [[ -n "$PUB_SUBNET_ID" ]] && aws ec2 describe-subnets --subnet-ids "$PUB_SUBNET_ID" >/dev/null 2>&1; then
  echo "Public subnet '$PUB_SUBNET_ID' already exists."
else
  PUB_SUBNET_ID="$(aws ec2 create-subnet --vpc-id "$VPC_ID" --cidr-block 10.0.1.0/24 --query 'Subnet.SubnetId' --output text)"
  aws ec2 create-tags --resources "$PUB_SUBNET_ID" --tags Key=Name,Value=public-subnet
  echo "Created public subnet: $PUB_SUBNET_ID"
fi

if [[ -n "$PRIV_SUBNET_ID" ]] && aws ec2 describe-subnets --subnet-ids "$PRIV_SUBNET_ID" >/dev/null 2>&1; then
  echo "Private subnet '$PRIV_SUBNET_ID' already exists."
else
  PRIV_SUBNET_ID="$(aws ec2 create-subnet --vpc-id "$VPC_ID" --cidr-block 10.0.2.0/24 --query 'Subnet.SubnetId' --output text)"
  aws ec2 create-tags --resources "$PRIV_SUBNET_ID" --tags Key=Name,Value=private-subnet
  echo "Created private subnet: $PRIV_SUBNET_ID"
fi

cat > "$STATE_FILE" <<EOF
VPC_ID="$VPC_ID"
PUB_SUBNET_ID="$PUB_SUBNET_ID"
PRIV_SUBNET_ID="$PRIV_SUBNET_ID"
IGW_ID="${IGW_ID:-}"
RTB_ID="${RTB_ID:-}"
ASSOC_ID="${ASSOC_ID:-}"
SG_ID="${SG_ID:-}"
EOF

echo ""
aws ec2 describe-subnets --filters "Name=vpc-id,Values=$VPC_ID"
