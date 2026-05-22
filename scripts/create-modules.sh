#!/bin/bash
# Script to create all remaining OpenSearch test modules

RESOURCES="
ingest_pipeline
script
snapshot_repository
ism_policy
ism_policy_mapping
role
user
roles_mapping
audit_config
dashboard_tenant
dashboard_object
monitor
channel_configuration
anomaly_detection
sm_policy
"

for resource in $RESOURCES; do
  mkdir -p "modules/opensearch_${resource}"
  
  # Create variables.tf
  cat > "modules/opensearch_${resource}/variables.tf" << 'EOF'
variable "name" {
  description = "Name of the resource"
  type        = string
}

variable "body" {
  description = "Resource configuration (JSON)"
  type        = string
  default     = "{}"
}
EOF

  # Create main.tf
  cat > "modules/opensearch_${resource}/main.tf" << EOF
resource "opensearch_${resource}" "this" {
  name = var.name
  body = var.body
}
EOF

  # Create outputs.tf
  cat > "modules/opensearch_${resource}/outputs.tf" << EOF
output "id" {
  description = "ID of the resource"
  value       = opensearch_${resource}.this.id
}

output "name" {
  description = "Name of the resource"
  value       = opensearch_${resource}.this.name
}
EOF

  # Create versions.tf
  cat > "modules/opensearch_${resource}/versions.tf" << 'EOF'
terraform {
  required_providers {
    opensearch = {
      source  = "opensearch-project/opensearch"
      version = ">= 2.0.0"
    }
  }
}
EOF

  echo "Created module: opensearch_${resource}"
done

echo "All modules created!"
