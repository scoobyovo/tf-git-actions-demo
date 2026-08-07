# ID f77d1ff8-cb81-476f-8ae6-7f96903e8748
resource "dynatrace_document" "_BAM_3-Exchange_Heartbeats_Drilldown_1" {
  name      = "[BAM] 3 - Exchange Heartbeats Drilldown"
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
          "query": "// fetch logs\n// | filter in(dt.entity.process_group, classicEntitySelector(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(SERVICE-5996AF5ECF3E6E4E))\")) and contains(content, \"INFO: message.sent.admi004\") and not(contains(content, \"message.sent.admi004.csp.count\"))and not(contains(content, \"message.sent.admi004.cns.count\")) and contains(content, \"csp_id\")\n// | sort timestamp desc\n// | fields timestamp, content\n// | fieldsAdd participant = substring(content, from:indexOf(content, \"{csp_id=\") + 8, to: indexOf(content, \"}\"))\n// | fieldsAdd status = if(contains(content, \"technicalfailure\") or contains(content, \"syntax\") or contains(content, \"noresponse\"), False, else:True)\n// | makeTimeseries by: {participant}, { success = countIf(status==True), fail = countIf(status==False), total = count() }\n// | fieldsAdd failure_percentage = (fail[] / total[]) * 100, \n//   participant = concat(participant, \"-outbound\")\n// | fieldsRemove success, fail, total\n// | append [\n//   fetch logs\n//   | filter in(dt.entity.process_group, classicEntitySelector(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(SERVICE-5996AF5ECF3E6E4E))\")) and contains(content, \"INFO: heartbeat_response\")\n//   | sort timestamp desc\n//   | fields timestamp, content\n//   | fieldsAdd participant = substring(content, from:indexOf(content, \"participantName=\") + 16, to: indexOf(content, \",\"))\n//   | fieldsAdd status = substring(content, from:indexOf(content, \"responseType=\") + 13, to: indexOf(content, \"}\"))\n//   | makeTimeseries by: {participant}, { success = countIf(status==\"success\"), fail = countIf(status==\"fail\"), total = count() }\n//   | fieldsAdd failure_percentage = (fail[] / total[]) * 100, \n//     participant = concat(participant, \"-outbound\")\n//   | fieldsRemove success, fail, total\n// ]\n// | filter participant == $OutboundServiceID\n\nfetch bizevents\n| filter event.type == \"BAM_Heartbeat_Failures\"\n| filter (in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $OutboundServiceID, \")\"))) or in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $OutboundServiceID, \"))\")))) and matchesPhrase(content, \"INFO: message.sent.admi004\") and not(matchesPhrase(content, \"message.sent.admi004.csp.count\"))and not(matchesPhrase(content, \"message.sent.admi004.cns.count\")) and matchesPhrase(content, \"csp_id\")\n| sort timestamp desc\n| fields timestamp, content\n| fieldsAdd participant = substring(content, from:indexOf(content, \"{csp_id=\") + 8, to: indexOf(content, \"}\"))\n| fieldsAdd status = if(contains(content, \"technicalfailure\") or contains(content, \"syntax\") or contains(content, \"noresponse\"), False, else:True)\n| makeTimeseries by: {participant}, { success = countIf(status==True), fail = countIf(status==False), total = count() }\n| append [\n  fetch bizevents\n  | filter event.type == \"BAM_Heartbeat_Failures\"\n  | filter in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $OutboundServiceID, \"))\"))) and contains(content, \"INFO: heartbeat_response\")\n  | sort timestamp desc\n  | fields timestamp, content\n  | fieldsAdd participant = substring(content, from:indexOf(content, \"participantName=\") + 16, to: indexOf(content, \",\"))\n  | fieldsAdd status = substring(content, from:indexOf(content, \"responseType=\") + 13, to: indexOf(content, \"}\"))\n  | makeTimeseries by: {participant}, { success = countIf(status==\"success\"), fail = countIf(status==\"fail\"), total = count() }\n]\n| fieldsAdd failure_percentage = (fail[] / total[]) * 100, \n  participant = concat(participant, \"-outbound\")\n| fieldsRemove success, fail, total\n| filter participant == $OutboundParticipant",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 5000
          },
          "title": "BAM3-W1-Heartbeat Failure Percentage: Sent from Exchange",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "failure_percentage"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "connect",
              "leftYAxisSettings": {
                "max": {
                  "mode": "custom",
                  "value": 100
                },
                "min": {
                  "mode": "custom",
                  "value": 0
                }
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "auto"
            },
            "coloring": {
              "thresholdRules": [
                {
                  "color": "var(--dt-colors-charts-status-ideal-default, #2f6863)",
                  "colorMode": "single-color",
                  "max": 15,
                  "min": 0,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                },
                {
                  "color": "var(--dt-colors-charts-status-warning-default, #eca440)",
                  "colorMode": "single-color",
                  "max": 20,
                  "min": 15,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                },
                {
                  "color": "var(--dt-colors-charts-status-critical-default, #c4233b)",
                  "colorMode": "single-color",
                  "max": null,
                  "min": 20,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                }
              ]
            },
            "dataMapping": {
              "displayedFields": [
                "participant"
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
          "query": "fetch bizevents\n| filter event.type == \"BAM_Heartbeat_Failures\"\n| filter (in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $InboundServiceID, \")\"))) or in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $InboundServiceID, \"))\"))))\n| sort timestamp desc\n| filterOut contains(content, \"WARN\")\n| filter contains(content, \"INFO  ca.interac.rtr.heartbeat.inbound.service.ResponseBuilderService\") and contains(content, \"\\\"url\\\":\\\"/heartbeat\\\"\")\n| fields timestamp, content\n| fieldsAdd csp_id = parse(content, \"DATA JSON{STRING:api_consumer}:event\")\n| fieldsAdd message_id = parse(content, \"DATA JSON{STRING:message_type}:event\")\n| fieldsAdd csp_id = csp_id[api_consumer], message_id = message_id[message_type]\n| fieldsAdd status = if(message_id == \"admi.011.001.01\", \"success\", else: \"fail\")\n| makeTimeseries by: {csp_id}, { success = countIf(status==\"success\"), fail = countIf(status==\"fail\"), total = count() }\n| fieldsAdd failure_percentage = (fail[] / total[]) * 100, \n  csp_id = concat(csp_id, \"-inbound\")\n| fieldsRemove success, fail, total\n| filter csp_id == $InboundParticipant",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "BAM3-W2-Heartbeat Failure Percentage: Received by Exchange",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "failure_percentage"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "max": {
                  "mode": "custom",
                  "value": 100
                },
                "min": {
                  "mode": "custom",
                  "value": 0
                }
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "auto"
            },
            "coloring": {
              "thresholdRules": [
                {
                  "color": "var(--dt-colors-charts-status-ideal-default, #2f6863)",
                  "colorMode": "single-color",
                  "max": 15,
                  "min": 0,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                },
                {
                  "color": "var(--dt-colors-charts-status-warning-default, #eca440)",
                  "colorMode": "single-color",
                  "max": 20,
                  "min": 15,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                },
                {
                  "color": "var(--dt-colors-charts-status-critical-default, #c4233b)",
                  "colorMode": "single-color",
                  "max": null,
                  "min": 20,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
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
          "input": "fetch dt.entity.service\n| filter entity.name == \"rtr-heartbeat-outbound-api\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
          "key": "OutboundServiceID",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch bizevents\n| filter event.type == \"BAM_Heartbeat_Failures\"\n| filter (in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $OutboundServiceID, \")\"))) or in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $OutboundServiceID, \"))\")))) and matchesPhrase(content, \"INFO: message.sent.admi004\") and not(matchesPhrase(content, \"message.sent.admi004.csp.count\"))and not(matchesPhrase(content, \"message.sent.admi004.cns.count\")) and matchesPhrase(content, \"csp_id\")\n| fields timestamp, content\n| fields participant = substring(content, from:indexOf(content, \"{csp_id=\") + 8, to: indexOf(content, \"}\"))\n| append [\n  fetch bizevents\n  | filter event.type == \"BAM_Heartbeat_Failures\"\n  | filter in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $OutboundServiceID, \"))\"))) and contains(content, \"INFO: heartbeat_response\")\n  | fields timestamp, content\n  | fields participant = substring(content, from:indexOf(content, \"participantName=\") + 16, to: indexOf(content, \",\"))\n]\n| fields participant = concat(participant, \"-outbound\")\n| dedup participant",
          "key": "OutboundParticipant",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": true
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
          "input": "fetch bizevents\n| filter event.type == \"BAM_Heartbeat_Failures\"\n| filter (in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $InboundServiceID, \")\"))) or in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $InboundServiceID, \"))\"))))\n| filterOut contains(content, \"WARN\")\n| filter contains(content, \"INFO  ca.interac.rtr.heartbeat.inbound.service.ResponseBuilderService\") and contains(content, \"\\\"url\\\":\\\"/heartbeat\\\"\")\n| fields timestamp, content\n| fields csp_id = parse(content, \"DATA JSON{STRING:api_consumer}:event\")\n| fields csp_id = csp_id[api_consumer]\n| fields csp_id = concat(csp_id, \"-inbound\")\n| dedup csp_id",
          "key": "InboundParticipant",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": true
        }
      ],
      "version": 21
    })
  # private = false
}
