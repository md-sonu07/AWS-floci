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

SG_ID="${SG_ID:-}"

echo "============================================================"
echo "Step 4: Create Security Group (web-sg) in $VPC_ID"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

if [[ -n "$SG_ID" ]] && aws ec2 describe-security-groups --group-ids "$SG_ID" >/dev/null 2>&1; then
  echo "Security Group '$SG_ID' already exists."
else
  SG_ID="$(aws ec2 create-security-group --group-name web-sg --description "Web access" --vpc-id "$VPC_ID" --query 'GroupId' --output text)"
  aws ec2 authorize-security-group-ingress --group-id "$SG_ID" --protocol tcp --port 80 --cidr 0.0.0.0/0 >/dev/null
  aws ec2 authorize-security-group-ingress --group-id "$SG_ID" --protocol tcp --port 22 --cidr 0.0.0.0/0 >/dev/null
  echo "Created Security Group: $SG_ID"
fi

cat > "$STATE_FILE" <<EOF
VPC_ID="$VPC_ID"
PUB_SUBNET_ID="${PUB_SUBNET_ID:-}"
PRIV_SUBNET_ID="${PRIV_SUBNET_ID:-}"
IGW_ID="${IGW_ID:-}"
RTB_ID="${RTB_ID:-}"
ASSOC_ID="${ASSOC_ID:-}"
SG_ID="$SG_ID"
EOF

echo ""
aws ec2 describe-security-groups --group-ids "$SG_ID"
