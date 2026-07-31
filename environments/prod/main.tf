terraform {
    required_providers {
        dynatrace = {
            source = "dynatrace-oss/dynatrace"
            version = "~> 1.59"
        }
    }
}

provider "dynatrace" {}

module "management_zone_v2" {
    source = "./configuration/modules/management_zone_v2"
}

module "alerting" {
  source = "./configuration/modules/alerting"
  dynatrace_management_zone_v2 = module.management_zone_v2.dynatrace_management_zone_v2
}