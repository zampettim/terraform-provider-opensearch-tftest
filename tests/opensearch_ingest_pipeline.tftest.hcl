provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_pipeline" {
  module {
    source = "./modules/opensearch_ingest_pipeline"
  }

  variables {
    name = "test-pipeline"
    body = jsonencode({
      description = "Test ingest pipeline"
      processors = [
        {
          set = {
            field = "foo"
            value = "bar"
          }
        }
      ]
    })
  }

  assert {
    condition     = opensearch_ingest_pipeline.this.name == "test-pipeline"
    error_message = "Ingest pipeline name should be test-pipeline"
  }
}
