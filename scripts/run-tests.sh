#!/bin/bash
set -e

# Default: test all versions
TARGET_VERSIONS=("2" "3")
PASS_THROUGH_ARGS=()

# Parse arguments
while [[ $# -gt 0 ]]; do
  case "$1" in
    --version)
      if [[ -n "$2" && "$2" != --* ]]; then
        if [[ "$2" == "all" ]]; then
          TARGET_VERSIONS=("2" "3")
        else
          TARGET_VERSIONS=("$2")
        fi
        shift 2
      else
        echo "Error: --version requires an argument (2, 3, or all)"
        exit 1
      fi
      ;;
    --local-provider)
      LOCAL_PROVIDER_CONFIG="$(pwd)/local-terraformrc"
      if [ ! -f "$LOCAL_PROVIDER_CONFIG" ]; then
        echo "Error: --local-provider requires local-terraformrc to exist in project root"
        exit 1
      fi
      shift
      ;;
    --help|-h)
      echo "Usage: $0 [options] [terraform-test-args]"
      echo ""
      echo "Options:"
      echo "  --version <2|3|all>   Target OpenSearch version(s) (default: all)"
      echo "  --local-provider      Use local provider build from local-terraformrc"
      echo "  -h, --help            Show this help message"
      echo ""
      echo "Examples:"
      echo "  $0                              # Test against OpenSearch 2.x and 3.x"
      echo "  $0 --version 2                  # Test against OpenSearch 2.x only"
      echo "  $0 --version 3 -verbose         # Test 3.x with verbose output"
      echo "  $0 --version 2 -filter=tests/index.tftest.hcl"
      echo "  $0 --local-provider             # Use local provider build"
      exit 0
      ;;
    *)
      PASS_THROUGH_ARGS+=("$1")
      shift
      ;;
  esac
done

OVERALL_EXIT=0
FAILED_VERSIONS=()

for VERSION in "${TARGET_VERSIONS[@]}"; do
  echo "========================================"
  echo "OpenSearch Test Suite"
  echo "Version: ${VERSION}.x"
  echo "========================================"
  echo ""

  export OPENSEARCH_IMAGE="opensearchproject/opensearch:${VERSION}"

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
    export CONTAINER_NAME="opensearch-test-${VERSION}-${RANDOM_PORT}"
    export CLUSTER_NAME="opensearch-test-cluster-${VERSION}-${RANDOM_PORT}"
    export NODE_NAME="opensearch-test-${VERSION}-${RANDOM_PORT}"
    export OPENSEARCH_URL="https://localhost:${RANDOM_PORT}"
    export STARTED_BY_SCRIPT="true"
  else
    # Already have env vars - being called recursively
    export STARTED_BY_SCRIPT="false"
  fi

  echo "Port: ${OPENSEARCH_PORT}"
  echo "Container: ${CONTAINER_NAME:-using-existing}"
  echo "URL: ${OPENSEARCH_URL}"
  echo "Image: ${OPENSEARCH_IMAGE}"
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
    echo "Starting OpenSearch ${VERSION}.x on port ${OPENSEARCH_PORT}..."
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

  # Export credentials for helper scripts
  export OPENSEARCH_USERNAME="admin"

  # Pre-populate integration test data (indices + documents)
  echo "Pre-populating integration test data..."
  bash scripts/setup-integration-data.sh
  echo ""

  # Configure local provider if requested
  if [ -n "$LOCAL_PROVIDER_CONFIG" ]; then
    export TF_CLI_CONFIG_FILE="$LOCAL_PROVIDER_CONFIG"
    echo "Using local provider build via ${TF_CLI_CONFIG_FILE}"
  fi

  # Initialize Terraform (re-init picks up new modules safely)
  echo "Initializing Terraform..."
  terraform init -upgrade

  # Run tests
  echo ""
  echo "Running tests against OpenSearch ${VERSION}.x..."
  echo "========================================"

  set +e
  terraform test "${PASS_THROUGH_ARGS[@]}"
  TEST_EXIT=$?
  set -e

  if [ $TEST_EXIT -ne 0 ]; then
    OVERALL_EXIT=1
    FAILED_VERSIONS+=("${VERSION}.x")
    echo ""
    echo "WARNING: Tests failed for OpenSearch ${VERSION}.x"
  else
    echo ""
    echo "SUCCESS: All tests passed for OpenSearch ${VERSION}.x"
  fi

  echo ""

  # Explicit cleanup between versions if running multiple
  if [ "$STARTED_BY_SCRIPT" = "true" ]; then
    cleanup
    # Reset trap so next iteration sets its own
    trap - EXIT
    # Unset env vars so the next loop iteration starts a fresh container
    unset OPENSEARCH_PORT OPENSEARCH_TRANSPORT_PORT CONTAINER_NAME CLUSTER_NAME NODE_NAME OPENSEARCH_URL STARTED_BY_SCRIPT
  fi
done

echo "========================================"
echo "Test Run Summary"
echo "========================================"
for VERSION in "${TARGET_VERSIONS[@]}"; do
  if [[ " ${FAILED_VERSIONS[*]} " == *" ${VERSION}.x "* ]]; then
    echo "  ${VERSION}.x: FAILED"
  else
    echo "  ${VERSION}.x: PASSED"
  fi
done
echo "========================================"

exit $OVERALL_EXIT
