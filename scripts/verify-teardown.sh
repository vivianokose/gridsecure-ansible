#!/usr/bin/env bash
# Counts what is left of Module 15. Every number should be 0.
export AWS_PAGER=""
set -euo pipefail

REGION="${AWS_DEFAULT_REGION:-us-east-1}"
TAG="m15-ansible"

echo "instances:       $(aws ec2 describe-instances --region "$REGION" \
  --filters "Name=tag:Project,Values=$TAG" "Name=instance-state-name,Values=pending,running,stopping,stopped" \
  --query 'length(Reservations[].Instances[])' --output text)"
echo "volumes:         $(aws ec2 describe-volumes --region "$REGION" \
  --filters "Name=tag:Project,Values=$TAG" \
  --query 'length(Volumes)' --output text)"
echo "security groups: $(aws ec2 describe-security-groups --region "$REGION" \
  --filters "Name=tag:Project,Values=$TAG" \
  --query 'length(SecurityGroups)' --output text)"
echo "key pairs:       $(aws ec2 describe-key-pairs --region "$REGION" \
  --filters "Name=tag:Project,Values=$TAG" \
  --query 'length(KeyPairs)' --output text)"
