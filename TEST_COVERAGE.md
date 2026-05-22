# Test Coverage Matrix

> This document tracks the current test coverage for each OpenSearch Terraform provider resource in this suite.

## Legend

| Symbol | Meaning |
|--------|---------|
| ✅ | Covered / Verified |
| ⚠️ | Partially covered / Not yet validated |
| ❌ | Not covered |

### Version Compatibility (v2, v3 columns)

| Symbol | Meaning |
|--------|---------|
| ✅ | Tested and passing against this version |
| ⚠️ | Not yet tested against this version (infrastructure ready) |
| N/A | Not applicable to this version |

---

## Resource Coverage

| Resource | Test File | Minimal | Full | Update | Invalid | v2 | v3 |
|----------|-----------|:-------:|:----:|:------:|:-------:|:---:|:---:|
| `opensearch_cluster_settings` | `tests/opensearch_cluster_settings.tftest.hcl` | ✅ | ⚠️ | ✅ | ❌ | ✅ | ⚠️ |
| `opensearch_index` | `tests/opensearch_index.tftest.hcl` | ✅ | ✅ | ✅ | ❌ | ✅ | ⚠️ |
| `opensearch_composable_index_template` | `tests/opensearch_index_template.tftest.hcl` | ✅ | ⚠️ | ✅ | ❌ | ✅ | ⚠️ |
| `opensearch_component_template` | `tests/opensearch_component_template.tftest.hcl` | ✅ | ⚠️ | ✅ | ❌ | ✅ | ⚠️ |
| `opensearch_data_stream` | `tests/opensearch_data_stream.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_ingest_pipeline` | `tests/opensearch_ingest_pipeline.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_script` | `tests/opensearch_script.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_snapshot_repository` | `tests/opensearch_snapshot_repository.tftest.hcl` | ✅ | ⚠️ | ✅ | ❌ | ✅ | ⚠️ |
| `opensearch_ism_policy` | `tests/opensearch_ism_policy.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_ism_policy_mapping` | `tests/opensearch_ism_policy_mapping.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_role` | `tests/opensearch_role.tftest.hcl` | ✅ | ⚠️ | ✅ | ❌ | ✅ | ⚠️ |
| `opensearch_user` | `tests/opensearch_user.tftest.hcl` | ✅ | ⚠️ | ✅ | ❌ | ✅ | ⚠️ |
| `opensearch_roles_mapping` | `tests/opensearch_roles_mapping.tftest.hcl` | ✅ | ✅ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_audit_config` | `tests/opensearch_audit_config.tftest.hcl` | ✅ | ❌ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_dashboard_tenant` | `tests/opensearch_dashboard_tenant.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_dashboard_object` | `tests/opensearch_dashboard_object.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_monitor` | `tests/opensearch_monitor.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_channel_configuration` | `tests/opensearch_channel_configuration.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_anomaly_detection` | `tests/opensearch_anomaly_detection.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |
| `opensearch_sm_policy` | `tests/opensearch_sm_policy.tftest.hcl` | ✅ | ⚠️ | ❌ | ❌ | ✅ | ⚠️ |

**Resources with typed modules:** `opensearch_cluster_settings`, `opensearch_index`, `opensearch_data_stream`, `opensearch_snapshot_repository`, `opensearch_role`, `opensearch_user`, `opensearch_roles_mapping`, `opensearch_audit_config`, `opensearch_dashboard_tenant`, `opensearch_script`, `opensearch_ism_policy_mapping`.

**Resources with JSON-body modules:** `opensearch_composable_index_template`, `opensearch_component_template`, `opensearch_ingest_pipeline`, `opensearch_ism_policy`, `opensearch_dashboard_object`, `opensearch_monitor`, `opensearch_channel_configuration`, `opensearch_anomaly_detection`, `opensearch_sm_policy`.

---

## Category Definitions

| Category | Description |
|----------|-------------|
| **Minimal** | Tests resource creation with only required fields. |
| **Full** | Tests resource creation with all or most configurable fields populated. |
| **Update** | Tests in-place modification of an existing resource (e.g., changing replicas, adding permissions). |
| **Invalid** | Negative tests that pass invalid inputs and expect Terraform or the provider to reject them (`expect_failures`). |
| **v2 / v3** | OpenSearch version compatibility: whether tests have been verified against OpenSearch 2.x or 3.x. Infrastructure supports both via `./scripts/run-tests.sh --version`. |

> **Note on Version Coverage:** The test suite infrastructure is designed to support both OpenSearch 2.x and 3.x. The v2/v3 columns track which versions have been empirically verified. Run `./scripts/run-tests.sh` to validate against both versions sequentially.

---

## Test Run Summary

| Test File | Run Blocks |
|-----------|------------|
| `tests/opensearch_anomaly_detection.tftest.hcl` | 1 |
| `tests/opensearch_audit_config.tftest.hcl` | 1 |
| `tests/opensearch_channel_configuration.tftest.hcl` | 1 |
| `tests/opensearch_cluster_settings.tftest.hcl` | 2 |
| `tests/opensearch_component_template.tftest.hcl` | 2 |
| `tests/opensearch_dashboard_object.tftest.hcl` | 1 |
| `tests/opensearch_dashboard_tenant.tftest.hcl` | 1 |
| `tests/opensearch_data_stream.tftest.hcl` | 4 |
| `tests/opensearch_index_template.tftest.hcl` | 2 |
| `tests/opensearch_index.tftest.hcl` | 4 |
| `tests/opensearch_ingest_pipeline.tftest.hcl` | 1 |
| `tests/opensearch_ism_policy_mapping.tftest.hcl` | 1 |
| `tests/opensearch_ism_policy.tftest.hcl` | 1 |
| `tests/opensearch_monitor.tftest.hcl` | 1 |
| `tests/opensearch_role.tftest.hcl` | 2 |
| `tests/opensearch_roles_mapping.tftest.hcl` | 1 |
| `tests/opensearch_script.tftest.hcl` | 1 |
| `tests/opensearch_sm_policy.tftest.hcl` | 1 |
| `tests/opensearch_snapshot_repository.tftest.hcl` | 2 |
| `tests/opensearch_user.tftest.hcl` | 2 |
| **Total** | **31** |

---

## Integration Test Coverage

| Scenario | Status | Resources Tested |
|----------|--------|------------------|
| Log Ingestion Pipeline | ❌ Not implemented | 7 (component template, index template, ISM policy, ISM mapping, bootstrap index, ingest pipeline, role) |
| Security Monitoring & Alerting | ❌ Not implemented | 7 (audit index, anomaly detection, channel, monitor, role, user, roles mapping) |
| Multi-Tenant Dashboards | ❌ Not implemented | 12+ (tenants, index template, data streams, dashboard objects, roles, users, roles mappings, ingest pipeline) |
| Production Cluster Setup | ❌ Not implemented | 13 (cluster settings, scripts, snapshot repo, SM policy, audit config, component template, index template, ingest pipeline, ISM policy, admin roles) |

---

## Known Gaps

1. **No invalid/negative tests** — None of the 20 test files use `expect_failures` or intentionally pass bad input to verify provider validation.
2. **Limited update coverage** — Only 7 resources (`cluster_settings`, `index`, `index_template`, `component_template`, `snapshot_repository`, `role`, `user`) have explicit update/upsert run blocks.
3. **JSON-body modules limit assertions** — 9 resources use an opaque `body` variable, which prevents granular assertions on individual fields (assertions are typically limited to `id != ""` or `name` checks).
4. **Integration tests are documented but missing** — The `AGENTS.md` describes 4 end-to-end scenarios, but the `tests/integration/` directory does not exist.
5. **Audit config module is minimal** — The module only exposes an `enabled` boolean; the underlying resource supports many more audit configuration fields.
6. **Data stream immutability** — Data streams cannot be updated in place, so update tests are expected to be absent, but lifecycle (delete/recreate) is not explicitly tested either.
7. **OpenSearch 3.x validation incomplete** — Infrastructure supports 3.x (`--version 3`), but most resources have not yet been empirically verified against OpenSearch 3.x. Early runs may surface API or provider gaps (e.g., security plugin changes, deprecated settings).
