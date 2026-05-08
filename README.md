# DevOps GitOps EKS Portfolio Project

## Project Goal

This repository demonstrates an end-to-end DevOps and GitOps workflow for a containerized web application on AWS EKS.

The goal is not only to deploy an application, but to show a production-style delivery flow:

```text
Developer Commit
   ↓
GitHub Actions CI
   ↓
Docker Build
   ↓
Amazon ECR Image Push
   ↓
Helm Chart Update
   ↓
Argo CD Sync
   ↓
AWS EKS Deployment
   ↓
Ingress / Load Balancer Access
```

## What This Project Demonstrates

- Containerization using Docker
- CI pipeline using GitHub Actions
- Secure AWS authentication using GitHub OIDC instead of long-lived AWS keys
- Image storage in Amazon ECR
- Kubernetes deployment on Amazon EKS
- Helm-based Kubernetes packaging
- GitOps deployment using Argo CD
- External access using Kubernetes Ingress and ingress-nginx
- Validation and cleanup steps for cost control

## Repository Structure

```text
.
├── app/                         # Sample Go web application
├── helm/go-web-app/             # Helm chart for Kubernetes deployment
├── argocd/                      # Argo CD Application manifest
├── eks/                         # eksctl cluster configuration
├── .github/workflows/           # GitHub Actions workflow
├── scripts/                     # Helper scripts
└── docs/                        # Step-by-step documentation
```

## Implementation Order

Follow the documentation in this order:

1. [Prerequisites](docs/00-prerequisites.md)
2. [Run the App Locally](docs/01-local-run.md)
3. [Build and Push Image to ECR](docs/02-docker-ecr.md)
4. [Create EKS Cluster](docs/03-eks-setup.md)
5. [Deploy with Helm](docs/04-helm-deployment.md)
6. [Configure GitHub Actions OIDC](docs/05-github-actions-oidc.md)
7. [Deploy with Argo CD](docs/06-argocd-gitops.md)
8. [Expose App Using Ingress](docs/07-ingress.md)
9. [Validate End-to-End Flow](docs/08-validation.md)
10. [Cleanup AWS Resources](docs/09-cleanup.md)
11. [Interview Notes](docs/10-interview-notes.md)

## Architecture

```text
GitHub Repository
   ├── Application Source Code
   ├── GitHub Actions Workflow
   ├── Helm Chart
   └── Argo CD Application Manifest
          ↓
GitHub Actions
   ├── Build Docker Image
   ├── Authenticate to AWS using OIDC
   └── Push Image to Amazon ECR
          ↓
Amazon ECR
   └── Stores versioned container images
          ↓
Argo CD
   └── Watches Git repository and syncs desired state
          ↓
Amazon EKS
   ├── Deployment
   ├── Service
   └── Ingress
          ↓
AWS Load Balancer / DNS
   └── User accesses application
```

## Official Documentation References

This project is intentionally based on official documentation:

- AWS EKS eksctl getting started
- Amazon ECR image push documentation
- GitHub Actions OIDC with AWS
- Helm chart documentation
- Kubernetes Service and Ingress documentation
- ingress-nginx controller documentation
- Argo CD getting started and declarative setup documentation

## Cost Warning

AWS EKS, worker nodes, NAT gateways, and load balancers can generate cost.


