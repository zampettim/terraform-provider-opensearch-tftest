output "id" {
  description = "ID of the resource"
  value       = opensearch_user.this.id
}

output "name" {
  description = "Name of the resource"
  value       = opensearch_user.this.username
}

output "username" {
  description = "Username"
  value       = opensearch_user.this.username
}
