locals {
  environment = var.environment

  name_prefix = "three-tier-${local.environment}"

  common_tags = {
    Environment = local.environment
    ManagedBy   = "Terraform"
    Project     = "Three-Tier-Architecture"
    Testing = "tag test"
  }

  vm_size = {
    default = "Standard_B2atss_v2"
    dev     = "Standard_B2ats_v2"
    staging = "Standard_B2ats_v2"
    prod    = "Standard_D2as_v4"
  }
}