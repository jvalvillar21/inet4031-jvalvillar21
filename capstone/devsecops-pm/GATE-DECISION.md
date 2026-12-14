# Gate Decision

After testing the checks, I decided to keep some required and some optional.

| Check | Decision | Reason |
|---|---|---|
| ShellCheck | Require | It caught the shell script error in PR #24. |
| Hadolint | Require | It caught the Dockerfile problem in PR #25. |
| k6 performance test | Optional | It does not run on every pull request. |

The original three Deploy checks will stay required:

- tofu fmt and validate
- render the Prometheus chart
- security scan

I would test new checks before making them required so they do not prevent normal pull requests from being merged.