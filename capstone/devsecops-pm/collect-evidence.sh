#!/bin/bash

EVIDENCE_DIR="capstone/devsecops-pm/evidence"
OUTPUT="$EVIDENCE_DIR/current-environment.txt"

mkdir -p "$EVIDENCE_DIR"

{
    echo "=== DevSecOps/PM Evidence Collection ==="
    date

    echo
    echo "=== Git ==="
    git status
    git log --oneline -5

    echo
    echo "=== Kubernetes Node ==="
    kubectl get nodes

    echo
    echo "=== Kubernetes Pods ==="
    kubectl get pods -n default

    echo
    echo "=== Application Health ==="
    curl -s "http://$(kubectl get service web -o jsonpath='{.spec.clusterIP}'):8080/health"
    echo

    echo
    echo "=== Required GitHub Checks ==="
    gh api repos/jvalvillar21/inet4031-jvalvillar21/rules/branches/master \
        --jq '.[] | select(.type == "required_status_checks") | .parameters.required_status_checks[].context'

    echo
    echo "=== Recent Deployment Log ==="
    tail -5 ~/deploy.log

} > "$OUTPUT"

echo "Evidence saved to $OUTPUT"