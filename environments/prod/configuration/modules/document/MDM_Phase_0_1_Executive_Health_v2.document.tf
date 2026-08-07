# ID ec468f9a-ce43-4016-ae24-ed7565a7f749
resource "dynatrace_document" "MDM_Phase_0_1_Executive_Health_v2" {
  name    = "MDM Phase 0 — 1. Executive Health v2"
  type    = "dashboard"
  content = jsonencode({
      "annotations": [],
      "layouts": {
        "0": {
          "h": 3,
          "w": 6,
          "x": 0,
          "y": 2
        },
        "1": {
          "h": 3,
          "w": 6,
          "x": 6,
          "y": 2
        },
        "10": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 0
        },
        "13": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 6
        },
        "14": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 5
        },
        "15": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 20
        },
        "2": {
          "h": 3,
          "w": 6,
          "x": 12,
          "y": 2
        },
        "3": {
          "h": 3,
          "w": 6,
          "x": 18,
          "y": 2
        },
        "4": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 6
        },
        "5": {
          "h": 5,
          "w": 16,
          "x": 0,
          "y": 15
        },
        "6": {
          "h": 3,
          "w": 24,
          "x": 0,
          "y": 12
        },
        "7": {
          "h": 5,
          "w": 24,
          "x": 0,
          "y": 21
        },
        "8": {
          "h": 7,
          "w": 24,
          "x": 0,
          "y": 26
        },
        "9": {
          "h": 5,
          "w": 8,
          "x": 16,
          "y": 15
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
            "h": 5,
            "w": 6,
            "x": 0,
            "y": 0
          },
          "query": "fetch bizevents, from:-7d | filter event.type == \"mdm.availability.probe\" | summarize availabilityPct = 100.0 * countIf(outcome == \"UP\") / count()\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Service availability (M10)",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "coloring": {
              "colorRules": [
                {
                  "color": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)",
                  "colorMode": "single-color",
                  "comparator": "≥",
                  "field": "availabilityPct",
                  "type": "double",
                  "value": null
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "labelMode": "none",
              "prefixIcon": "AbsoluteIcon"
            },
            "unitsOverrides": [
              {
                "added": 1786031006395,
                "baseUnit": "percent",
                "cascade": null,
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "availabilityPct",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "1": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 5,
            "w": 6,
            "x": 6,
            "y": 0
          },
          "query": "fetch bizevents, from:-7d | filter event.type == \"mdm.transaction\" | summarize systemFaultRatePct = 100.0 * countIf(errorCategory == \"SYSTEM\") / count()\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "System-fault error rate (M4)",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "coloring": {
              "colorRules": [
                {
                  "color": "var(--dt-colors-charts-apdex-fair-default, #a9780f)",
                  "colorMode": "single-color",
                  "comparator": "≥",
                  "field": "systemFaultRatePct",
                  "type": "double",
                  "value": null
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "labelMode": "none"
            },
            "unitsOverrides": [
              {
                "added": 1786031037877,
                "baseUnit": "percent",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "systemFaultRatePct",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "10": {
          "content": "# Executive Health\nIs MDM available, is it being used, and is anything failing? System faults only - business validation rejections are deliberately excluded and reported on in the Data Quality display.",
          "type": "markdown"
        },
        "13": {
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
          "query": "fetch bizevents, from:-7d \n| filter event.type == \"mdm.transaction\" \n| summarize p50   = percentile(serviceTimeMs, 50),\n            p95   = percentile(serviceTimeMs, 95),\n            maxMs = max(serviceTimeMs),\n            calls = count(),\n            by:{transaction}\n// | fieldsAdd spreadRatio = round(toDouble(p95) / toDouble(p50), decimals:2) \n| fields Transaction = transaction, p95, p95s = p95, `Call Volume` = calls\n| sort p95 desc \n| limit 5\n",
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
                  "type": "double",
                  "value": 750
                },
                {
                  "color": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)",
                  "colorMode": "single-color",
                  "comparator": "\u003c",
                  "field": "p95s",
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
              }
            ]
          }
        },
        "14": {
          "content": "# Transactions",
          "type": "markdown"
        },
        "15": {
          "content": "# Customer",
          "type": "markdown"
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 5,
            "w": 6,
            "x": 12,
            "y": 0
          },
          "query": "fetch bizevents, from:-7d | filter event.type == \"mdm.transaction\" | summarize transactions = count()\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Transaction volume, 24 h (M1)",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "coloring": {
              "colorRules": [
                {
                  "color": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)",
                  "colorMode": "single-color",
                  "comparator": "≥",
                  "field": "transactions",
                  "type": "long",
                  "value": null
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "labelMode": "none"
            },
            "unitsOverrides": [
              {
                "added": 1786031053392,
                "baseUnit": "count",
                "cascade": null,
                "decimals": 0,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "transactions",
                "suffix": "",
                "unitCategory": "unspecified"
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
          "position": {
            "h": 5,
            "w": 6,
            "x": 18,
            "y": 0
          },
          "query": "fetch bizevents, from:-7d | filter event.type == \"cis.journey\" | summarize started   = countIf(stage == \"CIS_CAPTURE\"),\n            committed = countIf(stage == \"DB_COMMIT\")\n| fieldsAdd journeySuccessPct = 100.0 * committed / started | fields journeySuccessPct\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Journey completion rate (M26)",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "coloring": {
              "colorRules": [
                {
                  "color": "var(--dt-colors-charts-apdex-fair-default, #a9780f)",
                  "colorMode": "single-color",
                  "comparator": "≥",
                  "field": "journeySuccessPct",
                  "type": "double",
                  "value": null
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "labelMode": "none"
            },
            "unitsOverrides": [
              {
                "added": 1786031341646,
                "baseUnit": "percent",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "journeySuccessPct",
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
          "position": {
            "h": 9,
            "w": 14,
            "x": 0,
            "y": 5
          },
          "query": "fetch bizevents, from:-7d \n| filter event.type == \"mdm.transaction\" \n| makeTimeseries transactions = count(), by:{transaction}, interval:1h\n| sort transactions desc\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Transaction volume per hour, by transaction (M1)",
          "type": "data",
          "visualization": "barChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "legend": {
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
              ]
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
            "h": 9,
            "w": 10,
            "x": 14,
            "y": 5
          },
          "query": "fetch bizevents, from:-7d | filter event.type == \"mdm.transaction\" | makeTimeseries faults = countIf(errorCategory == \"SYSTEM\"),\n                 total  = count(),\n                 by:{transaction}, interval:1h\n| fieldsAdd errorRatePct = 100.0 * faults[] / total[] | fields timeframe, interval, transaction, errorRatePct\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "System-fault error rate by transaction (M2)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "chartSettings": {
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
                  "min": 1,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false,
                  "value": 1
                },
                {
                  "color": "var(--dt-colors-charts-apdex-good-default, #1c520a)",
                  "colorMode": "single-color",
                  "label": "",
                  "max": 1,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                }
              ]
            },
            "unitsOverrides": [
              {
                "added": 1786052727053,
                "baseUnit": "percent",
                "cascade": null,
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "errorRatePct",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "6": {
          "content": "## Business impact\nDerived from the response payload and the `DefaultMaintainPartyStrategyImpl:handleAddParty`\ncall-flow line in SystemOut.log — this closes the **\"Business Metrics — needs further\ninvestigation\"** item left open in the MDM IST Logging Assessment.\n**All four depend on INFO-level business logging and are IST-only** until Service Activity\nMonitoring or a business-event stream is enabled in production.\n",
          "position": {
            "h": 2,
            "w": 24,
            "x": 0,
            "y": 14
          },
          "type": "markdown"
        },
        "7": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 9,
            "x": 0,
            "y": 16
          },
          "query": "fetch bizevents, from:-4d | filter event.type == \"mdm.transaction\"\n      and resultCode == \"SUCCESS\"\n      and isNotNull(operation)\n| fieldsAdd record = concat(operation, \" \", entity) | makeTimeseries records = count(), by:{record}, interval:1h\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Customer records mastered (new M33)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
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
              ]
            }
          }
        },
        "8": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 9,
            "x": 9,
            "y": 16
          },
          "query": "fetch bizevents, from:-7d | filter event.type == \"mdm.transaction\"\n      and operation == \"ADD\"\n      and resultCode != \"SUCCESS\"\n| summarize customersBlocked = count(), by:{code = errorCode, message = errorText, affectedEntity = entity} | sort customersBlocked desc | limit 10\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Blocked customer onboardings by reason (new M34)",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "coloring": {
              "colorRules": [
                {
                  "color": "var(--dt-colors-charts-loglevel-debug-default, #8b6ecf)",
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
                },
                {
                  "color": "var(--dt-colors-charts-loglevel-info-default, #134fc9)",
                  "colorMode": "single-color",
                  "comparator": "≥",
                  "field": "customersBlocked",
                  "type": "long",
                  "value": null
                }
              ]
            },
            "table": {
              "columnWidths": {
                "[\"message\"]": 516
              },
              "sortBy": [
                {
                  "columnId": "[\"errorText\"]",
                  "direction": "ascending"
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
            "h": 9,
            "w": 6,
            "x": 18,
            "y": 16
          },
          "query": "fetch bizevents, from:-4d | filter event.type == \"mdm.transaction\" | summarize transactions = count(), by:{clientSystem} | sort transactions desc\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Channel mix — volume by client system (M30)",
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
              ]
            }
          }
        }
      },
      "variables": [],
      "version": 21
    })
  private = true
}
