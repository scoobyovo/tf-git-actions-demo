# ID e8f0d2e7-0e7a-4dbe-9624-da011e51159e
resource "dynatrace_document" "_BAM-Old_6-C_S_Payments_View_1" {
  name      = "[BAM - Old] 6 - C&S Payments View"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "0": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 0
        },
        "1": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 6
        },
        "2": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 6
        },
        "4": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 12
        },
        "5": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 0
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
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields \n  start_time, \n  end_time, \n  sending_participant = `request_attribute.CS-Creditor Participant`, \n  receiving_participant = `request_attribute.CS-Debitor Participant`, \n  exchange = `request_attribute.CS-Exchange-To`, \n  status = `request_attribute.CS-Status`\n| append [\n  fetch spans\n  | filter dt.entity.service == $LedgerServiceID and endpoint.name == \"/ledger/manual-commit\"\n  | filter isNotNull(`request_attribute.CS-Portal Status`)\n  | filter in(`request_attribute.CS-Portal Exchange`, $Exchange) and in(`request_attribute.CS-Portal Sender Settlement Account`, $SendingParticipant) and in(`request_attribute.CS-Portal Receiver Settlement Account`, $ReceivingParticipant)\n  | fields \n    start_time, \n    end_time, \n    sending_participant = `request_attribute.CS-Portal Sender Settlement Account`, \n    receiving_participant = `request_attribute.CS-Portal Receiver Settlement Account`, \n    exchange = `request_attribute.CS-Portal Exchange`, \n    status = `request_attribute.CS-Portal Status`\n]\n| makeTimeseries count(default: 0), by: { status }",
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
                "isLabelVisible": true,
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
        "1": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields \n  start_time, \n  end_time, \n  sending_participant = `request_attribute.CS-Creditor Participant`, \n  receiving_participant = `request_attribute.CS-Debitor Participant`, \n  exchange = `request_attribute.CS-Exchange-To`, \n  status = `request_attribute.CS-Status`\n| append [\n  fetch spans\n  | filter dt.entity.service == $LedgerServiceID and endpoint.name == \"/ledger/manual-commit\"\n  | filter isNotNull(`request_attribute.CS-Portal Status`)\n  | filter in(`request_attribute.CS-Portal Exchange`, $Exchange) and in(`request_attribute.CS-Portal Sender Settlement Account`, $SendingParticipant) and in(`request_attribute.CS-Portal Receiver Settlement Account`, $ReceivingParticipant)\n  | fields \n    start_time, \n    end_time, \n    sending_participant = `request_attribute.CS-Portal Sender Settlement Account`, \n    receiving_participant = `request_attribute.CS-Portal Receiver Settlement Account`, \n    exchange = `request_attribute.CS-Portal Exchange`, \n    status = `request_attribute.CS-Portal Status`\n]\n| makeTimeseries count(default: 0), by: { sending_participant }",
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
                "isLabelVisible": true,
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
        "2": {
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
        "4": {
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "count(default:0)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "isLabelVisible": true,
                "label": "Transaction Volume"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "exchange"
              ]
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
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| filter entity.name == if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-cs\"), else: concat(\"rtr-\", $Environment, \"-cs\"))\n| fields id",
          "key": "NamespaceID",
          "multiple": false,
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
        }
      ],
      "version": 21
    })
  # private = false
}
