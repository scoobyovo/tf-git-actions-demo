# ID f6548eba-d613-434f-938b-d32f6f122879
resource "dynatrace_document" "_BAM_8-C_S_Heartbeats_1" {
  name      = "[BAM] 8 - C&S Heartbeats"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "1": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 0
        },
        "2": {
          "h": 6,
          "w": 12,
          "x": 0,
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
        "1": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"BAM_Heartbeat_Failures\"\n| filter in(dt.entity.service,  classicEntitySelector(\"type(service), entityname.equals(\\\"rtr-cs-service-heartbeat-inbound\\\")\")) and endpoint.name == \"/heartbeat\" and matchesValue(dt.entity.cloud_application_namespace, $NamespaceID)\n| fields exchange = `request_attribute.CS-Heartbeat-From`, http.response.status_code\n| filter isNotNull(exchange)\n| summarize { success = toDouble(countIf(http.response.status_code == 200)), fail = toDouble(countIf(http.response.status_code != 200)), total = toDouble(count()) }, by:{ exchange }\n| fieldsAdd failure_percentage = (fail / total) * 100\n| fieldsRemove success, fail, total\n| fieldsAdd drilldown = concat(\"[Timeseries Graph](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/1a49f052-59a9-4268-ac56-3cc6a932a9eb#vfilter_Environment=\", $Environment, \"\u0026vfilter_OutboundExchange=null\u0026vfilter_InboundExchange=\", encodeUrl(exchange), \"\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=3\u0026tileMode=maximized)\")",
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
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch bizevents\n| filter event.type == \"BAM_Heartbeat_Failures\"\n| filter (in(dt.entity.service, classicEntitySelector(concat(\"type(SERVICE),entityId(\", $OutboundHeartbeatServiceID, \")\"))) or in(dt.entity.process_group, classicEntitySelector(concat(\"type(PROCESS_GROUP), toRelationships.runsOn(type(SERVICE),entityId(\", $OutboundHeartbeatServiceID, \"))\"))))\n| filter contains(content, \"event_code\") and contains(content, \"heartbeat payload saved to ods\")\n| fields timestamp, content, exchange = parse(content, \"DATA 'exchangeId\\\":'STRING:exchangeId\"), event_code = parse(content, \"DATA 'event_code\\\":'STRING:event_code\")\n| summarize {fail = toDouble(countIf(event_code != \"HBRT\")), success = toDouble(countIf(event_code == \"HBRT\")), total = toDouble(count())}, by: { exchange }\n| fieldsAdd failure_percentage = (fail / total) * 100\n| fieldsRemove success, fail, total\n| fieldsAdd drilldown = concat(\"[Timeseries Graph](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/1a49f052-59a9-4268-ac56-3cc6a932a9eb#vfilter_Environment=\", $Environment, \"\u0026vfilter_OutboundExchange=\",  encodeUrl(exchange), \"\u0026vfilter_InboundExchange=null\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=2\u0026tileMode=maximized)\")",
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
          "input": "fetch dt.entity.service\n| filter entity.name == \"rtr-cs-service-heartbeat-outbound\"\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n| fields id",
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
