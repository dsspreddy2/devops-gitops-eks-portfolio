# 01 - Run the App Locally

## Goal

Validate the application before containerizing it.

## Run Go App

```bash
cd app
go run main.go
```

Open:

```text
http://localhost:8080
```

Health endpoint:

```text
http://localhost:8080/healthz
```

## Expected Result

```text
DevOps GitOps EKS Portfolio App is running
```

and:

```text
ok
```

## Why This Step Matters

In DevOps troubleshooting, always confirm the application works locally before debugging Docker, Kubernetes, networking, or cloud issues.
