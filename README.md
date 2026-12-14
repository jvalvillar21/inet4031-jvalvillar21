# INET 4031 Introduction to Systems Capstone

## How to Run This

This capstone builds on previous labs from Weeks 4 through 10. The project runs on a VirtualBox VM using k3s, OpenTofu, and the existing deployment script.

### Rebuild on a Fresh VM

1. Install k3s, OpenTofu, Helm, GitHub CLI, and the other tools listed in `capstone/devsecops-pm/TOOL-VERSIONS.txt`.

2. Clone this repository and authenticate GitHub CLI.

3. Create the Python virtual environment and install the capstone packages using `capstone/devsecops-pm/requirements.txt`.

4. Copy `week-5/terraform.tfvars.example` to `week-5/terraform.tfvars` and add the required values.

5. Build and import the `week-4-web:v1.0.0` and `week-4-web:v1.1.0` images into k3s.

6. Install the pre-commit hooks.

7. Run the existing deployment process:

   ./week-7/deploy.sh

8. Verify the environment:

   kubectl get nodes

   kubectl get pods -n default

9. Check the application health endpoint.

### Additional Rebuild Information

More detailed rebuild instructions from earlier labs are located in:

- `week-7/README.md`
- `week-8/README.md`
- `week-9/README.md`

Capstone operating and rollback instructions are located in:

- `capstone/devsecops-pm/RUNBOOK.md`

Any problems found during the final rebuild are recorded in:

- `capstone/devsecops-pm/REBUILD-GAPS.md`