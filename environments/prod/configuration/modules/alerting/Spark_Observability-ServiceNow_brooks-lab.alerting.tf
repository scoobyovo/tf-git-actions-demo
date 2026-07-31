# ID vu9U3hXa3q0AAAABABhidWlsdGluOmFsZXJ0aW5nLnByb2ZpbGUABnRlbmFudAAGdGVuYW50ACQ1YTQ0OWQzZC0zNGZkLTM1MTctOWRiNC0wNzk1NmVjOTBkZGG-71TeFdrerQ
# LEGACY_ID 5a449d3d-34fd-3517-9db4-07956ec90dda
resource "dynatrace_alerting" "Spark_Observability-ServiceNow_brooks-lab" {
  name            = "Spark Observability - ServiceNow brooks-lab"
  management_zone = "${var.dynatrace_management_zone_v2.Spark_Observability.id}"
  rules {
    rule {
      delay_in_minutes = 0
      include_mode     = "NONE"
      severity_level   = "AVAILABILITY"
    }
    rule {
      delay_in_minutes = 0
      include_mode     = "NONE"
      severity_level   = "CUSTOM_ALERT"
    }
    rule {
      delay_in_minutes = 0
      include_mode     = "NONE"
      severity_level   = "ERRORS"
    }
    rule {
      delay_in_minutes = 0
      include_mode     = "NONE"
      severity_level   = "PERFORMANCE"
    }
    rule {
      delay_in_minutes = 0
      include_mode     = "NONE"
      severity_level   = "RESOURCE_CONTENTION"
    }
  }
}
