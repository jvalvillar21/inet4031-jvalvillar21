This file records problems I found while rebuilding the project on a fresh VM.

| Step | Problem | Fix |
|---|---|---|
| OpenTofu deployment | The infrastructure deployment started successfully, but it could not finish because the database never became ready. | The supporting Kubernetes resources were created successfully, but the database problem prevented the full deployment from completing. |
| PostgreSQL readiness | The PostgreSQL pod remained 0/1 Running during the fresh VM rebuild. The readiness probe reported `/var/run/postgresql:5432 - no response`, causing the deployment to time out. | Not fully resolved during the rebuild. Recorded as a reproducibility gap for future troubleshooting. |