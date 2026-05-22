provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_repository" {
  module {
    source = "./modules/opensearch_snapshot_repository"
  }

  variables {
    name = "test-repo"
    type = "fs"
    settings = {
      location = "/tmp/snapshots"
    }
  }

  assert {
    condition     = opensearch_snapshot_repository.this.name == "test-repo"
    error_message = "Repository name should be test-repo"
  }

  assert {
    condition     = opensearch_snapshot_repository.this.type == "fs"
    error_message = "Repository type should be fs"
  }
}

run "update_repository" {
  module {
    source = "./modules/opensearch_snapshot_repository"
  }

  variables {
    name = run.create_repository.name
    type = "fs"
    settings = {
      location     = "/tmp/snapshots"
      compress     = "true"
    }
  }

  assert {
    condition     = opensearch_snapshot_repository.this.name == run.create_repository.name
    error_message = "Repository name should match the previous run"
  }
}

run "create_invalid_repo_empty_name" {
  command = plan
  module {
    source = "./modules/opensearch_snapshot_repository"
  }
  variables {
    name = ""
    type = "fs"
    settings = {}
  }
  expect_failures = [
    var.name,
  ]
}
