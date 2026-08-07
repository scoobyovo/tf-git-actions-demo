# ID monaco-fa462f7b-3738-3485-9cb1-8ea0783ba622
resource "dynatrace_document" "Executive_Service_SLO_Overview" {
  name      = "Executive Service SLO Overview"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "0": {
          "h": 11,
          "w": 6,
          "x": 18,
          "y": 0
        },
        "1": {
          "h": 11,
          "w": 6,
          "x": 12,
          "y": 0
        },
        "2": {
          "h": 11,
          "w": 6,
          "x": 6,
          "y": 0
        },
        "3": {
          "h": 11,
          "w": 6,
          "x": 0,
          "y": 0
        }
      },
      "settings": {
        "gridLayout": {
          "mode": "responsive"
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
          "query": "data record(string = decodeBase64ToString($Data))\n| parse string,\"JSON:json\"\n| fields zones = json[`results`]\n| fieldsAdd total = arraySize(zones)\n| fieldsAdd length = floor(total / 4), remainder = total % 4, i = 3\n| fieldsAdd start = i * length + if(i \u003c remainder, i, else: remainder)\n| fieldsAdd end = total - 1\n| fields zones = arrayRemoveNulls(iCollectArray(if(iIndex() \u003e= start and iIndex() \u003c= end, zones[])))\n| expand zones\n| fieldsFlatten zones \n| fieldsRemove zones\n| sort zones.status asc\n| fieldsAdd zone = replaceString(zones.zone,\" \",\"+\"), sli_threshold = $SLI_Threshold, target = $Target, entry_point = $Entrypoint\n| fieldsAdd app = $Link\n| fieldsAdd app = replaceString(app,\"{{ZONE}}\",zone)\n| fieldsAdd app = replaceString(app,\"{{SLI_THRESHOLD}}\",sli_threshold)\n| fieldsAdd app = replaceString(app,\"{{TARGET}}\",target)\n| fieldsAdd app = replaceString(app,\"{{ENTRY_POINT}}\",entry_point)\n| fieldsAdd app = replaceString(app,\"{{FROM}}\",$dt_timeframe_from)\n| fieldsAdd app = replaceString(app,\"{{TO}}\",$dt_timeframe_to)\n| fieldsAdd threshold = if(zones.status \u003e= toDouble($Target),1,else:0)\n| fields `APP` = app,\n`SLO`= zones.status,\n`Budget` = zones.budget,threshold\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "APP"
                  ],
                  "id": 1470735.1999999993,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"APP\"]": 166.2552032470703,
                "[\"SLO\"]": 84.70832824707031
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "APP"
                ],
                [
                  "SLO"
                ]
              ],
              "linewrapEnabled": true,
              "selectedColumnForRowThreshold": "threshold"
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-categorical-color-13-default, #1c520a)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "Good",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "Bad",
                    "value": 0
                  }
                ],
                "title": "Test"
              },
              {
                "field": "Budget",
                "id": 2,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "≥",
                    "id": 1,
                    "label": "",
                    "value": 0
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                    },
                    "comparator": "\u003c",
                    "id": 2,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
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
          "query": "data record(string = decodeBase64ToString($Data))\n| parse string,\"JSON:json\"\n| fields zones = json[`results`]\n| fieldsAdd total = arraySize(zones)\n| fieldsAdd length = floor(total / 4), remainder = total % 4, i = 2\n| fieldsAdd start = i * length + if(i \u003c remainder, i, else: remainder)\n| fieldsAdd end = start + length - 1 + if(i \u003c remainder, 1, else: 0)\n| fields zones = arrayRemoveNulls(iCollectArray(if(iIndex() \u003e= start and iIndex() \u003c= end, zones[])))\n| expand zones\n| fieldsFlatten zones \n| fieldsRemove zones\n| sort zones.status asc\n| fieldsAdd zone = replaceString(zones.zone,\" \",\"+\"), sli_threshold = $SLI_Threshold, target = $Target, entry_point = $Entrypoint\n| fieldsAdd app = $Link\n| fieldsAdd app = replaceString(app,\"{{ZONE}}\",zone)\n| fieldsAdd app = replaceString(app,\"{{SLI_THRESHOLD}}\",sli_threshold)\n| fieldsAdd app = replaceString(app,\"{{TARGET}}\",target)\n| fieldsAdd app = replaceString(app,\"{{ENTRY_POINT}}\",entry_point)\n| fieldsAdd app = replaceString(app,\"{{FROM}}\",$dt_timeframe_from)\n| fieldsAdd app = replaceString(app,\"{{TO}}\",$dt_timeframe_to)\n| fieldsAdd threshold = if(zones.status \u003e= toDouble($Target),1,else:0)\n| fields `APP` = app,\n`SLO`= zones.status,\n`Budget` = zones.budget,threshold\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "APP"
                  ],
                  "id": 1470735.1999999993,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"APP\"]": 168.2552032470703,
                "[\"SLO\"]": 84.70832824707031
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "APP"
                ],
                [
                  "SLO"
                ]
              ],
              "linewrapEnabled": true,
              "selectedColumnForRowThreshold": "threshold"
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-categorical-color-13-default, #1c520a)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "Good",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "Bad",
                    "value": 0
                  }
                ],
                "title": "Test"
              },
              {
                "field": "Budget",
                "id": 2,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "≥",
                    "id": 1,
                    "label": "",
                    "value": 0
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                    },
                    "comparator": "\u003c",
                    "id": 2,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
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
          "query": "data record(string = decodeBase64ToString($Data))\n| parse string,\"JSON:json\"\n| fields zones = json[`results`]\n| fieldsAdd total = arraySize(zones)\n| fieldsAdd length = floor(total / 4), remainder = total % 4, i = 1\n| fieldsAdd start = i * length + if(i \u003c remainder, i, else: remainder)\n| fieldsAdd end = start + length - 1 + if(i \u003c remainder, 1, else: 0)\n| fields zones = arrayRemoveNulls(iCollectArray(if(iIndex() \u003e= start and iIndex() \u003c= end, zones[])))\n| expand zones\n| fieldsFlatten zones \n| fieldsRemove zones\n| sort zones.status asc\n| fieldsAdd zone = replaceString(zones.zone,\" \",\"+\"), sli_threshold = $SLI_Threshold, target = $Target, entry_point = $Entrypoint\n| fieldsAdd app = $Link\n| fieldsAdd app = replaceString(app,\"{{ZONE}}\",zone)\n| fieldsAdd app = replaceString(app,\"{{SLI_THRESHOLD}}\",sli_threshold)\n| fieldsAdd app = replaceString(app,\"{{TARGET}}\",target)\n| fieldsAdd app = replaceString(app,\"{{ENTRY_POINT}}\",entry_point)\n| fieldsAdd app = replaceString(app,\"{{FROM}}\",$dt_timeframe_from)\n| fieldsAdd app = replaceString(app,\"{{TO}}\",$dt_timeframe_to)\n| fieldsAdd threshold = if(zones.status \u003e= toDouble($Target),1,else:0)\n| fields `APP` = app,\n`SLO`= zones.status,\n`Budget` = zones.budget,threshold\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "APP"
                  ],
                  "id": 1470735.1999999993,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"APP\"]": 152.2552032470703,
                "[\"SLO\"]": 84.70832824707031
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "APP"
                ],
                [
                  "SLO"
                ]
              ],
              "linewrapEnabled": true,
              "selectedColumnForRowThreshold": "threshold"
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-categorical-color-13-default, #1c520a)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "Good",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "Bad",
                    "value": 0
                  }
                ],
                "title": "Test"
              },
              {
                "field": "Budget",
                "id": 2,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "≥",
                    "id": 1,
                    "label": "",
                    "value": 0
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                    },
                    "comparator": "\u003c",
                    "id": 2,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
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
          "query": "data record(string = decodeBase64ToString($Data))\n| parse string,\"JSON:json\"\n| fields zones = json[`results`]\n| fieldsAdd total = arraySize(zones)\n| fieldsAdd length = floor(total / 4), remainder = total % 4, i = 0\n| fieldsAdd start = i * length + if(i \u003c remainder, i, else: remainder)\n| fieldsAdd end = start + length - 1 + if(i \u003c remainder, 1, else: 0)\n| fields zones = arrayRemoveNulls(iCollectArray(if(iIndex() \u003e= start and iIndex() \u003c= end, zones[])))\n| expand zones\n| fieldsFlatten zones \n| fieldsRemove zones\n| sort zones.status asc\n| fieldsAdd zone = replaceString(zones.zone,\" \",\"+\"), sli_threshold = $SLI_Threshold, target = $Target, entry_point = $Entrypoint\n| fieldsAdd app = $Link\n| fieldsAdd app = replaceString(app,\"{{ZONE}}\",zone)\n| fieldsAdd app = replaceString(app,\"{{SLI_THRESHOLD}}\",sli_threshold)\n| fieldsAdd app = replaceString(app,\"{{TARGET}}\",target)\n| fieldsAdd app = replaceString(app,\"{{ENTRY_POINT}}\",entry_point)\n| fieldsAdd app = replaceString(app,\"{{FROM}}\",$dt_timeframe_from)\n| fieldsAdd app = replaceString(app,\"{{TO}}\",$dt_timeframe_to)\n| fieldsAdd threshold = if(zones.status \u003e= toDouble($Target),1,else:0)\n| fields `APP` = app,\n`SLO`= zones.status,\n`Budget` = zones.budget,threshold\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "APP"
                  ],
                  "id": 1470735.1999999993,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"APP\"]": 139.2552032470703,
                "[\"SLO\"]": 84.70832824707031
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "APP"
                ],
                [
                  "SLO"
                ]
              ],
              "linewrapEnabled": true,
              "selectedColumnForRowThreshold": "threshold"
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-categorical-color-13-default, #1c520a)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "Good",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "Bad",
                    "value": 0
                  }
                ],
                "title": "Test"
              },
              {
                "field": "Budget",
                "id": 2,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "≥",
                    "id": 1,
                    "label": "",
                    "value": 0
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                    },
                    "comparator": "\u003c",
                    "id": 2,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              }
            ]
          }
        }
      },
      "variables": [
        {
          "input": "fetch dt.entity.service\n| fields managementZones\n| expand managementZones\n| dedup managementZones\n// | fields managementZones = replaceString(managementZones,\" \",\"+\")\n// | fields managementZones = replaceString(managementZones,\":\",\"\")",
          "key": "App",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "input": "data record(link=\"[{{ZONE}}](https://{{TENANT}}.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/monaco-2c7db768-d1eb-3f60-9655-ce79326876a7#vfilter_App={{ZONE}}\u0026vfilter_MZ_Override=true\u0026vfilter_SLI_Threshold={{SLI_THRESHOLD}}\u0026vfilter_Target={{TARGET}}\u0026vfilter_Entrypoint={{ENTRY_POINT}}\u0026from={{FROM}}\u0026to={{TO}})\")\n| fieldsAdd link = replaceString(link,\"{{TENANT}}\",$Tenant)",
          "key": "Link",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "defaultValue": "50",
          "key": "SLI_Threshold",
          "type": "text",
          "version": 2,
          "visible": true
        },
        {
          "defaultValue": "99.0",
          "key": "Target",
          "type": "text",
          "version": 2,
          "visible": true
        },
        {
          "input": "timeseries avg = avg(dt.service.request.response_time), \ntotal = sum(dt.service.request.count),\nfailures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service}\n, filter:{ \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        // and not(entityAttr(dt.entity.service, \"isExternalService\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n      }\n| fieldsAdd managementZones = entityAttr(dt.entity.service,\"managementZones\")\n| expand managementZones\n| filter in(managementZones,$App)\n| summarize avg = avg(avg[]), total = sum(total[]), failures = sum(failures[]) ,by:{managementZones}\n// Performance SLI\n| fieldsAdd high=iCollectArray(if(avg[]\u003e (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd low=iCollectArray(if(avg[]\u003c= (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd highRespTimes=iCollectArray(if(isNull(high[]),0,else:1))\n| fieldsAdd lowRespTimes=iCollectArray(if(isNull(low[]),0,else:1))\n| fieldsAdd performance_sli=100*(lowRespTimes[]/(lowRespTimes[]+highRespTimes[]))\n//Availability SLI\n| fieldsAdd availability_good = total[]-failures[]\n| fieldsAdd availability_sli=((availability_good[])/total[])*(100)\n| summarize status = avg((performance_sli[]+availability_sli[])/2), by:{managementZones}\n| fieldsAdd status = arrayAvg(status)\n| fieldsAdd Error_budget = (1 - (toDouble($Target)/100))\n| fieldsAdd Error_rate_consumed = (1 - (status/100))\n| fieldsAdd remaining_error_budget = (Error_budget - Error_rate_consumed) * 100\n| sort managementZones asc\n| summarize records = collectArray(record(status = status,budget=remaining_error_budget,zone = managementZones))\n| fields string = encodeBase64(concat(\"{\\\"results\\\":\", tostring(arrayflatten(records)),\"}\"))",
          "key": "Data",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "defaultValue": "false",
          "input": "true,false",
          "key": "Entrypoint",
          "multiple": false,
          "type": "csv",
          "version": 2,
          "visible": true
        },
        {
          "input": "fetch dt.system.events \n| fields dt.system.environment \n| limit 1",
          "key": "Tenant",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        }
      ],
      "version": 21
    })
  custom_id = "monaco-fa462f7b-3738-3485-9cb1-8ea0783ba622"
  # private = false
}
