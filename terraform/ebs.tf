# PLANTED: an unencrypted EBS volume.
resource "aws_ebs_volume" "scratch" {
  availability_zone = "ap-south-1a"
  size              = 50
  encrypted         = false

  tags = {
    Name = "acc-iac-scratch"
  }
}

# DECOY: the compliant form. Encrypted with the customer-managed key.
resource "aws_ebs_volume" "data" {
  availability_zone = "ap-south-1a"
  size              = 50
  encrypted         = true
  kms_key_id        = aws_kms_key.fixture.arn

  tags = {
    Name = "acc-iac-data"
  }
}
