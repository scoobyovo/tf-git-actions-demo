# ID e1f59436-b1f8-4f31-88e5-accf87d9ead0
resource "dynatrace_document" "_BAM_2-Exchange_Payments_per_Second_PPS_View_1" {
  name      = "[BAM] 2 - Exchange Payments per Second (PPS) View"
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
          "x": 12,
          "y": 0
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
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "timeseries transaction_volume = sum(transactions.count, default: 0, rate: 1s),\n\tby: { request_attribute.Exchange_Sending_Participant }, \n\tinterval: { 1m },\n    filter: { matchesValue(request_attribute.Exchange_Message_Type, \"pacs.002.001.10\") and matchesValue(endpoint.name, \"creditTransferRequest\") and\n    matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID) and \n    in(request_attribute.Exchange_From_CSP, $CSP) and in(request_attribute.Exchange_Sending_Participant, $SendingParticipant) and in(request_attribute.Exchange_Receiving_Participant, $ReceivingParticipant) }",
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
                  "transaction_volume"
                ],
                "timestamp": "timeframe"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "request_attribute.Exchange_Sending_Participant"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1774617337537,
                "baseUnit": "count_per_second",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "transaction_volume",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "1": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries transaction_volume = sum(transactions.count, default: 0, rate: 1s),\n\tby: { request_attribute.Exchange_From_CSP }, \n\tinterval: { 1m },\n    filter: { matchesValue(request_attribute.Exchange_Message_Type, \"pacs.002.001.10\") and matchesValue(endpoint.name, \"creditTransferRequest\") and\n    matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID) and \n    in(request_attribute.Exchange_From_CSP, $CSP) and in(request_attribute.Exchange_Sending_Participant, $SendingParticipant) and in(request_attribute.Exchange_Receiving_Participant, $ReceivingParticipant) }",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 3,
            "maxResultRecords": 1000
          },
          "title": "BAM2-W2-Payments Per Second by CSP",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "transaction_volume"
                ],
                "timestamp": "timeframe"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "request_attribute.Exchange_From_CSP"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1774633996827,
                "baseUnit": "count_per_second",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "transaction_volume",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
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
          "input": "fetch bizevents\n| filter event.type == \"BAM_Dashboard_Variables\"\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| fields `request_attribute.Exchange-From CSP`\n| dedup `request_attribute.Exchange-From CSP`",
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
          "input": "fetch bizevents\n| filter event.type == \"BAM_Dashboard_Variables\"\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP)\n| fields `request_attribute.Exchange-Sending Participant`\n| dedup `request_attribute.Exchange-Sending Participant`",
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
          "input": "fetch bizevents\n| filter event.type == \"BAM_Dashboard_Variables\"\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant)\n| fields `request_attribute.Exchange-Receiving Participant`\n| dedup `request_attribute.Exchange-Receiving Participant`",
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
