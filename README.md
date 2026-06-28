# NGSA Web with Common Code POC

React starter app served by Vite.

## Install dependencies

This project depends on the private package `ngsa-common-code-web-poc` from AWS CodeArtifact.

Because that package name is unscoped, npm must use the CodeArtifact repository as the project registry. Configure the CodeArtifact repository with an npmjs upstream connection so public packages like React and Vite are also resolved through CodeArtifact.

Create a project `.npmrc` from `.npmrc.example`, replacing:

- `<domain>` with your CodeArtifact domain
- `<account-id>` with your AWS account ID
- `<region>` with your AWS region
- `<repository>` with your CodeArtifact repository

Then authenticate before installing:

```sh
# .env.local
AWS_REGION=ap-southeast-1
CODEARTIFACT_DOMAIN=your-domain
CODEARTIFACT_DOMAIN_OWNER=123456789012
CODEARTIFACT_REPOSITORY=your-repository

npm run codeartifact:login
npm install
```

The login script writes a local `.npmrc` with a temporary CodeArtifact token. The file is ignored by git.

CodeArtifact auth tokens expire, so rerun `npm run codeartifact:login` if installs start returning authentication errors.

## Run locally

```sh
npm run dev
```

Open http://localhost:3001.
