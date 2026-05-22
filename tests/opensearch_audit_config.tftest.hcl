provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "enable_audit" {
  module {
    source = "./modules/opensearch_audit_config"
  }

  variables {
    enabled = true
  }

  assert {
    condition     = opensearch_audit_config.this.enabled == true
    error_message = "Audit config should be enabled"
  }
}
