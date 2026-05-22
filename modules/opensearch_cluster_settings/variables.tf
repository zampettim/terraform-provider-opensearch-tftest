variable "cluster_max_shards_per_node" {
  description = "Maximum shards per node"
  type        = number
  default     = null
}

variable "cluster_routing_allocation_disk_watermark_low" {
  description = "Low watermark for disk usage"
  type        = string
  default     = null

  validation {
    condition     = var.cluster_routing_allocation_disk_watermark_low == null || can(regex("^([0-9]+\\.?[0-9]*%|[0-9]+(b?kb|mb|gb|tb|pb))$", var.cluster_routing_allocation_disk_watermark_low))
    error_message = "Disk watermark low must be a percentage (e.g. '85%') or byte value."
  }
}

variable "cluster_routing_allocation_disk_watermark_high" {
  description = "High watermark for disk usage"
  type        = string
  default     = null
}

variable "cluster_info_update_interval" {
  description = "Cluster info update interval"
  type        = string
  default     = null
}
