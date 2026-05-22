provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_object" {
  module {
    source = "./modules/opensearch_dashboard_object"
  }

  variables {
    body = jsonencode([
      {
        _id = "dashboard:test"
        _source = {
          type = "dashboard"
          dashboard = {
            title = "Test Dashboard"
          }
        }
      }
    ])
  }

  assert {
    condition     = opensearch_dashboard_object.this.id != ""
    error_message = "Dashboard object ID should not be empty"
  }
}

run "update_object" {
  module {
    source = "./modules/opensearch_dashboard_object"
  }

  variables {
    body = jsonencode([
      {
        _id = "dashboard:test"
        _source = {
          type = "dashboard"
          dashboard = {
            title = "Updated Dashboard"
          }
        }
      }
    ])
  }

  assert {
    condition     = opensearch_dashboard_object.this.id != ""
    error_message = "Dashboard object ID should not be empty after update"
  }
}
