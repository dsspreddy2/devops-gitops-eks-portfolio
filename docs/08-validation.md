# 08 - Validation Checklist

## Cluster

```bash
kubectl get nodes
kubectl get pods -A
```

## Application

```bash
kubectl get deploy,po,svc,ingress -n go-web-app
kubectl logs -l app=go-web-app -n go-web-app
```

## Helm

```bash
helm list -n go-web-app
helm status go-web-app -n go-web-app
```

## Argo CD

```bash
kubectl get applications -n argocd
kubectl describe application go-web-app -n argocd
```

## ECR

```bash
aws ecr describe-images \
  --repository-name go-web-app \
  --region eu-central-1
```

## End-to-End Test

1. Change application response text in `app/main.go`.
2. Commit and push to `main`.
3. Confirm GitHub Actions builds and pushes image.
4. Update Helm image tag or automate the tag update step.
5. Confirm Argo CD syncs the desired state.
6. Test the application endpoint.
