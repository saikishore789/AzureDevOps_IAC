locals {
  regions = {
    eastus = {
      location = "East US"
      cidr     = "10.0.0.0/20"
    }

    westus = {
      location = "West US"
      cidr     = "172.0.0.0/20"
    }

    centralindia = {
      location = "Central India"
      cidr     = "198.0.0.0/20"
    }
  }
}

module "resourcegroup" {
  for_each = local.regions

  source   = "./modules/resourcegroup"
  rg_name  = "rg-${each.key}"
  location = each.value.location
}

module "vnet" {
  for_each = local.regions

  source      = "./modules/vnet"
  vnet_name   = "vnet-${each.key}"
  location    = each.value.location
  rg_name     = module.resourcegroup[each.key].rg_name
  vnet_cidr        = each.value.cidr
  subnet_name = "subnet-${each.key}"
  subnet_cidr = cidrsubnet(each.value.cidr, 4, 1)
}

module "storage" {
  for_each = local.regions

  source       = "./modules/storage_account"
  storage_name = "${var.storage_account_name}${each.key}"
  location     = each.value.location
  rg_name      = module.resourcegroup[each.key].rg_name
}

module "dns" {
  for_each = local.regions

  source  = "./modules/private_dns_zone"
  rg_name = module.resourcegroup[each.key].rg_name
}

module "private_endpoint" {
  for_each = local.regions

  source     = "./modules/private_endpoint"
  pe_name    = "pe-${var.storage_account_name}${each.key}"
  location   = each.value.location
  rg_name    = module.resourcegroup[each.key].rg_name
  subnet_id  = module.vnet[each.key].subnet_id
  storage_id = module.storage[each.key].storage_id
}