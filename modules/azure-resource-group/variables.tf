variable "name" {
  description = "Resource group name."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9._()-]{1,90}$", var.name)) && !endswith(var.name, ".")
    error_message = "name must be 1-90 chars of letters, digits, - _ . ( ) and must not end with a period."
  }
}

variable "location" {
  description = "Azure region, e.g. eastus."
  type        = string
}

variable "tags" {
  description = "Tags to apply, typically from the naming module."
  type        = map(string)
  default     = {}
}
