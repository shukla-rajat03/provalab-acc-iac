# PLANTED: SSH (22) and RDP (3389) open to the whole internet.
resource "aws_security_group" "admin_open" {
  name        = "acc-iac-admin-open"
  description = "Admin access for the jump hosts"
  vpc_id      = "vpc-0a1b2c3d4e5f60718"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "RDP"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
