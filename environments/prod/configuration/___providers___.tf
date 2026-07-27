terraform {
  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "1.101.1"
    }
  }
}

provider "dynatrace" {
}
