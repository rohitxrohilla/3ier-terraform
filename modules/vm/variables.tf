variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "subnet_id" {
  description = "Subnet where the VM NIC will be attached"
  type        = string
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
}

variable "admin_username" {
  description = "Administrator username"
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key"
  type        = string
}

variable "enable_public_ip" {
  description = "Whether this VM should receive a public IP"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags for VM resources"
  type        = map(string)
  default     = {}
}