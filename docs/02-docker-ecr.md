# 02 - Build and Push Image to Amazon ECR

## Goal

Build a Docker image and push it to Amazon ECR.

## Create ECR Repository

```bash
aws ecr create-repository \
  --repository-name go-web-app \
  --region eu-central-1
```

## Authenticate Docker to ECR

```bash
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
AWS_REGION=eu-central-1
ECR_REPO=go-web-app

aws ecr get-login-password --region "${AWS_REGION}" | \
docker login --username AWS --password-stdin \
"${ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"
```

## Build and Push

```bash
IMAGE_TAG=v1
IMAGE_URI="${ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPO}:${IMAGE_TAG}"

docker build -t "${IMAGE_URI}" .
docker push "${IMAGE_URI}"
```

## Validate

```bash
aws ecr describe-images \
  --repository-name go-web-app \
  --region eu-central-1
```

## Portfolio Note

Mention that images are versioned with immutable tags such as Git commit SHA in CI/CD.
