# ID dacabff5-b78f-4290-9891-4482fe96e23b
resource "dynatrace_document" "BAM_Overview_Option_1-1_Hour_1" {
  name      = "BAM Overview Option 1 - 1 Hour"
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
          "y": 14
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
        }
      },
      "settings": {
        "defaultTimeframe": {
          "enabled": true,
          "value": {
            "from": "now()-1h",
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
          "query": "fetch spans\n| filter in(dt.entity.service,  classicEntitySelector(\"type(service), entityname.equals(\\\"rtr-cs-service-heartbeat-outbound\\\")\")) and endpoint.name == \"/heartbeat\" and contains(k8s.namespace.name, concat($Environment, \"-rtr-cs\"))\n| fields `request_attribute.CS-Heartbeat-To` = if(isNull(`request_attribute.CS-Heartbeat-To`), \"N/A\", else: `request_attribute.CS-Heartbeat-To`), http.response.status_code\n| summarize { success = toDouble(countIf(http.response.status_code == 200)), fail = toDouble(countIf(http.response.status_code != 200)), total = toDouble(count()) }, by:{ `request_attribute.CS-Heartbeat-To` }\n| fieldsAdd failure_percentage = (fail / total) * 100\n| fieldsRemove success, fail, total",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM8-W1-Heartbeat Failure Percentage: Sent from RTR C\u0026S",
          "type": "data",
          "visualization": "recordView",
          "visualizationSettings": {
            "autoSelectVisualization": true,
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
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter in(dt.entity.service,  classicEntitySelector(\"type(service), entityname.equals(\\\"rtr-cs-service-heartbeat-inbound\\\")\")) and endpoint.name == \"/heartbeat\" and contains(k8s.namespace.name, concat($Environment, \"-rtr-cs\"))\n| fields `request_attribute.CS-Heartbeat-From` = if(isNull(`request_attribute.CS-Heartbeat-From`), \"N/A\", else: `request_attribute.CS-Heartbeat-From`), http.response.status_code\n| summarize { success = toDouble(countIf(http.response.status_code == 200)), fail = toDouble(countIf(http.response.status_code != 200)), total = toDouble(count()) }, by:{ `request_attribute.CS-Heartbeat-From` }\n| fieldsAdd failure_percentage = (fail / total) * 100\n| fieldsRemove success, fail, total",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM8-W2-Heartbeat Failure Percentage: Received by RTR C\u0026S",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "categoryAxis": [
                  "request_attribute.CS-Heartbeat-From"
                ],
                "categoryAxisLabel": "request_attribute.CS-Heartbeat-From",
                "categoryAxisTickLayout": "horizontal",
                "colorPaletteMode": "multi-color",
                "groupMode": "stacked",
                "layout": "vertical",
                "max": 100,
                "scale": "absolute",
                "tooltipVariant": "single",
                "valueAxis": [
                  "failure_percentage"
                ],
                "valueAxisLabel": "failure_percentage",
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
              "hiddenLegendFields": [
                "dt.ingest.size",
                "supportability.atm_sampling_ratio",
                "thread.id",
                "dt.retain.size",
                "span.timing.cpu",
                "process.pid",
                "http.response.status_code",
                "duration",
                "span.timing.cpu_self"
              ],
              "leftYAxisSettings": {},
              "legend": {
                "hidden": false
              },
              "pointsDisplay": "auto",
              "truncationMode": "middle",
              "valueRepresentation": "absolute",
              "xAxisIsLabelVisible": false,
              "xAxisLabel": "start_time",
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
              "colorMode": "custom-colors",
              "colorPalette": "blue",
              "customColors": [],
              "dataMappings": {
                "value": "failure_percentage"
              },
              "displayedFields": [
                "request_attribute.CS-Heartbeat-From"
              ],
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
              "label": "failure_percentage",
              "prefixIcon": "AnalyticsIcon",
              "recordField": "failure_percentage",
              "showLabel": true,
              "sparklineSettings": {},
              "trend": {
                "isVisible": true,
                "trendType": "auto"
              }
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
            "unitsOverrides": [
              {
                "added": 1744729483163,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "failure_percentage",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ],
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
          "description": "",
          "query": "fetch spans\n| filter contains(url.path, \"/settlement-engine/\") and contains(spring.application.name, \"service-settlement-engine\") and contains(k8s.namespace.name, concat($Environment, \"-rtr-cs\"))\n| fieldsAdd `request_attribute.CS-Exchange-To` = if(isNull(`request_attribute.CS-Exchange-To`), \"N/A\", else: `request_attribute.CS-Exchange-To`)\n// | filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.CS-Creditor Participant`, `request_attribute.CS-Debitor Participant`, `request_attribute.CS-Status`, `request_attribute.CS-Exchange-To`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.CS-Creditor Participant`}, interval: 1m\n| fieldsAdd `count()` = `count(default:0)`[] / 60",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM7-W1 -Payments Per Second by Sending Participant",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "bandChartSettings": {
                "lower": "count(default:0)",
                "upper": "count()"
              },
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
                  "count()"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "gap",
              "hiddenLegendFields": [
                "Dimension",
                "Receiving Participant"
              ],
              "leftYAxisSettings": {},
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
                    "count(default:0)",
                    "count()"
                  ],
                  "id": 1746130620701,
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
            "unitsOverrides": [
              {
                "added": 1746130637942,
                "baseUnit": "count_per_second",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": "count_per_second",
                "identifier": "count()",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ],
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
          "query": "fetch spans\n| filter contains(url.path, \"/settlement-engine/\") and contains(spring.application.name, \"service-settlement-engine\") and contains(k8s.namespace.name, concat($Environment, \"-rtr-cs\"))\n| fieldsAdd `request_attribute.CS-Exchange-To` = if(isNull(`request_attribute.CS-Exchange-To`), \"N/A\", else: `request_attribute.CS-Exchange-To`)\n// | filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.CS-Creditor Participant`, `request_attribute.CS-Debitor Participant`, `request_attribute.CS-Status`, `request_attribute.CS-Exchange-To`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.CS-Exchange-To` }, interval: 1m\n| fieldsAdd `count()` = `count(default:0)`[] / 60",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM7-W2-Payments Per Second by Sending Exchange",
          "type": "data",
          "visualization": "recordView",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "bandChartSettings": {
                "lower": "count(default:0)",
                "upper": "count()"
              },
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
                  "count()"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "gap",
              "hiddenLegendFields": [
                "Dimension",
                "Receiving Participant"
              ],
              "leftYAxisSettings": {},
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
                    "count()"
                  ],
                  "id": 1744745937678,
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
            "unitsOverrides": [
              {
                "added": 1746130688942,
                "baseUnit": "count_per_second",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": "count_per_second",
                "identifier": "count()",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ],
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
      "version": 18
    })
  # private = false
}
