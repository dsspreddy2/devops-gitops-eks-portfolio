# 07 - Expose the App Using Ingress

## Goal

Expose the application through Kubernetes Ingress.

## Install ingress-nginx Controller

Use the official ingress-nginx deployment instructions for your Kubernetes environment.

After installation, validate:

```bash
kubectl get pods -n ingress-nginx
kubectl get svc -n ingress-nginx
```

## Enable Ingress in Helm Values

Edit:

```text
helm/go-web-app/values.yaml
```

Set:

```yaml
ingress:
  enabled: true
  className: nginx
  host: go-web-app.example.com
```

## Deploy Change

```bash
helm upgrade --install go-web-app helm/go-web-app \
  --namespace go-web-app \
  --set ingress.enabled=true
```

## Validate

```bash
kubectl get ingress -n go-web-app
kubectl describe ingress go-web-app -n go-web-app
```

## DNS

Map your DNS hostname to the external load balancer address created by the ingress controller.

For testing without DNS, use curl with a Host header:

```bash
curl -H "Host: go-web-app.example.com" http://<load-balancer-dns-name>
```
