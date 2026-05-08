#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${1:-devops-gitops-demo}"
REGION="${2:-eu-central-1}"

echo "EKS clusters"
aws eks list-clusters --region "${REGION}"

echo "Load balancers"
aws elbv2 describe-load-balancers --region "${REGION}" --query 'LoadBalancers[].{Name:LoadBalancerName,DNS:DNSName,State:State.Code}' --output table || true

echo "Target groups"
aws elbv2 describe-target-groups --region "${REGION}" --query 'TargetGroups[].TargetGroupName' --output table || true

echo "ECR repositories"
aws ecr describe-repositories --region "${REGION}" --query 'repositories[].repositoryName' --output table || true

echo "CloudFormation stacks related to cluster"
aws cloudformation describe-stacks --region "${REGION}" \
  --query "Stacks[?contains(StackName, '${CLUSTER_NAME}')].{Name:StackName,Status:StackStatus}" \
  --output table || true
