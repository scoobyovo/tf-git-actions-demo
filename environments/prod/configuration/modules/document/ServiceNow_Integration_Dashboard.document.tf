# ID 02878de3-7061-46c5-9011-c601938fc20e
resource "dynatrace_document" "ServiceNow_Integration_Dashboard" {
  name      = "ServiceNow Integration Dashboard"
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
          "y": 6
        },
        "11": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 12
        },
        "12": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 13
        },
        "13": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 13
        },
        "2": {
          "h": 3,
          "w": 4,
          "x": 0,
          "y": 2
        },
        "3": {
          "h": 3,
          "w": 4,
          "x": 4,
          "y": 2
        },
        "4": {
          "h": 3,
          "w": 4,
          "x": 8,
          "y": 2
        },
        "5": {
          "h": 3,
          "w": 4,
          "x": 12,
          "y": 2
        },
        "6": {
          "h": 3,
          "w": 8,
          "x": 16,
          "y": 2
        },
        "8": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 5
        },
        "9": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 6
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
            "table": {
              "colorThresholdTarget": "background",
              "columnWidths": {
                "[\"Availability\"]": 233.08,
                "[\"Response_Time\"]": 136.19,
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
            "thresholds": [
              {
                "field": "Availability",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                    },
                    "comparator": "≤",
                    "id": 0,
                    "label": "",
                    "value": 90
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eea53c)"
                    },
                    "comparator": "≥",
                    "id": 1,
                    "label": ""
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                    },
                    "comparator": "≤",
                    "id": 2,
                    "label": "",
                    "value": 80
                  }
                ],
                "title": ""
              }
            ],
            "unitsOverrides": [
              {
                "added": 1768950595419,
                "baseUnit": "percent",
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
            "table": {
              "colorThresholdTarget": "background",
              "lineWrapIds": [
                [
                  "short_description"
                ]
              ],
              "linewrapEnabled": true,
              "rowDensity": "comfortable"
            },
            "thresholds": [
              {
                "field": "priority",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": ""
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eea53c)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": ""
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "",
                    "value": "P2"
                  }
                ],
                "title": ""
              }
            ]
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
            "thresholds": [
              {
                "field": "availability",
                "isEnabled": true,
                "rules": [
                  {
                    "color": "#f44336",
                    "comparator": "\u003e=",
                    "value": 0
                  },
                  {
                    "color": "#ff9800",
                    "comparator": "\u003e=",
                    "value": 95
                  },
                  {
                    "color": "#4caf50",
                    "comparator": "\u003e=",
                    "value": 99
                  }
                ]
              }
            ],
            "unitsOverrides": [
              {
                "added": 1768951313084,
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
            "thresholds": [
              {
                "field": "errorRate",
                "isEnabled": true,
                "rules": [
                  {
                    "color": "#4caf50",
                    "comparator": "\u003e=",
                    "value": 0
                  },
                  {
                    "color": "#ffeb3b",
                    "comparator": "\u003e=",
                    "value": 1
                  },
                  {
                    "color": "#f44336",
                    "comparator": "\u003e=",
                    "value": 5
                  }
                ]
              }
            ],
            "unitsOverrides": [
              {
                "added": 1769004754772,
                "baseUnit": "percent",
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
            "thresholds": [
              {
                "field": "response_time",
                "isEnabled": true,
                "rules": [
                  {
                    "color": "#4caf50",
                    "comparator": "\u003e=",
                    "value": 0
                  },
                  {
                    "color": "#ffeb3b",
                    "comparator": "\u003e=",
                    "value": 0.5
                  },
                  {
                    "color": "#ff9800",
                    "comparator": "\u003e=",
                    "value": 1
                  },
                  {
                    "color": "#f44336",
                    "comparator": "\u003e=",
                    "value": 2
                  }
                ]
              }
            ],
            "unitsOverrides": [
              {
                "added": 1768951333733,
                "baseUnit": "millisecond",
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
            },
            "unitsOverrides": [
              {
                "added": 1769031287562,
                "baseUnit": "none",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "transactions",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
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
            "table": {
              "colorThresholdTarget": "background",
              "enableThresholdInRow": true,
              "rowDensity": "comfortable"
            },
            "thresholds": [
              {
                "field": "P2",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": ""
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eea53c)"
                    },
                    "comparator": "≥",
                    "id": 1,
                    "label": ""
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                    },
                    "comparator": "≥",
                    "id": 2,
                    "label": "",
                    "value": 1
                  }
                ],
                "title": ""
              }
            ]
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
          "title": "Platform Components",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": "#ADD8E6",
                  "comparator": "≥",
                  "id": 465811,
                  "value": 0
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "≥",
                  "id": 622834.6999999285,
                  "value": 40
                }
              ],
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
