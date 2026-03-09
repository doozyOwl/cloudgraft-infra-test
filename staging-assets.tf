resource "aws_s3_bucket" "staging_assets" {
  bucket = "staging-assets"

  tags = {
    Environment = "staging"
    ManagedBy   = "CloudGraft"
  }
}

resource "aws_s3_bucket_versioning" "staging_assets_versioning" {
  bucket = aws_s3_bucket.staging_assets.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "staging_assets_encryption" {
  bucket = aws_s3_bucket.staging_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "staging_assets_public_access_block" {
  bucket = aws_s3_bucket.staging_assets.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}