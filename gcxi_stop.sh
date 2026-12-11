#!/bin/bash
set -e
export KUBECONFIG=/etc/kubernetes/admin.conf

echo "$(date) - GCXI Stop Started"

# Stop Primary
kubectl -n genesys scale deploy gcxi-primary --replicas=0
kubectl -n genesys wait --for=delete pod -l role=gcxi-primary --timeout=300s

# Stop PostgreSQL
kubectl -n genesys scale deploy gcxi-postgres --replicas=0
kubectl -n genesys wait --for=delete pod -l app=gcxi-postgres --timeout=300s

kubectl -n genesys get deploy
echo "$(date) - GCXI Stop Completed"
