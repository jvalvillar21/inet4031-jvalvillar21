# Final QA Report

## Week 11 and Week 12 Test Plan

These tests are used to verify the DevSecOps checks added during the capstone project.

| Test | Expected Result | Status |
|---|---|---|
| Run ShellCheck on the capstone evidence script | ShellCheck passes without errors | Passed |
| Run pre-commit on the current capstone files | Pre-commit completes without an error | Passed |
| Pull request with a shell script error | ShellCheck fails and the pull request shows a red check | Passed |
| Pull request with a Dockerfile problem | Hadolint fails and the pull request shows a red check | Passed |
| Pull request with a security problem | Trivy fails and the pull request shows a red check | Planned |
| Pull request with an unrealistic k6 threshold | Performance smoke test fails and the pull request shows a red check | Passed |
| Good pull request | New capstone checks and existing Deploy gates pass | Passed |
| k6 performance test | Application meets the normal performance and success-rate thresholds | Passed |

## Week 11 Results

The Week 11 kickoff pull request was used as the first good pull request test. The ShellCheck, Dockerfile lint, Trivy security scan, performance smoke test, and the three existing Deploy gate jobs passed.

The k6 test was also updated with a success-rate threshold greater than 99%. The local test passed with 100% of checks succeeding.

## Week 12 Results

### ShellCheck Test

PR #24 contained a deliberate shell script error. The ShellCheck gate detected the problem and showed a failed check. The other checks passed, and the pull request was not merged.

### Hadolint Test

PR #25 contained a deliberate Dockerfile problem. Hadolint detected the problem and showed a failed Dockerfile lint check. The pull request was not merged.

### k6 Performance Test

PR #26 used a deliberately unrealistic response-time threshold of less than 1 ms. The performance smoke test failed as expected. During the local test, the application still returned successful responses, but the response-time threshold was not met. The pull request was not merged.

## Remaining Test

A deliberate Trivy security failure is still planned if additional security-gate testing is needed.