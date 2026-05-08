# 00 - Prerequisites

## Required Tools

Install and configure:

- Git
- Docker
- AWS CLI
- kubectl
- eksctl
- Helm
- Argo CD CLI, optional but useful

## AWS Requirements

You need an AWS account with permission to create:

- EKS cluster
- EC2 worker nodes
- IAM roles and policies
- ECR repository
- Elastic Load Balancer resources
- CloudFormation stacks

## Recommended AWS Region

This project uses:

```bash
eu-central-1
```

You can change it, but keep the same region across EKS, ECR, GitHub Actions, and CLI commands.

## Safety Note

Before creating resources, confirm your active AWS identity:

```bash
aws sts get-caller-identity
aws configure list
```

Do not continue if the account or region is wrong.
