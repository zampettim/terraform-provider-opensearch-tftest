provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

# Plan-only test: Anomaly detection requires indexed documents in the target
# index before a detector can be created, which exceeds Terraform's scope.
run "validate_detector_config" {
  command = plan

  module {
    source = "./modules/opensearch_anomaly_detection"
  }

  variables {
    name = "test-detector"
    body = jsonencode({
      name        = "Test Detector"
      description = "Test anomaly detector"
      time_field  = "@timestamp"
      indices     = ["logs-test"]
      detection_interval = {
        period = {
          interval = 10
          unit     = "Minutes"
        }
      }
      feature_attributes = []
    })
  }
}
