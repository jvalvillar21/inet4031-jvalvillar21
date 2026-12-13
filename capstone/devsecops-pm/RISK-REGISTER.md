# DevSecOps and IT Project Management Risk Register

This risk register identifies possible problems with the statustracker application and release process. The before and after scores show how the planned controls can reduce each risk.

Scoring:
- Likelihood: 1 = Low, 2 = Medium, 3 = High
- Impact: 1 = Low, 2 = Medium, 3 = High
- Risk Score = Likelihood x Impact

| Risk | Likelihood Before | Impact | Score Before | Mitigation | Likelihood After | Score After |
|---|---:|---:|---:|---|---:|---:|---|
| A bad code change is merged | 3 | 3 | 9 | Use pull requests and automated checks before merging | 1 | 3 |
| A shell script contains an error | 2 | 2 | 4 | Use ShellCheck and pre-commit to find errors earlier | 1 | 2 |
| A Dockerfile has a problem | 2 | 2 | 4 | Use Hadolint before changes are merged | 1 | 2 | 
| A security problem is missed | 2 | 3 | 6 | Add Trivy along with the existing security check | 1 | 3 | 
| A change makes the application slower | 2 | 2 | 4 | Use the k6 performance test with a threshold | 1 | 2 |
| A required GitHub check prevents merging | 2 | 3 | 6 | Test new checks before making them required and keep the existing ruleset documented | 1 | 3 |
| A new release causes problems | 2 | 3 | 6 | Use versioned releases and test a rollback to the previous version | 1 | 3 | 
| A fresh VM cannot rebuild the project | 2 | 3 | 6 | Document setup steps and test the rebuild on a new VM | 1 | 3 |