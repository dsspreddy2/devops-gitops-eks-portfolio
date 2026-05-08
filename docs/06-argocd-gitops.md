# 06 - Deploy with Argo CD GitOps

## Goal

Use Argo CD to sync the Kubernetes deployment from Git.

## Install Argo CD

```bash
kubectl create namespace argocd

kubectl apply -n argocd \
  -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

## Check Argo CD Pods

```bash
kubectl get pods -n argocd
```

## Access Argo CD UI Locally

```bash
kubectl port-forward svc/argocd-server -n argocd 8081:443
```

Open:

```text
https://localhost:8081
```

## Apply Application Manifest

Edit:

```text
argocd/application.yaml
```

Replace the GitHub repository URL.

Then apply:

```bash
kubectl apply -f argocd/application.yaml
```

## Validate

```bash
kubectl get applications -n argocd
kubectl get deploy,po,svc -n go-web-app
```

## GitOps Explanation

Argo CD continuously compares the live cluster state with the desired state stored in Git. If the live state differs, the application becomes OutOfSync.
