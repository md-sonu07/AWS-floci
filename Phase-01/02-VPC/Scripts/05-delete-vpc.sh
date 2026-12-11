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

if [[ ! -f "$STATE_FILE" ]]; then
  echo "No .state.env found — nothing to clean up."
  exit 0
fi
source "$STATE_FILE"

echo "============================================================"
echo "Step 5: Delete VPC Resources (Reverse Order)"
echo "Endpoint: $AWS_ENDPOINT_URL"
echo "============================================================"

if [[ -n "${SG_ID:-}" ]] && aws ec2 describe-security-groups --group-ids "$SG_ID" >/dev/null 2>&1; then
  echo "Deleting Security Group '$SG_ID':"
  aws ec2 delete-security-group --group-id "$SG_ID"
fi

if [[ -n "${ASSOC_ID:-}" ]]; then
  aws ec2 disassociate-route-table --association-id "$ASSOC_ID" >/dev/null 2>&1 || true
fi

if [[ -n "${RTB_ID:-}" ]] && aws ec2 describe-route-tables --route-table-ids "$RTB_ID" >/dev/null 2>&1; then
  echo "Deleting Route Table '$RTB_ID':"
  aws ec2 delete-route-table --route-table-id "$RTB_ID"
fi

if [[ -n "${IGW_ID:-}" ]] && aws ec2 describe-internet-gateways --internet-gateway-ids "$IGW_ID" >/dev/null 2>&1; then
  if [[ -n "${VPC_ID:-}" ]]; then
    aws ec2 detach-internet-gateway --internet-gateway-id "$IGW_ID" --vpc-id "$VPC_ID" >/dev/null 2>&1 || true
  fi
  echo "Deleting Internet Gateway '$IGW_ID':"
  aws ec2 delete-internet-gateway --internet-gateway-id "$IGW_ID"
fi

if [[ -n "${PUB_SUBNET_ID:-}" ]] && aws ec2 describe-subnets --subnet-ids "$PUB_SUBNET_ID" >/dev/null 2>&1; then
  echo "Deleting Public Subnet '$PUB_SUBNET_ID':"
  aws ec2 delete-subnet --subnet-id "$PUB_SUBNET_ID"
fi

if [[ -n "${PRIV_SUBNET_ID:-}" ]] && aws ec2 describe-subnets --subnet-ids "$PRIV_SUBNET_ID" >/dev/null 2>&1; then
  echo "Deleting Private Subnet '$PRIV_SUBNET_ID':"
  aws ec2 delete-subnet --subnet-id "$PRIV_SUBNET_ID"
fi

if [[ -n "${VPC_ID:-}" ]] && aws ec2 describe-vpcs --vpc-ids "$VPC_ID" >/dev/null 2>&1; then
  echo "Deleting VPC '$VPC_ID':"
  aws ec2 delete-vpc --vpc-id "$VPC_ID"
fi

rm -f "$STATE_FILE"
echo "VPC cleanup complete!"
