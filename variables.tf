variable "nginx_certificate_lookup" {
  description = <<EOT
Map of nginx_certificate_lookup, attributes below
Required:
    - name
    - nginx_deployment_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    nginx_deployment_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.nginx_certificate_lookup : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

