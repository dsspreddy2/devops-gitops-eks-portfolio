#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${1:-go-web-app}"

echo "Checking namespace: ${NAMESPACE}"
kubectl get ns "${NAMESPACE}"

echo "Checking workloads"
kubectl get deploy,po,svc,ingress -n "${NAMESPACE}"

echo "Checking pod readiness"
kubectl wait --for=condition=Ready pod -l app=go-web-app -n "${NAMESPACE}" --timeout=120s

echo "Recent events"
kubectl get events -n "${NAMESPACE}" --sort-by=.lastTimestamp | tail -20
