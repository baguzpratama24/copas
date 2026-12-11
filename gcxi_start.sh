#!/bin/bash
set -e
export KUBECONFIG=/etc/kubernetes/admin.conf

echo "$(date) - GCXI Start Started"

# Check Kubernetes
kubectl --request-timeout=5s get --raw='/readyz'
kubectl wait --for=condition=Ready node --all --timeout=300s

# Start PostgreSQL
kubectl -n genesys scale deploy gcxi-postgres --replicas=1
kubectl -n genesys rollout status deploy/gcxi-postgres --timeout=300s

# Start Primary
kubectl -n genesys scale deploy gcxi-primary --replicas=1
kubectl -n genesys rollout status deploy/gcxi-primary --timeout=800s

kubectl -n genesys get pods -o wide
echo "$(date) - GCXI Start Completed"
