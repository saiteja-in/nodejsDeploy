#!/bin/bash

# Kubernetes Deployment Script
# This script deploys the Node.js application and MongoDB to Kubernetes

set -e

echo "🚀 Starting Kubernetes deployment..."

# Apply namespace
echo "📦 Creating namespace..."
kubectl apply -f namespace.yaml

# Apply ConfigMap
echo "⚙️  Creating ConfigMap..."
kubectl apply -f configmap.yaml

# Deploy MongoDB
echo "🍃 Deploying MongoDB..."
kubectl apply -f mongodb-deployment.yaml

# Wait for MongoDB to be ready
echo "⏳ Waiting for MongoDB to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/mongodb -n default || true

# Deploy Node.js App
echo "📱 Deploying Node.js application..."
kubectl apply -f app-deployment.yaml

# Wait for App to be ready
echo "⏳ Waiting for Node.js app to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/nodejs-app -n default || true

# Show deployment status
echo "✅ Deployment complete!"
echo ""
echo "📊 Deployment Status:"
kubectl get deployments
echo ""
echo "🔌 Services:"
kubectl get services
echo ""
echo "📦 Pods:"
kubectl get pods -l app=nodejs-app
echo ""
echo "🌐 To access the service, use:"
echo "   kubectl port-forward service/nodejs-app-service 3000:80"
echo ""
echo "Or if using LoadBalancer:"
echo "   kubectl get service nodejs-app-service"

