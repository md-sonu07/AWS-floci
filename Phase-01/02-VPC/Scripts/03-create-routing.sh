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
if [[ -z "${VPC_ID:-}" || -z "${PUB_SUBNET_ID:-}" ]]; then
  echo "Error: Missing VPC_ID or PUB_SUBNET_ID. Run 01 and 02 first." >&2
  exit 1
fi

IGW_ID="${IGW_ID:-}"
RTB_ID="${RTB_ID:-}"
ASSOC_ID="${ASSOC_ID:-}"

echo "============================================================"
echo "Step 3: Create Internet Gateway & Public Route Table"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

if [[ -n "$IGW_ID" ]] && aws ec2 describe-internet-gateways --internet-gateway-ids "$IGW_ID" >/dev/null 2>&1; then
  echo "Internet Gateway '$IGW_ID' already exists."
else
  IGW_ID="$(aws ec2 create-internet-gateway --query 'InternetGateway.InternetGatewayId' --output text)"
  aws ec2 attach-internet-gateway --vpc-id "$VPC_ID" --internet-gateway-id "$IGW_ID"
  echo "Created and attached IGW: $IGW_ID"
fi

if [[ -n "$RTB_ID" ]] && aws ec2 describe-route-tables --route-table-ids "$RTB_ID" >/dev/null 2>&1; then
  echo "Route Table '$RTB_ID' already exists."
else
  RTB_ID="$(aws ec2 create-route-table --vpc-id "$VPC_ID" --query 'RouteTable.RouteTableId' --output text)"
  aws ec2 create-route --route-table-id "$RTB_ID" --destination-cidr-block 0.0.0.0/0 --gateway-id "$IGW_ID" >/dev/null
  ASSOC_ID="$(aws ec2 associate-route-table --route-table-id "$RTB_ID" --subnet-id "$PUB_SUBNET_ID" --query 'AssociationId' --output text)"
  echo "Created Route Table '$RTB_ID' and associated with '$PUB_SUBNET_ID'."
fi

cat > "$STATE_FILE" <<EOF
VPC_ID="$VPC_ID"
PUB_SUBNET_ID="$PUB_SUBNET_ID"
PRIV_SUBNET_ID="${PRIV_SUBNET_ID:-}"
IGW_ID="$IGW_ID"
RTB_ID="$RTB_ID"
ASSOC_ID="$ASSOC_ID"
SG_ID="${SG_ID:-}"
EOF

echo ""
aws ec2 describe-route-tables --route-table-ids "$RTB_ID"
