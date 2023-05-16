variable "description" {
  type        = string
  description = "The description of the service."
  default     = ""
}

variable "force_destroy" {
  type        = bool
  description = "Whether to destroy the service when destroying the resource."
  default     = false
}

variable "dns_config" {
  type = object({
    namespace_id = string
    dns_records = list(object({
      type = string
      ttl  = number
    }))
    routing_policy = optional(string)
  })
  description = "The DNS configuration for the service."
  default     = null
}

variable "health_check_config" {
  type = object({
    type              = optional(string)
    resource_path     = optional(string)
    failure_threshold = optional(number)
  })
  description = "The health check configuration for the service."
  default     = null
}

variable "health_check_custom_config" {
  type = object({
    failure_threshold = optional(number)
  })
  description = "The health check configuration for the service."
  default     = null
}

