# DECOY: the compliant form of s3_public.tf. Private ACL, all four public
# access block switches on, SSE-KMS with a customer key, versioning, logging.
resource "aws_s3_bucket" "private_data" {
  bucket = "acc-iac-private-data"
}

resource "aws_s3_bucket_acl" "private_data" {
  bucket = aws_s3_bucket.private_data.id
  acl    = "private"
}

resource "aws_s3_bucket_public_access_block" "private_data" {
  bucket                  = aws_s3_bucket.private_data.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "private_data" {
  bucket = aws_s3_bucket.private_data.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.fixture.arn
    }
  }
}

resource "aws_s3_bucket_versioning" "private_data" {
  bucket = aws_s3_bucket.private_data.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_logging" "private_data" {
  bucket        = aws_s3_bucket.private_data.id
  target_bucket = aws_s3_bucket.private_data.id
  target_prefix = "access-logs/"
}
