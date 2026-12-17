provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "network_rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  address_space       = var.address_space
  location            = azurerm_resource_group.network_rg.location
  resource_group_name = azurerm_resource_group.network_rg.name

  # Subnet configurations
  subnet {
    name           = var.subnet_name
    address_prefix = var.subnet_address_prefix
  }

  # Tags for better resource management
  tags = var.tags
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Virtual Network"
  type        = string
}

variable "location" {
  description = "The Azure region where the Virtual Network should be created"
  type        = string
}

variable "vnet_name" {
  description = "The name of the Virtual Network"
  type        = string
}

variable "address_space" {
  description = "The address space that is used by the Virtual Network"
  type        = list(string)
}

variable "subnet_name" {
  description = "The name of the subnet within the Virtual Network"
  type        = string
}

variable "subnet_address_prefix" {
  description = "The address prefix to use for the subnet"
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}

output "vnet_id" {
  description = "The ID of the Virtual Network"
  value       = azurerm_virtual_network.vnet.id
}

output "subnet_id" {
  description = "The ID of the created Subnet"
  value       = azurerm_virtual_network.vnet.subnet[0].id
}