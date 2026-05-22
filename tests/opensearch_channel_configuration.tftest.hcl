provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_channel" {
  module {
    source = "./modules/opensearch_channel_configuration"
  }

  variables {
    body = jsonencode({
      config = {
        name        = "Test Channel"
        config_type = "slack"
        is_enabled  = true
        slack = {
          url = "https://hooks.slack.com/services/test"
        }
      }
    })
  }

  assert {
    condition     = opensearch_channel_configuration.this.id != ""
    error_message = "Channel configuration ID should not be empty"
  }
}

run "update_channel" {
  module {
    source = "./modules/opensearch_channel_configuration"
  }

  variables {
    body = jsonencode({
      config = {
        name        = "Updated Test Channel"
        config_type = "slack"
        is_enabled  = true
        slack = {
          url = "https://hooks.slack.com/services/updated"
        }
      }
    })
  }

  assert {
    condition     = opensearch_channel_configuration.this.id != ""
    error_message = "Channel configuration ID should not be empty after update"
  }
}
