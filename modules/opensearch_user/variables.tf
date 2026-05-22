variable "username" {
  description = "Username"
  type        = string

  validation {
    condition     = length(trimspace(var.username)) > 0
    error_message = "Username must not be empty."
  }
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
