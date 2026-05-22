#!/bin/bash
set -e

# Check if we're already inside a test run with env vars set
if [ -z "$OPENSEARCH_PORT" ]; then
  # Not inside a test run - generate new random port
  while true; do
    RANDOM_PORT=$((9201 + RANDOM % 799))
    # Check if port is available
    if ! lsof -Pi :$RANDOM_PORT -sTCP:LISTEN -t >/dev/null 2>&1; then
      break
    fi
    echo "Port $RANDOM_PORT is in use, trying another..."
  done
  
  export OPENSEARCH_PORT=$RANDOM_PORT
  export OPENSEARCH_TRANSPORT_PORT=$((RANDOM_PORT + 100))
  export OPENSEARCH_PASSWORD="myStrongPassword123@456"
  export CONTAINER_NAME="opensearch-test-${RANDOM_PORT}"
  export CLUSTER_NAME="opensearch-test-cluster-${RANDOM_PORT}"
  export NODE_NAME="opensearch-test-${RANDOM_PORT}"
  export OPENSEARCH_URL="https://localhost:${OPENSEARCH_PORT}"
  export STARTED_BY_SCRIPT="true"
else
  # Already have env vars - we're being called recursively
  export STARTED_BY_SCRIPT="false"
fi

echo "========================================"
echo "OpenSearch Test Suite"
echo "========================================"
echo "Port: ${OPENSEARCH_PORT}"
echo "Container: ${CONTAINER_NAME:-using-existing}"
echo "URL: ${OPENSEARCH_URL}"
echo "========================================"
echo ""

# Generate terraform.tfvars file
cat > tests/terraform.auto.tfvars <<EOF
opensearch_url      = "${OPENSEARCH_URL}"
opensearch_username = "admin"
opensearch_password = "${OPENSEARCH_PASSWORD}"
EOF

echo "Generated tests/terraform.auto.tfvars with port ${OPENSEARCH_PORT}"
echo ""

# Cleanup function - only cleanup if we started the container
if [ "$STARTED_BY_SCRIPT" = "true" ]; then
  cleanup() {
    echo ""
    echo "Cleaning up..."
    docker-compose down -v 2>/dev/null || true
    rm -f tests/terraform.auto.tfvars
  }
  trap cleanup EXIT

  # Start OpenSearch
  echo "Starting OpenSearch on port ${OPENSEARCH_PORT}..."
  docker-compose up -d
fi

# Wait for OpenSearch to be healthy (yellow or green)
echo "Waiting for OpenSearch to be ready..."
MAX_RETRIES=60
RETRY_COUNT=0

until curl -k -s -u "admin:${OPENSEARCH_PASSWORD}" "${OPENSEARCH_URL}/_cluster/health" 2>/dev/null | grep -qE '"status":"(yellow|green)"'; do
  RETRY_COUNT=$((RETRY_COUNT + 1))
  if [ $RETRY_COUNT -ge $MAX_RETRIES ]; then
    echo "Timeout waiting for OpenSearch to be healthy"
    exit 1
  fi
  echo "  OpenSearch is initializing - sleeping 5s (attempt $RETRY_COUNT/$MAX_RETRIES)"
  sleep 5
done

echo "OpenSearch is ready!"
echo ""

# Initialize Terraform if needed
if [ ! -d ".terraform" ]; then
  echo "Initializing Terraform..."
  terraform init
fi

# Run tests
echo ""
echo "Running tests..."
echo "========================================"
terraform test "$@"

exit 0
