# 10 - Notes

## Project Explanation

This is end-to-end DevOps and GitOps workflow for a Go web application on AWS EKS. I containerized the application using Docker, pushed images to Amazon ECR, and used GitHub Actions for CI. For AWS authentication from GitHub Actions, I used OIDC instead of long-lived access keys. The Kubernetes deployment was packaged using Helm, and Argo CD was used for GitOps-based continuous delivery. The application was exposed using Kubernetes Ingress through ingress-nginx.

## What Problem This Solves

It standardizes the deployment process and reduces manual changes in the cluster. Git becomes the source of truth, and Argo CD continuously reconciles the cluster state with the desired state in the repository.

## Key Technical Points

- Docker image is built from application source.
- Image is stored in Amazon ECR.
- GitHub Actions authenticates to AWS using OIDC.
- Helm provides reusable Kubernetes packaging.
- Argo CD provides GitOps deployment and drift detection.
- EKS provides managed Kubernetes control plane.
- Ingress provides HTTP routing to the application.

## SRE Angle

- Health probes are configured for liveness and readiness.
- Deployment status is validated using kubectl, Helm, and Argo CD.
- Cleanup checks are documented to avoid cloud cost leakage.
- The repo separates application, deployment, and operational documentation.

## Possible Enhancements

- Add Trivy image scanning.
- Add Terraform for EKS and IAM provisioning.
- Add Prometheus and Grafana.
- Add External Secrets Operator.
- Add NetworkPolicy.
- Add HPA.
- Add automated Helm image tag update.
