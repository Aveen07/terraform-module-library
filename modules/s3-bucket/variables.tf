variable "name" {
  description = "Bucket name. Must be globally unique and DNS-compliant."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.name))
    error_message = "name must be a valid S3 bucket name (3-63 chars, lowercase, digits, hyphens, dots)."
  }
}

variable "tags" {
  description = "Tags to apply, typically from the naming module."
  type        = map(string)
  default     = {}
}

variable "versioning_enabled" {
  description = "Keep object versioning on. Turning it off requires a review conversation."
  type        = bool
  default     = true
}

variable "kms_key_arn" {
  description = "Optional KMS key ARN for SSE-KMS. Empty uses SSE-S3 (AES256)."
  type        = string
  default     = ""
}
