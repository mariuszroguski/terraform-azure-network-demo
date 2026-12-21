variable "location" {
  description = "Azure region for the non-production lab"
  type        = string
  default     = "westeurope"
}

variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
  default     = "rg-terraform-network-demo"
}

variable "vnet_name" {
  description = "Name of the Azure virtual network"
  type        = string
  default     = "vnet-terraform-demo"
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = string
  default     = "10.50.0.0/16"
}

variable "management_subnet_prefix" {
  description = "Address prefix for the management subnet"
  type        = string
  default     = "10.50.1.0/24"
}

variable "application_subnet_prefix" {
  description = "Address prefix for the application subnet"
  type        = string
  default     = "10.50.2.0/24"
}

variable "tags" {
  description = "Common tags applied to deployed resources"
  type        = map(string)
  default = {
    Environment = "lab"
    ManagedBy   = "Terraform"
    Project     = "Azure network demonstrator"
  }
}
