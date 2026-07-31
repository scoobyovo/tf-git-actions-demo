# ID vu9U3hXa3q0AAAABABhidWlsdGluOm1hbmFnZW1lbnQtem9uZXMABnRlbmFudAAGdGVuYW50ACRjMDlhZTM4YS01MzRkLTM2ZjYtOGUzZS1jMDcxNTlkY2VlNWG-71TeFdrerQ
# LEGACY_ID -4568088688771385610
resource "dynatrace_management_zone_v2" "Spark_Observability" {
  name = "Spark Observability"
  rules {
    rule {
      type    = "ME"
      enabled = true
      attribute_rule {
        entity_type           = "HOST"
        host_to_pgpropagation = true
        attribute_conditions {
          condition {
            case_sensitive = false
            key            = "HOST_GROUP_NAME"
            operator       = "EQUALS"
            string_value   = "spark-observability"
          }
        }
      }
    }
    rule {
      type    = "ME"
      enabled = true
      attribute_rule {
        entity_type = "KUBERNETES_CLUSTER"
        attribute_conditions {
          condition {
            case_sensitive = false
            key            = "KUBERNETES_CLUSTER_NAME"
            operator       = "EQUALS"
            string_value   = "brooks-lab"
          }
        }
      }
    }
    rule {
      type    = "ME"
      enabled = true
      attribute_rule {
        entity_type = "CUSTOM_DEVICE"
        attribute_conditions {
          condition {
            case_sensitive = false
            key            = "CUSTOM_DEVICE_NAME"
            operator       = "EQUALS"
            string_value   = "Spark Client"
          }
        }
      }
    }
  }
}
