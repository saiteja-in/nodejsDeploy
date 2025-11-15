#!/bin/bash

# Kubernetes Undeployment Script
# This script removes the Node.js application and MongoDB from Kubernetes

set -e

echo "🗑️  Starting Kubernetes undeployment..."

# Delete deployments and services
echo "📱 Deleting Node.js application..."
kubectl delete -f app-deployment.yaml --ignore-not-found=true

echo "🍃 Deleting MongoDB..."
kubectl delete -f mongodb-deployment.yaml --ignore-not-found=true

echo "⚙️  Deleting ConfigMap..."
kubectl delete -f configmap.yaml --ignore-not-found=true

echo "📦 Deleting namespace..."
kubectl delete -f namespace.yaml --ignore-not-found=true

echo "✅ Undeployment complete!"

