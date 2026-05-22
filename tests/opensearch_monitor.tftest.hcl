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

run "create_monitor_with_trigger" {
  module {
    source = "./modules/opensearch_monitor"
  }

  variables {
    body = jsonencode({
      type    = "monitor"
      name    = "Full Test Monitor"
      enabled = true
      schedule = {
        period = {
          interval = 10
          unit     = "MINUTES"
        }
      }
      inputs = [
        {
          search = {
            indices = ["*"]
            query   = {
              query = {
                match_all = {}
              }
              size  = 0
            }
          }
        }
      ]
      triggers = [
        {
          name     = "test-trigger"
          severity = "1"
          condition = {
            script = {
              source = "ctx.results[0].hits.total.value > 0"
              lang   = "painless"
            }
          }
          actions = []
        }
      ]
    })
  }

  assert {
    condition     = opensearch_monitor.this.id != ""
    error_message = "Full monitor ID should not be empty"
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
