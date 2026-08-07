# ID 238b438f-7340-4cb3-8f1d-6a98063922be
resource "dynatrace_document" "Host_Hard_Page_Faults" {
  name      = "Host Hard Page Faults"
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
          "content": "## Host Page Fault Rate\nDrilldown of Grafana **Total Hard Page Faults**. Uses OneAgent `dt.host.memory.avail.pfps` (page faults/s, one line per host). Grafana sources the same signal from Prometheus `node_vmstat_pgmajfault`. Aggregated: **Spark System Metrics**.",
          "type": "markdown"
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries pf=avg(dt.host.memory.avail.pfps), by:{dt.entity.host}\n| fieldsAdd host=entityName(dt.entity.host)\n| filter in(host, \"Lab1\", \"Lab2\", \"Lab3\")\n| fieldsRemove dt.entity.host",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Page Fault Rate by Host (major and minor faults, faults/s)",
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
