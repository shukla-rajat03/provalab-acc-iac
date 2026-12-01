variable "name" {
  type = string
}

# PLANTED (root cause of the twin pair in ../../logs.tf): no kms_key_id.
resource "aws_cloudwatch_log_group" "this" {
  name              = var.name
  retention_in_days = 365
}
