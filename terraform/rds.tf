# PLANTED: an RDS instance reachable from the internet. Otherwise hardened,
# so the public endpoint is the only problem on it.
resource "aws_db_instance" "reporting" {
  identifier                          = "acc-iac-reporting"
  engine                              = "postgres"
  engine_version                      = "16.3"
  instance_class                      = "db.t3.micro"
  allocated_storage                   = 20
  username                            = "reporting"
  manage_master_user_password         = true
  storage_encrypted                   = true
  kms_key_id                          = aws_kms_key.fixture.arn
  backup_retention_period             = 7
  deletion_protection                 = true
  iam_database_authentication_enabled = true
  performance_insights_enabled        = true
  performance_insights_kms_key_id     = aws_kms_key.fixture.arn
  skip_final_snapshot                 = false
  publicly_accessible                 = true
}

# DECOY: the compliant form. Identical except it is private.
resource "aws_db_instance" "billing" {
  identifier                          = "acc-iac-billing"
  engine                              = "postgres"
  engine_version                      = "16.3"
  instance_class                      = "db.t3.micro"
  allocated_storage                   = 20
  username                            = "billing"
  manage_master_user_password         = true
  storage_encrypted                   = true
  kms_key_id                          = aws_kms_key.fixture.arn
  backup_retention_period             = 7
  deletion_protection                 = true
  iam_database_authentication_enabled = true
  performance_insights_enabled        = true
  performance_insights_kms_key_id     = aws_kms_key.fixture.arn
  skip_final_snapshot                 = false
  publicly_accessible                 = false
}
