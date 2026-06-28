#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="$PROJECT_ROOT/.env.local"

if [[ ! -f "$ENV_FILE" ]]; then
  echo "Missing $ENV_FILE"
  echo "Create it with CODEARTIFACT_DOMAIN, CODEARTIFACT_DOMAIN_OWNER, CODEARTIFACT_REPOSITORY, and AWS_REGION."
  exit 1
fi

set -a
source "$ENV_FILE"
set +a

: "${AWS_REGION:?Set AWS_REGION, for example ap-southeast-1}"
: "${CODEARTIFACT_DOMAIN:?Set CODEARTIFACT_DOMAIN}"
: "${CODEARTIFACT_DOMAIN_OWNER:?Set CODEARTIFACT_DOMAIN_OWNER with your AWS account ID}"
: "${CODEARTIFACT_REPOSITORY:?Set CODEARTIFACT_REPOSITORY}"

AWS_PROFILE="${AWS_PROFILE:-awsnonprodngapp}"

AWS_ARGS=(--profile "$AWS_PROFILE" --region "$AWS_REGION")

REPOSITORY_ENDPOINT="$(aws "${AWS_ARGS[@]}" codeartifact get-repository-endpoint \
  --domain "$CODEARTIFACT_DOMAIN" \
  --domain-owner "$CODEARTIFACT_DOMAIN_OWNER" \
  --repository "$CODEARTIFACT_REPOSITORY" \
  --format npm \
  --query repositoryEndpoint \
  --output text)"

AUTH_TOKEN="$(aws "${AWS_ARGS[@]}" codeartifact get-authorization-token \
  --domain "$CODEARTIFACT_DOMAIN" \
  --domain-owner "$CODEARTIFACT_DOMAIN_OWNER" \
  --query authorizationToken \
  --output text)"

AUTH_REGISTRY="${REPOSITORY_ENDPOINT#https:}"

cat > "$PROJECT_ROOT/.npmrc" <<EOF
registry=https://registry.npmjs.org/
@ngsa:registry=$REPOSITORY_ENDPOINT
${AUTH_REGISTRY}:_authToken=$AUTH_TOKEN
EOF

chmod 0600 "$PROJECT_ROOT/.npmrc"

echo "CodeArtifact npm auth written to $PROJECT_ROOT/.npmrc"
