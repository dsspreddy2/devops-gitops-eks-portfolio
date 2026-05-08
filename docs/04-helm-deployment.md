# 04 - Deploy Application with Helm

## Goal

Deploy the app to Kubernetes using a Helm chart.

## Update Image Repository

Edit:

```text
helm/go-web-app/values.yaml
```

Replace:

```text
REPLACE_WITH_ACCOUNT_ID
```

with your AWS account ID.

## Lint Helm Chart

```bash
helm lint helm/go-web-app
```

## Template Render Check

```bash
helm template go-web-app helm/go-web-app
```

## Install

```bash
helm upgrade --install go-web-app helm/go-web-app \
  --namespace go-web-app \
  --create-namespace \
  --set image.tag=v1
```

## Validate

```bash
kubectl get deploy,po,svc -n go-web-app
kubectl describe deploy go-web-app -n go-web-app
```

## Local Port Forward Test

```bash
kubectl port-forward svc/go-web-app 8080:80 -n go-web-app
```

Open:

```text
http://localhost:8080
```
