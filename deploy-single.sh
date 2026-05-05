#!/bin/bash
# Deploy single LiteLLM gateway + shared Postgres on Minikube

set -e

KUBECTL="minikube kubectl --"

echo "=========================================="
echo "Deploying Single LiteLLM Gateway"
echo "=========================================="
echo ""

echo "Step 1: Cleaning old single deployment (if exists)..."
$KUBECTL delete deploy litellm-single-gateway --ignore-not-found=true
$KUBECTL delete svc litellm-single-gateway --ignore-not-found=true
$KUBECTL delete configmap litellm-single-config --ignore-not-found=true
echo "Single gateway cleanup complete"
echo ""

echo "Step 2: Applying single gateway stack..."
$KUBECTL apply -k k8s/single/
echo "Single gateway stack applied"
echo ""

echo "Step 3: Waiting for readiness..."
$KUBECTL wait --for=condition=ready pod -l app=postgres --timeout=120s || true
$KUBECTL wait --for=condition=ready pod -l app=litellm-single-gateway --timeout=180s || true
echo ""

echo "Deployment status:"
$KUBECTL get pods
echo ""
$KUBECTL get services
echo ""

NODE_IP=$($KUBECTL get node -o jsonpath='{.items[0].status.addresses[?(@.type=="InternalIP")].address}')
if [ -z "$NODE_IP" ]; then
	NODE_IP="127.0.0.1"
fi

echo "Single LiteLLM endpoint: http://$NODE_IP:30080"
echo "UI:           http://$NODE_IP:30080/ui/"
echo "Health check: curl http://$NODE_IP:30080/health"
echo "Models:       curl http://$NODE_IP:30080/v1/models -H 'Authorization: Bearer sk-single-gateway-key'"
echo ""
echo "Note: If you use minikube tunnel or custom networking, endpoint may differ."
