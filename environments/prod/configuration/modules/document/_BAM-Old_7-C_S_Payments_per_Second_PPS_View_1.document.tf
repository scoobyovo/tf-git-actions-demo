# ID ef093815-25c6-4c70-876a-814288f68b88
resource "dynatrace_document" "_BAM-Old_7-C_S_Payments_per_Second_PPS_View_1" {
  name      = "[BAM - Old] 7 - C&S Payments per Second (PPS) View"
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
          "query": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant) and in(`request_attribute.CS-Debitor Participant`, $ReceivingParticipant)\n| fields end_time, request.is_root_span, `request_attribute.CS-Creditor Participant`, `request_attribute.CS-Debitor Participant`, `request_attribute.CS-Status`, `request_attribute.CS-Exchange-To`\n| makeTimeseries count(default: 0), time:end_time, by: { `request_attribute.CS-Creditor Participant`}, interval: 1m\n| fieldsAdd `count()` = `count(default:0)`[] / 60",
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
        "1": {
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
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM7-W2-Payments Per Second by Sending Exchange",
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
                "request_attribute.CS-Exchange-To"
              ]
            },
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
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| fields `request_attribute.CS-Exchange-To`\n| dedup `request_attribute.CS-Exchange-To`",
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
          "input": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange)\n| fields `request_attribute.CS-Creditor Participant`\n| dedup `request_attribute.CS-Creditor Participant`",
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
          "input": "fetch spans\n| filter (url.path == \"/settlement-engine/reservation\" or url.path == \"/settlement-engine/transfer-wo-reserve\") and contains(spring.application.name, \"service-settlement-engine\") and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| filter `request_attribute.CS-Message Identifier` == \"camt.006.001.08\"\n| filter in(`request_attribute.CS-Exchange-To`, $Exchange) and in(`request_attribute.CS-Creditor Participant`, $SendingParticipant)\n| fields `request_attribute.CS-Debitor Participant`\n| dedup `request_attribute.CS-Debitor Participant`",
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
