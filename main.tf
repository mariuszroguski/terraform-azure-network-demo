resource "azurerm_resource_group" "network_demo" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

resource "azurerm_virtual_network" "network_demo" {
  name                = var.vnet_name
  location            = azurerm_resource_group.network_demo.location
  resource_group_name = azurerm_resource_group.network_demo.name
  address_space       = [var.vnet_address_space]
  tags                = var.tags
}

resource "azurerm_subnet" "management" {
  name                 = "snet-management"
  resource_group_name  = azurerm_resource_group.network_demo.name
  virtual_network_name = azurerm_virtual_network.network_demo.name
  address_prefixes     = [var.management_subnet_prefix]
}

resource "azurerm_subnet" "application" {
  name                 = "snet-application"
  resource_group_name  = azurerm_resource_group.network_demo.name
  virtual_network_name = azurerm_virtual_network.network_demo.name
  address_prefixes     = [var.application_subnet_prefix]
}

resource "azurerm_network_security_group" "management" {
  name                = "nsg-management"
  location            = azurerm_resource_group.network_demo.location
  resource_group_name = azurerm_resource_group.network_demo.name
  tags                = var.tags

  security_rule {
    name                       = "Allow-HTTPS-From-Admin-Network"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "203.0.113.0/24"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "management" {
  subnet_id                 = azurerm_subnet.management.id
  network_security_group_id = azurerm_network_security_group.management.id
}

resource "azurerm_route_table" "application" {
  name                = "rt-application"
  location            = azurerm_resource_group.network_demo.location
  resource_group_name = azurerm_resource_group.network_demo.name
  tags                = var.tags

  route {
    name           = "default-route"
    address_prefix = "0.0.0.0/0"
    next_hop_type  = "Internet"
  }
}

resource "azurerm_subnet_route_table_association" "application" {
  subnet_id      = azurerm_subnet.application.id
  route_table_id = azurerm_route_table.application.id
}
