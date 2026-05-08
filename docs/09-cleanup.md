# 09 - Cleanup AWS Resources

## Goal

Avoid unnecessary AWS cost.

## Delete Argo CD Application

```bash
kubectl delete -f argocd/application.yaml || true
```

## Delete Helm Release

```bash
helm uninstall go-web-app -n go-web-app || true
kubectl delete namespace go-web-app || true
```

## Delete ingress-nginx

Follow the same installation method you used and uninstall the ingress-nginx controller.

Then verify load balancers are removed:

```bash
aws elbv2 describe-load-balancers --region eu-central-1
```

## Delete EKS Cluster

```bash
eksctl delete cluster \
  --name devops-gitops-demo \
  --region eu-central-1
```

## Delete ECR Repository

Only do this if you no longer need the pushed images:

```bash
aws ecr delete-repository \
  --repository-name go-web-app \
  --region eu-central-1 \
  --force
```

## Final Verification

Run:

```bash
bash scripts/cleanup-check.sh devops-gitops-demo eu-central-1
```

Confirm:

- no EKS cluster
- no active load balancer
- no unnecessary ECR repository
- no related CloudFormation stacks
- no unwanted EC2 instances or volumes

## Important Production Habit

Never assume cleanup is complete only because the cluster delete command finished. Always verify load balancers, EBS volumes, security groups, and CloudFormation stacks.
