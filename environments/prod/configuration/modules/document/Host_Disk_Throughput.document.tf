# ID 6d9d44a7-311a-4897-9094-16203e30273b
resource "dynatrace_document" "Host_Disk_Throughput" {
  name      = "Host Disk Throughput"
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
          "content": "Drilldown of Grafana **Total Disk Throughput**.",
          "type": "markdown"
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries {read=avg(dt.host.disk.bytes_read), write=avg(dt.host.disk.bytes_written)}, by:{dt.entity.host}\n| fieldsAdd host=entityName(dt.entity.host)\n| filter in(host, \"Lab1\", \"Lab2\", \"Lab3\")\n| fieldsRemove dt.entity.host\n| fieldsAdd write = write[] * -1",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Host Disk Throughput (Read positive)",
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
