resource "aws_service_discovery_service" "default" {
  name          = module.this.id
  description   = var.description
  force_destroy = var.force_destroy

  dynamic "dns_config" {
    for_each = var.dns_config != null ? [var.dns_config] : []

    content {
      namespace_id = dns_config.value.namespace_id

      dynamic "dns_records" {
        for_each = dns_config.value.dns_records
        content {
          type = dns_records.value.type
          ttl  = dns_records.value.ttl
        }
      }

      routing_policy = dns_config.value.routing_policy
    }
  }

  dynamic "health_check_config" {
    for_each = var.health_check_config != null ? [var.health_check_config] : []

    content {
      type              = health_check_config.value.type
      resource_path     = health_check_config.value.resource_path
      failure_threshold = health_check_config.value.failure_threshold
    }
  }

  dynamic "health_check_custom_config" {
    for_each = var.health_check_custom_config != null ? [var.health_check_custom_config] : []
    content {
      failure_threshold = health_check_custom_config.value.failure_threshold
    }
  }
}
