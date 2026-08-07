# ID f9e5c02b-1488-4ed8-9785-0fe9753bf756
resource "dynatrace_document" "_BAM-Old_2-Exchange_Payments_per_Second_PPS_View_1" {
  name      = "[BAM - Old] 2 - Exchange Payments per Second (PPS) View"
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
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\"\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status`, `request_attribute.Exchange-From CSP`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-Sending Participant`}, interval: 1m\n| fieldsAdd `count()` = `count(default:0)`[] / 60",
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
                "decimals": 3,
                "delimiter": false,
                "displayUnit": "count_per_second",
                "identifier": "count()",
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
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $CreditTransferControllerServiceID) and endpoint.name == \"creditTransferRequest\"\n| filter `request_attribute.Exchange-Message Type` == \"pacs.002.001.10\"\n| filter in(`request_attribute.Exchange-From CSP`, $CSP) and in(`request_attribute.Exchange-Sending Participant`, $SendingParticipant) and in(`request_attribute.Exchange-Receiving Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.Exchange-Sending Participant`, `request_attribute.Exchange-Receiving Participant`, `request_attribute.Exchange-Terminal Status`, `request_attribute.Exchange-From CSP`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.Exchange-From CSP` }, interval: 1m\n| fieldsAdd `count()` = `count(default:0)`[] / 60",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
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
                "request_attribute.Exchange-From CSP"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1746130688942,
                "baseUnit": "count_per_second",
                "decimals": null,
                "delimiter": false,
                "displayUnit": "count_per_second",
                "identifier": "count()",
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
