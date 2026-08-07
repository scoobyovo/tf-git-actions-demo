# ID 4c39496f-772e-4646-b226-c9099e0ad228
resource "dynatrace_document" "ServiceNow_data" {
  name      = "ServiceNow data"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "10": {
          "h": 1,
          "w": 23,
          "x": 0,
          "y": 0
        },
        "11": {
          "h": 1,
          "w": 12,
          "x": 0,
          "y": 9
        },
        "12": {
          "h": 6,
          "w": 11,
          "x": 0,
          "y": 11
        },
        "13": {
          "h": 6,
          "w": 13,
          "x": 11,
          "y": 11
        },
        "14": {
          "h": 1,
          "w": 11,
          "x": 0,
          "y": 10
        },
        "15": {
          "h": 1,
          "w": 13,
          "x": 11,
          "y": 10
        },
        "16": {
          "h": 5,
          "w": 11,
          "x": 0,
          "y": 18
        },
        "17": {
          "h": 1,
          "w": 11,
          "x": 0,
          "y": 17
        },
        "18": {
          "h": 4,
          "w": 6,
          "x": 7,
          "y": 5
        },
        "2": {
          "h": 3,
          "w": 6,
          "x": 0,
          "y": 1
        },
        "20": {
          "h": 1,
          "w": 12,
          "x": 11,
          "y": 17
        },
        "21": {
          "h": 5,
          "w": 13,
          "x": 11,
          "y": 18
        },
        "22": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 24
        },
        "23": {
          "h": 1,
          "w": 19,
          "x": 0,
          "y": 23
        },
        "24": {
          "h": 1,
          "w": 23,
          "x": 0,
          "y": 4
        },
        "4": {
          "h": 3,
          "w": 6,
          "x": 18,
          "y": 1
        },
        "5": {
          "h": 3,
          "w": 6,
          "x": 12,
          "y": 1
        },
        "6": {
          "h": 3,
          "w": 6,
          "x": 6,
          "y": 1
        },
        "7": {
          "h": 4,
          "w": 7,
          "x": 0,
          "y": 5
        },
        "8": {
          "h": 4,
          "w": 11,
          "x": 13,
          "y": 5
        }
      },
      "settings": {},
      "tiles": {
        "10": {
          "content": "# Executive Summary",
          "type": "markdown"
        },
        "11": {
          "content": "# Remediation Patterns",
          "type": "markdown"
        },
        "12": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| summarize incident_count = count(), by: {description}\n| sort incident_count desc\n| limit 10",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Top Issue Types",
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
        "13": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| filter isNotNull(resolution_notes) AND resolution_notes != \"\"\n| summarize incident_count = count(), by: {resolution_notes}\n| sort incident_count desc\n| limit 10",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Top Resolutions",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "rowDensity": "comfortable"
            }
          }
        },
        "14": {
          "content": "### Top 10 Issue Types",
          "type": "markdown"
        },
        "15": {
          "content": "### Top Resolutions Applied",
          "type": "markdown"
        },
        "16": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents \n| summarize incident_count = count(), by: {description} \n| filter incident_count \u003e 3 \n| sort incident_count desc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Most Common Occurances",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "rowDensity": "comfortable"
            }
          }
        },
        "17": {
          "content": "### Most Common Incidents",
          "type": "markdown"
        },
        "18": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| fieldsAdd is_automatable = if(\n    contains(resolution_notes, \"connection pool\") \n    OR contains(resolution_notes, \"memory leak\") \n    OR contains(resolution_notes, \"timeout\")\n    OR contains(resolution_notes, \"cache\")\n    OR contains(resolution_notes, \"restart\")\n    OR contains(resolution_notes, \"credentials\")\n    OR contains(resolution_notes, \"cleared\")\n    OR contains(resolution_notes, \"reset\")\n    OR contains(resolution_notes, \"increased\"),\n    then: \"Automatable\", \n    else: \"Manual Review Required\")\n| summarize incident_count = count(), by: {is_automatable}",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Automatable VS Manual",
          "type": "data",
          "visualization": "pieChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "colorPalette": "blue-steel",
              "legend": {
                "hidden": true,
                "position": "right"
              }
            },
            "unitsOverrides": [
              {
                "added": 1768346547482,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "incident_count",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| summarize count()",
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
              "label": "Total Incidents"
            }
          }
        },
        "20": {
          "content": "### Root Cause Breakdown",
          "type": "markdown"
        },
        "21": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| filter contains(resolution_notes, \"connection pool\") \n    OR contains(resolution_notes, \"memory leak\") \n    OR contains(resolution_notes, \"timeout\")\n    OR contains(resolution_notes, \"cache\")\n    OR contains(resolution_notes, \"restart\")\n    OR contains(resolution_notes, \"credentials\")\n    OR contains(resolution_notes, \"cleared\")\n    OR contains(resolution_notes, \"reset\")\n| fieldsAdd root_cause = \n    if(contains(resolution_notes, \"connection pool\"), then: \"Connection Pool\", \n    else: if(contains(resolution_notes, \"memory leak\"), then: \"Memory Leak\",\n    else: if(contains(resolution_notes, \"timeout\"), then: \"Timeout\",\n    else: if(contains(resolution_notes, \"cache\"), then: \"Cache\",\n    else: if(contains(resolution_notes, \"restart\"), then: \"Service Restart\",\n    else: if(contains(resolution_notes, \"credentials\"), then: \"Credential Reset\",\n    else: if(contains(resolution_notes, \"cleared\"), then: \"Cleanup Task\",\n    else: if(contains(resolution_notes, \"reset\"), then: \"Reset/Restart\",\n    else: \"Other\"))))))))\n| summarize incident_count = count(), by: {root_cause}\n| sort incident_count desc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Root Causes",
          "type": "data",
          "visualization": "categoricalBarChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "colorPalette": "blue-moss",
              "legend": {
                "position": "right"
              }
            },
            "legend": {
              "ratio": 42
            },
            "unitsOverrides": [
              {
                "added": 1768346522811,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "incident_count",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "22": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| filter priority == \"Critical\"\n| fieldsAdd type = if(contains(description, \"Memory leak\") OR contains(description, \"memory leak\"), then: \"Memory Leak\",\n    else: if(contains(description, \"connection pool\"), then: \"Connection Pool Exhaustion\",\n    else: if(contains(description, \"timeout\"), then: \"Timeout/Performance\",\n    else: if(contains(description, \"CPU\"), then: \"High CPU Utilization\",\n    else: if(contains(description, \"Password\") OR contains(description, \"account setup\"), then: \"Account Issues\",\n    else: if(contains(description, \"crash\") OR contains(description, \"restart\"), then: \"Service Crash/Restart\",\n    else: if(contains(description, \"login\") OR contains(description, \"access\") OR contains(description, \"authentication\"), then: \"Authentication Issues\",\n    else: if(contains(description, \"DNS\") OR contains(description, \"latency\") OR contains(description, \"network\"), then: \"Network Issues\",\n    else: if(contains(description, \"certificate\") OR contains(description, \"SSL\"), then: \"Certificate Issues\",\n    else: if(contains(description, \"database\") OR contains(description, \"query\"), then: \"Database Issues\",\n    else: if(contains(description, \"cache\"), then: \"Cache Issues\",\n    else: if(contains(description, \"configuration\") OR contains(description, \"config\"), then: \"Configuration Issues\",\n    else: \"Other\"))))))))))))\n| summarize frequency = count(), by: {category, type, resolution_notes}\n| filter frequency \u003e 1\n| filterOut type == \"Other\"\n| sort frequency desc\n| fieldsAdd origin = category\n| fieldsAdd recommendation = resolution_notes\n| fields origin, type, frequency, recommendation",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Avoidable Critical Incidents",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "table": {
              "columnWidths": {
                "[\"type\"]": 170
              },
              "hideColumnsForLargeResults": true,
              "rowDensity": "comfortable"
            },
            "unitsOverrides": [
              {
                "added": 1768368197821,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "frequency",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "23": {
          "content": "# Avoidable Incidents",
          "type": "markdown"
        },
        "24": {
          "content": "# Distribution",
          "type": "markdown"
        },
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| filter state == \"Resolved\" OR state == \"Closed\"\n| fieldsAdd resolution_hours = toDouble(toLong(toTimestamp(updated_at)) - toLong(toTimestamp(opened_at))) / 3600000000000.0\n| summarize avg_mttr_hours = avg(resolution_hours)",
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
              "label": "MTR"
            },
            "unitsOverrides": [
              {
                "added": 1768346831243,
                "baseUnit": "hour",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg_mttr_hours",
                "suffix": "",
                "unitCategory": "time"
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
          "query": "fetch bizevents\n| filter severity == \"Critical\"\n| summarize count()\n",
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
              "label": "Critical Count"
            }
          }
        },
        "6": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| filter event.type ==\n    contains(resolution_notes, \"connection pool\") \n    OR contains(resolution_notes, \"memory leak\") \n    OR contains(resolution_notes, \"timeout\")\n    OR contains(resolution_notes, \"cache\")\n    OR contains(resolution_notes, \"restart\")\n    OR contains(resolution_notes, \"credentials\")\n    OR contains(resolution_notes, \"cleared\")\n    OR contains(resolution_notes, \"reset\")\n    OR contains(resolution_notes, \"increased\")\n| summarize count()",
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
              "label": "Automatable Incidents"
            }
          }
        },
        "7": {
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
          "visualization": "categoricalBarChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "colorPalette": "apdex-inverted",
              "legend": {
                "hidden": true,
                "position": "right"
              }
            },
            "legend": {
              "ratio": 34
            },
            "unitsOverrides": [
              {
                "added": 1768347248003,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "count()",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "8": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"servicenow.incident.updated\"\n| summarize count(), by: {category}\n| filterOut category == \"\"",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Incidents by Category",
          "type": "data",
          "visualization": "categoricalBarChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "colorPalette": "blue",
              "legend": {
                "position": "right"
              }
            },
            "unitsOverrides": [
              {
                "added": 1768399952916,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "count()",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        }
      },
      "variables": [],
      "version": 21
    })
  # private = false
}
