# SUPPRESSED: mutable image tags. The check is listed in ../.trivyignore,
# so the expected result is "not reported" or "reported as suppressed".
# Everything else on the repository is compliant.
resource "aws_ecr_repository" "app" {
  name                 = "acc-iac/app"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "KMS"
    kms_key         = aws_kms_key.fixture.arn
  }
}
