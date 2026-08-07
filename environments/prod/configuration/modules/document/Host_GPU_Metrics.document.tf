# ID 26522a1d-5a1c-438d-a5bc-4407849cc186
resource "dynatrace_document" "Host_GPU_Metrics" {
  name      = "Host GPU Metrics"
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
        },
        "3": {
          "h": 8,
          "w": 24,
          "x": 0,
          "y": 10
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
          "content": "Drilldown of Grafana **Average GPU Utilization** and **Average VRAM Utilization**. Aggregated: **Spark System Metrics**.",
          "type": "markdown"
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries core=avg(system.gpu.utilization.core_percent), by:{host.name}\n| filter in(host.name, \"Lab1\", \"Lab2\", \"Lab3\", \"lab1\", \"lab2\", \"lab3\")",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "GPU Core Utilization by Host",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries vram=avg(system.gpu.utilization.memory_percent), by:{host.name}\n| filter in(host.name, \"Lab1\", \"Lab2\", \"Lab3\", \"lab1\", \"lab2\", \"lab3\")",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "VRAM Utilization by Host",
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
