#!/bin/bash
# Update all modules with correct schemas

# SM Policy
module=opensearch_sm_policy
cat > modules/${module}/main.tf << 'EOF'
resource "opensearch_sm_policy" "this" {
  policy_name = var.policy_name
  body        = var.body
}
EOF

cat > modules/${module}/variables.tf << 'EOF'
variable "policy_name" {
  description = "Name of the SM policy"
  type        = string
}

variable "body" {
  description = "Policy configuration (JSON)"
  type        = string
}
EOF

# Snapshot Repository
module=opensearch_snapshot_repository
cat > modules/${module}/main.tf << 'EOF'
resource "opensearch_snapshot_repository" "this" {
  name     = var.name
  type     = var.type
  settings = var.settings
}
EOF

cat > modules/${module}/variables.tf << 'EOF'
variable "name" {
  description = "Name of the repository"
  type        = string
}

variable "type" {
  description = "Type of the repository"
  type        = string
}

variable "settings" {
  description = "Repository settings"
  type        = map(string)
  default     = {}
}
EOF

# User
module=opensearch_user
cat > modules/${module}/main.tf << 'EOF'
resource "opensearch_user" "this" {
  username    = var.username
  password    = var.password
  description = var.description
  attributes  = var.attributes
}
EOF

cat > modules/${module}/variables.tf << 'EOF'
variable "username" {
  description = "Username"
  type        = string
}

variable "password" {
  description = "Password"
  type        = string
  sensitive   = true
}

variable "description" {
  description = "Description"
  type        = string
  default     = ""
}

variable "attributes" {
  description = "User attributes"
  type        = map(string)
  default     = {}
}
EOF

# Role
module=opensearch_role
cat > modules/${module}/main.tf << 'EOF'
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
EOF

cat > modules/${module}/variables.tf << 'EOF'
variable "role_name" {
  description = "Name of the role"
  type        = string
}

variable "description" {
  description = "Description"
  type        = string
  default     = ""
}

variable "cluster_permissions" {
  description = "Cluster permissions"
  type        = list(string)
  default     = []
}

variable "index_permissions" {
  description = "Index permissions"
  type = list(object({
    index_patterns  = list(string)
    allowed_actions = list(string)
  }))
  default = []
}
EOF

# Roles Mapping
module=opensearch_roles_mapping
cat > modules/${module}/main.tf << 'EOF'
resource "opensearch_roles_mapping" "this" {
  role_name     = var.role_name
  users         = var.users
  backend_roles = var.backend_roles
}
EOF

cat > modules/${module}/variables.tf << 'EOF'
variable "role_name" {
  description = "Name of the role"
  type        = string
}

variable "users" {
  description = "Users to map"
  type        = list(string)
  default     = []
}

variable "backend_roles" {
  description = "Backend roles to map"
  type        = list(string)
  default     = []
}
EOF

# ISM Policy
module=opensearch_ism_policy
cat > modules/${module}/main.tf << 'EOF'
resource "opensearch_ism_policy" "this" {
  policy_id = var.policy_id
  body      = var.body
}
EOF

cat > modules/${module}/variables.tf << 'EOF'
variable "policy_id" {
  description = "ID of the ISM policy"
  type        = string
}

variable "body" {
  description = "Policy configuration (JSON)"
  type        = string
}
EOF

# ISM Policy Mapping
module=opensearch_ism_policy_mapping
cat > modules/${module}/main.tf << 'EOF'
resource "opensearch_ism_policy_mapping" "this" {
  policy_id      = var.policy_id
  index_patterns = var.index_patterns
  priority       = var.priority
}
EOF

cat > modules/${module}/variables.tf << 'EOF'
variable "policy_id" {
  description = "ID of the ISM policy"
  type        = string
}

variable "index_patterns" {
  description = "Index patterns to map"
  type        = list(string)
}

variable "priority" {
  description = "Priority of the mapping"
  type        = number
  default     = 1
}
EOF

echo "All modules updated!"
