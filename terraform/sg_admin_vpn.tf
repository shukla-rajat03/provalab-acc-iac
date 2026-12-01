# DECOY: the compliant form of sg_admin_open.tf. Same ports, VPN range only.
resource "aws_security_group" "admin_vpn" {
  name        = "acc-iac-admin-vpn"
  description = "Admin access for the jump hosts, VPN only"
  vpc_id      = "vpc-0a1b2c3d4e5f60718"

  ingress {
    description = "SSH from the VPN"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.20.0.0/16"]
  }

  ingress {
    description = "RDP from the VPN"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["10.20.0.0/16"]
  }
}
