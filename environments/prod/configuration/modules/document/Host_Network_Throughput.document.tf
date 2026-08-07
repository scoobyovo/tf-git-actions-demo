# ID ce842a0f-bcb1-44dc-8596-cb9682a0a8c3
resource "dynatrace_document" "Host_Network_Throughput" {
  name      = "Host Network Throughput"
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
          "content": "Drilldown of Grafana **Total Network Throughput**. Envelope: rx positive, tx negated.",
          "type": "markdown"
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries {rx=avg(dt.host.net.nic.bytes_rx), tx=avg(dt.host.net.nic.bytes_tx)}, by:{dt.entity.host}\n| fieldsAdd host=entityName(dt.entity.host)\n| filter in(host, \"Lab1\", \"Lab2\", \"Lab3\")\n| fieldsRemove dt.entity.host\n| fieldsAdd tx = tx[] * -1",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Host Network Throughput (In positive)",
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
