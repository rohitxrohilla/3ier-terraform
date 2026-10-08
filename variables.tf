variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastasia"
}

variable "ssh_public_key" {
  description = "SSH public key used to access Azure VMs"
  type        = string
}

variable "admin_source_cidr" {
  description = "CIDR allowed to SSH into the web VM"
  type        = string
}

variable "admin_username" {
  description = "Admin username for Azure VMs"
  type        = string
  default     = "azureadmin"
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}