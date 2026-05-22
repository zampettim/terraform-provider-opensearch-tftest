provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_user" {
  module {
    source = "./modules/opensearch_user"
  }

  variables {
    username    = "test-user"
    password    = "TestPassword123!"
    description = "Test user"
  }

  assert {
    condition     = opensearch_user.this.username == "test-user"
    error_message = "Username should be test-user"
  }
}

run "update_user" {
  module {
    source = "./modules/opensearch_user"
  }

  variables {
    username    = run.create_user.username
    password    = "UpdatedPassword456!"
    description = "Updated test user"
    attributes = {
      department = "engineering"
    }
  }

  assert {
    condition     = opensearch_user.this.username == "test-user"
    error_message = "Username should remain test-user"
  }
}

run "create_invalid_user_empty_username" {
  command = plan
  module {
    source = "./modules/opensearch_user"
  }
  variables {
    username = ""
    password = "SomePassword123!"
  }
  expect_failures = [
    var.username,
  ]
}
