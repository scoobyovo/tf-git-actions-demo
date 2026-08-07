# ID c99daad5-dcb6-4bdf-9d42-acbac4397362
resource "dynatrace_document" "Copy_of_mock-dashboard" {
  name      = "Copy of mock-dashboard"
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
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 7
        },
        "11": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 13
        },
        "12": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 14
        },
        "13": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 14
        },
        "14": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 20
        },
        "2": {
          "h": 4,
          "w": 4,
          "x": 0,
          "y": 2
        },
        "3": {
          "h": 4,
          "w": 4,
          "x": 4,
          "y": 2
        },
        "4": {
          "h": 4,
          "w": 4,
          "x": 8,
          "y": 2
        },
        "5": {
          "h": 4,
          "w": 4,
          "x": 12,
          "y": 2
        },
        "6": {
          "h": 4,
          "w": 8,
          "x": 16,
          "y": 2
        },
        "8": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 6
        },
        "9": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 7
        }
      },
      "settings": {},
      "tiles": {
        "1": {
          "content": "## Service Stability\n### Service Management KPIs",
          "type": "markdown"
        },
        "10": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "data record(Name = \"Make Payment\", timestamp = toTimestamp(\"2025-05-07T23:01:23\"), Response_Time = 300, Availability = 99.0, status = \"healthy\"),\nrecord(Name = \"Wire Transfer\", timestamp = toTimestamp(\"2025-05-07T23:01:23\"), Response_Time = 1500, Availability = 72.5, status = \"degraded\"),\nrecord(Name = \"Login\", timestamp = toTimestamp(\"2025-05-07T23:01:26\"), Response_Time = 85, Availability = 99.9, status = \"healthy\"),\nrecord(Name = \"Landing Page\", timestamp = toTimestamp(\"2025-05-07T23:01:21\"), Response_Time = 120, Availability = 99.8, status = \"healthy\")\n| fields Name, Response_Time, Availability\n| sort Availability asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "Business Transactions Health",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≤",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "Availability",
                  "metadata": {
                    "applyTo": "cell",
                    "fields": [
                      "Availability"
                    ]
                  },
                  "value": 90
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≤",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "Availability",
                  "metadata": {
                    "applyTo": "cell",
                    "fields": [
                      "Availability"
                    ]
                  },
                  "value": 80
                }
              ]
            },
            "table": {
              "columnWidths": {
                "[\"Availability\"]": 447.08,
                "[\"Response_Time\"]": 244.19,
                "[\"transaction_name\"]": 204.3
              },
              "hideColumnsForLargeResults": false,
              "rowDensity": "comfortable",
              "sortBy": [
                {
                  "columnId": "[\"transaction_name\"]",
                  "direction": "descending"
                }
              ]
            },
            "unitsOverrides": [
              {
                "added": 1768950595419,
                "baseUnit": "percent",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Availability",
                "suffix": "",
                "unitCategory": "percentage"
              },
              {
                "added": 1768950608680,
                "baseUnit": "millisecond",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Response_Time",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "11": {
          "content": "## Incidents \u0026 Changes",
          "type": "markdown"
        },
        "12": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "data record(incident_number = \"INC0012346\", priority = \"P2\", state = \"open\", short_description = \"Wire Transfer degradation - customers reporting failures\", affected_service = \"wire-transfer\", opened_at = toTimestamp(\"2025-05-07T08:15:00\"), assigned_to = \"John Smith\"),\nrecord(incident_number = \"INC0012347\", priority = \"P4\", state = \"open\", short_description = \"Slow login response times\", affected_service = \"login\", opened_at = toTimestamp(\"2025-05-07T10:00:00\"), assigned_to = \"Jane Doe\"),\nrecord(incident_number = \"INC0012348\", priority = \"P4\", state = \"open\", short_description = \"Dashboard timeout errors\", affected_service = \"web-portal\", opened_at = toTimestamp(\"2025-05-07T11:30:00\"), assigned_to = \"Mike Johnson\"),\nrecord(incident_number = \"INC0012350\", priority = \"P4\", state = \"open\", short_description = \"Log aggregation delay\", affected_service = \"middleware\", opened_at = toTimestamp(\"2025-05-07T12:00:00\"), assigned_to = \"Sarah Williams\")\n| filter state == \"open\"\n| fields incident_number, priority, short_description, affected_service, opened_at, assigned_to\n| sort priority asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "Incidents",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "priority",
                  "metadata": {
                    "applyTo": "cell",
                    "fields": [
                      "priority"
                    ]
                  },
                  "value": "P2"
                }
              ]
            },
            "table": {
              "lineWrapIds": [
                [
                  "short_description"
                ]
              ],
              "linewrapEnabled": true,
              "rowDensity": "comfortable"
            }
          }
        },
        "13": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "data record(change_number = \"CHG0007890\", type = \"normal\", affected_service = \"api-services\", implemented_at = toTimestamp(\"2025-05-07T07:45:00\"), description = \"API Gateway configuration update - rate limiting changes\", state = \"implemented\"),\nrecord(change_number = \"CHG0007891\", type = \"standard\", affected_service = \"wire-transfer\", implemented_at = toTimestamp(\"2025-05-07T08:00:00\"), description = \"Wire transfer validation rule update\", state = \"implemented\"),\nrecord(change_number = \"CHG0007892\", type = \"emergency\", affected_service = \"kong-gateway\", implemented_at = toTimestamp(\"2025-05-07T09:30:00\"), description = \"SSL certificate renewal\", state = \"implemented\"),\nrecord(change_number = \"CHG0007893\", type = \"normal\", affected_service = \"enterprise-db\", implemented_at = toTimestamp(\"2025-05-06T22:00:00\"), description = \"Database index optimization\", state = \"implemented\")\n| fields change_number, type, affected_service, implemented_at, description\n| sort implemented_at desc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "Recent Changes",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "table": {
              "rowDensity": "comfortable"
            }
          }
        },
        "14": {
          "content": "# 🔍 Incident-Change Correlation\n\n**The Story:** At 08:00, change `CHG0007891` was implemented (Wire transfer validation rule update). At 08:15, incident `INC0012346` was opened (Wire Transfer degradation). **Root cause identified: The validation rule change caused the degradation.**",
          "type": "markdown"
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "data record(response_time = 1.24)\n| fieldsAdd availability = 96.15\n| fields availability",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "Availability",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "singleValue": {
              "labelMode": "none",
              "recordField": "availability"
            },
            "unitsOverrides": [
              {
                "added": 1768951313084,
                "baseUnit": "percent",
                "cascade": null,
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
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "data record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"STLD\"), record(status = \"RJCT\"), record(status = \"RSVD\")\n| summarize total = count(), rejected = countIf(status == \"RJCT\")\n| fieldsAdd errorRate = round((toDouble(rejected) / toDouble(total)) * 100, decimals: 2)\n| fields errorRate",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "Error Rate",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "singleValue": {
              "labelMode": "none",
              "recordField": "errorRate"
            },
            "unitsOverrides": [
              {
                "added": 1769004754772,
                "baseUnit": "percent",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "errorRate",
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
            }
          },
          "query": "data record(response_time = 1.24)\n| fields response_time",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "Response Time",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "singleValue": {
              "labelMode": "none",
              "recordField": "response_time"
            },
            "unitsOverrides": [
              {
                "added": 1768951333733,
                "baseUnit": "millisecond",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "response_time",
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
            }
          },
          "query": "data record(transactions = 145)\n| fields transactions",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "# of Transactions",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "singleValue": {
              "labelMode": "none",
              "recordField": "transactions"
            }
          }
        },
        "6": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "data record(incident_number = \"INC0012346\", priority = \"P2\", state = \"open\", short_description = \"Wire Transfer degradation\"),\nrecord(incident_number = \"INC0012347\", priority = \"P4\", state = \"open\", short_description = \"Slow login response\"),\nrecord(incident_number = \"INC0012348\", priority = \"P4\", state = \"open\", short_description = \"Dashboard timeout\"),\nrecord(incident_number = \"INC0012349\", priority = \"P4\", state = \"resolved\", short_description = \"Certificate warning\"),\nrecord(incident_number = \"INC0012350\", priority = \"P4\", state = \"open\", short_description = \"Log aggregation delay\")\n| summarize P1 = countIf(priority == \"P1\"), P2 = countIf(priority == \"P2\"), P3 = countIf(priority == \"P3\"), P4 = countIf(priority == \"P4\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "ServiceNow Incidents",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "P2",
                  "metadata": {
                    "applyTo": "cell"
                  },
                  "value": 1
                }
              ]
            },
            "table": {
              "rowDensity": "comfortable"
            }
          }
        },
        "8": {
          "content": "## Platform Health",
          "type": "markdown"
        },
        "9": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "data record(component = \"API Services\", health_state = \"UNHEALTHY\", error_count = 45),\nrecord(component = \"Web Portals\", health_state = \"HEALTHY\", error_count = 0),\nrecord(component = \"Kong API Gateway\", health_state = \"HEALTHY\", error_count = 2),\nrecord(component = \"Middleware (AMQ)\", health_state = \"HEALTHY\", error_count = 0),\nrecord(component = \"Enterprise DB\", health_state = \"HEALTHY\", error_count = 0),\nrecord(component = \"Cockroach DB\", health_state = \"HEALTHY\", error_count = 1)\n| fields component, error_count",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "RTR Exchange Components",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": "#ADD8E6",
                  "field": "",
                  "value": 0
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "field": "",
                  "value": 40
                }
              ]
            },
            "honeycomb": {
              "labels": {
                "showLabels": true
              },
              "legend": {
                "position": "bottom"
              }
            }
          }
        }
      },
      "variables": [],
      "version": 21
    })
  # private = false
}
