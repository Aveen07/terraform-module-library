terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "naming" {
  source = "../../modules/naming"

  project     = "checkout"
  environment = "prod"
  owner       = "payments"
}

module "artifacts" {
  source = "../../modules/s3-bucket"

  name = "${module.naming.name_prefix}-artifacts"
  tags = module.naming.tags
}

output "bucket_arn" {
  value = module.artifacts.bucket_arn
}
