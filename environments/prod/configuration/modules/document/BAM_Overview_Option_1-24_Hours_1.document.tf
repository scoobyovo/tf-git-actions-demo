# ID f728fba0-32e8-4b7b-891f-0fb8d8a9612d
resource "dynatrace_document" "BAM_Overview_Option_1-24_Hours_1" {
  name      = "BAM Overview Option 1 - 24 Hours"
  type      = "dashboard"
  content   = jsonencode({
      "importedWithCode": false,
      "layouts": {
        "0": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 0
        },
        "1": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 20
        },
        "2": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 2
        },
        "3": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 2
        },
        "4": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 8
        },
        "5": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 8
        },
        "6": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 14
        }
      },
      "settings": {
        "defaultTimeframe": {
          "enabled": true,
          "value": {
            "from": "now()-24h",
            "to": "now()"
          }
        }
      },
      "tiles": {
        "0": {
          "content": "# Clearing and Settlement",
          "type": "markdown"
        },
        "1": {
          "content": "# Exchange",
          "type": "markdown"
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter contains(spring.application.name, \"service-settlement-engine\") and contains(k8s.namespace.name, concat($Environment, \"-rtr-cs\")) and \n((contains(url.path, \"/settlement-engine/\") and isNotNull(`request_attribute.CS-Status`)) \nor \n((url.path == \"/settlement-engine/manual-commit\" or url.path == \"/settlement-engine/manual-reverse\") and http.response.status_code == 201))\n| fields end_time, url.path, `request_attribute.CS-Creditor Participant`, `request_attribute.CS-Debitor Participant`, `request_attribute.CS-Exchange-To`, status = if(url.path != \"/settlement-engine/manual-commit\" and url.path != \"/settlement-engine/manual-reverse\", `request_attribute.CS-Status`, else: if(url.path == \"/settlement-engine/manual-commit\", \"Manually Commited\", else: if(url.path == \"/settlement-engine/manual-reverse\", \"Manually Reversed\", else: null)))\n| makeTimeseries count(default: 0), time:end_time, by: { status}\n\n\n\n\n\n\n\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM6-W1-Aggregate No. of Transaction Volume by Status",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "categoryAxisTickLayout": "horizontal",
                "colorPaletteMode": "multi-color",
                "groupMode": "stacked",
                "layout": "horizontal",
                "scale": "absolute",
                "valueAxisScale": "linear"
              },
              "categoryOverrides": {},
              "circleChartSettings": {
                "groupingThresholdType": "relative",
                "groupingThresholdValue": 0,
                "valueType": "relative"
              },
              "colorPalette": "categorical",
              "curve": "linear",
              "fieldMapping": {
                "leftAxisValues": [
                  "count(default:0)"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "gap",
              "hiddenLegendFields": [
                "Dimension",
                "Sending Participant",
                "Receiving Participant"
              ],
              "leftYAxisSettings": {
                "isLabelVisible": true,
                "label": "BAM 6 Transaction Volume"
              },
              "pointsDisplay": "auto",
              "truncationMode": "middle",
              "valueRepresentation": "absolute",
              "xAxisIsLabelVisible": false,
              "xAxisLabel": "timeframe",
              "xAxisScaling": "auto"
            },
            "histogram": {
              "colorPalette": "categorical",
              "dataMappings": [],
              "legend": {
                "position": "auto"
              },
              "truncationMode": "middle",
              "variant": "single",
              "yAxis": {
                "isLabelVisible": true,
                "label": "Frequency",
                "scale": "linear"
              }
            },
            "honeycomb": {
              "colorMode": "color-palette",
              "colorPalette": "categorical",
              "dataMappings": {},
              "displayedFields": [],
              "legend": {
                "hidden": false,
                "position": "auto",
                "ratio": "auto"
              },
              "shape": "hexagon",
              "truncationMode": "middle"
            },
            "singleValue": {
              "alignment": "center",
              "autoscale": true,
              "colorThresholdTarget": "value",
              "isIconVisible": false,
              "label": "",
              "prefixIcon": "AnalyticsIcon",
              "showLabel": true
            },
            "table": {
              "columnTypeOverrides": [
                {
                  "fields": [
                    "count(default:0)"
                  ],
                  "id": 1745331776473,
                  "value": "sparkline"
                }
              ],
              "columnWidths": {},
              "enableSparklines": false,
              "hiddenColumns": [],
              "lineWrapIds": [],
              "linewrapEnabled": false,
              "monospacedFontColumns": [],
              "monospacedFontEnabled": false,
              "rowDensity": "condensed"
            },
            "thresholds": [],
            "unitsOverrides": [],
            "valueBoundaries": {
              "max": "auto",
              "min": "auto"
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
          "query": "fetch spans\n| filter contains(url.path, \"/settlement-engine/\") and contains(spring.application.name, \"service-settlement-engine\") and contains(k8s.namespace.name, concat($Environment, \"-rtr-cs\"))\n| filter isNotNull(`request_attribute.CS-Status`) and `request_attribute.CS-Status` == \"RJCT\"\n| fieldsAdd `request_attribute.CS-Exchange-To` = if(isNull(`request_attribute.CS-Exchange-To`), \"N/A\", else: `request_attribute.CS-Exchange-To`)\n// | filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields `Sending Participant` = `request_attribute.CS-Creditor Participant`, \n  `Receiving Participant` = `request_attribute.CS-Debitor Participant`, \n  `UETR` = `request_attribute.CS-UETR`, \n  `Rejection Reason` = `request_attribute.CS-Rejection Reason`",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM6-W2- Rejected Transactions Reasons",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "categoryAxisTickLayout": "horizontal",
                "colorPaletteMode": "multi-color",
                "groupMode": "stacked",
                "layout": "horizontal",
                "scale": "absolute",
                "valueAxisScale": "linear"
              },
              "categoryOverrides": {},
              "circleChartSettings": {
                "groupingThresholdType": "relative",
                "groupingThresholdValue": 0,
                "valueType": "relative"
              },
              "colorPalette": "categorical",
              "curve": "linear",
              "gapPolicy": "gap",
              "pointsDisplay": "auto",
              "truncationMode": "middle",
              "valueRepresentation": "absolute"
            },
            "histogram": {
              "colorPalette": "categorical",
              "dataMappings": [],
              "legend": {
                "position": "auto"
              },
              "truncationMode": "middle",
              "variant": "single",
              "yAxis": {
                "isLabelVisible": true,
                "label": "Frequency",
                "scale": "linear"
              }
            },
            "honeycomb": {
              "colorMode": "color-palette",
              "colorPalette": "categorical",
              "dataMappings": {},
              "displayedFields": [],
              "legend": {
                "hidden": false,
                "position": "auto",
                "ratio": "auto"
              },
              "shape": "hexagon",
              "truncationMode": "middle"
            },
            "singleValue": {
              "alignment": "center",
              "autoscale": true,
              "colorThresholdTarget": "value",
              "isIconVisible": false,
              "label": "",
              "prefixIcon": "AnalyticsIcon",
              "showLabel": true
            },
            "table": {
              "columnTypeOverrides": [],
              "columnWidths": {
                "[\"request_attribute.CS-Creditor Participant\"]": 159.75851440429688
              },
              "enableSparklines": false,
              "hiddenColumns": [],
              "lineWrapIds": [],
              "linewrapEnabled": false,
              "monospacedFontColumns": [],
              "monospacedFontEnabled": false,
              "rowDensity": "condensed"
            },
            "thresholds": [],
            "valueBoundaries": {
              "max": "auto",
              "min": "auto"
            }
          }
        },
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter contains(url.path, \"/settlement-engine/\") and contains(spring.application.name, \"service-settlement-engine\") and contains(k8s.namespace.name, concat($Environment, \"-rtr-cs\"))\n| filter isNotNull(`request_attribute.CS-Status`)\n| fieldsAdd `request_attribute.CS-Exchange-To` = if(isNull(`request_attribute.CS-Exchange-To`), \"N/A\", else: `request_attribute.CS-Exchange-To`)\n// | filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.CS-Creditor Participant`, `request_attribute.CS-Debitor Participant`, `request_attribute.CS-Status`, `request_attribute.CS-Exchange-To`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.CS-Creditor Participant`}",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM6-W3-Transaction Volume Sent by Participant",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "categoryAxisTickLayout": "horizontal",
                "colorPaletteMode": "multi-color",
                "groupMode": "stacked",
                "layout": "horizontal",
                "scale": "absolute",
                "valueAxisScale": "linear"
              },
              "categoryOverrides": {},
              "circleChartSettings": {
                "groupingThresholdType": "relative",
                "groupingThresholdValue": 0,
                "valueType": "relative"
              },
              "colorPalette": "categorical",
              "curve": "linear",
              "fieldMapping": {
                "leftAxisValues": [
                  "count(default:0)"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "gap",
              "hiddenLegendFields": [
                "Dimension",
                "Receiving Participant",
                "Status"
              ],
              "leftYAxisSettings": {
                "isLabelVisible": true,
                "label": "BAM 6 Transaction Volume"
              },
              "pointsDisplay": "auto",
              "truncationMode": "middle",
              "valueRepresentation": "absolute",
              "xAxisIsLabelVisible": false,
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "histogram": {
              "colorPalette": "categorical",
              "dataMappings": [],
              "legend": {
                "position": "auto"
              },
              "truncationMode": "middle",
              "variant": "single",
              "yAxis": {
                "isLabelVisible": true,
                "label": "Frequency",
                "scale": "linear"
              }
            },
            "honeycomb": {
              "colorMode": "color-palette",
              "colorPalette": "categorical",
              "dataMappings": {},
              "displayedFields": [],
              "legend": {
                "hidden": false,
                "position": "auto",
                "ratio": "auto"
              },
              "shape": "hexagon",
              "truncationMode": "middle"
            },
            "singleValue": {
              "alignment": "center",
              "autoscale": true,
              "colorThresholdTarget": "value",
              "isIconVisible": false,
              "label": "",
              "prefixIcon": "AnalyticsIcon",
              "showLabel": true
            },
            "table": {
              "columnTypeOverrides": [],
              "columnWidths": {},
              "enableSparklines": false,
              "hiddenColumns": [],
              "lineWrapIds": [],
              "linewrapEnabled": false,
              "monospacedFontColumns": [],
              "monospacedFontEnabled": false,
              "rowDensity": "condensed"
            },
            "thresholds": [],
            "valueBoundaries": {
              "max": "auto",
              "min": "auto"
            }
          }
        },
        "5": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter contains(url.path, \"/settlement-engine/\") and contains(spring.application.name, \"service-settlement-engine\") and contains(k8s.namespace.name, concat($Environment, \"-rtr-cs\"))\n| filter isNotNull(`request_attribute.CS-Status`)\n| fieldsAdd `request_attribute.CS-Exchange-To` = if(isNull(`request_attribute.CS-Exchange-To`), \"N/A\", else: `request_attribute.CS-Exchange-To`)\n// | filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.CS-Creditor Participant`, `request_attribute.CS-Debitor Participant`, `request_attribute.CS-Status`, `request_attribute.CS-Exchange-To`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.CS-Debitor Participant`}",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM6-W4-Transaction Volume Received by Participant",
          "type": "data",
          "visualization": "recordView",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "categoryAxisTickLayout": "horizontal",
                "colorPaletteMode": "multi-color",
                "groupMode": "stacked",
                "layout": "horizontal",
                "scale": "absolute",
                "valueAxisScale": "linear"
              },
              "categoryOverrides": {},
              "circleChartSettings": {
                "groupingThresholdType": "relative",
                "groupingThresholdValue": 0,
                "valueType": "relative"
              },
              "colorPalette": "categorical",
              "curve": "linear",
              "fieldMapping": {
                "leftAxisValues": [
                  "count(default:0)"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "gap",
              "hiddenLegendFields": [
                "Dimension",
                "Sending Participant",
                "Status"
              ],
              "leftYAxisSettings": {
                "isLabelVisible": true,
                "label": "BAM 6 Transaction Volume"
              },
              "pointsDisplay": "auto",
              "truncationMode": "middle",
              "valueRepresentation": "absolute",
              "xAxisIsLabelVisible": false,
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "histogram": {
              "colorPalette": "categorical",
              "dataMappings": [],
              "legend": {
                "position": "auto"
              },
              "truncationMode": "middle",
              "variant": "single",
              "yAxis": {
                "isLabelVisible": true,
                "label": "Frequency",
                "scale": "linear"
              }
            },
            "honeycomb": {
              "colorMode": "color-palette",
              "colorPalette": "categorical",
              "dataMappings": {},
              "displayedFields": [],
              "legend": {
                "hidden": false,
                "position": "auto",
                "ratio": "auto"
              },
              "shape": "hexagon",
              "truncationMode": "middle"
            },
            "singleValue": {
              "alignment": "center",
              "autoscale": true,
              "colorThresholdTarget": "value",
              "isIconVisible": false,
              "label": "",
              "prefixIcon": "AnalyticsIcon",
              "showLabel": true
            },
            "table": {
              "columnTypeOverrides": [
                {
                  "fields": [
                    "count(default:0)"
                  ],
                  "id": 1746127403107,
                  "value": "sparkline"
                }
              ],
              "columnWidths": {},
              "enableSparklines": false,
              "hiddenColumns": [],
              "lineWrapIds": [],
              "linewrapEnabled": false,
              "monospacedFontColumns": [],
              "monospacedFontEnabled": false,
              "rowDensity": "condensed"
            },
            "thresholds": [],
            "valueBoundaries": {
              "max": "auto",
              "min": "auto"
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
          "query": "fetch spans\n| filter contains(url.path, \"/settlement-engine/\") and contains(spring.application.name, \"service-settlement-engine\") and contains(k8s.namespace.name, concat($Environment, \"-rtr-cs\"))\n| filter isNotNull(`request_attribute.CS-Status`)\n| fieldsAdd `request_attribute.CS-Exchange-To` = if(isNull(`request_attribute.CS-Exchange-To`), \"N/A\", else: `request_attribute.CS-Exchange-To`)\n// | filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.CS-Creditor Participant`, `request_attribute.CS-Debitor Participant`, `request_attribute.CS-Status`, `request_attribute.CS-Exchange-To`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.CS-Exchange-To`}",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM6-W5-Transaction Volume Sent by Exchange",
          "type": "data",
          "visualization": "recordView",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "categoryAxisTickLayout": "horizontal",
                "colorPaletteMode": "multi-color",
                "groupMode": "stacked",
                "layout": "horizontal",
                "scale": "absolute",
                "valueAxisScale": "linear"
              },
              "categoryOverrides": {},
              "circleChartSettings": {
                "groupingThresholdType": "relative",
                "groupingThresholdValue": 0,
                "valueType": "relative"
              },
              "colorPalette": "categorical",
              "curve": "linear",
              "fieldMapping": {
                "leftAxisValues": [
                  "count(default:0)"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "gap",
              "hiddenLegendFields": [
                "Dimension",
                "Sending Participant",
                "Receiving Participant",
                "Status"
              ],
              "leftYAxisSettings": {
                "isLabelVisible": true,
                "label": "BAM 6 Transaction Volume"
              },
              "pointsDisplay": "auto",
              "truncationMode": "middle",
              "valueRepresentation": "absolute",
              "xAxisIsLabelVisible": false,
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "histogram": {
              "colorPalette": "categorical",
              "dataMappings": [],
              "legend": {
                "position": "auto"
              },
              "truncationMode": "middle",
              "variant": "single",
              "yAxis": {
                "isLabelVisible": true,
                "label": "Frequency",
                "scale": "linear"
              }
            },
            "honeycomb": {
              "colorMode": "color-palette",
              "colorPalette": "categorical",
              "dataMappings": {},
              "displayedFields": [],
              "legend": {
                "hidden": false,
                "position": "auto",
                "ratio": "auto"
              },
              "shape": "hexagon",
              "truncationMode": "middle"
            },
            "singleValue": {
              "alignment": "center",
              "autoscale": true,
              "colorThresholdTarget": "value",
              "isIconVisible": false,
              "label": "",
              "prefixIcon": "AnalyticsIcon",
              "showLabel": true
            },
            "table": {
              "columnTypeOverrides": [
                {
                  "fields": [
                    "count(default:0)"
                  ],
                  "id": 1746127408716,
                  "value": "sparkline"
                }
              ],
              "columnWidths": {},
              "enableSparklines": false,
              "hiddenColumns": [],
              "lineWrapIds": [],
              "linewrapEnabled": false,
              "monospacedFontColumns": [],
              "monospacedFontEnabled": false,
              "rowDensity": "condensed"
            },
            "thresholds": [],
            "valueBoundaries": {
              "max": "auto",
              "min": "auto"
            }
          }
        }
      },
      "variables": [
        {
          "defaultValue": "dev1",
          "editable": true,
          "input": "ept,sit1,sit2,dev1,dev2",
          "key": "Environment",
          "multiple": false,
          "type": "csv",
          "version": 1,
          "visible": true
        }
      ],
      "version": 19
    })
  # private = false
}
