output "id" {
  description = "The ID of the service."
  value       = aws_service_discovery_service.default.id
}

output "arn" {
  description = "The ARN of the service."
  value       = aws_service_discovery_service.default.arn
}

output "tags" {
  description = "A map of tags assigned to the service."
  value       = aws_service_discovery_service.default.tags_all
}
