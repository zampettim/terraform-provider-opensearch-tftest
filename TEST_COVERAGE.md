# Test Coverage Matrix

> This document tracks the current test coverage for each OpenSearch Terraform provider resource in this suite.

## Legend

| Symbol | Meaning |
|--------|---------|
| ✅ | Covered / Verified |
| ⚠️ | Partially covered |
| ❌ | Not covered |
| N/A | Not applicable (e.g., immutable resources, data sources) |

### Version Compatibility (v2, v3 columns)

| Symbol | Meaning |
|--------|---------|
| ✅ | Tested and passing against this version |
| ⚠️ | Infrastructure ready but not yet empirically verified |

---

## Resource Coverage

| Resource | Test File | Minimal | Full | Update | Invalid | v2 | v3 |
|----------|-----------|:-------:|:----:|:------:|:-------:|:---:|:---:|
| `opensearch_cluster_settings` | `tests/opensearch_cluster_settings.tftest.hcl` | ✅ | ⚠️ | ✅ | ✅ | ✅ | ✅ |
| `opensearch_index` | `tests/opensearch_index.tftest.hcl` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| `opensearch_composable_index_template` | `tests/opensearch_index_template.tftest.hcl` | ✅ | ⚠️ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_component_template` | `tests/opensearch_component_template.tftest.hcl` | ✅ | ⚠️ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_data_stream` | `tests/opensearch_data_stream.tftest.hcl` | ✅ | ⚠️ | N/A | ✅ | ✅ | ✅ |
| `opensearch_ingest_pipeline` | `tests/opensearch_ingest_pipeline.tftest.hcl` | ✅ | ❌ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_script` | `tests/opensearch_script.tftest.hcl` | ✅ | ❌ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_snapshot_repository` | `tests/opensearch_snapshot_repository.tftest.hcl` | ✅ | ⚠️ | ✅ | ✅ | ✅ | ✅ |
| `opensearch_ism_policy` | `tests/opensearch_ism_policy.tftest.hcl` | ✅ | ⚠️ | ✅ | ✅ | ✅ | ✅ |
| `opensearch_ism_policy_mapping` | `tests/opensearch_ism_policy_mapping.tftest.hcl` | ✅ | ✅ | N/A | ❌ | ✅ | ✅ |
| `opensearch_role` | `tests/opensearch_role.tftest.hcl` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| `opensearch_user` | `tests/opensearch_user.tftest.hcl` | ✅ | ⚠️ | ✅ | ✅ | ✅ | ✅ |
| `opensearch_roles_mapping` | `tests/opensearch_roles_mapping.tftest.hcl` | ✅ | ✅ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_audit_config` | `tests/opensearch_audit_config.tftest.hcl` | ✅ | ✅ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_dashboard_tenant` | `tests/opensearch_dashboard_tenant.tftest.hcl` | ✅ | ❌ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_dashboard_object` | `tests/opensearch_dashboard_object.tftest.hcl` | ✅ | ❌ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_monitor` | `tests/opensearch_monitor.tftest.hcl` | ✅ | ✅ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_channel_configuration` | `tests/opensearch_channel_configuration.tftest.hcl` | ✅ | ❌ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_anomaly_detection` | `tests/opensearch_anomaly_detection.tftest.hcl` | ✅ | ❌ | N/A | ❌ | ✅ | ✅ |
| `opensearch_sm_policy` | `tests/opensearch_sm_policy.tftest.hcl` | ✅ | ⚠️ | ✅ | ❌ | ✅ | ✅ |
| `opensearch_host` (data source) | `tests/opensearch_host.tftest.hcl` | ✅ | N/A | N/A | N/A | ✅ | ✅ |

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
| **v2 / v3** | OpenSearch version compatibility: whether tests have been verified against OpenSearch 2.x or 3.x. |

---

## Test Run Summary

| Test File | Run Blocks |
|-----------|------------|
| `tests/opensearch_anomaly_detection.tftest.hcl` | 1 |
| `tests/opensearch_audit_config.tftest.hcl` | 2 |
| `tests/opensearch_channel_configuration.tftest.hcl` | 2 |
| `tests/opensearch_cluster_settings.tftest.hcl` | 3 |
| `tests/opensearch_component_template.tftest.hcl` | 2 |
| `tests/opensearch_dashboard_object.tftest.hcl` | 2 |
| `tests/opensearch_dashboard_tenant.tftest.hcl` | 2 |
| `tests/opensearch_data_stream.tftest.hcl` | 3 |
| `tests/opensearch_host.tftest.hcl` | 1 |
| `tests/opensearch_index_template.tftest.hcl` | 2 |
| `tests/opensearch_index.tftest.hcl` | 5 |
| `tests/opensearch_ingest_pipeline.tftest.hcl` | 2 |
| `tests/opensearch_ism_policy_mapping.tftest.hcl` | 3 |
| `tests/opensearch_ism_policy.tftest.hcl` | 3 |
| `tests/opensearch_monitor.tftest.hcl` | 3 |
| `tests/opensearch_role.tftest.hcl` | 4 |
| `tests/opensearch_roles_mapping.tftest.hcl` | 3 |
| `tests/opensearch_script.tftest.hcl` | 2 |
| `tests/opensearch_sm_policy.tftest.hcl` | 3 |
| `tests/opensearch_snapshot_repository.tftest.hcl` | 3 |
| `tests/opensearch_user.tftest.hcl` | 3 |
| **Total** | **54** |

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

1. **No invalid/negative tests for all resources** — 6 of 20 resource test files have at least one `expect_failures` block, but 14 still lack negative tests.
2. **JSON-body modules limit assertions** — 9 resources use an opaque `body` variable, which prevents granular assertions on individual fields (assertions are typically limited to `id != ""` or `name` checks).
3. **Integration tests are documented but missing** — The `AGENTS.md` describes 4 end-to-end scenarios, but the `tests/integration/` directory does not exist.
4. **Data stream immutability** — Data streams cannot be updated in place, so update tests are expected to be absent.
5. **Anomaly detection is plan-only** — Cannot apply (requires indexed documents), so only config validation is tested.
6. **Missing full tests for some typed modules** — `opensearch_ingest_pipeline`, `opensearch_script`, `opensearch_dashboard_tenant`, `opensearch_dashboard_object`, `opensearch_channel_configuration`, `opensearch_anomaly_detection` only have minimal creation tests.
