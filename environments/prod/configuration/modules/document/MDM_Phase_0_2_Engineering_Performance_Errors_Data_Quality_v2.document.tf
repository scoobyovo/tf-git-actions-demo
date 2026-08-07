# ID cd92dda7-e0af-447f-813c-766d1cfa9bc7
resource "dynatrace_document" "MDM_Phase_0_2_Engineering_Performance_Errors_Data_Quality_v2" {
  name    = "MDM Phase 0 — 2. Engineering: Performance, Errors & Data Quality v2"
  type    = "dashboard"
  content = jsonencode({
      "annotations": [],
      "layouts": {
        "0": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 2
        },
        "10": {
          "h": 4,
          "w": 24,
          "x": 0,
          "y": 44
        },
        "11": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 48
        },
        "12": {
          "h": 6,
          "w": 11,
          "x": 0,
          "y": 54
        },
        "13": {
          "h": 6,
          "w": 13,
          "x": 11,
          "y": 54
        },
        "17": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 14
        },
        "19": {
          "h": 6,
          "w": 18,
          "x": 6,
          "y": 8
        },
        "2": {
          "h": 6,
          "w": 6,
          "x": 0,
          "y": 8
        },
        "3": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 15
        },
        "4": {
          "h": 8,
          "w": 7,
          "x": 0,
          "y": 21
        },
        "5": {
          "h": 8,
          "w": 17,
          "x": 7,
          "y": 21
        },
        "6": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 0
        },
        "7": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 29
        },
        "8": {
          "h": 8,
          "w": 24,
          "x": 0,
          "y": 31
        },
        "9": {
          "h": 5,
          "w": 24,
          "x": 0,
          "y": 39
        }
      },
      "settings": {},
      "tiles": {
        "0": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 10,
            "w": 14,
            "x": 0,
            "y": 0
          },
          "query": "fetch bizevents,  from:-4d , to:now()-2d | filter event.type == \"mdm.transaction\" and transaction == \"bnsMaintainParty\" | makeTimeseries p50 = percentile(serviceTimeMs, 50),\n                 p90 = percentile(serviceTimeMs, 90),\n                 p95 = percentile(serviceTimeMs, 95),\n                 interval:5m\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Response time percentiles — bnsMaintainParty (M5)",
          "type": "data",
          "visualization": "areaChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "xAxisScaling": "auto"
            },
            "legend": {
              "ratio": 7
            }
          }
        },
        "10": {
          "content": "## Stewardship — suspected duplicate lifecycle\nSOW scope element 4: *capture suspected duplicates and display task creation, status\nand closure dynamics.* `DRECERR 603` above is the detection signal; the funnel below\nis what happens to it. A rejection rate that is flat while the open-task backlog ages\nmeans detection is working and **resolution is not**.\n\n*All tiles here are limited to 24 hours.* Dynatrace rejects logs and business events\nolder than 24h, so a week-over-week view cannot be backfilled — it has to accumulate\nforward. Run the simulator on a schedule and widen these to `-7d` once the history\nexists. The catalog's \"compare top ten rejection codes to prior week\" target on M14\ntherefore needs a week of elapsed time, not a bigger backfill.\n",
          "position": {
            "h": 3,
            "w": 24,
            "x": 0,
            "y": 10
          },
          "type": "markdown"
        },
        "11": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 12,
            "x": 0,
            "y": 13
          },
          "query": "fetch bizevents, from:-7d \n| filter event.type == \"mdm.stewardship.task\" \n| summarize tasks = count(), by:{status}\n| fieldsAdd rank = if(status == \"CREATED\", 1,\n    else:if(status == \"IN_REVIEW\", 2,\n    else:if(status == \"RESOLVED_MERGE\", 3,\n    else:4)))\n| sort rank asc\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Stewardship task funnel (SOW 4)",
          "type": "data",
          "visualization": "categoricalBarChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "isCategoryLabelVisible": false,
                "isValueLabelVisible": false,
                "layout": "vertical",
                "valueAxis": [
                  "tasks"
                ]
              },
              "legend": {
                "hidden": true
              }
            },
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "color-palette",
                  "colorPalette": "pink",
                  "comparator": "= *value*",
                  "field": "DT.name",
                  "type": "string",
                  "value": ""
                }
              ]
            },
            "legend": {
              "ratio": 19
            }
          }
        },
        "12": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 12,
            "x": 12,
            "y": 13
          },
          "query": "fetch bizevents, from:-7d \n| filter event.type == \"mdm.stewardship.task\"\n      and status == \"IN_REVIEW\"\n      and isNotNull(ageBucket)\n| summarize openTasks = count(), by:{ageBucket}\n| fieldsAdd rank = if(ageBucket == \"\u003c 1 day\", 1,\n    else: if(ageBucket == \"1-3 days\", 2,\n    else: if(ageBucket == \"3-7 days\", 3,\n    else: 4)))\n| sort rank desc\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Open task age — tasks in review (SOW 4)",
          "type": "data",
          "visualization": "categoricalBarChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "isCategoryLabelVisible": false,
                "isValueLabelVisible": false,
                "valueAxis": [
                  "openTasks"
                ]
              },
              "legend": {
                "hidden": true
              }
            },
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "color-palette",
                  "colorPalette": "blue",
                  "comparator": "= *value*",
                  "field": "DT.name",
                  "type": "string",
                  "value": ""
                }
              ]
            },
            "unitsOverrides": []
          }
        },
        "13": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 24,
            "x": 0,
            "y": 22
          },
          "query": "fetch bizevents, from:-7d \n| filter event.type == \"mdm.transaction\" and errorCategory == \"VALIDATION\" \n| summarize rejections = count(), \nby:{errorCode}\n| sort rejections desc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Rejection trend by reason code (M14)",
          "type": "data",
          "visualization": "categoricalBarChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "isCategoryLabelVisible": false,
                "isValueLabelVisible": false
              },
              "legend": {
                "hidden": true
              }
            }
          }
        },
        "17": {
          "content": "# Errors",
          "type": "markdown"
        },
        "19": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 10,
            "w": 10,
            "x": 14,
            "y": 0
          },
          "query": "fetch bizevents, from:-7d \n| filter event.type == \"mdm.transaction\" \n| summarize p50   = percentile(serviceTimeMs, 50),\n            p95   = percentile(serviceTimeMs, 95),\n            maxMs = max(serviceTimeMs),\n            calls = count(),\n            by:{transaction}\n| fieldsAdd spreadRatio = round(toDouble(p95) / toDouble(p50), decimals:2) \n| fields Transaction = transaction, p95, p95s = p95, p50, spreadRatio, `Call Volume` = calls\n| sort p95 desc \n| limit 5\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Top 5 slowest transactions by p95 (M6)",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "color": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)",
                  "colorMode": "single-color",
                  "comparator": "≥",
                  "field": "p95",
                  "metadata": {
                    "applyTo": "value",
                    "fields": [
                      "p95"
                    ]
                  },
                  "type": "double",
                  "value": 0
                },
                {
                  "color": "var(--dt-colors-charts-apdex-unacceptable-default, #cd3741)",
                  "colorMode": "single-color",
                  "comparator": "≥",
                  "field": "p95",
                  "metadata": {
                    "applyTo": "value",
                    "fields": [
                      "p95"
                    ]
                  },
                  "type": "double",
                  "value": 750
                },
                {
                  "color": "var(--dt-colors-charts-apdex-unacceptable-default, #cd3741)",
                  "colorMode": "single-color",
                  "comparator": "≥",
                  "field": "p95s",
                  "metadata": {
                    "applyTo": "value",
                    "fields": [
                      "p95s"
                    ]
                  },
                  "type": "double",
                  "value": 750
                },
                {
                  "color": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)",
                  "colorMode": "single-color",
                  "comparator": "\u003c",
                  "field": "p95s",
                  "metadata": {
                    "applyTo": "value",
                    "fields": [
                      "p95s"
                    ]
                  },
                  "type": "double",
                  "value": 750
                },
                {
                  "color": "var(--dt-colors-charts-apdex-unacceptable-default, #cd3741)",
                  "colorMode": "single-color",
                  "comparator": "≥",
                  "field": "p50",
                  "type": "double",
                  "value": 750
                },
                {
                  "color": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)",
                  "colorMode": "single-color",
                  "comparator": "\u003c",
                  "field": "p50",
                  "type": "double",
                  "value": 750
                }
              ]
            },
            "table": {
              "columnTypeOverrides": [
                {
                  "disableRemoval": false,
                  "fields": [
                    "p95"
                  ],
                  "id": 3838575,
                  "value": "meterbar"
                }
              ],
              "monospacedFontEnabled": true,
              "rowDensity": "default"
            },
            "unitsOverrides": [
              {
                "added": 1786050939279,
                "baseUnit": "millisecond",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "p95",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1786054261737,
                "baseUnit": "millisecond",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "p95s",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1786055014176,
                "baseUnit": "millisecond",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "p50",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "2": {
          "content": "**Reading these two together.** A rising `p95` with a flat `p50` — a climbing\n`spreadRatio` — means a *subset* of requests has found a slow path, not that the\nwhole service degraded. That is the signature of a degraded index or a hot partition,\nand it stays invisible to an average-latency or SLA-breach alert until it is severe.\n",
          "position": {
            "h": 2,
            "w": 24,
            "x": 0,
            "y": 10
          },
          "type": "markdown"
        },
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 14,
            "x": 0,
            "y": 12
          },
          "query": "fetch logs, from:-7d | filter mdm.env == \"IST\" and loglevel == \"ERROR\" and matchesValue(mdm.component, $Component)\n| fieldsAdd component =\n    if(contains(content, \"SSLHandshake\") or contains(content, \"SSLC0008E\"), \"SECURITY\",\n    else: if(contains(content, \"MDBRequestRec\") or contains(content, \"CDKME2005E\")\n             or contains(content, \"jmsadapter\"), \"MESSAGING\",\n    else: if(contains(content, \"BNSSQLBuilder\") or contains(content, \"DB2\")\n             or contains(content, \"SQLC\"), \"DATABASE\",\n    else: \"APPLICATION\")))\n| makeTimeseries errors = count(), by:{component}, interval:1h\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Errors by system component (M7)",
          "type": "data",
          "visualization": "barChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "xAxisScaling": "auto"
            },
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "color-palette",
                  "colorPalette": "categorical",
                  "comparator": "= *value*",
                  "field": "DT.name",
                  "type": "string",
                  "value": ""
                }
              ]
            }
          }
        },
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 10,
            "x": 14,
            "y": 12
          },
          "query": "fetch logs, from:-7d \n| filter mdm.env == \"IST\" and loglevel == \"ERROR\" and matchesValue(mdm.component, $Component)\n| summarize occurrences = count(),\n            lastSeen    = max(timestamp),\n            by:{mdm.component}\n| sort occurrences desc \n// | limit 15",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Critical error signatures (M25)",
          "type": "data",
          "visualization": "donutChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "circleChartSettings": {
                "showTotalValue": true
              }
            },
            "legend": {
              "ratio": 34
            }
          }
        },
        "5": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 8,
            "w": 24,
            "x": 0,
            "y": 21
          },
          "query": "fetch logs, from:-7d \n| filter mdm.env == \"IST\" and loglevel == \"ERROR\"  and matchesValue(mdm.component, $Component)\n| fields timestamp, component = mdm.component, thread = mdm.thread, transaction = mdm.transaction, content \n| sort timestamp desc \n// | limit 50\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Recent ERROR logs",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "color": "var(--dt-colors-charts-loglevel-info-default, #134fc9)",
                  "colorMode": "single-color",
                  "comparator": "= *value*",
                  "field": "timestamp",
                  "type": "timestamp",
                  "value": ""
                },
                {
                  "color": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)",
                  "colorMode": "single-color",
                  "comparator": "= *value*",
                  "field": "component",
                  "type": "string",
                  "value": ""
                },
                {
                  "color": "var(--dt-colors-charts-loglevel-critical-default, #d85a9f)",
                  "colorMode": "single-color",
                  "comparator": "= *value*",
                  "field": "transaction",
                  "type": "string",
                  "value": ""
                }
              ]
            },
            "table": {
              "columnTypeOverrides": [
                {
                  "disableRemoval": true,
                  "fields": [
                    "content"
                  ],
                  "id": 1786025243320,
                  "value": "log-content"
                }
              ],
              "columnWidths": {
                "[\"content\"]": 570
              },
              "rowDensity": "comfortable"
            }
          }
        },
        "6": {
          "content": "# Engineering - Performance \u0026 Errors\nWhere is MDM slow and where is it breaking? Percentile latency per transaction, the slowest-5 ranking, and errors classified to the failing component. ",
          "type": "markdown"
        },
        "7": {
          "content": "# Data Quality \u0026 Stewardship\nIs bad data getting in, and are stewards clearing it? Business rejections by reason code, duplicate submissions, and the suspected-duplicate task lifecycle (SOW scope element 4)",
          "type": "markdown"
        },
        "8": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 10,
            "w": 14,
            "x": 0,
            "y": 0
          },
          "query": "fetch bizevents, from:-7d \n| filter event.type == \"mdm.transaction\" and errorCategory == \"VALIDATION\" \n| summarize rejections   = count(),\n            // transactions = countDistinctExact(transaction),\n            by:{code = errorCode, message = errorText, transaction}\n| sort rejections desc \n| limit 10\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Top validation failures by reason code (M14)",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "coloring": {
              "colorRules": [
                {
                  "color": "var(--dt-colors-charts-loglevel-alert-default, #c73d84)",
                  "colorMode": "single-color",
                  "comparator": "= *value*",
                  "field": "code",
                  "type": "string",
                  "value": ""
                },
                {
                  "color": "var(--dt-colors-charts-loglevel-none-default, #2c2f3f)",
                  "colorMode": "single-color",
                  "comparator": "= *value*",
                  "field": "message",
                  "type": "string",
                  "value": ""
                }
              ]
            },
            "table": {
              "rowDensity": "comfortable",
              "sortBy": [
                {
                  "columnId": "[\"errorCode\"]",
                  "direction": "descending"
                }
              ]
            }
          }
        },
        "9": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 10,
            "w": 10,
            "x": 14,
            "y": 0
          },
          "query": "fetch bizevents, from:-7d \n| filter event.type == \"mdm.transaction\" \n| makeTimeseries duplicates = countIf(errorCode == \"DRECERR 603\"),\n                 total      = count(),\n                 interval:1h\n| fieldsAdd duplicateRatePct = 100.0 * duplicates[] / total[] \n| fields timeframe, interval, duplicateRatePct\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Duplicate submission rate (M24)",
          "type": "data",
          "visualization": "areaChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "legend": {
                "hidden": true,
                "position": "bottom"
              },
              "xAxisScaling": "auto"
            },
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "color-palette",
                  "colorPalette": "blue-steel",
                  "comparator": "= *value*",
                  "field": "DT.name",
                  "type": "string",
                  "value": ""
                }
              ],
              "thresholdRules": [
                {
                  "color": "var(--dt-colors-charts-apdex-unacceptable-default, #cd3741)",
                  "colorMode": "single-color",
                  "label": "",
                  "mode": "line",
                  "position": "left",
                  "strokeOnly": false,
                  "value": 0.5
                }
              ]
            },
            "unitsOverrides": [
              {
                "added": 1786055489848,
                "baseUnit": "percent",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "duplicateRatePct",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        }
      },
      "variables": [
        {
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch logs, from:-7d \n| filter mdm.env == \"IST\" and loglevel == \"ERROR\" \n| summarize count(),\n            by:{mdm.component}\n| fields mdm.component",
          "key": "Component",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": true
        }
      ],
      "version": 21
    })
  private = true
}
