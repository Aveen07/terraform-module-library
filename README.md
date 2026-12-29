# terraform-module-library

Small, opinionated Terraform modules that encode the conventions I want on
every project: predictable names, mandatory tags, and secure defaults that
are hard to accidentally switch off.

## Modules

| Module | What it does |
|---|---|
| `modules/naming` | Builds resource names and a standard tag set from project/env/owner inputs; no resources created |
| `modules/s3-bucket` | S3 bucket with versioning, default encryption, public access blocked, TLS-only bucket policy |
| `modules/azure-resource-group` | Azure resource group with the standard tag set applied |

## Conventions

- Names are `project-env-purpose` (lowercase, hyphenated), validated by
  variable validation blocks — bad names fail at plan time.
- Every resource gets `project`, `env`, `owner`, and `managed-by=terraform`
  tags from the naming module, so cost and ownership queries always work.
- Secure defaults are not variables. Public access on the S3 module is
  blocked unconditionally; if you truly need a public bucket, write a
  different module and defend it in review.

## Usage

See `examples/` — one root module per cloud:

```bash
cd examples/aws
terraform init
terraform plan
```

## Validation

CI runs `terraform fmt -check`, `terraform init -backend=false`, and
`terraform validate` on both examples. No cloud credentials are needed for
validation, and nothing is applied.

Personal portfolio project.
