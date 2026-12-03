
variable "internal_domain_name" {
  description = "Single domain name used to create BOTH private and public hosted zones (e.g. np.internal.core.homeoffice.gov.uk)."
  type        = string
}

variable "internal_zone_id" {
  type = string
}

variable "tags" {
  description = "Tags to apply to created resources."
  type        = map(string)
  default     = {}
}

variable "additional_internal_zone_ids" {
  description = "A map of corresponding zone IDs with domain as the key"
  type        = map(string)
  default     = {}
}
variable "validation_timeout" {
  description = "Maximum time to wait for ACM certificate validation (Go duration, e.g. 15m, 1h). Keep it below the pipeline step timeout so Terraform fails cleanly and releases the state lock. Provider default is 75m."
  type        = string
  default     = "15m"
  validation {
    condition     = can(regex("^([0-9]+h)?([0-9]+m)?([0-9]+s)?$", var.validation_timeout)) && var.validation_timeout != "" && !can(regex("^(0+[hms])+$", var.validation_timeout))
    error_message = "validation_timeout must be a non-zero duration made of hours, minutes and/or seconds, e.g. 15m, 1h, 90s or 1h30m."
  }
}
