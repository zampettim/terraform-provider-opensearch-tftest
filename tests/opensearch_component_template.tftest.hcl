provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_component_template" {
  module {
    source = "./modules/opensearch_component_template"
  }

  variables {
    name = "test-component"
    body = jsonencode({
      template = {
        settings = {
          number_of_shards = 1
          number_of_replicas = 0
        }
        mappings = {
          properties = {
            host_name = {
              type = "keyword"
            }
            created_at = {
              type = "date"
            }
          }
        }
      }
    })
  }

  assert {
    condition     = opensearch_component_template.this.name == "test-component"
    error_message = "Component template name should be test-component"
  }
}

run "update_component_template" {
  module {
    source = "./modules/opensearch_component_template"
  }

  variables {
    name = run.create_component_template.name
    body = jsonencode({
      template = {
        settings = {
          number_of_shards = 2
          number_of_replicas = 1
        }
        mappings = {
          properties = {
            host_name = {
              type = "keyword"
            }
            created_at = {
              type = "date"
            }
          }
        }
      }
    })
  }

  assert {
    condition     = opensearch_component_template.this.name == run.create_component_template.name
    error_message = "Component template name should match the previous run"
  }
}

