# ID 7eacb71b-21e1-4e87-b794-567f93179b31
resource "dynatrace_document" "_BAM-Old_1-Exchange_Payments_View_1" {
  name      = "[BAM - Old] 1 - Exchange Payments View"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "0": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 2
        },
        "1": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 8
        },
        "2": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 8
        },
        "4": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 14
        },
        "5": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 2
        },
        "6": {
          "h": 2,
          "w": 5,
          "x": 19,
          "y": 0
        },
        "7": {
          "h": 2,
          "w": 19,
          "x": 0,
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
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\"\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, url.path, `request_attribute.Exchange-From CSP`, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status` = if(isNull(`request_attribute.Exchange-Terminal Status`), \"RJCT\", else: `request_attribute.Exchange-Terminal Status`)\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-Terminal Status` }, interval:15m",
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
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "auto"
            },
            "dataMapping": {
              "displayedFields": [
                "request_attribute.Exchange-Terminal Status"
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
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\"\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, url.path, `request_attribute.Exchange-From CSP`, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status` = if(isNull(`request_attribute.Exchange-Terminal Status`), \"RJCT\", else: `request_attribute.Exchange-Terminal Status`)\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-Sending Participant`}, interval:15m",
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
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\"\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, url.path, `request_attribute.Exchange-From CSP`, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status` = if(isNull(`request_attribute.Exchange-Terminal Status`), \"RJCT\", else: `request_attribute.Exchange-Terminal Status`)\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-Receiving Participant`}, interval:15m",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM1-W4-Transaction Volume Received by Participant",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "leftYAxisSettings": {
                "label": "Transaction Volume"
              }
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
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\"\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, url.path, `request_attribute.Exchange-From CSP`, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status` = if(isNull(`request_attribute.Exchange-Terminal Status`), \"RJCT\", else: `request_attribute.Exchange-Terminal Status`)\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-From CSP`}, interval:15m",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM1-W5-Transaction Volume Sent by CSP",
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
                "label": "Transaction Volume"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "request_attribute.Exchange-From CSP"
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
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\"\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| filter `request_attribute.Exchange-Terminal Status` == \"RJCT\" or (exists(`request_attribute.Exchange-Error Code`) and `request_attribute.Exchange-Error Code` != \"null\")\n| fields `Sending Participant` = `request_attribute.Exchange-Sending Participant`, \n  `Receiving Participant` = `request_attribute.Exchange-Receiving Participant`, \n  `UETR` = `request_attribute.Exchange-UETR`, \n  `Rejection Reason` = `request_attribute.Exchange-Error Code`",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM1-W2- Rejected Transactions Reasons",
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
        "6": {
          "content": "![](https://www.payments.ca/themes/custom/strapped/logo.png)",
          "type": "markdown"
        },
        "7": {
          "content": "#",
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
          "editable": true,
          "input": "fetch dt.entity.service\n| filter entity.name == \"CreditTransferController\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "CreditTransferControllerServiceID",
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
        }
      ],
      "version": 21
    })
  # private = false
}
