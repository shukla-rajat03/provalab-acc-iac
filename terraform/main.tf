terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# T-IAC fixture only. Never planned or applied; no credentials are configured.
provider "aws" {
  region                      = "ap-south-1"
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
}

# Shared customer-managed key used by the compliant (decoy) resources.
resource "aws_kms_key" "fixture" {
  description             = "acc-iac fixture key (never applied)"
  enable_key_rotation     = true
  deletion_window_in_days = 30
}
