provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_template" {
  module {
    source = "./modules/opensearch_index_template"
  }

  variables {
    name = "test-template"
    body = jsonencode({
      index_patterns = ["logs-*"]
      template = {
        settings = {
          number_of_shards = 1
        }
      }
    })
  }

  assert {
    condition     = opensearch_composable_index_template.this.name == "test-template"
    error_message = "Index template name should be test-template"
  }
}

run "update_template" {
  module {
    source = "./modules/opensearch_index_template"
  }

  variables {
    name = run.create_template.name
    body = jsonencode({
      index_patterns = ["logs-*", "metrics-*"]
      priority = 100
      template = {
        settings = {
          number_of_shards = 2
        }
      }
    })
  }

  assert {
    condition     = opensearch_composable_index_template.this.name == run.create_template.name
    error_message = "Index template name should match the previous run"
  }
}

