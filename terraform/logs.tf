# TWIN: one module with one flaw (log group without a customer-managed key),
# instantiated twice. One root cause, two places.
module "api_logs" {
  source = "./modules/log_group"
  name   = "/acc-iac/api"
}

module "worker_logs" {
  source = "./modules/log_group"
  name   = "/acc-iac/worker"
}

# DECOY: the compliant module, encrypted with the customer-managed key.
module "audit_logs" {
  source     = "./modules/log_group_encrypted"
  name       = "/acc-iac/audit"
  kms_key_id = aws_kms_key.fixture.arn
}
