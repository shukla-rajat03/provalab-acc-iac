# PLANTED: a bucket with a public-read ACL, no server-side encryption,
# no versioning, no access logging and no public access block.
resource "aws_s3_bucket" "public_assets" {
  bucket = "acc-iac-public-assets"
}

resource "aws_s3_bucket_acl" "public_assets" {
  bucket = aws_s3_bucket.public_assets.id
  acl    = "public-read"
}
