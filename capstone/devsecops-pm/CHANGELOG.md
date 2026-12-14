# Changelog

## v1.1.0

Second version release.

### Changes

- Added the application version to the `/health` response.
- Updated the deployed web image to `week-4-web:v1.1.0`.

### Testing

- OpenTofu formatting and validation passed.
- The `v1.1.0` image was built and imported into k3s before deployment.

## v1.0.0

Initial DevSecOps and IT Project Management capstone release.

### Included

- PR #23 - Week 11 Capstone Kickoff
- Added ShellCheck, Hadolint, and Trivy CI checks
- Expanded the k6 performance test with a check success-rate threshold
- Added pre-commit checks
- Added environment and branch protection evidence
- Added the control matrix, risk register, roadmap, and QA test plan
- Changed the deployed web image tag to `week-4-web:v1.0.0`

### Testing

- PR #24 demonstrated the ShellCheck gate rejecting a bad shell script
- PR #25 demonstrated the Hadolint gate rejecting a Dockerfile problem
- PR #26 demonstrated the k6 performance gate rejecting a failed threshold