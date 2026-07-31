# ID vu9U3hXa3q0AAAABABhidWlsdGluOmFsZXJ0aW5nLnByb2ZpbGUABnRlbmFudAAGdGVuYW50ACQ0MDlhNGYyOC1mNDk2LTNhODQtOWNiNy00ZTQ0ZWQxYTZjMza-71TeFdrerQ
# LEGACY_ID 409a4f28-f496-3a84-9cb7-4e44ed1a6c36
resource "dynatrace_alerting" "Default_for_ActiveGate_Token_Expiry" {
  name = "Default for ActiveGate Token Expiry"
  filters {
    filter {
      custom {
        title {
          enabled        = true
          case_sensitive = true
          # negate       = false
          operator       = "STRING_EQUALS"
          value          = "ActiveGate Token(s) will expire soon"
        }
      }
    }
  }
  rules {
    rule {
      delay_in_minutes = 0
      include_mode     = "NONE"
      severity_level   = "CUSTOM_ALERT"
    }
  }
}
