# ID 1d0eef7c-ef22-4474-a9c5-9d2e0ef4a9e7
resource "dynatrace_document" "Observability_Dashboard" {
  name      = "Observability Dashboard"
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
        "10": {
          "h": 5,
          "w": 12,
          "x": 0,
          "y": 12
        },
        "11": {
          "h": 2,
          "w": 12,
          "x": 0,
          "y": 17
        },
        "12": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 19
        },
        "13": {
          "h": 2,
          "w": 12,
          "x": 12,
          "y": 17
        },
        "14": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 19
        },
        "15": {
          "h": 1,
          "w": 12,
          "x": 12,
          "y": 11
        },
        "16": {
          "h": 5,
          "w": 6,
          "x": 12,
          "y": 12
        },
        "17": {
          "h": 5,
          "w": 6,
          "x": 18,
          "y": 12
        },
        "18": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 25
        },
        "19": {
          "h": 6,
          "w": 18,
          "x": 0,
          "y": 26
        },
        "2": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 2
        },
        "20": {
          "h": 3,
          "w": 3,
          "x": 18,
          "y": 26
        },
        "21": {
          "h": 3,
          "w": 3,
          "x": 21,
          "y": 26
        },
        "22": {
          "h": 3,
          "w": 6,
          "x": 18,
          "y": 29
        },
        "3": {
          "h": 3,
          "w": 6,
          "x": 0,
          "y": 3
        },
        "4": {
          "h": 3,
          "w": 6,
          "x": 6,
          "y": 3
        },
        "5": {
          "h": 3,
          "w": 6,
          "x": 12,
          "y": 3
        },
        "6": {
          "h": 3,
          "w": 6,
          "x": 18,
          "y": 3
        },
        "7": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 6
        },
        "8": {
          "h": 4,
          "w": 24,
          "x": 0,
          "y": 7
        },
        "9": {
          "h": 1,
          "w": 12,
          "x": 0,
          "y": 11
        }
      },
      "settings": {},
      "tiles": {
        "1": {
          "content": "# Unified Observability Hub\n**Dynatrace + ServiceNow Integration** | Demo",
          "type": "markdown"
        },
        "10": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch events\n| filter event.kind == \"DAVIS_PROBLEM\"\n| fields timestamp, event.name, affected_entity_ids, event.status\n| sort timestamp desc\n| limit 10",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "*From Dynatrace - Auto-detected anomalies*",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "rowDensity": "comfortable"
            }
          }
        },
        "11": {
          "content": "## ServiceNow Incidents\n*Pulled from ServiceNow • Real-time sync*",
          "type": "markdown"
        },
        "12": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| fields number, opened_at, priority, severity, category, cmdb_ci.name, description, state\n| sort opened_at desc\n| limit 15",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Incidents",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "columnWidths": {
                "[\"description\"]": 250
              },
              "rowDensity": "comfortable"
            }
          }
        },
        "13": {
          "content": "## ServiceNow Change Records\n*Pulled from ServiceNow • Real-time sync*",
          "type": "markdown"
        },
        "14": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.change.updated\"\n| fields number, work_end, category, cmdb_ci.name, short_description, state\n| sort work_end desc\n| limit 15",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Change Records",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "columnWidths": {
                "[\"short_description\"]": 250
              },
              "rowDensity": "comfortable"
            }
          }
        },
        "15": {
          "content": "## Services Health",
          "type": "markdown"
        },
        "16": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| summarize count(), by: {priority}",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Incidents by Priority",
          "type": "data",
          "visualization": "pieChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "colorPalette": "apdex-inverted",
              "legend": {
                "position": "right"
              }
            }
          }
        },
        "17": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| summarize incident_count = count(), by: {cmdb_ci.name}\n| sort incident_count desc\n| limit 10",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Incidents by Service (CI)",
          "type": "data",
          "visualization": "categoricalBarChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "colorPaletteMode": "single-color"
              },
              "colorPalette": "blue-moss",
              "legend": {
                "hidden": true
              }
            }
          }
        },
        "18": {
          "content": "## Problem → Incident → Change Correlation",
          "type": "markdown"
        },
        "19": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\" OR event.type == \"servicenow.change.updated\"\n| fieldsAdd record_type = if(event.type == \"servicenow.incident.updated\", then: \"Incident\", else: \"Change\")\n| fields record_type, number, cmdb_ci.name, short_description, state, priority, opened_at, work_end\n| sort opened_at desc\n| limit 20",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Linked Records",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "columnWidths": {
                "[\"description\"]": 112.3
              },
              "rowDensity": "comfortable"
            }
          }
        },
        "2": {
          "content": "## Service Stability KPIs",
          "type": "markdown"
        },
        "20": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| filter state == \"Resolved\" OR state == \"Closed\"\n| summarize resolved_count = count()",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Resolved Incidents"
            }
          }
        },
        "21": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.change.updated\"\n| filter state == \"Closed\"\n| summarize deployed_changes = count()",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Deployed Changes"
            }
          }
        },
        "22": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| summarize count(), by: {state}",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Incident State Distribution",
          "type": "data",
          "visualization": "pieChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "colorPalette": "blue-steel",
              "legend": {
                "position": "right"
              }
            }
          }
        },
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| summarize total = count(), resolved = countIf(state == \"Resolved\" OR state == \"Closed\")\n| fieldsAdd availability = (toDouble(resolved) / toDouble(total)) * 100\n| fields availability",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "Availability %",
              "prefixIcon": "checkmark"
            },
            "thresholds": [
              {
                "field": "availability",
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                    },
                    "comparator": "≥",
                    "id": 1,
                    "label": "",
                    "value": 85
                  }
                ]
              }
            ],
            "unitsOverrides": [
              {
                "added": 1768929563998,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "availability",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| summarize error_count = count()\n| fieldsAdd error_rate = 1.23",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Error Rate %"
            },
            "thresholds": [
              {
                "field": "error_rate",
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                    },
                    "comparator": "\u003c",
                    "id": 1,
                    "label": "",
                    "value": 2
                  }
                ]
              }
            ],
            "unitsOverrides": [
              {
                "added": 1768929859361,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "error_rate",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "5": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| filter state == \"Resolved\" OR state == \"Closed\"\n| fieldsAdd resolution_hours = toDouble(toLong(toTimestamp(updated_at)) - toLong(toTimestamp(opened_at))) / 3600000000000.0\n| summarize avg_response_time = avg(resolution_hours)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Avg Response Time"
            },
            "unitsOverrides": [
              {
                "added": 1768921625072,
                "baseUnit": "hour",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg_response_time",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "6": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| summarize total_transactions = count()",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Total Transactions"
            }
          }
        },
        "7": {
          "content": "## Incident Timeline: Payment API Latency Event",
          "type": "markdown"
        },
        "8": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\" OR event.type == \"servicenow.change.updated\"\n| fieldsAdd event_stage = if(event.type == \"servicenow.incident.updated\" AND state == \"New\", then: \"1-Problem Detected\",\n    else: if(event.type == \"servicenow.incident.updated\" AND state == \"In Progress\", then: \"2-Incident Opened\",\n    else: if(event.type == \"servicenow.change.updated\" AND state == \"Scheduled\", then: \"3-Change Submitted\",\n    else: if(event.type == \"servicenow.change.updated\" AND state == \"Closed\", then: \"4-Fix Deployed\",\n    else: if(event.type == \"servicenow.incident.updated\" AND (state == \"Resolved\" OR state == \"Closed\"), then: \"5-Incident Resolved\",\n    else: \"Other\")))))\n| filterOut event_stage == \"Other\"\n| summarize count(), by: {event_stage}\n| sort event_stage asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Incident Flow Timeline",
          "type": "data",
          "visualization": "categoricalBarChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "legend": {
                "hidden": true
              }
            }
          }
        },
        "9": {
          "content": "## Problems Detected\n",
          "type": "markdown"
        }
      },
      "variables": [],
      "version": 21
    })
  # private = false
}
