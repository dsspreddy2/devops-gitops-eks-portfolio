# 05 - Configure GitHub Actions OIDC with AWS

## Goal

Allow GitHub Actions to push Docker images to Amazon ECR without storing long-lived AWS access keys.

## Why OIDC

GitHub Actions can request a short-lived OIDC token. AWS trusts that token through an IAM identity provider and role trust policy.

This is safer than storing AWS access keys as GitHub secrets.

## High-Level Steps

1. Create an AWS IAM OIDC provider for GitHub.
2. Create an IAM role trusted by your GitHub repository.
3. Attach limited ECR permissions to the role.
4. Store only the role ARN in GitHub secrets.
5. Use `aws-actions/configure-aws-credentials` in the workflow.

## GitHub Secret Required

Create this GitHub repository secret:

```text
AWS_GITHUB_ACTIONS_ROLE_ARN
```

Example value:

```text
arn:aws:iam::<account-id>:role/github-actions-ecr-push-role
```

## Workflow File

```text
.github/workflows/ci-build-push-ecr.yml
```

## Required Workflow Permission

The workflow requires:

```yaml
permissions:
  id-token: write
  contents: read
```

## Recommended Security Boundary

Restrict the trust policy to your GitHub repository and branch.

Example condition should include your repository name and branch reference, not all repositories.
