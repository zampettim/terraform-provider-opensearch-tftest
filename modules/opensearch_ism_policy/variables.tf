variable "policy_id" {
  description = "ID of the ISM policy"
  type        = string

  validation {
    condition     = length(trimspace(var.policy_id)) > 0
    error_message = "Policy ID must not be empty."
  }
}

variable "body" {
  description = "Policy configuration (JSON)"
  type        = string
}
