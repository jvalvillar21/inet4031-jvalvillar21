# Architecture

The application runs on my Ubuntu VM using k3s. The cluster contains the web application, database, and Prometheus monitoring.

![Architecture Diagram](4031FinalProject.drawio.png)

Changes go through a GitHub pull request and GitHub Actions checks before being merged into master. After the changes are merged, `deploy.sh` uses OpenTofu to apply the changes to k3s.

Versioned web images are used for releases and rollback.