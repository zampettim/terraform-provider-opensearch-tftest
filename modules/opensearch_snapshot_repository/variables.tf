variable "name" {
  description = "Name of the repository"
  type        = string

  validation {
    condition     = length(trimspace(var.name)) > 0
    error_message = "Repository name must not be empty."
  }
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
