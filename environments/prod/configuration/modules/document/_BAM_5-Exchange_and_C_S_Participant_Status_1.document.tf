# ID e03c770b-e282-4430-9b85-d7221de4efcd
resource "dynatrace_document" "_BAM_5-Exchange_and_C_S_Participant_Status_1" {
  name      = "[BAM] 5 - Exchange and C&S Participant Status"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "2": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 0
        },
        "4": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 0
        }
      },
      "settings": {},
      "tiles": {
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"BAM_CS_Participant_Status\"\n| filter in(dt.entity.cloud_application_namespace, $Namespaces)\n| filter contains(content, \"\\\"event\\\":\\\"Settlement Engine Registry Cache Refresh\\\"\")\n| sort timestamp desc\n| limit 1\n| fields array = parse(content, \"DATA JSON{JSON_ARRAY{}:eventDetails}:event\")\n| fields array = array[eventDetails]\n| expand array\n| fieldsFlatten array\n| fieldsFlatten array.accountDetails\n| fields id = array.id, type = array.type, status = array.status, settlementAccountNumber = array.accountDetails.settlementAccountNumber, currency = array.accountDetails.currency, accountType = array.accountDetails.accountType\n| fields id, status",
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
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"BAM_Exchange_Participant_Status\"\n| filter dt.entity.service == $RegistryApiControllerServiceID and endpoint.name == \"registryParticipantDetailsGet\"\n| filter isNotNull(`request_attribute.Exchange-BAM 5 Status`) and `request_attribute.Exchange-BAM 5 Status` != \"accessor failed\" and isNotNull(`request_attribute.Exchange-BAM 5 Participant`) and `request_attribute.Exchange-BAM 5 Participant` != \"accessor failed\"\n| sort end_time desc\n| limit 1\n| fields id = asArray(`request_attribute.Exchange-BAM 5 Participant`), status = asArray(`request_attribute.Exchange-BAM 5 Status`)\n| expand id\n| fields id, status = arrayFirst(status)\n| fields id, status = if(status == \"true\", \"Active\", else: \"Inactive\")",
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
              "enableThresholdInRow": true,
              "selectedColumnForRowThreshold": "status"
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter (startsWith(entity.name, \"ns\") or startsWith(entity.name, \"rtr\")) and endsWith(entity.name, \"cs\") or endsWith(entity.name, \"exch-api\")\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields environment = if($OnPremOrCloud == \"Cloud\", substring(entity.name, from:3, to: indexOf(entity.name, \"-rtr\")),\n  else: substring(entity.name, from: 4, to: if(indexOf(entity.name, \"-cs\") != -1, indexOf(entity.name, \"-cs\"), else: indexOf(entity.name, \"-exch\"))))\n| dedup environment",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter entity.name == if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-exch-api\"), else: concat(\"rtr-\", $Environment, \"-exch-api\"))\n  or entity.name == if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-cs\"), else: concat(\"rtr-\", $Environment, \"-cs\"))\n| fields id",
          "key": "Namespaces",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.service\n| filter entity.name == \"ParticipantDetailByIdApiController\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $Namespaces)\n| fields id",
          "key": "RegistryApiControllerServiceID",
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
