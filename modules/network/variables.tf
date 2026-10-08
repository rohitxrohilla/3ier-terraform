variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the VNet"
  type        = list(string)
}

variable "web_subnet_name" {
  description = "Name of the web subnet"
  type        = string
}

variable "web_subnet_prefix" {
  description = "CIDR prefix of the web subnet"
  type        = string
}

variable "app_subnet_name" {
  description = "Name of the app subnet"
  type        = string
}

variable "app_subnet_prefix" {
  description = "CIDR prefix of the app subnet"
  type        = string
}

variable "db_subnet_name" {
  description = "Name of the database subnet"
  type        = string
}

variable "db_subnet_prefix" {
  description = "CIDR prefix of the database subnet"
  type        = string
}

variable "admin_source_cidr" {
  description = "CIDR allowed to SSH to the web tier"
  type        = string
}

variable "location" {
  description = "Region where network resources will be created"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group where network resources will be created"
  type        = string
}

variable "tags" {
  description = "Tags applied to network resources"
  type        = map(string)
  default     = {}
}