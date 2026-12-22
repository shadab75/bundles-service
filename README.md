# Bundles Service

Backend of the internet bundles screen in Hamrah-e Aval's Hamrah-e Man app.

```bash
bash scripts/test.sh                              # unit and integration tests (about a minute)
bash scripts/e2e.sh                               # end-to-end tests through the SMS gateway sandbox
bash scripts/deploy.sh <environment> <version>    # deploy one version to one environment
```

The operations chat bot requests deploys with a `repository_dispatch` event of type `deploy-request`;
`scripts/request-deploy.sh` sends the same request by hand.
Concurrency test - first push
Concurrency test - second push
First PR commit
