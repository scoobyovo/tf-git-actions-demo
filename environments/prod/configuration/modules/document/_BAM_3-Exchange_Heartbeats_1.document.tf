# ID 7a1eb822-5c9a-4f7e-9afa-5484516f2159
resource "dynatrace_document" "_BAM_3-Exchange_Heartbeats_1" {
  name      = "[BAM] 3 - Exchange Heartbeats"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "2": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 0
        },
        "3": {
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
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Green: 0% - 15%\nYellow: 15% - 20%\nRed: 20% - 100%",
          "query": "fetch bizevents\n| filter event.type == \"BAM_Heartbeat_Failures\"\n| filter (in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $OutboundServiceID, \")\"))) or in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $OutboundServiceID, \"))\")))) and matchesPhrase(content, \"INFO: message.sent.admi004\") and not(matchesPhrase(content, \"message.sent.admi004.csp.count\"))and not(matchesPhrase(content, \"message.sent.admi004.cns.count\")) and matchesPhrase(content, \"csp_id\")\n| sort timestamp desc\n| fields timestamp, content\n| fieldsAdd participant = substring(content, from:indexOf(content, \"{csp_id=\") + 8, to: indexOf(content, \"}\"))\n| fieldsAdd status = if(contains(content, \"technicalfailure\") or contains(content, \"syntax\") or contains(content, \"noresponse\"), False, else:True)\n| summarize by: {participant}, { success = countIf(status==True), fail = countIf(status==False), total = count() }\n| append [\n  fetch bizevents\n  | filter event.type == \"BAM_Heartbeat_Failures\"\n  | filter in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $OutboundServiceID, \"))\"))) and contains(content, \"INFO: heartbeat_response\")\n  | sort timestamp desc\n  | fields timestamp, content\n  | fieldsAdd participant = substring(content, from:indexOf(content, \"participantName=\") + 16, to: indexOf(content, \",\"))\n  | fieldsAdd status = substring(content, from:indexOf(content, \"responseType=\") + 13, to: indexOf(content, \"}\"))\n  | summarize by: {participant}, { success = countIf(status==\"success\"), fail = countIf(status==\"fail\"), total = count() }\n]\n| fieldsAdd failure_percentage = (fail / total) * 100, \n  participant = concat(participant, \"-outbound\")\n| fieldsAdd drilldown = concat(\"[Timeseries Graph](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/774db471-db02-4137-89d4-58ec9108c5fe#vfilter_Environment=\", $Environment, \"\u0026vfilter_OutboundParticipant=\",  encodeUrl(participant), \"\u0026vfilter_InboundParticipant=NA\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=2\u0026tileMode=maximized)\")\n| fieldsRemove success, fail, total\n| sort failure_percentage desc",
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
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Green: 0% - 15%\nYellow: 15% - 20%\nRed: 20% - 100%",
          "query": "fetch bizevents\n| filter event.type == \"BAM_Heartbeat_Failures\"\n| filter (in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $InboundServiceID, \")\"))) or in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $InboundServiceID, \"))\"))))\n| sort timestamp desc\n| filterOut contains(content, \"WARN\")\n| filter contains(content, \"INFO  ca.interac.rtr.heartbeat.inbound.service.ResponseBuilderService\") and contains(content, \"\\\"url\\\":\\\"/heartbeat\\\"\")\n| fields timestamp, content\n| fieldsAdd csp_id = parse(content, \"DATA JSON{STRING:api_consumer}:event\")\n| fieldsAdd message_id = parse(content, \"DATA JSON{STRING:message_type}:event\")\n| fieldsAdd csp_id = csp_id[api_consumer], message_id = message_id[message_type]\n| fieldsAdd status = if(message_id == \"admi.011.001.01\", \"success\", else: \"fail\")\n| summarize by: {csp_id}, { success = countIf(status==\"success\"), fail = countIf(status==\"fail\"), total = count() }\n| fieldsAdd failure_percentage = (fail / total) * 100, \n  csp_id = concat(csp_id, \"-inbound\")\n| fieldsAdd drilldown = concat(\"[Timeseries Graph](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/774db471-db02-4137-89d4-58ec9108c5fe#vfilter_Environment=\", $Environment, \"\u0026vfilter_OutboundParticipant=NA\u0026vfilter_InboundParticipant=\", encodeUrl(csp_id), \"\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=3\u0026tileMode=maximized)\")\n| fieldsRemove success, fail, total\n| sort failure_percentage desc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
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
          "input": "fetch dt.entity.service\n| filter entity.name == \"HeartbeatApiController\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "InboundServiceID",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.service\n| filter entity.name == \"rtr-heartbeat-outbound-api\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "OutboundServiceID",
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
