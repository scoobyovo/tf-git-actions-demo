# ID dbb75221-0a6b-4556-a114-7ca90035032f
resource "dynatrace_document" "_BAM-Old_Exchange_Dashboard_Overview_1" {
  name      = "[BAM - Old] Exchange Dashboard Overview"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "1": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 30
        },
        "27": {
          "h": 2,
          "w": 18,
          "x": 0,
          "y": 0
        },
        "28": {
          "h": 2,
          "w": 6,
          "x": 18,
          "y": 0
        },
        "29": {
          "h": 5,
          "w": 12,
          "x": 0,
          "y": 3
        },
        "30": {
          "h": 5,
          "w": 12,
          "x": 12,
          "y": 3
        },
        "31": {
          "h": 5,
          "w": 8,
          "x": 0,
          "y": 8
        },
        "32": {
          "h": 5,
          "w": 8,
          "x": 8,
          "y": 8
        },
        "33": {
          "h": 5,
          "w": 8,
          "x": 16,
          "y": 8
        },
        "34": {
          "h": 5,
          "w": 12,
          "x": 0,
          "y": 14
        },
        "35": {
          "h": 5,
          "w": 12,
          "x": 12,
          "y": 14
        },
        "36": {
          "h": 5,
          "w": 12,
          "x": 0,
          "y": 20
        },
        "37": {
          "h": 5,
          "w": 12,
          "x": 12,
          "y": 20
        },
        "38": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 26
        },
        "39": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 26
        },
        "40": {
          "h": 4,
          "w": 24,
          "x": 0,
          "y": 33
        },
        "41": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 2
        },
        "42": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 13
        },
        "43": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 19
        },
        "44": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 25
        },
        "45": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 32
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
        "1": {
          "content": "# Unfiltered Panels\n\nThese panels display global or unfiltered data and are not affected by dashboard-level filters.",
          "type": "markdown"
        },
        "27": {
          "content": "# Filtered Panels\n\nThese panels reflect data based on the selected dashboard filters.",
          "type": "markdown"
        },
        "28": {
          "content": "![](https://www.payments.ca/themes/custom/strapped/logo.png)",
          "type": "markdown"
        },
        "29": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, url.path, `request_attribute.Exchange-From CSP`, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status` = if(isNull(`request_attribute.Exchange-Terminal Status`), \"RJCT\", else: `request_attribute.Exchange-Terminal Status`)\n| makeTimeseries count(default: 0), interval:1m, time:end_time, by: { `request_attribute.Exchange-Terminal Status` }",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM1-W1-Aggregate No. of Transaction Volume by Status",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "count(default:0)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Transaction Volume"
              },
              "seriesOverrides": [
                {
                  "override": {
                    "color": {
                      "Default": "var(--dt-colors-charts-apdex-unacceptable-default, #cd3741)"
                    }
                  },
                  "seriesId": [
                    "RJCT"
                  ]
                }
              ],
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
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
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-unacceptable-default, #cd3741)"
                  },
                  "field": "DT.name",
                  "type": "string",
                  "value": "RJCT"
                }
              ]
            },
            "dataMapping": {
              "displayedFields": [
                "request_attribute.Exchange-Terminal Status"
              ]
            },
            "unitsOverrides": []
          }
        },
        "30": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| filter `request_attribute.Exchange-Terminal Status` == \"RJCT\" or (exists(`request_attribute.Exchange-Error Code`) and `request_attribute.Exchange-Error Code` != \"null\")\n| fields `Sending Participant` = `request_attribute.Exchange-Sending Participant`, \n  `Receiving Participant` = `request_attribute.Exchange-Receiving Participant`, \n  `UETR` = `request_attribute.Exchange-UETR`, \n  `Rejection Reason` = `request_attribute.Exchange-Error Code`",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 3000
          },
          "title": "BAM1-W2- Rejected Transactions Reasons",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "columnOrder": [
                "[\"error\",\"message\"]",
                "[\"error\",\"details\"]",
                "[\"error\",\"code\"]"
              ],
              "columnWidths": {
                "[\"UETR\"]": 292,
                "[\"request_attribute.CS-Creditor Participant\"]": 159.75851440429688
              },
              "sortBy": [
                {
                  "columnId": "[\"UETR\"]",
                  "direction": "ascending"
                }
              ]
            }
          }
        },
        "31": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, url.path, `request_attribute.Exchange-From CSP`, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status` = if(isNull(`request_attribute.Exchange-Terminal Status`), \"RJCT\", else: `request_attribute.Exchange-Terminal Status`)\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-Sending Participant`}",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM1-W3-Transaction Volume Sent by Participant",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "count(default:0)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Transaction Volume"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "request_attribute.Exchange-Sending Participant"
              ]
            }
          }
        },
        "32": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, url.path, `request_attribute.Exchange-From CSP`, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status` = if(isNull(`request_attribute.Exchange-Terminal Status`), \"RJCT\", else: `request_attribute.Exchange-Terminal Status`)\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-Receiving Participant`}",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM1-W4-Transaction Volume Received by Participant",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "33": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, url.path, `request_attribute.Exchange-From CSP`, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status` = if(isNull(`request_attribute.Exchange-Terminal Status`), \"RJCT\", else: `request_attribute.Exchange-Terminal Status`)\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-From CSP`}",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM1-W5-Transaction Volume Sent by CSP",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "34": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status`, `request_attribute.Exchange-From CSP`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-Sending Participant`}, interval: 1m\n| fieldsAdd `count()` = `count(default:0)`[] / 60",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM2-W1 -Payments Per Second by Sending Participant",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "count()"
                ],
                "timestamp": "timeframe"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "request_attribute.Exchange-Sending Participant"
              ]
            },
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
            ]
          }
        },
        "35": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status`, `request_attribute.Exchange-From CSP`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-From CSP` }, interval: 1m\n| fieldsAdd `count()` = `count(default:0)`[] / 60",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM2-W2-Payments Per Second by CSP",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": true,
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
            ]
          }
        },
        "36": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, duration, request.is_root_span, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status`, `request_attribute.Exchange-From CSP`\n| makeTimeseries avg(duration, default: 0), time:end_time, by: { `request_attribute.Exchange-From CSP` }, interval: 1m",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM4-W1-Average number of seconds to complete a payment by CSP",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "unitsOverrides": [
              {
                "added": 1746130688942,
                "baseUnit": "nanosecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(duration, default:0)",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "37": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, duration, request.is_root_span, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status`, `request_attribute.Exchange-From CSP`\n| makeTimeseries avg(duration, default:0), time:end_time, by: { `request_attribute.Exchange-Receiving Participant`}, interval: 1m",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM4-W2-Average number of seconds to complete a payment by Receiving Participants",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "avg(duration, default:0)"
                ],
                "timestamp": "timeframe"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "request_attribute.Exchange-Receiving Participant"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1746130637942,
                "baseUnit": "nanosecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(duration, default:0)",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "38": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Green: 0% - 15%\nYellow: 15% - 20%\nRed: 20% - 100%",
          "query": "fetch logs\n| filter (in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $OutboundHeartbeatServiceID, \")\"))) or in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $OutboundHeartbeatServiceID, \"))\")))) and matchesPhrase(content, \"INFO: message.sent.admi004\") and not(matchesPhrase(content, \"message.sent.admi004.csp.count\"))and not(matchesPhrase(content, \"message.sent.admi004.cns.count\")) and matchesPhrase(content, \"csp_id\")\n| sort timestamp desc\n| fields timestamp, content\n| fieldsAdd participant = substring(content, from:indexOf(content, \"{csp_id=\") + 8, to: indexOf(content, \"}\"))\n| fieldsAdd status = if(contains(content, \"technicalfailure\") or contains(content, \"syntax\") or contains(content, \"noresponse\"), False, else:True)\n| summarize by: {participant}, { success = countIf(status==True), fail = countIf(status==False), total = count() }\n| append [\n  fetch logs\n  | filter in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $OutboundHeartbeatServiceID, \"))\"))) and contains(content, \"INFO: heartbeat_response\")\n  | sort timestamp desc\n  | fields timestamp, content\n  | fieldsAdd participant = substring(content, from:indexOf(content, \"participantName=\") + 16, to: indexOf(content, \",\"))\n  | fieldsAdd status = substring(content, from:indexOf(content, \"responseType=\") + 13, to: indexOf(content, \"}\"))\n  | summarize by: {participant}, { success = countIf(status==\"success\"), fail = countIf(status==\"fail\"), total = count() }\n]\n| fieldsAdd failure_percentage = (fail / total) * 100, \n  participant = concat(participant, \"-outbound\")\n| fieldsAdd drilldown = concat(\"[Timeseries Graph](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/774db471-db02-4137-89d4-58ec9108c5fe#vfilter_Environment=mock\u0026vfilter_OutboundParticipant=\",  encodeUrl(participant), \"\u0026vfilter_InboundParticipants=CNSInterac-inbound\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=2\u0026tileMode=maximized)\")\n| fieldsRemove success, fail, total\n| sort failure_percentage desc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 5000
          },
          "title": "BAM3-W1-Heartbeat Failure Percentage: Sent from Exchange",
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
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                  },
                  "field": "failure_percentage",
                  "value": 0
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                  },
                  "field": "failure_percentage",
                  "value": 15
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                  },
                  "field": "failure_percentage",
                  "value": 20
                }
              ]
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnOrder": [
                "[\"participant\"]",
                "[\"failure_percentage\"]",
                "[\"drilldown\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "drilldown"
                  ],
                  "id": 2100254.8999999985,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"failure_percentage\"]": 209,
                "[\"participant\"]": 225
              },
              "monospacedFontEnabled": true,
              "selectedColumnForRowThreshold": "failure_percentage",
              "sortBy": [
                {
                  "columnId": "[\"status\"]",
                  "direction": "descending"
                }
              ]
            },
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
            ]
          }
        },
        "39": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Green: 0% - 15%\nYellow: 15% - 20%\nRed: 20% - 100%",
          "query": "fetch logs\n| filter (in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $InboundHeartbeatServiceID, \")\"))) or in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $InboundHeartbeatServiceID, \"))\"))))\n| sort timestamp desc\n| filterOut contains(content, \"WARN\")\n| filter contains(content, \"INFO  ca.interac.rtr.heartbeat.inbound.service.ResponseBuilderService\") and contains(content, \"\\\"url\\\":\\\"/heartbeat\\\"\")\n| fields timestamp, content\n| fieldsAdd csp_id = parse(content, \"DATA JSON{STRING:api_consumer}:event\")\n| fieldsAdd message_id = parse(content, \"DATA JSON{STRING:message_type}:event\")\n| fieldsAdd csp_id = csp_id[api_consumer], message_id = message_id[message_type]\n| fieldsAdd status = if(message_id == \"admi.011.001.01\", \"success\", else: \"fail\")\n| summarize by: {csp_id}, { success = countIf(status==\"success\"), fail = countIf(status==\"fail\"), total = count() }\n| fieldsAdd failure_percentage = (fail / total) * 100, \n  csp_id = concat(csp_id, \"-inbound\")\n| fieldsAdd drilldown = concat(\"[Timeseries Graph](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/774db471-db02-4137-89d4-58ec9108c5fe#vfilter_Environment=mock\u0026vfilter_OutboundParticipant=Provider10-outbound\u0026vfilter_InboundParticipants=\", encodeUrl(csp_id), \"\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=3\u0026tileMode=maximized)\")\n| fieldsRemove success, fail, total\n| sort failure_percentage desc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "timeframe": {
            "tileTimeframe": {
              "from": "now()-7d",
              "to": "now()"
            },
            "tileTimeframeEnabled": true
          },
          "title": "BAM3-W2-Heartbeat Failure Percentage: Received by Exchange",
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
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                  },
                  "field": "failure_percentage",
                  "value": 0
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                  },
                  "field": "failure_percentage",
                  "value": 15
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                  },
                  "field": "failure_percentage",
                  "value": 20
                }
              ]
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnOrder": [
                "[\"csp_id\"]",
                "[\"failure_percentage\"]",
                "[\"drilldown\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "drilldown"
                  ],
                  "id": 2100254.8999999985,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"failure_percentage\"]": 209,
                "[\"participant\"]": 225
              },
              "monospacedFontEnabled": true,
              "selectedColumnForRowThreshold": "failure_percentage",
              "sortBy": [
                {
                  "columnId": "[\"status\"]",
                  "direction": "descending"
                }
              ]
            },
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
            ]
          }
        },
        "40": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter dt.entity.service == $RegistryApiControllerServiceID and endpoint.name == \"registryParticipantDetailsGet\"\n// | filter dt.entity.service == \"SERVICE-5F8E4CEBBFD51A57\" and endpoint.name == \"registryParticipantDetailsGet\"\n| filter isNotNull(`request_attribute.Exchange-BAM 5 Status`) and `request_attribute.Exchange-BAM 5 Status` != \"accessor failed\" and isNotNull(`request_attribute.Exchange-BAM 5 Participant`) and `request_attribute.Exchange-BAM 5 Participant` != \"accessor failed\"\n| sort end_time desc\n| limit 1\n| fields id = asArray(`request_attribute.Exchange-BAM 5 Participant`), status = asArray(`request_attribute.Exchange-BAM 5 Status`)\n| expand id\n| fields id, status = arrayFirst(status)\n| fields id, status = if(status == \"true\", \"Active\", else: \"Inactive\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 3000
          },
          "timeframe": {
            "tileTimeframe": {
              "from": "2025-06-04T03:22:32.777Z",
              "to": "2025-06-05T03:22:32.777Z"
            },
            "tileTimeframeEnabled": false
          },
          "title": "BAM5-W1-Status of Participants in RTR Exchange",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                  },
                  "field": "status",
                  "value": "Active"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                  },
                  "field": "status",
                  "value": "Inactive"
                }
              ]
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnOrder": [
                "[\"id\"]",
                "[\"status\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "content"
                  ],
                  "id": 1749094795532,
                  "value": "log-content"
                }
              ],
              "columnWidths": {
                "[\"id\"]": 39.19
              },
              "enableThresholdInRow": true,
              "selectedColumnForRowThreshold": "status"
            }
          }
        },
        "41": {
          "content": "[BAM 1](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/399585d0-ef3d-4dfa-9792-396bf798d54e#vfilter_Environment=$Environment\u0026vfilter_CSP=$CSP\u0026vfilter_SendingParticipant=$SendingParticipant\u0026vfilter_ReceivingParticipant=$ReceivingParticipant\u0026from=$dt_timeframe_from\u0026to=$dt_timeframe_to)",
          "type": "markdown"
        },
        "42": {
          "content": "[BAM 2](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/f0613bc7-dfb4-4599-bc18-1cc8d2582e2d#vfilter_Environment=$Environment\u0026vfilter_CSP=$CSP\u0026vfilter_SendingParticipant=$SendingParticipant\u0026vfilter_ReceivingParticipant=$ReceivingParticipant\u0026from=$dt_timeframe_from\u0026to=$dt_timeframe_to)",
          "type": "markdown"
        },
        "43": {
          "content": "[BAM 4](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/f5225fe7-1f4b-4a36-8dfe-b2cb9c2abe8e#vfilter_Environment=$Environment\u0026vfilter_CSP=$CSP\u0026vfilter_SendingParticipant=$SendingParticipant\u0026vfilter_ReceivingParticipant=$ReceivingParticipant\u0026from=$dt_timeframe_from\u0026to=$dt_timeframe_to)",
          "type": "markdown"
        },
        "44": {
          "content": "[BAM 3](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/a3ee1f91-98f6-4fb9-b5f5-3d91b0f11d8f#vfilter_Environment=$Environment\u0026from=$dt_timeframe_from\u0026to=$dt_timeframe_to)",
          "type": "markdown"
        },
        "45": {
          "content": "[BAM 5](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/cb9f66f0-59c8-48b3-aa8e-51da38487c37#vfilter_Environment=$Environment\u0026from=$dt_timeframe_from\u0026to=$dt_timeframe_to)",
          "type": "markdown"
        }
      },
      "variables": [
        {
          "editable": true,
          "input": "OnPrem,Cloud",
          "key": "OnPremOrCloud",
          "multiple": false,
          "type": "csv",
          "version": 2,
          "visible": true
        },
        {
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| filter (startsWith(entity.name, \"ns\") or startsWith(entity.name, \"rtr\")) and endsWith(entity.name, \"exch-api\")\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields environment = if($OnPremOrCloud == \"Cloud\", substring(entity.name, from:3, to: indexOf(entity.name, \"-rtr\")),\n  else: substring(entity.name, from: 4, to: if(indexOf(entity.name, \"-cs\") != -1, indexOf(entity.name, \"-cs\"), else: indexOf(entity.name, \"-exch\"))))\n| dedup environment",
          "key": "Environment",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| filter entity.name == if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-exch-api\"), else: concat(\"rtr-\", $Environment, \"-exch-api\"))\n| fields id",
          "key": "NamespaceID",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch dt.entity.service\n| filter entity.name == \"CreditTransferController\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "CreditTransferControllerServiceID",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| fields `request_attribute.Exchange-From CSP`\n| dedup `request_attribute.Exchange-From CSP`",
          "key": "CSP",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP)\n| fields `request_attribute.Exchange-Sending Participant`\n| dedup `request_attribute.Exchange-Sending Participant`",
          "key": "SendingParticipant",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant)\n| fields `request_attribute.Exchange-Receiving Participant`\n| dedup `request_attribute.Exchange-Receiving Participant`",
          "key": "ReceivingParticipant",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "editable": true,
          "input": "fetch dt.entity.service\n| filter entity.name == \"ParticipantDetailByIdApiController\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "RegistryApiControllerServiceID",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.service\n| filter entity.name == \"HeartbeatApiController\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "InboundHeartbeatServiceID",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.service\n| filter entity.name == \"rtr-heartbeat-outbound-api\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "OutboundHeartbeatServiceID",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        }
      ],
      "version": 21
    })
  # private = false
}
