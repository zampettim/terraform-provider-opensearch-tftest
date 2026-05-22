provider "opensearch" {
  url      = var.opensearch_url
  username = var.opensearch_username
  password = var.opensearch_password
  insecure = true
}

run "create_cluster_settings" {
  module {
    source = "./modules/opensearch_cluster_settings"
  }

  variables {
    cluster_max_shards_per_node = 100
  }

  assert {
    condition     = opensearch_cluster_settings.this.cluster_max_shards_per_node == 100
    error_message = "Max shards per node should be 100"
  }
}

run "update_cluster_settings" {
  module {
    source = "./modules/opensearch_cluster_settings"
  }

  variables {
    cluster_max_shards_per_node                    = 200
    cluster_routing_allocation_disk_watermark_low  = "85%"
    cluster_routing_allocation_disk_watermark_high = "90%"
  }

  assert {
    condition     = opensearch_cluster_settings.this.cluster_max_shards_per_node == 200
    error_message = "Max shards per node should be updated to 200"
  }

  assert {
    condition     = opensearch_cluster_settings.this.cluster_routing_allocation_disk_watermark_low == "85%"
    error_message = "Low watermark should be 85%"
  }

  assert {
    condition     = opensearch_cluster_settings.this.cluster_routing_allocation_disk_watermark_high == "90%"
    error_message = "High watermark should be 90%"
  }
}

run "create_invalid_watermark" {
  command = plan
  module {
    source = "./modules/opensearch_cluster_settings"
  }
  variables {
    cluster_routing_allocation_disk_watermark_low = "invalid_value"
  }
  expect_failures = [
    var.cluster_routing_allocation_disk_watermark_low,
  ]
}
