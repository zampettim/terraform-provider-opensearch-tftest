resource "opensearch_role" "this" {
  role_name   = var.role_name
  description = var.description
  cluster_permissions = var.cluster_permissions

  dynamic "index_permissions" {
    for_each = var.index_permissions
    content {
      index_patterns  = index_permissions.value.index_patterns
      allowed_actions = index_permissions.value.allowed_actions
    }
  }
}
