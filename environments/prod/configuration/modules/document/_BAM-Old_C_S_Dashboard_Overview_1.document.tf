# ID 9a5498d0-b5a2-4f8a-af64-e458154f059f
resource "dynatrace_document" "_BAM-Old_C_S_Dashboard_Overview_1" {
  name      = "[BAM - Old] C&S Dashboard Overview"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "0": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 24
        },
        "28": {
          "h": 2,
          "w": 18,
          "x": 0,
          "y": 0
        },
        "29": {
          "h": 2,
          "w": 6,
          "x": 18,
          "y": 0
        },
        "30": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 2
        },
        "31": {
          "h": 5,
          "w": 12,
          "x": 0,
          "y": 3
        },
        "32": {
          "h": 5,
          "w": 12,
          "x": 12,
          "y": 3
        },
        "33": {
          "h": 5,
          "w": 8,
          "x": 0,
          "y": 8
        },
        "34": {
          "h": 5,
          "w": 8,
          "x": 8,
          "y": 8
        },
        "35": {
          "h": 5,
          "w": 8,
          "x": 16,
          "y": 8
        },
        "36": {
          "h": 5,
          "w": 12,
          "x": 0,
          "y": 14
        },
        "37": {
          "h": 5,
          "w": 12,
          "x": 12,
          "y": 14
        },
        "38": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 20
        },
        "39": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 20
        },
        "40": {
          "h": 4,
          "w": 24,
          "x": 0,
          "y": 27
        },
        "41": {
          "h": 5,
          "w": 24,
          "x": 0,
          "y": 32
        },
        "42": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 19
        },
        "43": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 13
        },
        "44": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 26
        },
        "45": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 31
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
          "content": "# Unfiltered Panels\n\nThese panels display global or unfiltered data and are not affected by dashboard-level filters.",
          "type": "markdown"
        },
        "28": {
          "content": "# Filtered Panels\n\nThese panels reflect data based on the selected dashboard filters.",
          "type": "markdown"
        },
        "29": {
          "content": "![](https://www.payments.ca/themes/custom/strapped/logo.png)",
          "type": "markdown"
        },
        "30": {
          "content": "[BAM 6](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/82e1120a-2d94-42ad-a4e6-a2e93bba65c2#vfilter_Environment=$Environment\u0026vfilter_Exchange=$Exchange\u0026vfilter_SendingParticipant=$SendingParticipant\u0026vfilter_ReceivingParticipant=$ReceivingParticipant\u0026from=$dt_timeframe_from\u0026to=$dt_timeframe_to)",
          "type": "markdown"
        },
        "31": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans, bucket: { \"default_spans\" }\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields \n  start_time, \n  end_time, \n  sending_participant = `request_attribute.CS-Creditor Participant`, \n  receiving_participant = `request_attribute.CS-Debitor Participant`, \n  exchange = `request_attribute.CS-Exchange-To`, \n  status = `request_attribute.CS-Status`\n| append [\n  fetch spans\n  | filter dt.entity.service == $LedgerServiceID and endpoint.name == \"/ledger/manual-commit\"\n  | filter isNotNull(`request_attribute.CS-Portal Status`)\n  | filter in(`request_attribute.CS-Portal Exchange`, $Exchange) and in(`request_attribute.CS-Portal Sender Settlement Account`, $SendingParticipant) and in(`request_attribute.CS-Portal Receiver Settlement Account`, $ReceivingParticipant)\n  | fields \n    start_time, \n    end_time, \n    sending_participant = `request_attribute.CS-Portal Sender Settlement Account`, \n    receiving_participant = `request_attribute.CS-Portal Receiver Settlement Account`, \n    exchange = `request_attribute.CS-Portal Exchange`, \n    status = `request_attribute.CS-Portal Status`\n]\n| makeTimeseries count(default: 0), interval:1m, by: { status }",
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
              "fieldMapping": {
                "leftAxisValues": [
                  "count(default:0)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Transaction Volume"
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "auto"
            },
            "dataMapping": {
              "displayedFields": [
                "status"
              ]
            },
            "unitsOverrides": []
          }
        },
        "32": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| filter `request_attribute.CS-Status` == \"RJCT\"\n| fields `Sending Participant` = `request_attribute.CS-Creditor Participant`, \n  `Receiving Participant` = `request_attribute.CS-Debitor Participant`, \n  `UETR` = `request_attribute.CS-UETR`, \n  `Rejection Reason` = `request_attribute.CS-Prop Rejection Reason`",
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
            "table": {
              "columnOrder": [
                "[\"Sending Participant\"]",
                "[\"Receiving Participant\"]",
                "[\"UETR\"]",
                "[\"Rejection Reason\"]"
              ],
              "columnWidths": {
                "[\"UETR\"]": 292,
                "[\"request_attribute.CS-Creditor Participant\"]": 159.75851440429688
              }
            }
          }
        },
        "33": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields \n  start_time, \n  end_time, \n  sending_participant = `request_attribute.CS-Creditor Participant`, \n  receiving_participant = `request_attribute.CS-Debitor Participant`, \n  exchange = `request_attribute.CS-Exchange-To`, \n  status = `request_attribute.CS-Status`\n| append [\n  fetch spans\n  | filter dt.entity.service == $LedgerServiceID and endpoint.name == \"/ledger/manual-commit\"\n  | filter isNotNull(`request_attribute.CS-Portal Status`)\n  | filter in(`request_attribute.CS-Portal Exchange`, $Exchange) and in(`request_attribute.CS-Portal Sender Settlement Account`, $SendingParticipant) and in(`request_attribute.CS-Portal Receiver Settlement Account`, $ReceivingParticipant)\n  | fields \n    start_time, \n    end_time, \n    sending_participant = `request_attribute.CS-Portal Sender Settlement Account`, \n    receiving_participant = `request_attribute.CS-Portal Receiver Settlement Account`, \n    exchange = `request_attribute.CS-Portal Exchange`, \n    status = `request_attribute.CS-Portal Status`\n]\n| makeTimeseries count(default: 0), interval:1m, by: { sending_participant }",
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
                "sending_participant"
              ]
            }
          }
        },
        "34": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields \n  start_time, \n  end_time, \n  sending_participant = `request_attribute.CS-Creditor Participant`, \n  receiving_participant = `request_attribute.CS-Debitor Participant`, \n  exchange = `request_attribute.CS-Exchange-To`, \n  status = `request_attribute.CS-Status`\n| append [\n  fetch spans\n  | filter dt.entity.service == $LedgerServiceID and endpoint.name == \"/ledger/manual-commit\"\n  | filter isNotNull(`request_attribute.CS-Portal Status`)\n  | filter in(`request_attribute.CS-Portal Exchange`, $Exchange) and in(`request_attribute.CS-Portal Sender Settlement Account`, $SendingParticipant) and in(`request_attribute.CS-Portal Receiver Settlement Account`, $ReceivingParticipant)\n  | fields \n    start_time, \n    end_time, \n    sending_participant = `request_attribute.CS-Portal Sender Settlement Account`, \n    receiving_participant = `request_attribute.CS-Portal Receiver Settlement Account`, \n    exchange = `request_attribute.CS-Portal Exchange`, \n    status = `request_attribute.CS-Portal Status`\n]\n| makeTimeseries count(default: 0), by: { receiving_participant }",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM6-W4-Transaction Volume Received by Participant",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "35": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields \n  start_time, \n  end_time, \n  sending_participant = `request_attribute.CS-Creditor Participant`, \n  receiving_participant = `request_attribute.CS-Debitor Participant`, \n  exchange = `request_attribute.CS-Exchange-To`, \n  status = `request_attribute.CS-Status`\n| append [\n  fetch spans\n  | filter dt.entity.service == $LedgerServiceID and endpoint.name == \"/ledger/manual-commit\"\n  | filter isNotNull(`request_attribute.CS-Portal Status`)\n  | filter in(`request_attribute.CS-Portal Exchange`, $Exchange) and in(`request_attribute.CS-Portal Sender Settlement Account`, $SendingParticipant) and in(`request_attribute.CS-Portal Receiver Settlement Account`, $ReceivingParticipant)\n  | fields \n    start_time, \n    end_time, \n    sending_participant = `request_attribute.CS-Portal Sender Settlement Account`, \n    receiving_participant = `request_attribute.CS-Portal Receiver Settlement Account`, \n    exchange = `request_attribute.CS-Portal Exchange`, \n    status = `request_attribute.CS-Portal Status`\n]\n| makeTimeseries count(default: 0), by: { exchange }",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM6-W5-Transaction Volume Sent by Exchange",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "36": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.CS-Creditor Participant`, `request_attribute.CS-Debitor Participant`, `request_attribute.CS-Status`, `request_attribute.CS-Exchange-To`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.CS-Creditor Participant`}, interval: 1m\n| fieldsAdd `count()` = `count(default:0)`[] / 60",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 3,
            "maxResultRecords": 1000
          },
          "title": "BAM7-W1 -Payments Per Second by Sending Participant",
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
                "request_attribute.CS-Creditor Participant"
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
        "37": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.CS-Creditor Participant`, `request_attribute.CS-Debitor Participant`, `request_attribute.CS-Status`, `request_attribute.CS-Exchange-To`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.CS-Exchange-To` }, interval: 1m\n| fieldsAdd `count()` = `count(default:0)`[] / 60",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 3,
            "maxResultRecords": 1000
          },
          "title": "BAM7-W2-Payments Per Second by Sending Exchange",
          "type": "data",
          "visualization": "lineChart",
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
        "38": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch logs\n| filter (in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $OutboundHeartbeatServiceID, \")\"))) or in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $OutboundHeartbeatServiceID, \"))\"))))\n| filter contains(content, \"event_code\") and contains(content, \"heartbeat payload saved to ods\")\n| fields timestamp, content, exchange = parse(content, \"DATA 'exchangeId\\\":'STRING:exchangeId\"), event_code = parse(content, \"DATA 'event_code\\\":'STRING:event_code\")\n| summarize {fail = toDouble(countIf(event_code != \"HBRT\")), success = toDouble(countIf(event_code == \"HBRT\")), total = toDouble(count())}, by: { exchange }\n| fieldsAdd failure_percentage = (fail / total) * 100\n| fieldsRemove success, fail, total\n| fieldsAdd drilldown = concat(\"[Timeseries Graph](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/1a49f052-59a9-4268-ac56-3cc6a932a9eb#vfilter_Environment=\", $Environment, \"\u0026vfilter_OutboundExchange=\",  encodeUrl(exchange), \"\u0026vfilter_InboundExchange=null\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=2\u0026tileMode=maximized)\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM8-W1-Heartbeat Failure Percentage: Sent from RTR C\u0026S",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": true,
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
                "[\"exchange\"]",
                "[\"failure_percentage\"]",
                "[\"drilldown\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "drilldown"
                  ],
                  "id": 2161791.8,
                  "value": "markdown"
                }
              ],
              "selectedColumnForRowThreshold": "failure_percentage"
            },
            "unitsOverrides": [
              {
                "added": 1751930673787,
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
          "query": "// fetch logs\n// | filter in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $InboundHeartbeatServiceID, \")\"))) OR in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $InboundHeartbeatServiceID, \"))\")))\n// | filter matchesPhrase(content, \"/heartbeat\")\n// | fields timestamp, content = unescape(content)\n// | fieldsAdd content = unescape(content)\n// | filter matchesPhrase(content, \"\\\"message_definition_identifier\\\":\\\"admi.002.001.01\\\"\")\n// | fieldsAdd parse(content, \"\"\"DATA '\"from\":{\"organisation_identification\":{\"identification\":{\"organisation_identification\":{\"other\":{\"identification\":' DQS:exchange\"\"\"), parse(content, \"\"\"DATA '\"event_code\":' ' ' ?  DQS:event_code\"\"\")\n// | fieldsRemove content\n// | summarize {fail = toDouble(countIf(event_code != \"HBRT\")), success = toDouble(countIf(event_code == \"HBRT\")), total = toDouble(count())}, by: { exchange }\n// | fieldsAdd failure_percentage = (fail / total) * 100\n// | fieldsRemove success, fail, total\n// | fieldsAdd drilldown = concat(\"[Timeseries Graph](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/1a49f052-59a9-4268-ac56-3cc6a932a9eb#vfilter_Environment=\", $Environment, \"\u0026vfilter_OutboundExchange=null\u0026vfilter_InboundExchange=\", encodeUrl(exchange), \"\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=3\u0026tileMode=maximized)\")\n\nfetch spans\n| filter in(dt.entity.service,  classicEntitySelector(\"type(service), entityname.equals(\\\"rtr-cs-service-heartbeat-inbound\\\")\")) and endpoint.name == \"/heartbeat\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| fields exchange = `request_attribute.CS-Heartbeat-From`, http.response.status_code\n| filter isNotNull(exchange)\n| summarize { success = toDouble(countIf(http.response.status_code == 200)), fail = toDouble(countIf(http.response.status_code != 200)), total = toDouble(count()) }, by:{ exchange }\n| fieldsAdd failure_percentage = (fail / total) * 100\n| fieldsRemove success, fail, total\n| fieldsAdd drilldown = concat(\"[Timeseries Graph](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/1a49f052-59a9-4268-ac56-3cc6a932a9eb#vfilter_Environment=\", $Environment, \"\u0026vfilter_OutboundExchange=null\u0026vfilter_InboundExchange=\", encodeUrl(exchange), \"\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=3\u0026tileMode=maximized)\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM8-W2-Heartbeat Failure Percentage: Received by RTR C\u0026S",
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
                "[\"exchange\"]",
                "[\"failure_percentage\"]",
                "[\"drilldown\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "drilldown"
                  ],
                  "id": 2199626.8,
                  "value": "markdown"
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
          "query": "fetch logs\n| filter matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter contains(content, \"\\\"event\\\":\\\"Settlement Engine Registry Cache Refresh\\\"\")\n| sort timestamp desc\n| limit 1\n| fields array = parse(content, \"DATA JSON{JSON_ARRAY{}:eventDetails}:event\")\n| fields array = array[eventDetails]\n| expand array\n| fieldsFlatten array\n| fieldsFlatten array.accountDetails\n| fields id = array.id, type = array.type, status = array.status, settlementAccountNumber = array.accountDetails.settlementAccountNumber, currency = array.accountDetails.currency, accountType = array.accountDetails.accountType\n| fields id, status",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 3000
          },
          "timeframe": {
            "tileTimeframe": {
              "from": "now()-7d",
              "to": "now()"
            },
            "tileTimeframeEnabled": true
          },
          "title": "BAM5-W2-Status of Participants in RTR C\u0026S",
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
              "enableThresholdInRow": true,
              "selectedColumnForRowThreshold": "status"
            }
          }
        },
        "41": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch logs\n| filter matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter contains(content, \"\\\"event\\\":\\\"Sweep\\\"\")\n| fields SettlementAccountNumber = parse(content, \"DATA JSON{JSON{STRING:SettlementAccountNumber}:eventDetails}:event\"), \nOffsetTime = parse(content, \"DATA JSON{JSON{STRING:OffsetTime}:eventDetails}:event\"), \nAccountBalance = parse(content, \"DATA JSON{JSON{DOUBLE:AccountBalance}:eventDetails}:event\"),\nPaymentCapacity = parse(content, \"DATA JSON{JSON{DOUBLE:PaymentCapacity}:eventDetails}:event\"),\nCurrency = parse(content, \"DATA JSON{JSON{STRING:Currency}:eventDetails}:event\"),\nReserveBalance = parse(content, \"DATA JSON{JSON{DOUBLE:ReserveBalance}:eventDetails}:event\"),\nAccountType = parse(content, \"DATA JSON{JSON{STRING:AccountType}:eventDetails}:event\")\n| fields SettlementAccountNumber = SettlementAccountNumber[eventDetails][SettlementAccountNumber],\nOffsetTime = toTimestamp(OffsetTime[eventDetails][OffsetTime]),\nAccountBalance = AccountBalance[eventDetails][AccountBalance],\nPaymentCapacity = PaymentCapacity[eventDetails][PaymentCapacity],\nCurrency = Currency[eventDetails][Currency],\nReserveBalance = ReserveBalance[eventDetails][ReserveBalance],\nAccountType = AccountType[eventDetails][AccountType]\n| sort OffsetTime desc\n| filter SettlementAccountNumber != \"1002\"\n| makeTimeseries avg(PaymentCapacity, default:0), by: { SettlementAccountNumber }, time:OffsetTime, interval:1m\n| lookup [\n  fetch logs, from: now()-7d\n  | filter matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n  | filter contains(content, \"\\\"event\\\":\\\"Settlement Engine Registry Cache Refresh\\\"\")\n  | sort timestamp desc\n  | limit 1\n  | fields array = parse(content, \"DATA JSON{JSON_ARRAY{}:eventDetails}:event\")\n  | fields array = array[eventDetails]\n  | expand array\n  | fieldsFlatten array\n  | fieldsFlatten array.accountDetails\n  | fields id = array.id, type = array.type, status = array.status, settlementAccountNumber = array.accountDetails.settlementAccountNumber, currency = array.accountDetails.currency, accountType = array.accountDetails.accountType\n  | filter type == \"DSP\" and status == \"Active\"\n], sourceField:SettlementAccountNumber, lookupField:settlementAccountNumber\n| filter isNotNull(lookup.id)\n| sort `avg(PaymentCapacity, default:0)` asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 5,
            "maxResultRecords": 20000
          },
          "timeframe": {
            "tileTimeframe": {
              "from": "now()-7d",
              "to": "now()"
            },
            "tileTimeframeEnabled": false
          },
          "title": "BAM9-W1-Liquidity Amount per DSP",
          "type": "data",
          "visualization": "barChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "avg(PaymentCapacity, default:0)"
                ],
                "timestamp": "timeframe"
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "auto"
            },
            "dataMapping": {
              "displayedFields": [
                "lookup.id"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1749238146741,
                "baseUnit": "cad",
                "decimals": 2,
                "delimiter": true,
                "displayUnit": null,
                "identifier": "avg(PaymentCapacity, default:0)",
                "suffix": "",
                "unitCategory": "currency"
              }
            ]
          }
        },
        "42": {
          "content": "[BAM 8](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/0f022688-d39a-4632-92eb-ffd4a9fc20d5#vfilter_Environment=$Environment\u0026from=$dt_timeframe_from\u0026to=$dt_timeframe_to)\n",
          "type": "markdown"
        },
        "43": {
          "content": "[BAM 7](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/b832a034-18ab-4d1b-9233-8cc9df813038#vfilter_Environment=$Environment\u0026vfilter_Exchange=$Exchange\u0026vfilter_SendingParticipant=$SendingParticipant\u0026vfilter_ReceivingParticipant=$ReceivingParticipant\u0026from=$dt_timeframe_from\u0026to=$dt_timeframe_to)",
          "type": "markdown"
        },
        "44": {
          "content": "[BAM 5](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/cb9f66f0-59c8-48b3-aa8e-51da38487c37#vfilter_Environment=$Environment\u0026from=$dt_timeframe_from\u0026to=$dt_timeframe_to)\n",
          "type": "markdown"
        },
        "45": {
          "content": "[BAM 9](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/5470946a-e11d-4860-81f7-3c42d9ad0b4b#vfilter_Environment=$Environment\u0026from=$dt_timeframe_from\u0026to=$dt_timeframe_to)\n",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter (startsWith(entity.name, \"ns\") or startsWith(entity.name, \"rtr\")) and endsWith(entity.name, \"cs\")\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields environment = if($OnPremOrCloud == \"Cloud\", substring(entity.name, from:3, to: indexOf(entity.name, \"-rtr\")),\n  else: substring(entity.name, from: 4, to: if(indexOf(entity.name, \"-cs\") != -1, indexOf(entity.name, \"-cs\"), else: indexOf(entity.name, \"-exch\"))))\n| dedup environment",
          "key": "Environment",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| filter entity.name == if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-cs\"), else: concat(\"rtr-\", $Environment, \"-cs\"))\n| fields id",
          "key": "NamespaceID",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.service\n| filter entity.name == \"rtr-cs-service-ledger\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "LedgerServiceID",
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
          "input": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| fields exchange = `request_attribute.CS-Exchange-To`\n| append [\n  fetch spans\n  | filter dt.entity.service == $LedgerServiceID and endpoint.name == \"/ledger/manual-commit\"\n  | filter isNotNull(`request_attribute.CS-Portal Status`)\n  | fields exchange = `request_attribute.CS-Portal Exchange`\n]\n| dedup exchange",
          "key": "Exchange",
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
          "input": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange)\n| fields sending_participant = `request_attribute.CS-Creditor Participant`\n| append [\n  fetch spans\n  | filter dt.entity.service == $LedgerServiceID and endpoint.name == \"/ledger/manual-commit\"\n  | filter isNotNull(`request_attribute.CS-Portal Status`)\n  | filter in(`request_attribute.CS-Portal Exchange`, $Exchange)\n  | fields sending_participant = `request_attribute.CS-Portal Sender Settlement Account`\n]\n| dedup sending_participant",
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
          "input": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant)\n| fields receiving_participant = `request_attribute.CS-Debitor Participant`\n| append [\n  fetch spans\n  | filter dt.entity.service == $LedgerServiceID and endpoint.name == \"/ledger/manual-commit\"\n  | filter isNotNull(`request_attribute.CS-Portal Status`)\n  | filter in(`request_attribute.CS-Portal Exchange`, $Exchange) and in(`request_attribute.CS-Portal Sender Settlement Account`, $SendingParticipant)\n  | fields receiving_participant = `request_attribute.CS-Portal Receiver Settlement Account`\n]\n| dedup receiving_participant",
          "key": "ReceivingParticipant",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "editable": true,
          "input": "fetch dt.entity.service\n| filter entity.name == \"rtr-cs-service-heartbeat-outbound\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "OutboundHeartbeatServiceID",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "defaultValue": "SERVICE-DE6348446341388C",
          "editable": true,
          "input": "fetch dt.entity.service\n| filter entity.name == \"rtr-cs-service-heartbeat-inbound\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "InboundHeartbeatServiceID",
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
