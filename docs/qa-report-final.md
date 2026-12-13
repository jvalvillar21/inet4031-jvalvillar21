# Final QA Report

## Week 11 Test Plan

These tests are used to verify the DevSecOps checks added during the capstone project.

| Test | Expected Result | Status |
|---|---|---|
| Run ShellCheck on the capstone evidence script | ShellCheck passes without errors | Passed |
| Run pre-commit on the current capstone files | Pre-commit completes without an error | Passed |
| Pull request with a shell script error | ShellCheck fails and the pull request shows a red check | Planned |
| Pull request with a Dockerfile problem | Hadolint fails and the pull request shows a red check | Planned |
| Pull request with a security problem | Trivy fails and the pull request shows a red check | Planned |
| Good pull request | New capstone checks and existing Deploy gates pass | Passed |
| k6 performance test | Application meets the performance and success-rate thresholds | Passed |

## Week 11 Results

The Week 11 kickoff pull request was used as the first good pull request test. The following checks passed:

- Shell script lint
- Dockerfile lint
- Trivy security scan
- Performance smoke test
- OpenTofu format and validation
- Prometheus chart check
- Existing security scan

The k6 performance test was updated with a success-rate threshold greater than 99%. The local test passed with 100% of checks succeeding.

The three deliberately bad pull requests are planned for the next stage of the project. They will be used to verify that the new checks can detect problems before a change is merged.