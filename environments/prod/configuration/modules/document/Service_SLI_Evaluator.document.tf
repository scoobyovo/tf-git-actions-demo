# ID monaco-2c7db768-d1eb-3f60-9655-ce79326876a7
resource "dynatrace_document" "Service_SLI_Evaluator" {
  name      = "Service SLI Evaluator"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "11": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 3
        },
        "14": {
          "h": 3,
          "w": 2,
          "x": 22,
          "y": 0
        },
        "15": {
          "h": 3,
          "w": 2,
          "x": 20,
          "y": 0
        },
        "16": {
          "h": 3,
          "w": 2,
          "x": 18,
          "y": 0
        },
        "17": {
          "h": 3,
          "w": 2,
          "x": 16,
          "y": 0
        },
        "18": {
          "h": 2,
          "w": 5,
          "x": 6,
          "y": 5
        },
        "21": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 7
        },
        "22": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 7
        },
        "23": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 7
        },
        "24": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 7
        },
        "28": {
          "h": 4,
          "w": 13,
          "x": 11,
          "y": 3
        },
        "31": {
          "h": 6,
          "w": 6,
          "x": 0,
          "y": 11
        },
        "32": {
          "h": 6,
          "w": 6,
          "x": 6,
          "y": 11
        },
        "33": {
          "h": 6,
          "w": 6,
          "x": 12,
          "y": 11
        },
        "34": {
          "h": 6,
          "w": 6,
          "x": 18,
          "y": 11
        },
        "35": {
          "h": 3,
          "w": 5,
          "x": 11,
          "y": 0
        },
        "36": {
          "h": 3,
          "w": 5,
          "x": 6,
          "y": 0
        },
        "37": {
          "h": 3,
          "w": 6,
          "x": 0,
          "y": 0
        },
        "38": {
          "h": 5,
          "w": 12,
          "x": 12,
          "y": 17
        },
        "39": {
          "h": 5,
          "w": 12,
          "x": 0,
          "y": 17
        },
        "7": {
          "h": 2,
          "w": 5,
          "x": 6,
          "y": 3
        }
      },
      "settings": {
        "gridLayout": {
          "mode": "responsive"
        }
      },
      "tiles": {
        "11": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries {avg = avg(dt.service.request.response_time),\ntotal = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)}\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize avg = avg(avg[]),total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval} \n// | fields avg = arrayRemoveNulls(avg), total = arrayRemoveNulls(total), failures = arrayRemoveNulls(failures), timeframe, interval\n// Performance SLI\n| fieldsAdd high=iCollectArray(if(avg[]\u003e (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd low=iCollectArray(if(avg[]\u003c= (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd highRespTimes=iCollectArray(if(isNull(high[]),0,else:1))\n| fieldsAdd lowRespTimes=iCollectArray(if(isNull(low[]),0,else:1))\n| fieldsAdd performance_sli=100*(lowRespTimes[]/(lowRespTimes[]+highRespTimes[]))\n\n//Availability SLI\n| fieldsAdd availability_good = total[]-failures[]\n| fieldsAdd availability_sli=((availability_good[])/total[])*(100)\n| summarize status = avg((performance_sli[]+availability_sli[])/2),by:{interval, timeframe}\n| fields status = arrayRemoveNulls(status), interval, timeframe\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "status"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "connect",
              "hiddenLegendFields": [
                "interval"
              ],
              "leftYAxisSettings": {
                "label": "Service request response time",
                "max": {
                  "mode": "custom",
                  "value": 105
                }
              },
              "legend": {
                "hidden": true
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "interval"
              ]
            },
            "thresholds": [
              {
                "field": "value",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-categorical-color-13-default, #1c520a)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "Good",
                    "value": 99
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "≥",
                    "id": 2,
                    "label": "Bad",
                    "value": 0
                  }
                ],
                "title": "Test"
              }
            ]
          }
        },
        "14": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries min = min(dt.service.request.response_time),\nmax = max(dt.service.request.response_time),\navg = avg(dt.service.request.response_time),\nmedian = median(dt.service.request.response_time),\nperc75 = percentile(dt.service.request.response_time,75)\n,perc90 = percentile(dt.service.request.response_time,90)\n,perc95 = percentile(dt.service.request.response_time,95)\n,perc99 = percentile(dt.service.request.response_time,99)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize avg = avg(avg[]), max = avg(max[]),\nmin = avg(min[]), median = avg(median[]),\nperc75 = avg(perc75[]), perc90 = avg(perc90[]),\nperc95 = avg(perc95[]), perc99 = avg(perc99[])\n, by: { timeframe, interval}\n| fieldsAdd metric1 = (min[] + max[])/2\n| fieldsAdd metric2 = (perc75[] + perc90[] + perc95[] + perc99[])/4\n| fieldsAdd metric3 = (avg[] + median[])/2\n| fieldsAdd metric = (metric1[] + metric2[] + metric3[])/3\n| fields metric, interval, timeframe, value = arrayAvg(metric)\n// | summarize metric = avg(metric), by:{timeframe,interval}\n// | fieldsAdd value = arrayAvg(metric)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Average ALL",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Name",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "value",
              "sparklineSettings": {
                "record": "metric",
                "showTicks": true
              },
              "trend": {
                "downward": {
                  "Default": "var(--dt-colors-charts-apdex-good-default, #1c520a)"
                },
                "isVisible": true,
                "upward": {
                  "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                }
              }
            },
            "thresholds": [],
            "unitsOverrides": [
              {
                "added": 1733941491874,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "metric",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1733941499055,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "value",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "15": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries perc75 = percentile(dt.service.request.response_time,75)\n,perc90 = percentile(dt.service.request.response_time,90)\n,perc95 = percentile(dt.service.request.response_time,95)\n,perc99 = percentile(dt.service.request.response_time,99)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize perc75 = avg(perc75[]), perc90 = avg(perc90[]),\nperc95 = avg(perc95[]), perc99 = avg(perc99[])\n, by: { timeframe, interval}\n| fieldsAdd metric = (perc75[] + perc90[] + perc95[] + perc99[])/4\n| summarize metric = avg(metric[]), by:{timeframe,interval}\n| fieldsAdd value = arrayAvg(metric)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Average of 75, 90, 95, 99",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Name",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "value",
              "sparklineSettings": {
                "record": "metric",
                "showTicks": true
              },
              "trend": {
                "downward": {
                  "Default": "var(--dt-colors-charts-apdex-good-default, #1c520a)"
                },
                "isVisible": true,
                "upward": {
                  "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                }
              }
            },
            "thresholds": [],
            "unitsOverrides": [
              {
                "added": 1733941491874,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "metric",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1733941499055,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "value",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "16": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries min = min(dt.service.request.response_time),\nmax = max(dt.service.request.response_time)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize  max = avg(max[]),min = avg(min[])\n, by: { timeframe, interval}\n| fieldsAdd metric = (min[] + max[])/2\n| summarize metric = avg(metric[]), by:{timeframe,interval}\n| fieldsAdd value = arrayAvg(metric)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Average of Min,Max",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Name",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "value",
              "sparklineSettings": {
                "record": "metric",
                "showTicks": true
              },
              "trend": {
                "downward": {
                  "Default": "var(--dt-colors-charts-apdex-good-default, #1c520a)"
                },
                "isVisible": true,
                "upward": {
                  "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                }
              }
            },
            "thresholds": [],
            "unitsOverrides": [
              {
                "added": 1733941491874,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "metric",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1733941499055,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "value",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "17": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg = avg(dt.service.request.response_time),\nmedian = median(dt.service.request.response_time)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize avg = avg(avg[]), median = avg(median[])\n, by: { timeframe, interval} \n| fieldsAdd metric = (avg[] + median[])/2\n| summarize metric = avg(metric[]), by:{timeframe,interval}\n| fieldsAdd value = arrayAvg(metric)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Average of AVG/Median",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Name",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "value",
              "sparklineSettings": {
                "record": "metric",
                "showTicks": true
              },
              "trend": {
                "downward": {
                  "Default": "var(--dt-colors-charts-apdex-good-default, #1c520a)"
                },
                "isVisible": true,
                "upward": {
                  "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                }
              }
            },
            "thresholds": [],
            "unitsOverrides": [
              {
                "added": 1733941491874,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "metric",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1733941499055,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "value",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "18": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries total = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval} \n| summarize failures = sum(failures[]), by: { timeframe, interval}\n| fieldsAdd value = arraySum(failures)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Failed",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Name",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "value",
              "sparklineSettings": {
                "record": "failures",
                "showTicks": true
              },
              "trend": {
                "downward": {
                  "Default": "var(--dt-colors-charts-apdex-good-default, #1c520a)"
                },
                "isVisible": true,
                "upward": {
                  "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                }
              }
            },
            "thresholds": [],
            "unitsOverrides": []
          }
        },
        "21": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg = avg(dt.service.request.response_time),\nmedian = median(dt.service.request.response_time)\n, by:{endpoint.name,dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize avg = avg(avg[]),by:{endpoint.name,dt.entity.service}\n| fields avg = arrayRemoveNulls(avg), endpoint.name,dt.entity.service\n// Performance SLI\n| fieldsAdd high=iCollectArray(if(avg[]\u003e (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd low=iCollectArray(if(avg[]\u003c= (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd highRespTimes=iCollectArray(if(isNull(high[]),0,else:1))\n| fieldsAdd lowRespTimes=iCollectArray(if(isNull(low[]),0,else:1))\n| fieldsAdd performance_sli = 100*(lowRespTimes[]/(lowRespTimes[]+highRespTimes[]))\n\n\n| fieldsAdd Error_budget = (1 - (toDouble($Target)/100))\n| fieldsAdd perf_rate_consumed = (1 - (arrayAvg(performance_sli)/100))\n| fieldsAdd threshold = if(arrayAvg(performance_sli) \u003e= toDouble($Target),1,else:0)\n| fields `Endpoint` = endpoint.name,\n`Perf SLO` = arrayAvg(performance_sli), `Perf Budget` = (Error_budget - perf_rate_consumed) * 100,\n`AVG` = arrayAvg(avg), dt.entity.service, threshold\n| fieldsAdd link = concat(\"[mda]\",\"(\",$MDA,\")\")\n| fieldsAdd link = replaceString(link,\"{{SERVICE_ID}}\",dt.entity.service)\n| fieldsAdd link = replaceString(link,\"{{METRIC}}\",\"RESPONSE_TIME\")\n| fieldsAdd link = replaceString(link,\"{{FROM}}\",toString($dt_timeframe_from))\n| fieldsAdd link = replaceString(link,\"{{TO}}\",toString($dt_timeframe_to))\n| sort `Perf SLO` asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Performance Insights by Endpoint",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "link"
                  ],
                  "id": 1089317,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"Endpoint\"]": 159.58334350585938,
                "[\"Perf Budget\"]": 112,
                "[\"endpoint.name\"]": 300.4583435058594,
                "[\"entity.name\"]": 190.08593750000003
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "Endpoint"
                ],
                [
                  "Perf SLO"
                ],
                [
                  "Perf Budget"
                ],
                [
                  "AVG"
                ],
                [
                  "dt.entity.service"
                ]
              ],
              "selectedColumnForRowThreshold": "threshold",
              "sortBy": {
                "columnId": "[\"Perf SLO\"]",
                "direction": "ascending"
              }
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 3,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "Perf Budget",
                "id": 5,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 0.1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "\u003e",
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
            ],
            "unitsOverrides": [
              {
                "added": 1734017015396,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "AVG",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "22": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries \ntotal = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service,endpoint.name}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval,dt.entity.service,endpoint.name} \n\n//Availability SLI\n| fieldsAdd availability_good = total[]-failures[]\n| fieldsAdd availability_sli=((availability_good[])/total[])*(100)\n\n\n| fieldsAdd Error_budget = (1 - (toDouble($Target)/100))\n| fieldsAdd avail_rate_consumed = (1 - (arrayAvg(availability_sli)/100))\n| fieldsAdd threshold = if(arrayAvg(availability_sli) \u003e= toDouble($Target),1,else:0)\n| fields `Endpoint` = endpoint.name,\n`Avail SLO` = arrayAvg(availability_sli), `Avail Budget` = (Error_budget - avail_rate_consumed) * 100,\n`Successful Requests` = arraySum(availability_good), `Failed Requests` = arraySum(failures), dt.entity.service, threshold\n| fieldsAdd link = concat(\"[mda]\",\"(\",$MDA,\")\")\n| fieldsAdd link = replaceString(link,\"{{SERVICE_ID}}\",dt.entity.service)\n| fieldsAdd link = replaceString(link,\"{{METRIC}}\",\"FAILURE_RATE\")\n| fieldsAdd link = replaceString(link,\"{{FROM}}\",toString($dt_timeframe_from))\n| fieldsAdd link = replaceString(link,\"{{TO}}\",toString($dt_timeframe_to))\n| sort `Avail SLO` asc\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Availability Insights by Endpoint",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "link"
                  ],
                  "id": 1080912.5999999978,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"Avail Budget\"]": 119.33334350585938,
                "[\"Endpoint\"]": 139.58334350585938,
                "[\"endpoint.name\"]": 300.4583435058594,
                "[\"entity.name\"]": 190.08593750000003
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "Endpoint"
                ],
                [
                  "Avail SLO"
                ],
                [
                  "Avail Budget"
                ],
                [
                  "dt.entity.service"
                ]
              ],
              "selectedColumnForRowThreshold": "threshold",
              "sortBy": {
                "columnId": "[\"Avail SLO\"]",
                "direction": "ascending"
              }
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 4,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "Avail Budget",
                "id": 6,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 0.1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "\u003e",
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
            ],
            "unitsOverrides": [
              {
                "added": 1734017015396,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "AVG",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "23": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries \ntotal = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval,dt.entity.service} \n\n//Availability SLI\n| fieldsAdd availability_good = total[]-failures[]\n| fieldsAdd availability_sli=((availability_good[])/total[])*(100)\n\n| fieldsAdd Error_budget = (1 - (toDouble($Target)/100))\n| fieldsAdd avail_rate_consumed = (1 - (arrayAvg(availability_sli)/100))\n| fieldsAdd threshold = if(arrayAvg(availability_sli) \u003e= toDouble($Target),1,else:0)\n| fields `Name` = entityName(dt.entity.service),\n`Avail SLO` = arrayAvg(availability_sli), `Avail Budget` = (Error_budget - avail_rate_consumed) * 100,\n`Successful Requests` = arraySum(availability_good), `Failed Requests` = arraySum(failures),dt.entity.service, threshold\n| fieldsAdd link = concat(\"[mda]\",\"(\",$MDA,\")\")\n| fieldsAdd link = replaceString(link,\"{{SERVICE_ID}}\",dt.entity.service)\n| fieldsAdd link = replaceString(link,\"{{METRIC}}\",\"FAILURE_RATE\")\n| fieldsAdd link = replaceString(link,\"{{FROM}}\",toString($dt_timeframe_from))\n| fieldsAdd link = replaceString(link,\"{{TO}}\",toString($dt_timeframe_to))\n| sort `Avail SLO` asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Availability Insights by Service",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "link"
                  ],
                  "id": 963744.2999999989,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"Avail Budget\"]": 115.33334350585938,
                "[\"Avail SLO\"]": 99.67708587646484,
                "[\"Budget\"]": 103.38068389892578,
                "[\"Failed Requests\"]": 115.20571899414062,
                "[\"Name\"]": 141.20834350585938,
                "[\"Remaining_error_budget\"]": 136.03030395507812,
                "[\"SLO\"]": 74.71780395507812,
                "[\"Status\"]": 104.09375,
                "[\"Successful Requests\"]": 139.6875,
                "[\"dt.entity.service\"]": 75.11175537109375,
                "[\"entity.name\"]": 190.08593750000003
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "Name"
                ],
                [
                  "Avail SLO"
                ],
                [
                  "Avail Budget"
                ],
                [
                  "dt.entity.service"
                ]
              ],
              "selectedColumnForRowThreshold": "threshold",
              "sortBy": {
                "columnId": "[\"Avail SLO\"]",
                "direction": "ascending"
              }
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 4,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "Avail Budget",
                "id": 6,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 0.1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "\u003e",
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
            ],
            "unitsOverrides": [
              {
                "added": 1734046759478,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "AVG",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "24": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg = avg(dt.service.request.response_time)\n, median = median(dt.service.request.response_time)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize avg = avg(avg[]),by:{dt.entity.service}\n| fields avg = arrayRemoveNulls(avg), dt.entity.service\n// Performance SLI\n| fieldsAdd high=iCollectArray(if(avg[]\u003e (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd low=iCollectArray(if(avg[]\u003c= (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd highRespTimes=iCollectArray(if(isNull(high[]),0,else:1))\n| fieldsAdd lowRespTimes=iCollectArray(if(isNull(low[]),0,else:1))\n| fieldsAdd performance_sli = 100*(lowRespTimes[]/(lowRespTimes[]+highRespTimes[]))\n\n\n| fieldsAdd Error_budget = (1 - (toDouble($Target)/100))\n| fieldsAdd perf_rate_consumed = (1 - (arrayAvg(performance_sli)/100))\n| fieldsAdd threshold = if(arrayAvg(performance_sli) \u003e= toDouble($Target),1,else:0)\n| fields `Name` = entityName(dt.entity.service),\n`Perf SLO` = arrayAvg(performance_sli), `Perf Budget` = (Error_budget - perf_rate_consumed) * 100,\n`AVG` = arrayAvg(avg),dt.entity.service, threshold\n| fieldsAdd link = concat(\"[mda]\",\"(\",$MDA,\")\")\n| fieldsAdd link = replaceString(link,\"{{SERVICE_ID}}\",dt.entity.service)\n| fieldsAdd link = replaceString(link,\"{{METRIC}}\",\"RESPONSE_TIME\")\n| fieldsAdd link = replaceString(link,\"{{FROM}}\",toString($dt_timeframe_from))\n| fieldsAdd link = replaceString(link,\"{{TO}}\",toString($dt_timeframe_to))\n| sort `Perf SLO` asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Performance Insights by Service",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "link"
                  ],
                  "id": 787543.7999999989,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"Budget\"]": 103.38068389892578,
                "[\"Name\"]": 102.20834350585938,
                "[\"Perf Budget\"]": 89,
                "[\"Perf SLO\"]": 89.33333587646484,
                "[\"Remaining_error_budget\"]": 136.03030395507812,
                "[\"SLO\"]": 74.71780395507812,
                "[\"Status\"]": 104.09375,
                "[\"dt.entity.service\"]": 75.11175537109375,
                "[\"entity.name\"]": 190.08593750000003
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "Name"
                ],
                [
                  "Perf SLO"
                ],
                [
                  "Perf Budget"
                ],
                [
                  "AVG"
                ],
                [
                  "dt.entity.service"
                ]
              ],
              "selectedColumnForRowThreshold": "threshold",
              "sortBy": {
                "columnId": "[\"Perf SLO\"]",
                "direction": "ascending"
              }
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "Perf Budget",
                "id": 5,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 0.1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "\u003e",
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
            ],
            "unitsOverrides": [
              {
                "added": 1734046759478,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "AVG",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "28": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries min = min(dt.service.request.response_time),\nmax = max(dt.service.request.response_time),\navg = avg(dt.service.request.response_time),\nmedian = median(dt.service.request.response_time),\nperc75 = percentile(dt.service.request.response_time,75)\n,perc90 = percentile(dt.service.request.response_time,90)\n,perc95 = percentile(dt.service.request.response_time,95)\n,perc99 = percentile(dt.service.request.response_time,99)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize avg = avg(avg[]), max = avg(max[]),\nmin = avg(min[]), median = avg(median[]),\nperc75 = avg(perc75[]), perc90 = avg(perc90[]),\nperc95 = avg(perc95[]), perc99 = avg(perc99[])\n, by: { timeframe, interval}\n| fieldsAdd metric1 = (min[] + max[])/2\n| fieldsAdd metric2 = (perc75[] + perc90[] + perc95[] + perc99[])/4\n| fieldsAdd metric3 = (avg[] + median[])/2\n| fieldsAdd metric = (metric1[] + metric2[] + metric3[])/3\n| fields min = arrayAvg(min), median = arrayAvg(median),\navg = arrayAvg(avg), \nperc75 = arrayAvg(perc75), perc90 = arrayAvg(perc90),\nperc95 = arrayAvg(perc95), perc99 = arrayAvg(perc99),\nmax = arrayAvg(max)\n",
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
              "columnWidths": {
                "[\"avg\"]": 93.4646987915039,
                "[\"interval\"]": 45.27430725097656,
                "[\"max\"]": 116.61515808105469,
                "[\"median\"]": 131.43576049804688,
                "[\"metric2\"]": 132.75057983398438,
                "[\"metric3\"]": 144.75057983398438,
                "[\"min\"]": 136.28761291503906,
                "[\"perc75\"]": 126.01388549804688,
                "[\"perc90\"]": 134.01388549804688,
                "[\"perc95\"]": 137.01388549804688,
                "[\"perc99\"]": 112.01388549804688,
                "[\"timeframe\",\"end\"]": 88.45428466796875,
                "[\"timeframe\",\"start\"]": 88.45428466796875
              },
              "lineWrapIds": [
                [
                  "min"
                ],
                [
                  "median"
                ],
                [
                  "avg"
                ],
                [
                  "perc75"
                ],
                [
                  "perc90"
                ],
                [
                  "perc95"
                ],
                [
                  "perc99"
                ],
                [
                  "max"
                ]
              ],
              "linewrapEnabled": true,
              "monospacedFontColumns": [
                [
                  "avg"
                ],
                [
                  "max"
                ],
                [
                  "min"
                ],
                [
                  "median"
                ],
                [
                  "perc75"
                ],
                [
                  "perc90"
                ],
                [
                  "perc95"
                ],
                [
                  "perc99"
                ]
              ],
              "rowDensity": "comfortable",
              "selectedColumnForRowThreshold": "thresholdmin"
            },
            "thresholds": [
              {
                "field": "thresholdmin",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "thresholdmedian",
                "id": 2,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "thresholdavg",
                "id": 3,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "thresholdperc75",
                "id": 4,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "thresholdperc90",
                "id": 5,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "thresholdperc95",
                "id": 6,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "thresholdperc99",
                "id": 7,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "thresholdmax",
                "id": 8,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              }
            ],
            "unitsOverrides": [
              {
                "added": 1733941491874,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "metric",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1733941499055,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "value",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "31": {
          "davis": {
            "componentState": {
              "inputData": {
                "dt.statistics.ui.anomaly_detection.AutoAdaptiveAnomalyDetectionAnalyzer": {
                  "alertCondition": "ABOVE",
                  "alertOnMissingData": false,
                  "dealertingSamples": 5,
                  "generalParameters": {
                    "logVerbosity": "INFO",
                    "resolveDimensionalQueryData": true,
                    "timeframe": {
                      "endTime": "2025-03-11T23:48:12.822Z",
                      "startTime": "2025-03-10T23:48:12.822Z"
                    }
                  },
                  "numberOfSignalFluctuations": 1,
                  "query": "timeseries {avg = avg(dt.service.request.response_time)}\n, by:{dt.entity.service}\n, filter: {if(toBoolean(\"true\"), \n    if(stringLength(\"\") \u003e 0,\n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\")), \n      else:\n        if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\"))\n      ), \n    else: \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), \"Appfabric Test\"), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), \"Appfabric Test\")\n      )\n    ), \n  else: \n    if(stringLength(\"\") \u003e 0, \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\")),\n      else: \n        if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\"))\n      ), \n    else: \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),entityName(dt.entity.service) == \"\",else:matchesPhrase(entityName(dt.entity.service), \"\")), \n      else: \n        if(toBoolean(\"false\"),entityName(dt.entity.service) == \"\",else:matchesPhrase(entityName(dt.entity.service), \"\"))\n      )\n    )\n  )\n}\n| fieldsAdd name = entityName(dt.entity.service)",
                  "slidingWindow": 5,
                  "violatingSamples": 3
                }
              },
              "selectedAnalyzerName": "dt.statistics.ui.anomaly_detection.AutoAdaptiveAnomalyDetectionAnalyzer"
            },
            "davisVisualization": {
              "isAvailable": true,
              "selectedOutputs": [
                "1112848820",
                "886519930",
                "1039399041",
                "1194693316",
                "856224669",
                "620787884",
                "-1608067782",
                "724517224",
                "311079573",
                "1859179492",
                "1781420580",
                "-1602617846",
                "-270017229",
                "1717490352",
                "605043999",
                "-2069792029",
                "1699865599",
                "-1531208183",
                "-812171667",
                "1711080058",
                "1838979663",
                "500380041",
                "-1215404862",
                "794878060",
                "-877139433",
                "608995741",
                "859955021",
                "-1280784085",
                "532647203",
                "-1684488583",
                "-1640699086",
                "-1429786988",
                "1781440141",
                "1551855039",
                "-1592667407",
                "293563444",
                "1419246682",
                "1670333511",
                "414072613",
                "119309663",
                "363024507",
                "-1208842415",
                "567906074",
                "315229465",
                "-1745684720",
                "680480560",
                "-758118413",
                "2141601342",
                "-1765821959",
                "-1778803593",
                "-1326400000",
                "-1226097255",
                "1789458622",
                "-973849942",
                "-958705998",
                "62963150",
                "-2109091309",
                "1076593879",
                "1101223119",
                "1965241637",
                "1506298235",
                "-1908304831",
                "-358252863",
                "1303266503",
                "-1768412591",
                "-80352131",
                "1314685435",
                "780749804",
                "142589561",
                "-1329927757",
                "1657044500",
                "-1975157793",
                "1028381093",
                "-2079066595",
                "109668434",
                "-1603416454",
                "-1978066005",
                "-1276497849",
                "290451908",
                "-1688162265",
                "1361026578",
                "808206824",
                "546162722",
                "-1875374191",
                "-296261742",
                "-62878163",
                "99492045",
                "-912506521",
                "-1834776329",
                "831879074",
                "36657217",
                "2057309994",
                "303849932",
                "-499233512",
                "-1949234859",
                "1234739005",
                "41323947",
                "1799628998",
                "52168071",
                "-250569415",
                "1693933166",
                "537628938",
                "1505711987",
                "542154746",
                "-1800668216",
                "2104521094",
                "-1874600475",
                "475967086",
                "-450932525",
                "1443481382",
                "-288121993",
                "-147198692"
              ]
            },
            "enabled": true
          },
          "query": "timeseries {avg = avg(dt.service.request.response_time)}\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| fieldsAdd name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Davis Auto-Baseline Performance Insights by Service",
          "type": "data",
          "visualization": "davis",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "bandChartSettings": {
                "lower": "avg",
                "time": "timeframe",
                "upper": "median"
              },
              "categoricalBarChartSettings": {
                "categoryAxis": [
                  "dt.entity.service"
                ],
                "categoryAxisLabel": "dt.entity.service",
                "categoryAxisTickLayout": "horizontal",
                "colorPaletteMode": "multi-color",
                "groupMode": "stacked",
                "layout": "horizontal",
                "scale": "absolute",
                "tooltipVariant": "single",
                "valueAxis": [
                  "interval"
                ],
                "valueAxisLabel": "interval"
              },
              "categoryOverrides": {},
              "circleChartSettings": {
                "groupingThresholdType": "relative",
                "groupingThresholdValue": 0,
                "valueType": "relative"
              },
              "colorPalette": "categorical",
              "curve": "linear",
              "fieldMapping": {
                "leftAxisValues": [
                  "avg",
                  "median"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "gap",
              "hiddenLegendFields": [],
              "leftYAxisSettings": {
                "isLabelVisible": true,
                "label": "Service request count"
              },
              "pointsDisplay": "auto",
              "truncationMode": "middle",
              "valueRepresentation": "absolute",
              "xAxisIsLabelVisible": false,
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "histogram": {
              "colorPalette": "categorical",
              "dataMappings": [
                {
                  "rangeAxis": "",
                  "valueAxis": "interval"
                }
              ],
              "displayedFields": [
                "dt.entity.service"
              ],
              "legend": "auto",
              "truncationMode": "middle",
              "variant": "single",
              "yAxis": {
                "label": "Frequency",
                "scale": "linear"
              }
            },
            "honeycomb": {
              "colorMode": "color-palette",
              "colorPalette": "categorical",
              "dataMappings": {
                "value": "dt.entity.service"
              },
              "displayedFields": [
                "dt.entity.service"
              ],
              "legend": {
                "hidden": false,
                "position": "auto"
              },
              "shape": "hexagon",
              "truncationMode": "middle"
            },
            "icon": {
              "icon": "",
              "showIcon": false
            },
            "label": {
              "showLabel": false
            },
            "recordView": {
              "fieldsWidth": 200.67
            },
            "singleValue": {
              "alignment": "center",
              "autoscale": true,
              "colorThresholdTarget": "value",
              "label": "Name",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "value",
              "sparklineSettings": {
                "lineType": "linear",
                "showTicks": true,
                "variant": "line"
              },
              "trend": {
                "downward": {
                  "Default": "var(--dt-colors-charts-apdex-good-default, #1c520a)"
                },
                "isLabelVisible": false,
                "isRelative": true,
                "isVisible": true,
                "trendType": "auto",
                "upward": {
                  "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                }
              }
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [],
              "columnWidths": {
                "[\"Budget\"]": 103.38068389892578,
                "[\"Name\"]": 195.20834350585938,
                "[\"Remaining_error_budget\"]": 136.03030395507812,
                "[\"SLO\"]": 74.71780395507812,
                "[\"Status\"]": 104.09375,
                "[\"dt.entity.service\"]": 75.11175537109375,
                "[\"entity.name\"]": 190.08593750000003
              },
              "enableSparklines": false,
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "Name"
                ],
                [
                  "Perf SLO"
                ],
                [
                  "Perf Budget"
                ],
                [
                  "AVG"
                ],
                [
                  "dt.entity.service"
                ]
              ],
              "linewrapEnabled": false,
              "monospacedFontColumns": [],
              "monospacedFontEnabled": false,
              "rowDensity": "condensed",
              "selectedColumnForRowThreshold": "threshold",
              "sortBy": {
                "columnId": "[\"Perf SLO\"]",
                "direction": "ascending"
              }
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 1,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "Perf Budget",
                "id": 5,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 0.1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "\u003e",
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
            ],
            "unitsOverrides": [
              {
                "added": 1734046759478,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "AVG",
                "suffix": "",
                "unitCategory": "time"
              }
            ],
            "valueBoundaries": {
              "max": {
                "mode": "auto"
              },
              "min": {
                "mode": "auto"
              }
            }
          }
        },
        "32": {
          "davis": {
            "componentState": {
              "inputData": {
                "dt.statistics.ui.anomaly_detection.AutoAdaptiveAnomalyDetectionAnalyzer": {
                  "alertCondition": "BELOW",
                  "alertOnMissingData": false,
                  "dealertingSamples": 5,
                  "generalParameters": {
                    "logVerbosity": "INFO",
                    "resolveDimensionalQueryData": true,
                    "timeframe": {
                      "endTime": "2025-03-11T23:48:12.824Z",
                      "startTime": "2025-03-10T23:48:12.824Z"
                    }
                  },
                  "numberOfSignalFluctuations": 1,
                  "query": "timeseries \ntotal = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service}\n, filter: {if(toBoolean(\"true\"), \n    if(stringLength(\"\") \u003e 0,\n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\")), \n      else:\n        if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\"))\n      ), \n    else: \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), \"Appfabric Test\"), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), \"Appfabric Test\")\n      )\n    ), \n  else: \n    if(stringLength(\"\") \u003e 0, \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\")),\n      else: \n        if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\"))\n      ), \n    else: \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),entityName(dt.entity.service) == \"\",else:matchesPhrase(entityName(dt.entity.service), \"\")), \n      else: \n        if(toBoolean(\"false\"),entityName(dt.entity.service) == \"\",else:matchesPhrase(entityName(dt.entity.service), \"\"))\n      )\n    )\n  )\n}\n| summarize total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval,dt.entity.service} \n//Availability SLI\n| fieldsAdd availability_good = total[]-failures[]\n| fieldsAdd availability = ((availability_good[])/total[])*(100)\n| fieldsAdd name = entityName(dt.entity.service)\n| fields name, dt.entity.service, availability, interval, timeframe",
                  "slidingWindow": 5,
                  "violatingSamples": 3
                }
              },
              "selectedAnalyzerName": "dt.statistics.ui.anomaly_detection.AutoAdaptiveAnomalyDetectionAnalyzer"
            },
            "davisVisualization": {
              "isAvailable": true,
              "selectedOutputs": [
                "1837543844"
              ]
            },
            "enabled": true
          },
          "query": "timeseries \ntotal = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval,dt.entity.service} \n//Availability SLI\n| fieldsAdd availability_good = total[]-failures[]\n| fieldsAdd availability = ((availability_good[])/total[])*(100)\n| fieldsAdd name = entityName(dt.entity.service)\n| fields name, dt.entity.service, availability, interval, timeframe",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Davis Auto-Baseline Availability Insights by Service",
          "type": "data",
          "visualization": "davis",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "categoryAxis": [
                  "name",
                  "dt.entity.service"
                ],
                "categoryAxisLabel": "name,dt.entity.service",
                "categoryAxisTickLayout": "horizontal",
                "colorPaletteMode": "multi-color",
                "groupMode": "stacked",
                "layout": "horizontal",
                "scale": "absolute",
                "tooltipVariant": "single",
                "valueAxis": [
                  "interval"
                ],
                "valueAxisLabel": "interval"
              },
              "categoryOverrides": {},
              "circleChartSettings": {
                "groupingThresholdType": "relative",
                "groupingThresholdValue": 0,
                "valueType": "relative"
              },
              "colorPalette": "categorical",
              "curve": "linear",
              "fieldMapping": {
                "leftAxisValues": [
                  "availability"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "gap",
              "hiddenLegendFields": [],
              "leftYAxisSettings": {
                "isLabelVisible": true,
                "label": "Service request count"
              },
              "pointsDisplay": "auto",
              "truncationMode": "middle",
              "valueRepresentation": "absolute",
              "xAxisIsLabelVisible": false,
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "histogram": {
              "colorPalette": "categorical",
              "dataMappings": [
                {
                  "rangeAxis": "",
                  "valueAxis": "interval"
                }
              ],
              "displayedFields": [
                "name"
              ],
              "legend": "auto",
              "truncationMode": "middle",
              "variant": "single",
              "yAxis": {
                "label": "Frequency",
                "scale": "linear"
              }
            },
            "honeycomb": {
              "colorMode": "color-palette",
              "colorPalette": "categorical",
              "dataMappings": {
                "value": "name"
              },
              "displayedFields": [
                "name",
                "dt.entity.service"
              ],
              "legend": {
                "hidden": false,
                "position": "auto"
              },
              "shape": "hexagon",
              "truncationMode": "middle"
            },
            "icon": {
              "icon": "",
              "showIcon": false
            },
            "label": {
              "showLabel": false
            },
            "recordView": {
              "fieldsWidth": 200.67
            },
            "singleValue": {
              "alignment": "center",
              "autoscale": true,
              "colorThresholdTarget": "value",
              "label": "Name",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "value",
              "sparklineSettings": {
                "lineType": "linear",
                "showTicks": true,
                "variant": "line"
              },
              "trend": {
                "downward": {
                  "Default": "var(--dt-colors-charts-apdex-good-default, #1c520a)"
                },
                "isLabelVisible": false,
                "isRelative": true,
                "isVisible": true,
                "trendType": "auto",
                "upward": {
                  "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                }
              }
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "availability"
                  ],
                  "id": 1736866459665,
                  "value": "sparkline"
                }
              ],
              "columnWidths": {
                "[\"Budget\"]": 103.38068389892578,
                "[\"Name\"]": 166.20834350585938,
                "[\"Remaining_error_budget\"]": 136.03030395507812,
                "[\"SLO\"]": 74.71780395507812,
                "[\"Status\"]": 104.09375,
                "[\"dt.entity.service\"]": 75.11175537109375,
                "[\"entity.name\"]": 190.08593750000003
              },
              "enableSparklines": false,
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "Name"
                ],
                [
                  "Avail SLO"
                ],
                [
                  "Avail Budget"
                ],
                [
                  "dt.entity.service"
                ]
              ],
              "linewrapEnabled": false,
              "monospacedFontColumns": [],
              "monospacedFontEnabled": false,
              "rowDensity": "condensed",
              "selectedColumnForRowThreshold": "threshold",
              "sortBy": {
                "columnId": "[\"Avail SLO\"]",
                "direction": "ascending"
              }
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 4,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "Avail Budget",
                "id": 6,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 0.1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "\u003e",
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
            ],
            "unitsOverrides": [
              {
                "added": 1734046759478,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "AVG",
                "suffix": "",
                "unitCategory": "time"
              }
            ],
            "valueBoundaries": {
              "max": {
                "mode": "auto"
              },
              "min": {
                "mode": "auto"
              }
            }
          }
        },
        "33": {
          "davis": {
            "componentState": {
              "inputData": {
                "dt.statistics.ui.anomaly_detection.AutoAdaptiveAnomalyDetectionAnalyzer": {
                  "alertCondition": "ABOVE",
                  "alertOnMissingData": false,
                  "dealertingSamples": 5,
                  "generalParameters": {
                    "logVerbosity": "INFO",
                    "resolveDimensionalQueryData": true,
                    "timeframe": {
                      "endTime": "2025-03-11T23:48:12.825Z",
                      "startTime": "2025-03-10T23:48:12.825Z"
                    }
                  },
                  "numberOfSignalFluctuations": 1,
                  "query": "timeseries avg = avg(dt.service.request.response_time)\n, by:{dt.entity.service,endpoint.name}\n, filter: {if(toBoolean(\"true\"), \n    if(stringLength(\"\") \u003e 0,\n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\")), \n      else:\n        if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\"))\n      ), \n    else: \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), \"Appfabric Test\"), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), \"Appfabric Test\")\n      )\n    ), \n  else: \n    if(stringLength(\"\") \u003e 0, \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\")),\n      else: \n        if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\"))\n      ), \n    else: \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),entityName(dt.entity.service) == \"\",else:matchesPhrase(entityName(dt.entity.service), \"\")), \n      else: \n        if(toBoolean(\"false\"),entityName(dt.entity.service) == \"\",else:matchesPhrase(entityName(dt.entity.service), \"\"))\n      )\n    )\n  )\n}\n| fieldsAdd name = entityName(dt.entity.service)",
                  "slidingWindow": 5,
                  "violatingSamples": 3
                }
              },
              "selectedAnalyzerName": "dt.statistics.ui.anomaly_detection.AutoAdaptiveAnomalyDetectionAnalyzer"
            },
            "davisVisualization": {
              "isAvailable": true,
              "selectedOutputs": [
                "1850082858",
                "-483892828",
                "-57791427",
                "404886298",
                "36273057",
                "2094015538",
                "-1287811868",
                "-1705393674",
                "-1273128535",
                "1205747194",
                "351147962",
                "1312240148",
                "1340406347",
                "1501588398",
                "183513823",
                "-1449853285",
                "804134911",
                "693262773",
                "-461062447",
                "442390436",
                "-1187428433",
                "-1915349451",
                "-58093476",
                "-175594382",
                "-519593241",
                "1024337313",
                "1260876273",
                "-1708995757",
                "1266402395",
                "-536222907",
                "-682757140",
                "2104517962",
                "-2020054351",
                "-969523649",
                "-839205939",
                "-1817558102",
                "-1968565820",
                "1199348407",
                "-1719778535",
                "-1005780321",
                "1348764163",
                "1450355565",
                "727287556",
                "-1004136283",
                "-1693521074",
                "-1472553170",
                "-760817781",
                "712664416",
                "-2059255867",
                "-1274162041",
                "433077854",
                "1202974621",
                "-557212960",
                "1597419892",
                "-816783252",
                "-1599652912",
                "-756033173",
                "1997017127",
                "-972784337",
                "146115865",
                "-141235965",
                "397211773",
                "-242418179",
                "278514231",
                "1318201453",
                "-529869119",
                "242344067",
                "-242448142",
                "-775756987",
                "477273547",
                "-1101732406",
                "262962207",
                "-1354327911",
                "457926945",
                "1424450252",
                "-1428550748",
                "224225491",
                "282734263",
                "1035162650",
                "-422042669",
                "413619468",
                "-338103946",
                "-978554628",
                "1439578925",
                "988748684",
                "554391313",
                "1172815985",
                "-930248297",
                "-698836985",
                "-160788100",
                "1539880061",
                "1291226356",
                "1946855186",
                "1942853702",
                "1903282921",
                "-1956303871",
                "922400467",
                "2094673368",
                "-708947593",
                "-1585476475",
                "-1368402128",
                "-1436238060",
                "-816228341",
                "1280952868",
                "1711795094",
                "-764203752",
                "-973198247",
                "122062640",
                "1696850603",
                "1349841784",
                "498824583",
                "2032851394",
                "-1614603296"
              ]
            },
            "enabled": true
          },
          "query": "timeseries avg = avg(dt.service.request.response_time)\n, by:{dt.entity.service,endpoint.name}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| fieldsAdd name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Davis Auto-Baseline Performance Insights by Endpoint",
          "type": "data",
          "visualization": "davis",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "categoryAxis": [
                  "endpoint.name",
                  "dt.entity.service",
                  "name"
                ],
                "categoryAxisLabel": "endpoint.name,dt.entity.service,name",
                "categoryAxisTickLayout": "horizontal",
                "colorPaletteMode": "multi-color",
                "groupMode": "stacked",
                "layout": "horizontal",
                "scale": "absolute",
                "tooltipVariant": "single",
                "valueAxis": [
                  "interval"
                ],
                "valueAxisLabel": "interval"
              },
              "categoryOverrides": {},
              "circleChartSettings": {
                "groupingThresholdType": "relative",
                "groupingThresholdValue": 0,
                "valueType": "relative"
              },
              "colorPalette": "categorical",
              "curve": "linear",
              "fieldMapping": {
                "leftAxisValues": [
                  "avg"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "gap",
              "hiddenLegendFields": [],
              "leftYAxisSettings": {
                "isLabelVisible": true,
                "label": "Service request count"
              },
              "pointsDisplay": "auto",
              "truncationMode": "middle",
              "valueRepresentation": "absolute",
              "xAxisIsLabelVisible": false,
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "histogram": {
              "colorPalette": "categorical",
              "dataMappings": [
                {
                  "rangeAxis": "",
                  "valueAxis": "interval"
                }
              ],
              "displayedFields": [
                "dt.entity.service"
              ],
              "legend": "auto",
              "truncationMode": "middle",
              "variant": "single",
              "yAxis": {
                "label": "Frequency",
                "scale": "linear"
              }
            },
            "honeycomb": {
              "colorMode": "color-palette",
              "colorPalette": "categorical",
              "dataMappings": {
                "value": "endpoint.name"
              },
              "displayedFields": [
                "endpoint.name",
                "dt.entity.service",
                "name"
              ],
              "legend": {
                "hidden": false,
                "position": "auto"
              },
              "shape": "hexagon",
              "truncationMode": "middle"
            },
            "icon": {
              "icon": "",
              "showIcon": false
            },
            "label": {
              "showLabel": false
            },
            "recordView": {
              "fieldsWidth": 200.67
            },
            "singleValue": {
              "alignment": "center",
              "autoscale": true,
              "colorThresholdTarget": "value",
              "label": "Name",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "value",
              "sparklineSettings": {
                "lineType": "linear",
                "showTicks": true,
                "variant": "line"
              },
              "trend": {
                "downward": {
                  "Default": "var(--dt-colors-charts-apdex-good-default, #1c520a)"
                },
                "isLabelVisible": false,
                "isRelative": true,
                "isVisible": true,
                "trendType": "auto",
                "upward": {
                  "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                }
              }
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "avg"
                  ],
                  "id": 1736866920186,
                  "value": "sparkline"
                }
              ],
              "columnWidths": {
                "[\"Endpoint\"]": 175.58334350585938,
                "[\"endpoint.name\"]": 300.4583435058594,
                "[\"entity.name\"]": 190.08593750000003
              },
              "enableSparklines": false,
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "Endpoint"
                ],
                [
                  "Perf SLO"
                ],
                [
                  "Perf Budget"
                ],
                [
                  "AVG"
                ],
                [
                  "dt.entity.service"
                ]
              ],
              "linewrapEnabled": false,
              "monospacedFontColumns": [],
              "monospacedFontEnabled": false,
              "rowDensity": "condensed",
              "selectedColumnForRowThreshold": "threshold",
              "sortBy": {
                "columnId": "[\"Perf SLO\"]",
                "direction": "ascending"
              }
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 3,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                    },
                    "comparator": "=",
                    "id": 1,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "Perf Budget",
                "id": 5,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 0.1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "\u003e",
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
            ],
            "unitsOverrides": [
              {
                "added": 1734017015396,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "AVG",
                "suffix": "",
                "unitCategory": "time"
              }
            ],
            "valueBoundaries": {
              "max": {
                "mode": "auto"
              },
              "min": {
                "mode": "auto"
              }
            }
          }
        },
        "34": {
          "davis": {
            "componentState": {
              "inputData": {
                "dt.statistics.ui.anomaly_detection.AutoAdaptiveAnomalyDetectionAnalyzer": {
                  "alertCondition": "BELOW",
                  "alertOnMissingData": false,
                  "dealertingSamples": 5,
                  "generalParameters": {
                    "logVerbosity": "INFO",
                    "resolveDimensionalQueryData": true,
                    "timeframe": {
                      "endTime": "2025-03-11T23:48:12.827Z",
                      "startTime": "2025-03-10T23:48:12.827Z"
                    }
                  },
                  "numberOfSignalFluctuations": 1,
                  "query": "timeseries \ntotal = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service,endpoint.name}\n, filter: {if(toBoolean(\"true\"), \n    if(stringLength(\"\") \u003e 0,\n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\")), \n      else:\n        if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\"))\n      ), \n    else: \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), \"Appfabric Test\"), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), \"Appfabric Test\")\n      )\n    ), \n  else: \n    if(stringLength(\"\") \u003e 0, \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\")),\n      else: \n        if(toBoolean(\"false\"),endpoint.name == \"\",else:matchesPhrase(endpoint.name, \"\"))\n      ), \n    else: \n      if(toBoolean(\"false\"), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean(\"false\"),entityName(dt.entity.service) == \"\",else:matchesPhrase(entityName(dt.entity.service), \"\")), \n      else: \n        if(toBoolean(\"false\"),entityName(dt.entity.service) == \"\",else:matchesPhrase(entityName(dt.entity.service), \"\"))\n      )\n    )\n  )\n}\n| summarize total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval,endpoint.name,dt.entity.service} \n//Availability SLI\n| fieldsAdd availability_good = total[]-failures[]\n| fieldsAdd availability = ((availability_good[])/total[])*(100)\n| fieldsAdd name = entityName(dt.entity.service)\n| fields endpoint.name, name, dt.entity.service, availability, interval, timeframe",
                  "slidingWindow": 5,
                  "violatingSamples": 3
                }
              },
              "selectedAnalyzerName": "dt.statistics.ui.anomaly_detection.AutoAdaptiveAnomalyDetectionAnalyzer"
            },
            "davisVisualization": {
              "isAvailable": true,
              "selectedOutputs": [
                "557915797",
                "-1865085861",
                "741809634",
                "1158455205",
                "1536483070",
                "193218957",
                "1891404059",
                "716564553",
                "-642905610",
                "-710758203",
                "-1049899259",
                "1100069355",
                "-1364443244",
                "650554769",
                "2067099008",
                "-1212934844",
                "700466272",
                "-2025678998",
                "-168152626",
                "938727003",
                "126796464",
                "-1712657686",
                "1001450659",
                "-1397223091",
                "1388807800",
                "-431000322",
                "-924908882",
                "817174412",
                "-1817196668",
                "625266650",
                "226200339",
                "1266664309",
                "-417734162",
                "-770298336",
                "-1546973102",
                "1896485141",
                "-781746117",
                "1185175720",
                "1545404038",
                "-618244672",
                "478013148",
                "-273238862",
                "682095355",
                "-258038150",
                "-503463439",
                "-1886492143",
                "772754004",
                "-1476035553",
                "1751941978",
                "1125066968",
                "-2136940319",
                "1130934142",
                "-1246071137",
                "-367294837",
                "-793071981",
                "-1475681361",
                "2040161396",
                "-733085384",
                "-2008564432",
                "1433990278",
                "399597532",
                "1264196002",
                "560481314",
                "245668136",
                "-2035034190",
                "-1697118242",
                "-112011172",
                "294468813",
                "330026970",
                "-1736537068",
                "-1469852939",
                "228035648",
                "-828581626",
                "436609406",
                "450943027",
                "-1520262565",
                "-304895476",
                "726484136",
                "2018803365",
                "1189835912",
                "-1655869965",
                "-1198249783",
                "-1984905213",
                "1140907250",
                "220002163",
                "498786702",
                "1800340526",
                "-16636472",
                "703092056",
                "-1584451709",
                "1689378210",
                "-71656693",
                "-1589706067",
                "-31052807",
                "-69386058",
                "503945886",
                "-1521607668",
                "1934867111",
                "-1627112984",
                "-981889382",
                "-1370811313",
                "-1152201493",
                "921000404",
                "-378457125",
                "332173993",
                "583394151",
                "-1194361530",
                "1677354063",
                "-918764748",
                "1055738119",
                "-1675188264",
                "-1430989315",
                "-1726694693"
              ]
            },
            "enabled": true
          },
          "query": "timeseries \ntotal = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service,endpoint.name}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval,endpoint.name,dt.entity.service} \n//Availability SLI\n| fieldsAdd availability_good = total[]-failures[]\n| fieldsAdd availability = ((availability_good[])/total[])*(100)\n| fieldsAdd name = entityName(dt.entity.service)\n| fields endpoint.name, name, dt.entity.service, availability, interval, timeframe",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Davis Auto-Baseline Availability Insights by Endpoint",
          "type": "data",
          "visualization": "davis",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "categoryAxis": [
                  "endpoint.name",
                  "name",
                  "dt.entity.service"
                ],
                "categoryAxisLabel": "endpoint.name,name,dt.entity.service",
                "categoryAxisTickLayout": "horizontal",
                "colorPaletteMode": "multi-color",
                "groupMode": "stacked",
                "layout": "horizontal",
                "scale": "absolute",
                "tooltipVariant": "single",
                "valueAxis": [
                  "interval"
                ],
                "valueAxisLabel": "interval"
              },
              "categoryOverrides": {},
              "circleChartSettings": {
                "groupingThresholdType": "relative",
                "groupingThresholdValue": 0,
                "valueType": "relative"
              },
              "colorPalette": "categorical",
              "curve": "linear",
              "fieldMapping": {
                "leftAxisValues": [
                  "availability"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "gap",
              "hiddenLegendFields": [],
              "leftYAxisSettings": {
                "isLabelVisible": true,
                "label": "Service request count"
              },
              "pointsDisplay": "auto",
              "truncationMode": "middle",
              "valueRepresentation": "absolute",
              "xAxisIsLabelVisible": false,
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "histogram": {
              "colorPalette": "categorical",
              "dataMappings": [
                {
                  "rangeAxis": "",
                  "valueAxis": "interval"
                }
              ],
              "displayedFields": [
                "dt.entity.service"
              ],
              "legend": "auto",
              "truncationMode": "middle",
              "variant": "single",
              "yAxis": {
                "label": "Frequency",
                "scale": "linear"
              }
            },
            "honeycomb": {
              "colorMode": "color-palette",
              "colorPalette": "categorical",
              "dataMappings": {
                "value": "endpoint.name"
              },
              "displayedFields": [
                "endpoint.name",
                "name",
                "dt.entity.service"
              ],
              "legend": {
                "hidden": false,
                "position": "auto"
              },
              "shape": "hexagon",
              "truncationMode": "middle"
            },
            "icon": {
              "icon": "",
              "showIcon": false
            },
            "label": {
              "showLabel": false
            },
            "recordView": {
              "fieldsWidth": 200.67
            },
            "singleValue": {
              "alignment": "center",
              "autoscale": true,
              "colorThresholdTarget": "value",
              "label": "Name",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "value",
              "sparklineSettings": {
                "lineType": "linear",
                "showTicks": true,
                "variant": "line"
              },
              "trend": {
                "downward": {
                  "Default": "var(--dt-colors-charts-apdex-good-default, #1c520a)"
                },
                "isLabelVisible": false,
                "isRelative": true,
                "isVisible": true,
                "trendType": "auto",
                "upward": {
                  "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                }
              }
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "availability"
                  ],
                  "id": 1736867103496,
                  "value": "sparkline"
                }
              ],
              "columnWidths": {
                "[\"Endpoint\"]": 139.58334350585938,
                "[\"endpoint.name\"]": 300.4583435058594,
                "[\"entity.name\"]": 190.08593750000003
              },
              "enableSparklines": false,
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "threshold"
                ]
              ],
              "lineWrapIds": [
                [
                  "Endpoint"
                ],
                [
                  "Avail SLO"
                ],
                [
                  "Avail Budget"
                ],
                [
                  "dt.entity.service"
                ]
              ],
              "linewrapEnabled": false,
              "monospacedFontColumns": [],
              "monospacedFontEnabled": false,
              "rowDensity": "condensed",
              "selectedColumnForRowThreshold": "threshold",
              "sortBy": {
                "columnId": "[\"Avail SLO\"]",
                "direction": "ascending"
              }
            },
            "thresholds": [
              {
                "field": "threshold",
                "id": 4,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "=",
                    "id": 0,
                    "label": "",
                    "value": 1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                    },
                    "comparator": "=",
                    "id": 2,
                    "label": "",
                    "value": 0
                  }
                ],
                "title": ""
              },
              {
                "field": "Avail Budget",
                "id": 6,
                "isEnabled": true,
                "rules": [
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                    },
                    "comparator": "≥",
                    "id": 0,
                    "label": "",
                    "value": 0.1
                  },
                  {
                    "color": {
                      "Default": "var(--dt-colors-charts-status-warning-default, #eca440)"
                    },
                    "comparator": "\u003e",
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
            ],
            "unitsOverrides": [
              {
                "added": 1734017015396,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "AVG",
                "suffix": "",
                "unitCategory": "time"
              }
            ],
            "valueBoundaries": {
              "max": {
                "mode": "auto"
              },
              "min": {
                "mode": "auto"
              }
            }
          }
        },
        "35": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg = avg(dt.service.request.response_time),\ntotal = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize avg = avg(avg[]),total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval} \n\n// Performance SLI\n| fieldsAdd high=iCollectArray(if(avg[]\u003e (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd low=iCollectArray(if(avg[]\u003c= (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd highRespTimes=iCollectArray(if(isNull(high[]),0,else:1))\n| fieldsAdd lowRespTimes=iCollectArray(if(isNull(low[]),0,else:1))\n| fieldsAdd performance_sli=100*(lowRespTimes[]/(lowRespTimes[]+highRespTimes[]))\n\n\n| summarize status = avg(performance_sli[]), by:{interval, timeframe}\n\n// Error Budget Calculation\n| fieldsAdd Error_budget = (1 - (toDouble($Target)/100))\n| fieldsAdd Error_rate_consumed = (1 - (status[]/100))\n\n| summarize budget = avg((Error_budget - Error_rate_consumed[]) * 100)\n, burn_rate =avg((100-((status[])))/(100-toDouble($Target)))\n, status = avg(status[]), by:{interval, timeframe}\n| fieldsAdd threshold = if(arrayAvg(arrayRemoveNulls(status)) \u003e= toDouble($Target),1,else:0)\n| fields status = arrayAvg(arrayRemoveNulls(status)), status_value = status\n, budget = arrayAvg(arrayRemoveNulls(budget)),budget_value=budget,burn_rate=arrayAvg(arrayRemoveNulls(burn_rate)),threshold,interval, timeframe",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Performance SLO",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "status_value",
                    "budget_value"
                  ],
                  "id": 1740162620597,
                  "value": "sparkline"
                }
              ],
              "columnWidths": {
                "[\"budget\"]": 124.51042175292969,
                "[\"status\"]": 96.50694274902344,
                "[\"status_value\"]": 116.72221374511719
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "status_value"
                ],
                [
                  "budget_value"
                ],
                [
                  "threshold"
                ],
                [
                  "interval"
                ],
                [
                  "timeframe"
                ]
              ],
              "rowDensity": "comfortable",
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
                "field": "budget",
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
        "36": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg = avg(dt.service.request.response_time),\ntotal = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize avg = avg(avg[]),total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval} \n\n//Availability SLI\n| fieldsAdd availability_good = total[]-failures[]\n| fieldsAdd availability_sli=((availability_good[])/total[])*(100)\n\n| summarize status = avg(availability_sli[]), by:{interval, timeframe}\n\n// Error Budget Calculation\n| fieldsAdd Error_budget = (1 - (toDouble($Target)/100))\n| fieldsAdd Error_rate_consumed = (1 - (status[]/100))\n\n| summarize budget = avg((Error_budget - Error_rate_consumed[]) * 100)\n, burn_rate =avg((100-((status[])))/(100-toDouble($Target)))\n, status = avg(status[]), by:{interval, timeframe}\n| fieldsAdd threshold = if(arrayAvg(arrayRemoveNulls(status)) \u003e= toDouble($Target),1,else:0)\n| fields status = arrayAvg(arrayRemoveNulls(status)), status_value = status\n, budget = arrayAvg(arrayRemoveNulls(budget)),budget_value=budget,burn_rate=arrayAvg(arrayRemoveNulls(burn_rate)),threshold,interval, timeframe",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Availability SLO",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "status_value",
                    "budget_value"
                  ],
                  "id": 1740162620732,
                  "value": "sparkline"
                }
              ],
              "columnWidths": {
                "[\"budget\"]": 143.5104217529297,
                "[\"status\"]": 105.50694274902344,
                "[\"status_value\"]": 116.72221374511719
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "status_value"
                ],
                [
                  "budget_value"
                ],
                [
                  "threshold"
                ],
                [
                  "interval"
                ],
                [
                  "timeframe"
                ]
              ],
              "rowDensity": "comfortable",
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
                "field": "budget",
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
        "37": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg = avg(dt.service.request.response_time),\ntotal = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize avg = avg(avg[]),total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval} \n\n// Performance SLI\n| fieldsAdd high=iCollectArray(if(avg[]\u003e (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd low=iCollectArray(if(avg[]\u003c= (1000 * toDouble($SLI_Threshold)), avg[]))\n| fieldsAdd highRespTimes=iCollectArray(if(isNull(high[]),0,else:1))\n| fieldsAdd lowRespTimes=iCollectArray(if(isNull(low[]),0,else:1))\n| fieldsAdd performance_sli=100*(lowRespTimes[]/(lowRespTimes[]+highRespTimes[]))\n\n//Availability SLI\n| fieldsAdd availability_good = total[]-failures[]\n| fieldsAdd availability_sli=((availability_good[])/total[])*(100)\n\n| summarize status = avg((performance_sli[]+availability_sli[])/2), by:{interval, timeframe}\n\n// Error Budget Calculation\n| fieldsAdd Error_budget = (1 - (toDouble($Target)/100))\n| fieldsAdd Error_rate_consumed = (1 - (status[]/100))\n\n| summarize budget = avg((Error_budget - Error_rate_consumed[]) * 100)\n, burn_rate =avg((100-((status[])))/(100-toDouble($Target)))\n, status = avg(status[]), by:{interval, timeframe}\n| fieldsAdd threshold = if(arrayAvg(arrayRemoveNulls(status)) \u003e= toDouble($Target),1,else:0)\n| fields status = arrayAvg(arrayRemoveNulls(status)), status_value = status\n, budget = arrayAvg(arrayRemoveNulls(budget)),budget_value=budget,burn_rate=arrayAvg(arrayRemoveNulls(burn_rate)),threshold,interval, timeframe\n// // | fields status = arrayRemoveNulls(status), interval, timeframe\n\n// | fieldsAdd value = arrayAvg(status) \n// | fields value, status, threshold, interval, timeframe",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "SLO",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "colorThresholdTarget": "background",
              "columnTypeOverrides": [
                {
                  "fields": [
                    "status_value",
                    "budget_value"
                  ],
                  "id": 1740162620497,
                  "value": "sparkline"
                }
              ],
              "columnWidths": {
                "[\"budget\"]": 169.5052032470703,
                "[\"status\"]": 135.50694274902344,
                "[\"status_value\"]": 116.72221374511719
              },
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "status_value"
                ],
                [
                  "budget_value"
                ],
                [
                  "threshold"
                ],
                [
                  "interval"
                ],
                [
                  "timeframe"
                ]
              ],
              "monospacedFontColumns": [
                [
                  "status"
                ],
                [
                  "budget"
                ]
              ],
              "rowDensity": "comfortable",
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
                "field": "budget",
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
        "38": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(endpoints = \"\"\"$Endpoints\"\"\")\n| fieldsAdd performance_dql = concat(\"timeseries total=avg(dt.service.request.response_time, default:0)\n, by: { endpoint.name }, filter: { in (endpoint.name, {\",endpoints, \"}) }\n| fieldsAdd high=iCollectArray(if(total[]\u003e (1000 * \",$SLI_Threshold,\"), total[]))\n| fieldsAdd low=iCollectArray(if(total[]\u003c= (1000 * \",$SLI_Threshold,\"), total[]))\n| fieldsAdd highRespTimes=iCollectArray(if(isNull(high[]),0,else:1))\n| fieldsAdd lowRespTimes=iCollectArray(if(isNull(low[]),0,else:1))\n| fieldsAdd sli=100*(lowRespTimes[]/(lowRespTimes[]+highRespTimes[]))\n| fieldsAdd entityName(dt.entity.service)\n| fieldsRemove total, high, low, highRespTimes, lowRespTimes\")\n| fieldsadd availability_dql = concat(\"timeseries { total=sum(dt.service.request.count) ,failures=sum(dt.service.request.failure_count) }\n  , by: { endpoint.name }\n  , filter: { in (dt.entity.service, {\", endpoints,\"}) }\n| fieldsAdd sli=(((total[]-failures[])/total[])*(100))\n| fieldsAdd entityName(dt.entity.service)\n| fieldsRemove total, failures\")\n| fields performance_dql, availability_dql",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Endpoint DQL",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "columnWidths": {
                "[\"performance_dql\"]": 391
              },
              "lineWrapIds": [
                [
                  "performance_dql"
                ],
                [
                  "availability_dql"
                ]
              ],
              "linewrapEnabled": true
            },
            "thresholds": []
          }
        },
        "39": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(services = \"\"\"$Services\"\"\")\n| fieldsAdd performance_dql = concat(\"timeseries total=avg(dt.service.request.response_time, default:0)\n, by: { dt.entity.service }, filter: { in (dt.entity.service, {\",services, \"}) }\n| fieldsAdd high=iCollectArray(if(total[]\u003e (1000 * \",$SLI_Threshold,\"), total[]))\n| fieldsAdd low=iCollectArray(if(total[]\u003c= (1000 * \",$SLI_Threshold,\"), total[]))\n| fieldsAdd highRespTimes=iCollectArray(if(isNull(high[]),0,else:1))\n| fieldsAdd lowRespTimes=iCollectArray(if(isNull(low[]),0,else:1))\n| fieldsAdd sli=100*(lowRespTimes[]/(lowRespTimes[]+highRespTimes[]))\n| fieldsAdd entityName(dt.entity.service)\n| fieldsRemove total, high, low, highRespTimes, lowRespTimes\")\n| fieldsadd availability_dql = concat(\"timeseries { total=sum(dt.service.request.count) ,failures=sum(dt.service.request.failure_count) }\n  , by: { dt.entity.service }\n  , filter: { in (dt.entity.service, {\", services,\"}) }\n| fieldsAdd sli=(((total[]-failures[])/total[])*(100))\n| fieldsAdd entityName(dt.entity.service)\n| fieldsRemove total, failures\")\n| fields performance_dql, availability_dql",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Service DQL",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "columnWidths": {
                "[\"performance_dql\"]": 398
              },
              "lineWrapIds": [
                [
                  "performance_dql"
                ],
                [
                  "availability_dql"
                ]
              ],
              "linewrapEnabled": true
            },
            "thresholds": []
          }
        },
        "7": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries total = sum(dt.service.request.count)\n,failures=sum(dt.service.request.failure_count)\n, by:{dt.entity.service}\n, filter: {if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),endpoint.name == $Endpoint,else:matchesPhrase(endpoint.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| summarize total = sum(total[]), failures = sum(failures[])\n,by:{timeframe,interval} \n| summarize good = sum(total[]-failures[]), by: { timeframe, interval}\n| fieldsAdd value = arraySum(good)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Successful",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Name",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "value",
              "sparklineSettings": {
                "record": "good",
                "showTicks": true
              },
              "trend": {
                "downward": {
                  "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                },
                "isVisible": true,
                "upward": {
                  "Default": "var(--dt-colors-charts-categorical-color-09-default, #649438)"
                }
              }
            },
            "thresholds": [],
            "unitsOverrides": []
          }
        }
      },
      "variables": [
        {
          "input": "fetch dt.entity.service\n| fields managementZones\n| expand managementZones\n| dedup managementZones",
          "key": "App",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "input": "true,false",
          "key": "MZ_Override",
          "multiple": false,
          "type": "csv",
          "version": 2,
          "visible": true
        },
        {
          "key": "Service",
          "type": "text",
          "version": 2,
          "visible": true
        },
        {
          "key": "Endpoint",
          "type": "text",
          "version": 2,
          "visible": true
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
          "defaultValue": "false",
          "input": "true,false",
          "key": "Entrypoint",
          "multiple": false,
          "type": "csv",
          "version": 2,
          "visible": true
        },
        {
          "input": "data record(link=\"https://{{TENANT}}.apps.dynatrace.com/ui/apps/dynatrace.classic.mda/ui/services/{{SERVICE_ID}}/mda?metric={{METRIC}}\u0026dimension=%7BRequest%3AName%7D\u0026gtf={{FROM}}+to+{{TO}}\")\n| fields link = replaceString(link,\"{{TENANT}}\",$Tenant)",
          "key": "MDA",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "input": "fetch dt.system.events \n| fields dt.system.environment \n| limit 1",
          "key": "Tenant",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "defaultValue": "false",
          "input": "true,false",
          "key": "ExactMatch",
          "multiple": false,
          "type": "csv",
          "version": 2,
          "visible": true
        },
        {
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch dt.entity.service_method\n| filter isNotNull(belongs_to[`dt.entity.service`])\n| fields id, entity.name, dt.entity.service = belongs_to[`dt.entity.service`]\n| filter {\n  if(toBoolean($MZ_Override), \n    if(stringLength($Endpoint) \u003e 0,\n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entity.name == $Endpoint,else:matchesPhrase(entity.name, $Endpoint)), \n      else:\n        if(toBoolean($ExactMatch),entity.name == $Endpoint,else:matchesPhrase(entity.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(entityAttr(dt.entity.service, \"managementZones\"), $App), \n      else: \n        in(entityAttr(dt.entity.service, \"managementZones\"), $App)\n      )\n    ), \n  else: \n    if(stringLength($Endpoint) \u003e 0, \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entity.name == $Endpoint,else:matchesPhrase(entity.name, $Endpoint)),\n      else: \n        if(toBoolean($ExactMatch),entity.name == $Endpoint,else:matchesPhrase(entity.name, $Endpoint))\n      ), \n    else: \n      if(toBoolean($Entrypoint), \n        isNull(entityAttr(dt.entity.service, \"called_by\")) \n        and isNotNull(entityAttr(dt.entity.service, \"calls\")) \n        and isNull(entityAttr(dt.entity.service, \"databaseHostNames\")) \n        and not(in(entityAttr(dt.entity.service, \"serviceType\"), \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service)), \n      else: \n        if(toBoolean($ExactMatch),entityName(dt.entity.service) == $Service,else:matchesPhrase(entityName(dt.entity.service), $Service))\n      )\n    )\n  )\n}\n| fields entity.name",
          "key": "Endpoints",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch dt.entity.service\n| filter {\n  if(toBoolean($MZ_Override), \n      if(toBoolean($Entrypoint), \n        isNull(called_by)\n        and isNotNull(calls)\n        and isNull(databaseHostNames) \n        and not(in(serviceType, \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and in(managementZones, $App), \n      else: \n        in(managementZones, $App)\n      ), \n  else: \n      if(toBoolean($Entrypoint), \n        isNull(called_by) \n        and isNotNull(calls)\n        and isNull(databaseHostNames) \n        and not(in(serviceType, \"RMI_SERVICE\",\"BACKGROUND_ACTIVITY\", \"QUEUE_LISTENER_SERVICE\", \"RPC_SERVICE\")) \n        and if(toBoolean($ExactMatch),entity.name == $Service,else:matchesPhrase(entity.name, $Service)), \n      else: \n        if(toBoolean($ExactMatch),entity.name == $Service,else:matchesPhrase(entity.name, $Service))\n      )\n  )\n}\n| fields id",
          "key": "Services",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        }
      ],
      "version": 21
    })
  custom_id = "monaco-2c7db768-d1eb-3f60-9655-ce79326876a7"
  # private = false
}
