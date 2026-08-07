# ID c3939139-ca7e-499b-8e23-3f99908b0fc2
resource "dynatrace_document" "Host_CPU_Usage" {
  name      = "Host CPU Usage"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "1": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 0
        },
        "2": {
          "h": 8,
          "w": 24,
          "x": 0,
          "y": 2
        }
      },
      "settings": {
        "defaultTimeframe": {
          "enabled": true,
          "value": {
            "from": "now()-6h",
            "to": "now()"
          }
        }
      },
      "tiles": {
        "1": {
          "content": "Drilldown of Grafana **Average System Compute Use**. Aggregated: **Spark System Metrics**.",
          "type": "markdown"
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries cpu=avg(dt.host.cpu.usage), by:{dt.entity.host}\n| fieldsAdd host=entityName(dt.entity.host)\n| filter in(host, \"Lab1\", \"Lab2\", \"Lab3\")\n| fieldsRemove dt.entity.host",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Host CPU Usage",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        }
      }
    })
  # private = false
}
