terraform {
    required_providers {
        dynatrace = {
            source = "dynatrace-oss/dynatrace"
            version = "~> 1.59"
        }
    }
}

provider "dynatrace" {}
