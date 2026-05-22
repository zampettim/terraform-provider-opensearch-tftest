provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_role" {
  module {
    source = "./modules/opensearch_role"
  }

  variables {
    role_name = "test-role"
    description = "Test role"
    cluster_permissions = ["cluster:monitor/health"]
    index_permissions = [
      {
        index_patterns = ["logs-*"]
        allowed_actions = ["read"]
      }
    ]
  }

  assert {
    condition     = opensearch_role.this.role_name == "test-role"
    error_message = "Role name should be test-role"
  }
}

run "update_role" {
  module {
    source = "./modules/opensearch_role"
  }

  variables {
    role_name = run.create_role.role_name
    description = "Updated test role"
    cluster_permissions = ["cluster:monitor/health", "cluster:monitor/state"]
    index_permissions = [
      {
        index_patterns = ["logs-*", "metrics-*"]
        allowed_actions = ["read", "write"]
      }
    ]
  }

  assert {
    condition     = opensearch_role.this.role_name == "test-role"
    error_message = "Role name should remain test-role"
  }
}

run "create_invalid_role_empty_name" {
  command = plan
  module {
    source = "./modules/opensearch_role"
  }
  variables {
    role_name = ""
    cluster_permissions = []
    index_permissions = []
  }
  expect_failures = [
    var.role_name,
  ]
}
