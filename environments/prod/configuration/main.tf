module "alerting" {
  source                       = "./modules/alerting"
  dynatrace_management_zone_v2 = module.management_zone_v2.resources
}

module "management_zone_v2" {
  source = "./modules/management_zone_v2"
}

