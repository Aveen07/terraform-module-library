output "name_prefix" {
  description = "Prefix for resource names, e.g. checkout-prod."
  value       = local.name_prefix
}

output "tags" {
  description = "Standard tag set to apply to every resource."
  value       = local.tags
}
