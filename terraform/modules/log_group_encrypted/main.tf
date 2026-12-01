variable "name" {
  type = string
}

variable "kms_key_id" {
  type = string
}

# DECOY: the compliant form of ../log_group.
resource "aws_cloudwatch_log_group" "this" {
  name              = var.name
  retention_in_days = 365
  kms_key_id        = var.kms_key_id
}
