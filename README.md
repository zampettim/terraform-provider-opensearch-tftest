# OpenSearch Terraform Provider Test Suite

> Test suite for the official OpenSearch Terraform provider using native HCL and `terraform test`.

## Overview

This repository provides a comprehensive test suite covering 21 Terraform resources across the OpenSearch provider. Tests run against ephemeral OpenSearch 2.x and 3.x containers via `terraform test`.

For detailed instructions, see [`AGENTS.md`](AGENTS.md). For coverage metrics, see [`TEST_COVERAGE.md`](TEST_COVERAGE.md).

## Quick Start

```bash
# Run all tests against OpenSearch 2.x and 3.x
./scripts/run-tests.sh

# Run with verbose output
./scripts/run-tests.sh -verbose

# Filter by test file
./scripts/run-tests.sh -filter=tests/opensearch_index.tftest.hcl

# Run against a specific version
./scripts/run-tests.sh --version 2
```

## Project Structure

```
├── docker-compose.yml          # Local OpenSearch (security enabled)
├── providers.tf                # Declares input variables
├── modules/                    # Reusable resource modules
├── tests/                      # Test files (*.tftest.hcl)
├── fixtures/                   # Sample policies, mappings, data
└── scripts/                    # run-tests.sh, setup helpers
```

## Prerequisites

- Docker and docker-compose
- Terraform >= 1.6.0
- curl

## Docker Compose

- **Image**: `${OPENSEARCH_IMAGE:-opensearchproject/opensearch:2}`
- **Security**: Enabled (demo certificates)
- **Credentials**: `admin` / `myStrongPassword123@456`

## Local Provider Development

To test against a locally-built provider binary:

```bash
# 1. Create local-terraformrc (directory path, not binary path)
cat > local-terraformrc <<'EOF'
provider_installation {
  dev_overrides {
    "opensearch-project/opensearch" = "/path/to/terraform-provider-opensearch"
  }
  direct {}
}
EOF

# 2. Run with local provider
./scripts/run-tests.sh --local-provider
```

See [`AGENTS.md`](AGENTS.md) for detailed usage of `--local-provider`, fixed ports, manual variable configuration, and more.

## Test Coverage

| Category | Count |
|----------|-------|
| Resources | 21 |
| Unit Tests | 58 run blocks |
| Integration Tests | 33 run blocks |
| OpenSearch Versions | 2.x, 3.x |

All resources include Minimal, Full, and Update tests. See [`TEST_COVERAGE.md`](TEST_COVERAGE.md) for the full matrix.

## References

- Provider: https://github.com/opensearch-project/terraform-provider-opensearch
- Provider Docs: https://registry.terraform.io/providers/opensearch-project/opensearch/latest/docs
- Terraform Tests: https://developer.hashicorp.com/terraform/language/tests
