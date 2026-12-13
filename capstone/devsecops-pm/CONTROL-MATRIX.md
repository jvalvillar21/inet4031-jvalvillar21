# DevSecOps and IT Project Management Control Matrix

This control matrix lists controls that help keep the statustracker application reliable and secure. Some controls come from the earlier labs, while others are being added for this capstone project.

| ID | Control | What it does | Status |
|---|---|---|---|
| C01 | Protected master branch | Prevents changes from going directly into master without following the GitHub rules. | Existing |
| C02 | Pull requests | Keeps changes organized and gives GitHub Actions a chance to check them before merging. | Existing |
| C03 | OpenTofu check | Checks the OpenTofu configuration before changes are merged. | Existing |
| C04 | Prometheus configuration check | Checks the Prometheus configuration used for monitoring. | Existing |
| C05 | Security scan | Checks infrastructure files for security problems. | Existing |
| C06 | Resource limits | Sets CPU and memory limits for Kubernetes workloads. | Existing |
| C07 | Database NetworkPolicy | Limits which pods are allowed to communicate with the database. | Existing |
| C08 | Kubernetes Secrets | Keeps sensitive application values separate from normal configuration. | Existing |
| C09 | Prometheus monitoring | Provides information about whether the system and services are running. | Existing |
| C10 | Deployment script | Provides a repeatable way to deploy approved changes. | Existing |
| C11 | k6 performance test | Tests application performance and can detect when a change makes the application slower. | Existing / Updating |
| C12 | ShellCheck | Checks shell scripts for common problems. | Capstone |
| C13 | Hadolint | Checks Dockerfiles for common problems. | Capstone |
| C14 | YAML lint | Checks YAML files for formatting and syntax problems. | Capstone |
| C15 | Trivy scan | Adds another security check for the capstone. | Capstone |
| C16 | Pre-commit hooks | Runs checks locally before a commit is created. | Capstone |
| C17 | Versioned releases and rollback | Gives releases version numbers and provides a way to return to an older working version. | Capstone |