variable "name" {
  description = "Name of the data stream"
  type        = string

  validation {
    condition     = var.name == lower(var.name)
    error_message = "Data stream name must be lowercase."
  }
}
