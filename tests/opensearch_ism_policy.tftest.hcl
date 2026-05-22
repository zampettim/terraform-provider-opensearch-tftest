provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_policy" {
  module {
    source = "./modules/opensearch_ism_policy"
  }

  variables {
    policy_id = "test-ism-policy"
    body = jsonencode({
      policy = {
        description = "Test ISM policy"
        default_state = "hot"
        states = [
          {
            name = "hot"
            actions = []
            transitions = []
          }
        ]
      }
    })
  }

  assert {
    condition     = opensearch_ism_policy.this.policy_id == "test-ism-policy"
    error_message = "ISM policy ID should be test-ism-policy"
  }
}
