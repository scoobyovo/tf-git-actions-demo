output "dynatrace_management_zone_v2" {
    description = "ID of the Spark management zone"
    value = {
        Spark_Observability = dynatrace_management_zone_v2.Spark_Observability
    }
}