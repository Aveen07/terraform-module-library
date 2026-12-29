locals {
  name_prefix = "${var.project}-${var.environment}"

  standard_tags = {
    project    = var.project
    env        = var.environment
    owner      = var.owner
    managed-by = "terraform"
  }

  tags = merge(local.standard_tags, var.extra_tags)
}
