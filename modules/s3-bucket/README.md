# s3-bucket

An S3 bucket with the defaults I never want to re-argue: versioning on,
encryption on (SSE-S3, or SSE-KMS when `kms_key_arn` is given), all four
public-access-block settings on, and a bucket policy that denies non-TLS
requests. Public access cannot be enabled through this module.
