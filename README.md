# demo-actions

A Pipemesh dogfood repository for **GitHub Actions as an executor**: the
pipeline in `pipemesh.yaml` builds through `.github/workflows/build.yml`
(a `job_type: build` with `github_actions:`; its `dist` artifact is imported
into Pipemesh), verifies that artifact on Pipemesh's hosted compute, and
then runs `deploy_staging` and `deploy_prod`, each a `job_type: deploy`, as
`workflow_dispatch` runs of `.github/workflows/deploy.yml`. Pipemesh
orchestrates the release — stages, promotion, supersede — and Actions
provides the compute. Each Actions job's checkout is read from its
workflow file (both check out the whole revision).

**A validation of a deploy on Actions:** `deploy_staging` names a `smoke`
check under `validations:`. Once the Actions run succeeds, Pipemesh runs
`app/smoke.sh` on its hosted compute. Until it passes the deploy is
*validating* and `deploy_prod` waits.

**Reports from Actions:** a `github_actions:` job's `reports:` are the
run's Actions artifacts of the same names, imported whatever the run's
conclusion. The build uploads its tests' HTML site (`app/test.sh` →
`test-report`), each deploy a Markdown summary of what it shipped
(`deploy-summary`); both show in the job panel's Reports tab.

Nothing here is real software: `app/` is a version file and a few stand-in scripts.
