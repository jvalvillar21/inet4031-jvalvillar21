# DevSecOps and IT Project Management Runbook

## Purpose

This runbook explains how to check the project, deploy a release, and roll back to an older release if needed.

## Check the Environment

Check that the Kubernetes node and application pods are running:

kubectl get nodes

kubectl get pods -n default

Check the application:

curl -s "http://$(kubectl get service web -o jsonpath='{.spec.clusterIP}'):8080/health"

## Run Local Checks

Run all pre-commit checks:

~/devsecops-pm-venv/bin/pre-commit run --all-files

The pre-commit hook can be installed on a fresh clone with:

~/devsecops-pm-venv/bin/pre-commit install

## GitHub Checks

Changes to master are made through pull requests. The original required Deploy checks are:

- tofu fmt and validate
- render the Prometheus chart
- security scan

The capstone also added checks for shell scripts, Dockerfiles, security, and performance.

## Deploy a Release

The web image used by Kubernetes is set in:

week-5/web.tf

Before changing the image tag, make sure the image is available in k3s.

After the pull request is merged and the Deploy gate passes, deploy with:

./week-7/deploy.sh

Check which image is running:

kubectl get deployment web -o jsonpath='{.spec.template.spec.containers[0].image}'

Then check the application health endpoint.

## Releases

Two releases were created during the capstone:

- v1.0.0
- v1.1.0

Each release has an annotated Git tag and matching web image tag.

The release history is recorded in:

capstone/devsecops-pm/CHANGELOG.md

## Rollback

To roll back a release:

1. Create a new branch.
2. Change the web image in `week-5/web.tf` to the older release.
3. Open a pull request.
4. Wait for the required checks to pass.
5. Merge the pull request.
6. Run `./week-7/deploy.sh` after the Deploy gate passes.
7. Verify the older image is running.
8. Check `/health`.

The rollback test from v1.1.0 to v1.0.0 completed in 2 minutes and 43 seconds.

## Broken Required Check

If a new required check prevents pull requests from merging, review the check and its workflow first.

The original three Deploy checks should remain required. Any change to the required-check list should also be reflected in `week-8/ruleset.json`.

## Evidence

Project evidence is stored in:

capstone/devsecops-pm/evidence/