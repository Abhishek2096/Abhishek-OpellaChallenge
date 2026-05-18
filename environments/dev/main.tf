locals {
  common_tags = {
    environment = "dev"
    owner       = "devops"
    project     = "opella"
    region      = "eastus2"
  }
}

resource "azurerm_resource_group" "this" {
  name     = "rg-abhi-dev-eastus2"
  location = "eastus2"

  tags = local.common_tags
}

module "vnet" {
  source = "../../modules/vnet"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location

  vnet_name       = "vnet-abhi-dev-eastus2"
  address_space   = ["10.0.0.0/16"]
  subnet_name     = "subnet-dev"
  subnet_prefixes = ["10.0.1.0/24"]

  tags = local.common_tags
}

resource "azurerm_public_ip" "this" {
  name                = "pip-abhi-dev"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  allocation_method   = "Static"

  tags = local.common_tags
}

# resource "azurerm_network_interface" "this" {
#   name                = "nic-abhi-dev"
#   location            = azurerm_resource_group.this.location
#   resource_group_name = azurerm_resource_group.this.name

#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = module.vnet.subnet_id
#     private_ip_address_allocation = "Dynamic"
#     public_ip_address_id          = azurerm_public_ip.this.id
#   }

#   tags = local.common_tags
# }

# resource "azurerm_linux_virtual_machine" "this" {
#   name                = "vm-abhi-dev"
#   resource_group_name = azurerm_resource_group.this.name
#   location            = azurerm_resource_group.this.location
#   size                = "Standard_B1s"
#   admin_username      = "azureuser"

#   disable_password_authentication = true

#   network_interface_ids = [
#     azurerm_network_interface.this.id
#   ]

#   admin_ssh_key {
#     username   = "azureuser"
#     public_key = file("~/.ssh/id_rsa.pub")
#   }

#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher = "Canonical"
#     offer     = "0001-com-ubuntu-server-jammy"
#     sku       = "22_04-lts"
#     version   = "latest"
#   }

#   tags = local.common_tags
# }

resource "azurerm_storage_account" "this" {
  name                     = "stabhidev12345"
  resource_group_name      = azurerm_resource_group.this.name
  location                 = azurerm_resource_group.this.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = local.common_tags
}
