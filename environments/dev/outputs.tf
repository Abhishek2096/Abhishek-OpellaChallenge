# output "vm_public_ip" {
#   value = azurerm_public_ip.this.ip_address
# }

output "storage_account_name" {
  value = azurerm_storage_account.this.name
}

output "vnet_id" {
  value = module.vnet.vnet_id
}
