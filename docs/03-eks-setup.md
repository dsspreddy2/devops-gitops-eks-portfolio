# 03 - Create EKS Cluster

## Goal

Create an Amazon EKS cluster using eksctl.

## Review Cluster Config

File:

```text
eks/cluster.yaml
```

Important fields:

- cluster name
- AWS region
- Kubernetes version
- managed node group
- IAM OIDC enabled

## Create Cluster

```bash
eksctl create cluster -f eks/cluster.yaml
```

## Validate Cluster

```bash
kubectl get nodes
kubectl get pods -A
eksctl get cluster --region eu-central-1
```

## Update kubeconfig if Needed

```bash
aws eks update-kubeconfig \
  --region eu-central-1 \
  --name devops-gitops-demo
```

## Why OIDC Is Enabled

OIDC support allows Kubernetes service accounts and AWS IAM to be integrated securely. It is also useful for advanced cloud-native workloads.
