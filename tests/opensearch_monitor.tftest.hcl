provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_monitor" {
  module {
    source = "./modules/opensearch_monitor"
  }

  variables {
    body = jsonencode({
      type    = "monitor"
      name    = "Test Monitor"
      enabled = true
      schedule = {
        period = {
          interval = 1
          unit     = "MINUTES"
        }
      }
      inputs   = []
      triggers = []
    })
  }

  assert {
    condition     = opensearch_monitor.this.id != ""
    error_message = "Monitor ID should not be empty"
  }
}

run "update_monitor" {
  module {
    source = "./modules/opensearch_monitor"
  }

  variables {
    body = jsonencode({
      type    = "monitor"
      name    = "Updated Monitor"
      enabled = true
      schedule = {
        period = {
          interval = 5
          unit     = "MINUTES"
        }
      }
      inputs   = []
      triggers = []
    })
  }

  assert {
    condition     = opensearch_monitor.this.id != ""
    error_message = "Monitor ID should not be empty after update"
  }
}
