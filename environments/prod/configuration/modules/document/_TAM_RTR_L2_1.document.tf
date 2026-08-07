# ID ea49657d-bdc2-4c8e-84d1-5f337300168e
resource "dynatrace_document" "_TAM_RTR_L2_1" {
  name      = "[TAM] RTR L2"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "1": {
          "h": 4,
          "w": 4,
          "x": 8,
          "y": 2
        },
        "12": {
          "h": 3,
          "w": 6,
          "x": 0,
          "y": 44
        },
        "13": {
          "h": 3,
          "w": 6,
          "x": 6,
          "y": 44
        },
        "14": {
          "h": 3,
          "w": 6,
          "x": 18,
          "y": 44
        },
        "15": {
          "h": 3,
          "w": 6,
          "x": 12,
          "y": 44
        },
        "17": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 43
        },
        "21": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 49
        },
        "26": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 14
        },
        "29": {
          "h": 4,
          "w": 4,
          "x": 0,
          "y": 2
        },
        "32": {
          "h": 4,
          "w": 8,
          "x": 8,
          "y": 22
        },
        "33": {
          "h": 4,
          "w": 8,
          "x": 16,
          "y": 22
        },
        "35": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 31
        },
        "36": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 39
        },
        "46": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 21
        },
        "47": {
          "h": 1,
          "w": 12,
          "x": 0,
          "y": 26
        },
        "48": {
          "h": 1,
          "w": 12,
          "x": 12,
          "y": 26
        },
        "49": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 31
        },
        "5": {
          "h": 4,
          "w": 4,
          "x": 16,
          "y": 2
        },
        "50": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 39
        },
        "52": {
          "h": 4,
          "w": 4,
          "x": 20,
          "y": 2
        },
        "53": {
          "h": 2,
          "w": 6,
          "x": 6,
          "y": 47
        },
        "54": {
          "h": 4,
          "w": 4,
          "x": 12,
          "y": 2
        },
        "56": {
          "h": 2,
          "w": 6,
          "x": 0,
          "y": 47
        },
        "57": {
          "h": 2,
          "w": 6,
          "x": 18,
          "y": 47
        },
        "58": {
          "h": 2,
          "w": 10,
          "x": 14,
          "y": 0
        },
        "59": {
          "h": 4,
          "w": 4,
          "x": 0,
          "y": 6
        },
        "60": {
          "h": 4,
          "w": 4,
          "x": 8,
          "y": 6
        },
        "61": {
          "h": 4,
          "w": 4,
          "x": 12,
          "y": 6
        },
        "62": {
          "h": 4,
          "w": 4,
          "x": 16,
          "y": 6
        },
        "63": {
          "h": 4,
          "w": 4,
          "x": 20,
          "y": 6
        },
        "64": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 27
        },
        "65": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 27
        },
        "67": {
          "h": 2,
          "w": 6,
          "x": 12,
          "y": 47
        },
        "68": {
          "h": 2,
          "w": 7,
          "x": 0,
          "y": 0
        },
        "69": {
          "h": 2,
          "w": 7,
          "x": 7,
          "y": 0
        },
        "7": {
          "h": 9,
          "w": 24,
          "x": 0,
          "y": 50
        },
        "75": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 15
        },
        "77": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 27
        },
        "78": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 27
        },
        "79": {
          "h": 4,
          "w": 4,
          "x": 4,
          "y": 2
        },
        "80": {
          "h": 4,
          "w": 4,
          "x": 4,
          "y": 6
        },
        "83": {
          "h": 4,
          "w": 8,
          "x": 0,
          "y": 22
        },
        "84": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 35
        },
        "85": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 35
        },
        "86": {
          "h": 7,
          "w": 24,
          "x": 0,
          "y": 66
        },
        "87": {
          "h": 7,
          "w": 24,
          "x": 0,
          "y": 59
        },
        "88": {
          "h": 4,
          "w": 24,
          "x": 0,
          "y": 10
        }
      },
      "settings": {},
      "tiles": {
        "1": {
          "davis": {
            "componentState": {
              "analyzerHints": {
                "dt.statistics.ui.anomaly_detection.StaticThresholdAnomalyDetectionAnalyzer": {
                  "unit": {
                    "baseUnit": "microsecond",
                    "unitCategory": "time"
                  }
                }
              },
              "inputData": {
                "dt.statistics.ui.anomaly_detection.StaticThresholdAnomalyDetectionAnalyzer": {
                  "alertCondition": "ABOVE",
                  "alertOnMissingData": false,
                  "dealertingSamples": 2,
                  "generalParameters": {
                    "logVerbosity": "INFO",
                    "resolveDimensionalQueryData": true,
                    "timeframe": {
                      "endTime": "2025-10-07T15:04:00.000Z",
                      "startTime": "2025-10-06T15:04:00.000Z"
                    }
                  },
                  "query": "timeseries { duration = avg(dt.service.request.response_time, default:0), interval:1m }, filter: { in(dt.entity.service, \"SERVICE-3E6D2BA73BFACC73\") }, by: { dt.entity.service }\n| fieldsAdd entity.name = entityName(dt.entity.service)",
                  "slidingWindow": 2,
                  "threshold": 500000,
                  "violatingSamples": 1
                }
              },
              "selectedAnalyzerName": "dt.statistics.ui.anomaly_detection.StaticThresholdAnomalyDetectionAnalyzer"
            },
            "davisVisualization": {
              "isAvailable": true,
              "settings": {
                "visibleSections": "VISUALIZATION"
              }
            },
            "enabled": false
          },
          "query": "timeseries { duration = avg(dt.service.request.response_time, default:0), interval:1m }, filter: { in(dt.entity.service, $CriticalServiceIDs) }, by: { dt.entity.service, k8s.cluster.name }\n| fieldsAdd entity.name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Average Response Time",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "duration"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Service request count • Service failure count"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "coloring": {
              "thresholdRules": [
                {
                  "color": "var(--dt-colors-charts-status-critical-default, #c62239)",
                  "colorMode": "single-color",
                  "max": null,
                  "min": 400000,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                },
                {
                  "color": "var(--dt-colors-charts-status-ideal-default, #2f6862)",
                  "colorMode": "single-color",
                  "max": 400000,
                  "min": null,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                }
              ]
            },
            "dataMapping": {
              "displayedFields": [
                "entity.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1759850564532,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "duration",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "12": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster], belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], $TeamNamespaceIDs) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_POD\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter (endsWith(ns.entity.name, \"app-edb\"))\n  or endsWith(ns.entity.name, \"app-edb-ods\")\n  or endsWith(ns.entity.name, \"app-edb-oltp\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category\n| fieldsAdd severityValue = if(severityLevel == \"AVAILABILITY\", 1, \n  else: if(severityLevel == \"ERROR\", 2, \n    else: if(severityLevel == \"SLOWDOWN\", 3, \n      else: if(severityLevel == \"RESOURCE_CONTENTION\", 4, \n        else: if(severityLevel == \"CUSTOM_ALERT\", 5,\n          else: 0\n        )\n      )\n    )\n  )\n), severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "EDB",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-color-09-default, #649438)"
                  },
                  "field": "severityLevel",
                  "value": "NONE"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "field": "severityLevel",
                  "value": "AVAILABILITY"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "field": "severityLevel",
                  "value": "ERROR"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "field": "severityLevel",
                  "value": "SLOWDOWN"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "field": "severityLevel",
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "field": "severityLevel",
                  "value": "CUSTOM_ALERT"
                }
              ]
            },
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-color-09-default, #649438)"
                  },
                  "comparator": "=",
                  "id": 5324622.799999952,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 5327826,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 5333002.899999976,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 5337069.899999976,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 5341052,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 5347167.899999976,
                  "value": "CUSTOM_ALERT"
                }
              ],
              "dataMappings": {
                "value": "severityLevel"
              },
              "displayedFields": [
                "name",
                "cluster"
              ],
              "truncationMode": "middle"
            }
          }
        },
        "13": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], array($TeamNamespaceIDs)) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_STATEFUL_SET\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"cockroach\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category\n| fieldsAdd severityValue = if(severityLevel == \"AVAILABILITY\", 1, \n  else: if(severityLevel == \"ERROR\", 2, \n    else: if(severityLevel == \"SLOWDOWN\", 3, \n      else: if(severityLevel == \"RESOURCE_CONTENTION\", 4, \n        else: if(severityLevel == \"CUSTOM_ALERT\", 5,\n          else: 0\n        )\n      )\n    )\n  )\n), severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "CDB",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-color-09-default, #649438)"
                  },
                  "field": "severityLevel",
                  "value": "NONE"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "field": "severityLevel",
                  "value": "AVAILABILITY"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "field": "severityLevel",
                  "value": "ERROR"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "field": "severityLevel",
                  "value": "SLOWDOWN"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "field": "severityLevel",
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "field": "severityLevel",
                  "value": "CUSTOM_ALERT"
                }
              ]
            },
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-color-09-default, #649438)"
                  },
                  "comparator": "=",
                  "id": 5406434.899999976,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 5410071.799999952,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 5415318,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 5418335.899999976,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 5422099.799999952,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 5427884.899999976,
                  "value": "CUSTOM_ALERT"
                }
              ],
              "dataMappings": {
                "value": "severityLevel"
              },
              "displayedFields": [
                "name",
                "cluster"
              ],
              "truncationMode": "middle"
            }
          }
        },
        "14": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], array($TeamNamespaceIDs)) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_STATEFUL_SET\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter endsWith(ns.entity.name, \"amq\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category\n| fieldsAdd severityValue = if(severityLevel == \"AVAILABILITY\", 1, \n  else: if(severityLevel == \"ERROR\", 2, \n    else: if(severityLevel == \"SLOWDOWN\", 3, \n      else: if(severityLevel == \"RESOURCE_CONTENTION\", 4, \n        else: if(severityLevel == \"CUSTOM_ALERT\", 5,\n          else: 0\n        )\n      )\n    )\n  )\n), severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "AMQ",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-color-09-default, #649438)"
                  },
                  "field": "severityLevel",
                  "value": "NONE"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "field": "severityLevel",
                  "value": "AVAILABILITY"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "field": "severityLevel",
                  "value": "ERROR"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "field": "severityLevel",
                  "value": "SLOWDOWN"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "field": "severityLevel",
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "field": "severityLevel",
                  "value": "CUSTOM_ALERT"
                }
              ]
            },
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-color-09-default, #649438)"
                  },
                  "comparator": "=",
                  "id": 5561015.699999988,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 5564574.699999988,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 5569559.899999976,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 5572121.799999952,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 5577097.799999952,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 5582735.799999952,
                  "value": "CUSTOM_ALERT"
                }
              ],
              "dataMappings": {
                "value": "severityLevel"
              },
              "displayedFields": [
                "name",
                "cluster"
              ],
              "truncationMode": "middle"
            }
          }
        },
        "15": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], array($TeamNamespaceIDs)) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_DEPLOYMENT\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"kong\") and not(contains(ns.entity.name, \"edb\"))\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category\n| fieldsAdd severityValue = if(severityLevel == \"AVAILABILITY\", 1, \n  else: if(severityLevel == \"ERROR\", 2, \n    else: if(severityLevel == \"SLOWDOWN\", 3, \n      else: if(severityLevel == \"RESOURCE_CONTENTION\", 4, \n        else: if(severityLevel == \"CUSTOM_ALERT\", 5,\n          else: 0\n        )\n      )\n    )\n  )\n), severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Kong",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-color-09-default, #649438)"
                  },
                  "field": "severityLevel",
                  "value": "NONE"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "field": "severityLevel",
                  "value": "AVAILABILITY"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "field": "severityLevel",
                  "value": "ERROR"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "field": "severityLevel",
                  "value": "SLOWDOWN"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "field": "severityLevel",
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "field": "severityLevel",
                  "value": "CUSTOM_ALERT"
                }
              ]
            },
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-color-09-default, #649438)"
                  },
                  "comparator": "=",
                  "id": 5482178.799999952,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 5486147.299999952,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 5490591.799999952,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 5493309.799999952,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 5498264.299999952,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 5505208.799999952,
                  "value": "CUSTOM_ALERT"
                }
              ],
              "dataMappings": {
                "value": "severityLevel"
              },
              "displayedFields": [
                "name",
                "cluster"
              ],
              "truncationMode": "middle"
            }
          }
        },
        "17": {
          "content": "# Middleware and Database",
          "type": "markdown"
        },
        "21": {
          "content": "# Alerts \n\n\n",
          "type": "markdown"
        },
        "26": {
          "content": "# Request Endpoints",
          "type": "markdown"
        },
        "29": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n\n// filter specific service\n| filter in(dt.entity.service, $CriticalServiceIDs)\n\n// filter only for request root spans\n| filter request.is_root_span == true\n\n// calculate multiplicity factor for every span, to for extrapolations\n| fieldsAdd sampling.probability = (power(2, 56) - coalesce(sampling.threshold, 0)) * power(2, -56)\n| fieldsAdd sampling.multiplicity = 1/sampling.probability\n| fieldsAdd multiplicity = coalesce(sampling.multiplicity, 1)\n                         * coalesce(aggregation.count, 1)\n                         * dt.system.sampling_ratio\n\n| makeTimeseries { requests=sum(multiplicity) },by: { dt.entity.service, k8s.cluster.name }, interval:1m\n| fieldsAdd service.name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Requests",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "requests"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Service request count • Service failure count"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "service.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": []
          }
        },
        "32": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { sum(dt.runtime.jvm.gc.collection_time), value.A = avg(dt.runtime.jvm.gc.collection_time, scalar: true) }, by: { k8s.pod.name, k8s.cluster.name }, filter: { matchesValue(dt.entity.process_group, { $ProcessGroupIDs }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "k8s.pod.name",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "dt.entity.process_group in ($ProcessGroupIDs) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "sum",
                  "key": "dt.runtime.jvm.gc.collection_time"
                }
              }
            ],
            "version": 20
          },
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "JVM GC Time Spent",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "unitsOverrides": []
          }
        },
        "33": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { max(dt.runtime.jvm.threads.count), value.A = avg(dt.runtime.jvm.threads.count, scalar: true) }, by: { k8s.pod.name, k8s.cluster.name }, filter: { matchesValue(dt.entity.process_group, { $ProcessGroupIDs }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "k8s.pod.name",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "dt.entity.process_group in ($ProcessGroupIDs) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "max",
                  "key": "dt.runtime.jvm.threads.count"
                }
              }
            ],
            "version": 20
          },
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "JVM Thread Count",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "unitsOverrides": []
          }
        },
        "35": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries result = sum(dt.kubernetes.container.cpu_usage, rollup:avg), nonempty:true, by:{dt.entity.cloud_application_instance, k8s.cluster.name}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - CPU usage\"\n// | append[timeseries result = sum(dt.kubernetes.container.cpu_throttled, default:0, rollup:avg), nonempty:true, by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - CPU throttled\"]\n// | append[timeseries result = sum(dt.kubernetes.container.requests_cpu, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - CPU requests\"]\n// | append[timeseries result = sum(dt.kubernetes.container.limits_cpu, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"CPU limits\"]\n| fieldsAdd pod.name = entityName(dt.entity.cloud_application_instance)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "CPU Usage",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "result"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "CPU"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "pod.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1747343787670,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "cpu_usage_percent",
                "suffix": "",
                "unitCategory": "percentage"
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
          "query": "timeseries result=sum(dt.kubernetes.container.memory_working_set, rollup:avg), nonempty:true, by:{dt.entity.cloud_application_instance, k8s.cluster.name}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - working set memory\"\n// | append[timeseries result=sum(dt.kubernetes.container.requests_memory, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - memory requests\"]\n// | append[timeseries result=sum(dt.kubernetes.container.limits_memory, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods)  | fieldsAdd metricName = \"Kubernetes: Container - memory limits\"]\n| fieldsAdd pod.name = entityName(dt.entity.cloud_application_instance)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Memory Usage",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "result"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "CPU"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "pod.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1747343787670,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "cpu_usage_percent",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "46": {
          "content": "# JVM",
          "type": "markdown"
        },
        "47": {
          "content": "# Infrastructure - Pod",
          "type": "markdown"
        },
        "48": {
          "content": "# Infrastructure - Node",
          "type": "markdown"
        },
        "49": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries result = sum(dt.kubernetes.container.cpu_usage, default:0, rollup:avg), nonempty:true, by:{dt.entity.kubernetes_node, k8s.cluster.name}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Container - CPU usage\"\n// | append[timeseries result = sum(dt.kubernetes.container.cpu_throttled, default:0, rollup:avg), nonempty:true, by:{dt.entity.kubernetes_node}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Container - CPU throttled\"]\n// | append[timeseries result = sum(dt.kubernetes.container.requests_cpu, rollup:avg), by:{dt.entity.kubernetes_node}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Container - CPU requests\"]\n// | append[timeseries result = sum(dt.kubernetes.container.limits_cpu, rollup:avg), by:{dt.entity.kubernetes_node}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"CPU limits\"]\n// | append[timeseries result = sum(dt.kubernetes.node.cpu_allocatable, rollup:avg), by:{dt.entity.kubernetes_node}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Node - CPU allocatable\"]\n| fieldsAdd node.name = entityName(dt.entity.kubernetes_node)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "CPU Usage",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "result"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "CPU"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "node.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1747343787670,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "cpu_usage_percent",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "5": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { Failed = sum(dt.service.request.failure_count, default:0), interval:1m }, filter: in(dt.entity.service, $CriticalServiceIDs) and http.response.status_code \u003e= 500, by: { dt.entity.service, k8s.cluster.name }\n| fieldsAdd entity.name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Errors",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "Failed"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Service request count • Service failure count"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "entity.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1745950196937,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Availability",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "50": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries result=sum(dt.kubernetes.container.memory_working_set, default:0, rollup:avg), nonempty:true, by:{dt.entity.kubernetes_node, k8s.cluster.name}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Container - working set memory\"\n// | append[timeseries result=sum(dt.kubernetes.container.requests_memory, rollup:avg), by:{dt.entity.kubernetes_node}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Container - memory requests\"]\n// | append[timeseries result=sum(dt.kubernetes.container.limits_memory, rollup:avg), by:{dt.entity.kubernetes_node}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Container - memory limits\"]\n// | append[timeseries result = sum(dt.kubernetes.node.memory_allocatable, rollup:avg), by:{dt.entity.kubernetes_node}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Node - memory allocatable\"]\n| fieldsAdd node.name = entityName(dt.entity.kubernetes_node)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Memory Usage",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "result"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Memory"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "node.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1747344010589,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "memory_usage_percent",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "52": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch logs\n| filter matchesValue(dt.entity.process_group, $ProcessGroupIDs) and \n  (contains(content, \"exception\", caseSensitive:false) or\n  loglevel == \"ERROR\" or\n  loglevel == \"WARN\" or \n  contains(content, \"stackTrace\", caseSensitive:false))\n| fieldsAdd parse(content, \"\"\"DATA 'stackTrace\\\":' DQS:stackTrace\"\"\")\n| fields timestamp, content, loglevel, dt.entity.process_group, stackTrace, dt.process_group.detected_name, k8s.cluster.name\n| makeTimeseries {exception = countIf(contains(content, \"exception\", caseSensitive:false), default:0), warn = countIf(loglevel == \"WARN\", default:0), error = countIf(loglevel == \"ERROR\", default:0), stacktrace = countIf(stringLength(stackTrace) != 0, default:0)}, by: { dt.process_group.detected_name, k8s.cluster.name }\n// | lookup [\n//   fetch dt.entity.service\n//   | fieldsAdd cluster = clustered_by[dt.entity.kubernetes_cluster], namespace = belongs_to[dt.entity.cloud_application_namespace], workload = belongs_to[dt.entity.cloud_application], process_group = runs_on[dt.entity.process_group]\n//   | filter matchesValue(cluster, $ClusterIDs) and matchesValue(namespace, $CriticalServiceNamespaceIDs) and matchesValue(workload, $WorkloadID)\n// ], sourceField:dt.entity.process_group, lookupField:process_group, fields:entity.name",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Log Insights",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "exception",
                  "warn",
                  "error",
                  "stacktrace"
                ],
                "timestamp": "timeframe"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "error",
                "exception",
                "stacktrace",
                "warn",
                "dt.process_group.detected_name"
              ]
            }
          }
        },
        "53": {
          "content": "#### CockroachDB Dashboard\n\n[Drilldown Link](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/bf82c06e-ae13-4b24-9532-dafce678ee59#from=$dt_timeframe_from\u0026to=$dt_timeframe_to\u0026vfilter_OnPremOrCloud=$OnPremOrCloud\u0026vfilter_Environment=$Environment\u0026vfilter_Team=$TeamForLinks\u0026vfilter_DataCenter=$DataCenter)",
          "type": "markdown"
        },
        "54": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { duration = percentile(dt.service.request.response_time, 99.9, default:0), interval:1m }, filter: { in(dt.entity.service, $CriticalServiceIDs) }, by: { dt.entity.service, k8s.cluster.name }\n| fieldsAdd entity.name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "99.9th Percentile Response Time",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "duration"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Service request count • Service failure count"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "coloring": {
              "thresholdRules": [
                {
                  "color": "var(--dt-colors-charts-status-critical-default, #c62239)",
                  "colorMode": "single-color",
                  "max": null,
                  "min": 500000,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                },
                {
                  "color": "var(--dt-colors-charts-status-ideal-default, #2f6862)",
                  "colorMode": "single-color",
                  "max": 500000,
                  "min": null,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                }
              ]
            },
            "dataMapping": {
              "displayedFields": [
                "entity.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": []
          }
        },
        "56": {
          "content": "#### EnterpriseDB Dashboard\n\n[Drilldown Link](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/89353072-95a9-4ee5-925f-6ae49dbd3a1c#from=$dt_timeframe_from\u0026to=$dt_timeframe_to\u0026vfilter_OnPremOrCloud=$OnPremOrCloud\u0026vfilter_Environment=$Environment\u0026vfilter_Team=$TeamForLinks\u0026vfilter_DataCenter=$DataCenter)",
          "type": "markdown"
        },
        "57": {
          "content": "#### ActiveMQ Dashboard\n\n[Drilldown Link](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/65c33e72-7984-4055-a3e9-fb763644cb5a#from=$dt_timeframe_from\u0026to=$dt_timeframe_to\u0026vfilter_OnPremOrCloud=$OnPremOrCloud\u0026vfilter_Environment=$Environment\u0026vfilter_Team=$TeamForLinks\u0026vfilter_DataCenter=$DataCenter)",
          "type": "markdown"
        },
        "58": {
          "content": "### Helpful Links\n\n[Error Logs]($LINK_ErrorLogs)\n[Warn Logs]($LINK_WarnLogs)\n[Exception Logs]($LINK_ExceptionLogs)\n[StackTrace Logs]($LINK_StacktraceLogs)",
          "type": "markdown"
        },
        "59": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter in(dt.entity.service, $CriticalServiceIDs)\n| filter request.is_root_span == true\n| makeTimeseries { requests=count() }, interval:1m, by:{k8s.pod.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Requests by Pod",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "dataMapping": {
              "displayedFields": [
                "k8s.pod.name",
                "k8s.cluster.name",
                "service.name"
              ]
            },
            "unitsOverrides": []
          }
        },
        "60": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter in(dt.entity.service, $CriticalServiceIDs)\n| filter request.is_root_span == true\n| makeTimeseries { avg_response_time = avg(duration, default:0) }, interval:1m, by:{k8s.pod.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Average Response Time by Pod",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "coloring": {
              "thresholdRules": [
                {
                  "color": "var(--dt-colors-charts-status-critical-default, #c62239)",
                  "colorMode": "single-color",
                  "max": null,
                  "min": 500000000,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                },
                {
                  "color": "var(--dt-colors-charts-status-ideal-default, #2f6862)",
                  "colorMode": "single-color",
                  "max": 500000000,
                  "min": null,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                }
              ]
            },
            "dataMapping": {
              "displayedFields": [
                "k8s.pod.name",
                "k8s.cluster.name",
                "service.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1753282506904,
                "baseUnit": "nanosecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg_response_time",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "61": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter in(dt.entity.service, $CriticalServiceIDs)\n| filter request.is_root_span == true\n| makeTimeseries { avg_response_time = percentile(duration, 99.9, default:0) }, interval:1m, by:{k8s.pod.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "99.9th Percentile Response Time by Pod",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "coloring": {
              "thresholdRules": [
                {
                  "color": "var(--dt-colors-charts-status-critical-default, #c62239)",
                  "colorMode": "single-color",
                  "max": null,
                  "min": 500000000,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                },
                {
                  "color": "var(--dt-colors-charts-status-ideal-default, #2f6862)",
                  "colorMode": "single-color",
                  "max": 500000000,
                  "min": null,
                  "mode": "range",
                  "position": "left",
                  "strokeOnly": false
                }
              ]
            },
            "dataMapping": {
              "displayedFields": [
                "k8s.pod.name",
                "k8s.cluster.name",
                "service.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1753282506904,
                "baseUnit": "nanosecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg_response_time",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "62": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter in(dt.entity.service, $CriticalServiceIDs)\n| filter request.is_root_span == true and span.status_code == \"error\" and (isNotNull(http.response.status_code) and http.response.status_code \u003e= 500)\n| makeTimeseries { requests=count(default: 0) }, interval:1m, by:{k8s.pod.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Errors by Pod",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "unitsOverrides": []
          }
        },
        "63": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch logs\n| filter matchesValue(dt.entity.process_group, $ProcessGroupIDs) and \n  (contains(content, \"exception\", caseSensitive:false) or\n  loglevel == \"ERROR\" or\n  loglevel == \"WARN\" or \n  contains(content, \"stackTrace\", caseSensitive:false))\n| fieldsAdd parse(content, \"\"\"DATA 'stackTrace\\\":' DQS:stackTrace\"\"\")\n| fields timestamp, content, loglevel, k8s.pod.name, stackTrace, k8s.cluster.name\n| makeTimeseries {exception = countIf(contains(content, \"exception\", caseSensitive:false), default:0), warn = countIf(loglevel == \"WARN\", default:0), error = countIf(loglevel == \"ERROR\", default:0), stacktrace = countIf(stringLength(stackTrace) != 0, default:0)}, by: { k8s.pod.name, k8s.cluster.name }",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Log Insights by Pod",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "64": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(dt.kubernetes.pods, rollup:sum, rate:1m), by: { k8s.workload.name, k8s.cluster.name }, filter: in(dt.entity.cloud_application, $WorkloadID) and pod_phase == \"Running\", nonempty:true",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "# of Running Pods",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "leftYAxisSettings": {
                "label": "Kubernetes: Pod count"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "unitsOverrides": []
          }
        },
        "65": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(dt.kubernetes.containers, rollup:sum, rate:1m), by: { k8s.pod.name, k8s.cluster.name }, filter: in(dt.entity.cloud_application, $WorkloadID) and container_state == \"running\", nonempty:true",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "# of Running Containers",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "leftYAxisSettings": {
                "label": "Kubernetes: Pod count"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "unitsOverrides": []
          }
        },
        "67": {
          "content": "#### Kong Dashboard\n\n[Drilldown Link](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/9152e138-0838-4432-b15c-9f30d2604a82#from=$dt_timeframe_from\u0026to=$dt_timeframe_to\u0026vfilter_OnPremOrCloud=$OnPremOrCloud\u0026vfilter_Environment=$Environment\u0026vfilter_Team=$TeamForLinks\u0026vfilter_DataCenter=$DataCenter)",
          "type": "markdown"
        },
        "68": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and in(dt.entity.cloud_application_namespace, $TeamNamespaceIDs) or\n  (matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and isNull(dt.entity.cloud_application_namespace)) or\n  (matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $ExtraProblemNamespaceIDs))\n\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")\n| summarize open = countIf(Status == \"🔴 OPEN\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "\u003e",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                  },
                  "field": "open",
                  "value": 0
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                  },
                  "field": "open",
                  "value": 0
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "Open Problems",
              "prefixIcon": "",
              "recordField": "open",
              "trend": {
                "isVisible": true
              }
            },
            "unitsOverrides": [
              {
                "added": 1753294195982,
                "baseUnit": "minute",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Duration (min)",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "69": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and in(dt.entity.cloud_application_namespace, $TeamNamespaceIDs) or\n  (matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and isNull(dt.entity.cloud_application_namespace)) or\n  (matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $ExtraProblemNamespaceIDs))\n\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")\n| summarize closed = countIf(Status == \"🟢 CLOSED\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "singleValue",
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
                  "field": "closed",
                  "value": 0
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "Closed Problems",
              "prefixIcon": "",
              "recordField": "closed",
              "trend": {
                "isVisible": true
              }
            },
            "unitsOverrides": [
              {
                "added": 1753294195982,
                "baseUnit": "minute",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Duration (min)",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "7": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and in(dt.entity.cloud_application_namespace, $TeamNamespaceIDs) or\n  (matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and isNull(dt.entity.cloud_application_namespace)) or\n  (matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $ExtraProblemNamespaceIDs))\n\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.kubernetes_node], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.node\"\n| lookup [fetch dt.entity.kubernetes_node], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.node\"\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedNodes = collectDistinct(lookup.affected.entity.nodeentity.name),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedHosts,affectedNodes,affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedHosts,affectedNodes,affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n| filter in(Affected, $Problem_Entity)\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "Problem list",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "table": {
              "columnOrder": [
                "[\"Status\"]",
                "[\"Problem\"]",
                "[\"Severity\"]",
                "[\"Type\"]",
                "[\"AffectedCount\"]",
                "[\"Affected\"]",
                "[\"RootCause\"]",
                "[\"StartTime\"]",
                "[\"EndTime\"]",
                "[\"Duration\"]",
                "[\"event.id\"]",
                "[\"event.kind\"]",
                "[\"event.description\"]"
              ],
              "columnWidths": {
                "[\"EndTime\"]": 193.69
              },
              "hiddenColumns": [
                [
                  "Severity"
                ],
                [
                  "Type"
                ],
                [
                  "AffectedCount"
                ]
              ],
              "lineWrapIds": [
                [
                  "Affected"
                ]
              ]
            },
            "unitsOverrides": [
              {
                "added": 1753294195982,
                "baseUnit": "nanosecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Duration",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "75": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans, scanLimitGBytes:2000\n| filter matchesValue(dt.entity.service, {$CriticalServiceIDs}) and isNotNull(endpoint.name)\n| summarize {requests = count(), avg_response_time = avg(duration), p99.9_response_time = percentile(duration, 99.9), errors = countIf(request.is_failed == true), slower_than_500ms = countIf(duration \u003e= 500ms), faster_than_500ms = countIf(duration \u003c 500ms) }, by: {endpoint.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd drilldown = concat(\"[Traces](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.distributedtracing/explorer?tf=\", $dt_timeframe_from, \";\", $dt_timeframe_to, \"\u0026filter=dt.entity.service+%3D+\", dt.entity.service, \"+AND+endpoint.name+%3D+\\\"\", encodeUrl(endpoint.name) , \"\\\")\")\n| append [\n  fetch spans, scanLimitGBytes:2000\n  | filter matchesValue(dt.entity.service, {$CriticalServiceIDs}) and isNull(endpoint.name) and startsWith(span.name, \"queue\")\n  | summarize {requests = count(), avg_response_time = avg(duration), p99.9_response_time = percentile(duration, 99.9), errors = countIf(request.is_failed == true), slower_than_500ms = countIf(duration \u003e= 500ms), faster_than_500ms = countIf(duration \u003c 500ms)}, by: {span.name, dt.entity.service, k8s.cluster.name}\n  | fieldsAdd endpoint.name = span.name\n  | fieldsAdd drilldown = concat(\"[Traces](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.distributedtracing/explorer?tf=\", $dt_timeframe_from, \";\", $dt_timeframe_to, \"\u0026filter=dt.entity.service+%3D+\", dt.entity.service, \"+AND+span.name+%3D+\\\"\", encodeUrl(span.name) , \"\u0026v=spans\\\")\")\n]\n| fieldsAdd service.name = entityName(dt.entity.service),\n  sla_percentage_500ms = (toDouble(faster_than_500ms)/toDouble(requests))*100\n| fieldsRemove span.name, faster_than_500ms, slower_than_500ms",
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
            "autoSelectVisualization": true,
            "table": {
              "columnOrder": [
                "[\"endpoint.name\"]",
                "[\"dt.entity.service\"]",
                "[\"sla_percentage_500ms\"]",
                "[\"requests\"]",
                "[\"avg_response_time\"]",
                "[\"p99.9_response_time\"]",
                "[\"errors\"]",
                "[\"drilldown\"]",
                "[\"service.name\"]",
                "[\"k8s.cluster.name\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "drilldown"
                  ],
                  "id": 5151852.6000000015,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"endpoint.name\"]": 370,
                "[\"requests\"]": 110.89,
                "[\"service.name\"]": 308
              },
              "hiddenColumns": [
                [
                  "dt.entity.service"
                ]
              ],
              "hideColumnsForLargeResults": false,
              "lineWrapIds": [
                [
                  "endpoint.name"
                ],
                [
                  "service.name"
                ]
              ],
              "linewrapEnabled": true,
              "rowDensity": "default",
              "sortBy": [
                {
                  "columnId": "[\"p99.9_response_time\"]",
                  "direction": "descending"
                }
              ]
            },
            "unitsOverrides": [
              {
                "added": 1774362875693,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "sla_percentage_500ms",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "77": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(dt.kubernetes.containers, default:0, rollup:sum, rate:1m), by: { k8s.node.name, k8s.cluster.name }, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) and container_state == \"running\", nonempty:true",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "# of Running Containers",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "leftYAxisSettings": {
                "label": "Kubernetes: Pod count"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "unitsOverrides": []
          }
        },
        "78": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(dt.kubernetes.pods, default:0, rollup:sum, rate:1m), by: { k8s.node.name, k8s.cluster.name }, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) and pod_phase == \"Running\", nonempty:true",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "# of Running Pods",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "leftYAxisSettings": {
                "label": "Kubernetes: Pod count"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "unitsOverrides": []
          }
        },
        "79": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n\n// filter specific service\n| filter in(dt.entity.service, $CriticalServiceIDs)\n\n// filter only for request root spans\n| filter request.is_root_span == true\n\n// calculate multiplicity factor for every span, to for extrapolations\n| fieldsAdd sampling.probability = (power(2, 56) - coalesce(sampling.threshold, 0)) * power(2, -56)\n| fieldsAdd sampling.multiplicity = 1/sampling.probability\n| fieldsAdd multiplicity = coalesce(sampling.multiplicity, 1)\n                         * coalesce(aggregation.count, 1)\n                         * dt.system.sampling_ratio\n\n| makeTimeseries { requests=sum(multiplicity) },by: { dt.entity.service, k8s.cluster.name }, interval:1m\n| fieldsAdd service.name = entityName(dt.entity.service)\n| fieldsAdd requests = requests[]/60",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Requests per Second",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "requests"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Service request count • Service failure count"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "service.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1759240679267,
                "baseUnit": "count_per_second",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "requests",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "80": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter in(dt.entity.service, $CriticalServiceIDs)\n| filter request.is_root_span == true\n| makeTimeseries { requests=count() }, interval:1m, by:{k8s.pod.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)\n| fieldsAdd requests = requests[]/60",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Requests per Second by Pod",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "dataMapping": {
              "displayedFields": [
                "k8s.pod.name",
                "k8s.cluster.name",
                "service.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1759241120089,
                "baseUnit": "count_per_second",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "requests",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "83": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { avg(dt.runtime.jvm.memory_pool.used), avg(dt.runtime.jvm.memory_pool.max) }, union: TRUE, by: { k8s.pod.name, k8s.cluster.name }, filter: { matchesValue(dt.entity.process_group, { $ProcessGroupIDs }) }\n| fieldsAdd heap_used_percentage = (`avg(dt.runtime.jvm.memory_pool.used)`[]/`avg(dt.runtime.jvm.memory_pool.max)`[]) * 100",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "JVM Heap Used %",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "heap_used_percentage"
                ]
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              }
            },
            "dataMapping": {
              "displayedFields": [
                "k8s.pod.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1765990425855,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "heap_used_percentage",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "84": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries result = sum(dt.kubernetes.container.cpu_throttled, default:0, rollup:avg), nonempty:true, by:{dt.entity.cloud_application_instance, k8s.cluster.name}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - CPU throttled\"\n// | append[timeseries result = sum(dt.kubernetes.container.requests_cpu, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - CPU requests\"]\n// | append[timeseries result = sum(dt.kubernetes.container.limits_cpu, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"CPU limits\"]\n| fieldsAdd pod.name = entityName(dt.entity.cloud_application_instance)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "CPU Throttling",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "result"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "CPU"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "pod.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1747343787670,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "cpu_usage_percent",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "85": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries result = sum(dt.kubernetes.container.cpu_throttled, default:0, rollup:avg), nonempty:true, by:{dt.entity.kubernetes_node, k8s.cluster.name}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Container - CPU throttled\"\n// | append[timeseries result = sum(dt.kubernetes.container.requests_cpu, rollup:avg), by:{dt.entity.kubernetes_node}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Container - CPU requests\"]\n// | append[timeseries result = sum(dt.kubernetes.container.limits_cpu, rollup:avg), by:{dt.entity.kubernetes_node}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"CPU limits\"]\n// | append[timeseries result = sum(dt.kubernetes.node.cpu_allocatable, rollup:avg), by:{dt.entity.kubernetes_node}, filter: in(dt.entity.kubernetes_cluster, $AllClusterIDs) and not(contains(k8s.node.name, \"mst\")) | fieldsAdd metricName = \"Kubernetes: Node - CPU allocatable\"]\n| fieldsAdd node.name = entityName(dt.entity.kubernetes_node)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "CPU Throttling",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "result"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "CPU"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "node.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1747343787670,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "cpu_usage_percent",
                "suffix": "",
                "unitCategory": "percentage"
              }
            ]
          }
        },
        "86": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n\n// filter specific service\n| filter in(dt.entity.service, $CriticalServiceIDs)\n\n// filter only for request root spans\n| filter request.is_root_span == true\n| filter isNotNull(`request_attribute.CS-Debitor Participant`) or isNotNull(`request_attribute.Exchange-Receiving Participant`)\n\n| fieldsAdd `request_attribute.CS-Debitor Participant`, `request_attribute.Exchange-Receiving Participant`\n| fieldsAdd receiving_participant = if(isNotNull(`request_attribute.CS-Debitor Participant`), `request_attribute.CS-Debitor Participant`, else: `request_attribute.Exchange-Receiving Participant`)\n| filter matchesValue(receiving_participant, $ReceivingParticipant)\n| makeTimeseries { avg_response_time=avg(duration) },by: { receiving_participant }, interval:1m\n// | fieldsAdd service.name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 3,
            "maxResultRecords": 1000
          },
          "title": "Avg Response Time per Receiving Participant",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "avg_response_time"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Service request count • Service failure count"
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "receiving_participant"
              ]
            },
            "legend": {
              "ratio": 12
            },
            "unitsOverrides": [
              {
                "added": 1769020238545,
                "baseUnit": "nanosecond",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg_response_time",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "87": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n\n// filter specific service\n| filter matchesValue(dt.entity.service, $CriticalServiceIDs)\n  and not(startsWith(endpoint.name, \"Queue\"))\n  and request.is_root_span == true\n  and span.is_exit_by_exception == true\n  and isNotNull(span.events)\n| fieldsAdd span_events = toString(span.events)\n| filter contains(span_events, \"timed\", caseSensitive:false)\n\n| filter isNotNull(`request_attribute.CS-Debitor Participant`) or isNotNull(`request_attribute.Exchange-Receiving Participant`)\n| fieldsAdd `request_attribute.CS-Debitor Participant`, `request_attribute.Exchange-Receiving Participant`\n| fieldsAdd receiving_participant = if(isNotNull(`request_attribute.CS-Debitor Participant`), `request_attribute.CS-Debitor Participant`, else: `request_attribute.Exchange-Receiving Participant`)\n| filter matchesValue(receiving_participant, $ReceivingParticipant)\n\n| fields end_time, duration, receiving_participant, endpoint.name, span.id, trace.id",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Timed-Out Transactions",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "hiddenColumns": [
                [
                  "span.id"
                ],
                [
                  "trace.id"
                ]
              ],
              "hideColumnsForLargeResults": false
            },
            "unitsOverrides": [
              {
                "added": 1769020238545,
                "baseUnit": "nanosecond",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg_response_time",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "88": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch dt.entity.service\n| filter matchesValue(id, $CriticalServiceIDs)\n| fieldsAdd dt.entity.kubernetes_cluster = arrayFirst(clustered_by[dt.entity.kubernetes_cluster]), dt.entity.cloud_application = arrayFirst(belongs_to[dt.entity.cloud_application]), dt.entity.cloud_application_namespace = arrayFirst(belongs_to[dt.entity.cloud_application_namespace])\n| fieldsAdd cluster.name = entityName(dt.entity.kubernetes_cluster)\n| fieldsAdd help = \"Click the 3 dots in any cell, then Open With to see all the possible links\"",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Additional Links",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "table": {
              "columnOrder": [
                "[\"entity.name\"]",
                "[\"id\"]",
                "[\"dt.entity.kubernetes_cluster\"]",
                "[\"dt.entity.cloud_application\"]",
                "[\"dt.entity.cloud_application_namespace\"]",
                "[\"cluster.name\"]",
                "[\"help\"]"
              ],
              "hiddenColumns": [
                [
                  "id"
                ],
                [
                  "dt.entity.kubernetes_cluster"
                ],
                [
                  "dt.entity.cloud_application"
                ],
                [
                  "dt.entity.cloud_application_namespace"
                ]
              ],
              "hideColumnsForLargeResults": false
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
          "editable": true,
          "input": "/*\n* This will run JavaScript in the DYNATRACE\n* serverless environment.\n* To generate variable options return string array.\n*/\nexport default async function () {\n  let env = $Environment;\n  let cleanedEnv = env.replace(/\\d+$/, \"\");\n  return cleanedEnv;\n}",
          "key": "EnvironmentStripped",
          "multiple": false,
          "type": "code",
          "version": 2,
          "visible": false
        },
        {
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| filter matchesPhrase(entity.name, $Environment)\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd cluster.name = entityName(dt.entity.kubernetes_cluster)\n| filter matchesPhrase(cluster.name, \"app\") or matchesPhrase(cluster.name, \"np\") or matchesPhrase(cluster.name, \"pp\")\n// | fieldsRemove cluster.name\n| dedup dt.entity.kubernetes_cluster",
          "key": "AllClusterIDs",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "defaultValue": "Exchange",
          "editable": true,
          "input": "C\u0026S,Exchange",
          "key": "Team",
          "multiple": false,
          "type": "csv",
          "version": 2,
          "visible": true
        },
        {
          "editable": true,
          "input": "/*\n* This will run JavaScript in the DYNATRACE\n* serverless environment.\n* To generate variable options return string array.\n*/\nexport default async function () {\n  let team = $Team;\n  if (team == \"C\u0026S\") {\n    return \"cs\";\n  } else {\n    return \"exch\"\n  }\n}",
          "key": "TeamStripped",
          "multiple": false,
          "type": "code",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "data record()\n| fieldsAdd template = if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-\", $TeamStripped), else: concat(\"rtr-\", $Environment, \"-\", $TeamStripped))",
          "key": "TeamNamespaceTemplate",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and (\nmatchesValue(entity.name, $TeamNamespaceTemplate) or \nmatchesValue(entity.name, concat($TeamNamespaceTemplate, \"-api\")) or \nmatchesValue(entity.name, concat($TeamNamespaceTemplate, \"-reports\")) or \nmatchesValue(entity.name, concat($TeamNamespaceTemplate, \"-portal\"))\n)\n| fieldsAdd dt.entity.kubernetes_cluster.name = entityName(dt.entity.kubernetes_cluster)\n| fields dt.entity.kubernetes_cluster.name\n| fields dc = if(contains(dt.entity.kubernetes_cluster.name, \"-dc\"), substring(dt.entity.kubernetes_cluster.name, from:lastIndexOf(dt.entity.kubernetes_cluster.name, \"-dc\") + 3), else: \"N/A\")\n| dedup dc",
          "key": "DataCenter",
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
          "input": "fetch dt.entity.kubernetes_cluster\n| fieldsAdd tags \n| fieldsAdd tagsString = toString(tags)\n| fieldsAdd dc = if(matchesValue($DataCenter, \"N/A\"), \"N/A\", else: substring(tagsString, from:indexOf(tagsString, \"DataCenter:\") + 11, to: indexOf(tagsString, \"DataCenter:\") + 12)) \n| filter matchesValue(id, $AllClusterIDs) and matchesValue(dc, $DataCenter)\n| fields id",
          "key": "SelectedClusterIDs",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $SelectedClusterIDs) and (\nmatchesValue(entity.name, $TeamNamespaceTemplate) or \nmatchesValue(entity.name, concat($TeamNamespaceTemplate, \"-api\")) or \nmatchesValue(entity.name, concat($TeamNamespaceTemplate, \"-reports\")) or \nmatchesValue(entity.name, concat($TeamNamespaceTemplate, \"-portal\"))\n)\n| fields id",
          "key": "CriticalServiceNamespaceIDs",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $AllClusterIDs) and contains(entity.name, $TeamNamespaceTemplate)\n| fields id",
          "key": "TeamNamespaceIDs",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $AllClusterIDs) and \n  in(entity.name, array(\"openshift-storage\", \"dynatrace\", \"activegate-vm\"))\n| fields id",
          "key": "ExtraProblemNamespaceIDs",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.cloud_application\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $SelectedClusterIDs) and matchesValue(belongs_to[dt.entity.cloud_application_namespace], $CriticalServiceNamespaceIDs)\n| filter startsWith(entity.name, \"rtr\")\n| fields entity.name\n| dedup entity.name\n| sort entity.name asc",
          "key": "Workload",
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
          "input": "fetch dt.entity.cloud_application\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $SelectedClusterIDs) and matchesValue(belongs_to[dt.entity.cloud_application_namespace], $CriticalServiceNamespaceIDs) and matchesValue(entity.name, $Workload)\n| fields id",
          "key": "WorkloadID",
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
          "input": "fetch dt.entity.process_group\n| filter matchesValue(belongs_to[dt.entity.cloud_application], $WorkloadID)\n| fields id",
          "key": "ProcessGroupIDs",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.service\n| fieldsAdd cluster = clustered_by[dt.entity.kubernetes_cluster], namespace = belongs_to[dt.entity.cloud_application_namespace], workload = belongs_to[dt.entity.cloud_application]\n| filter matchesValue(cluster, $SelectedClusterIDs) and matchesValue(namespace, $CriticalServiceNamespaceIDs) and matchesValue(workload, $WorkloadID)\n// | filter in(entity.name, $CriticalServiceNames)\n// | filterOut \n// contains(entity.name, \"background threads\") or\n// contains(entity.name, \"Unknown queue\") or \n// contains(entity.name, \"MessagingMessage\") or \n// contains(entity.name, \"SpringBoot\")\n| fields entity.name",
          "key": "Services",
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
          "input": "fetch dt.entity.service\n| fieldsAdd cluster = clustered_by[dt.entity.kubernetes_cluster], namespace = belongs_to[dt.entity.cloud_application_namespace], workload = belongs_to[dt.entity.cloud_application]\n| filter matchesValue(cluster, $SelectedClusterIDs) and matchesValue(namespace, $CriticalServiceNamespaceIDs) and matchesValue(workload, $WorkloadID) and in(entity.name, $Services)\n// | filter in(entity.name, $Services)\n// | filterOut \n// contains(entity.name, \"background threads\") or\n// contains(entity.name, \"Unknown queue\") or \n// contains(entity.name, \"MessagingMessage\") or \n// contains(entity.name, \"SpringBoot\")\n| fields id",
          "key": "CriticalServiceIDs",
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
          "input": "// fetch dt.entity.service\n// | filter id == $CriticalServiceIDs\n// | fieldsAdd workload = belongs_to[dt.entity.cloud_application]\nfetch dt.entity.cloud_application\n| filter matchesValue(id, $WorkloadID)\n| fieldsAdd pod = instantiates[dt.entity.cloud_application_instance]\n| fields pod\n| expand pod",
          "key": "Pods",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "/*\n* This will run JavaScript in the DYNATRACE\n* serverless environment.\n* To generate variable options return string array.\n*/\nexport default async function () {\n  const baseUrl = 'https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.logs/#';\n  var processGroups = $ProcessGroupIDs\n  var processGroupsString = processGroups.map((pg) =\u003e {\n    return `\"$${pg}\"`\n  }).join(\",\");\n  var dqlQuery = `\n  fetch logs\n| filter matchesValue(dt.entity.process_group, array($${processGroupsString})) and loglevel == \"ERROR\"\n  `.trim();\n\n  const payload = {\n    version: 2,\n    \"dt.query\": dqlQuery,\n    \"dt.timeframe\": {\n      from: `$${$dt_timeframe_from}`,\n      to: `$${$dt_timeframe_to}`,\n    },\n    showDqlEditor: true,\n    tableConfig: {\n      columns: [\"timestamp\", \"dt.process_group.detected_name\", \"content\", \"loglevel\"],\n    },\n  };\n  const url = baseUrl + encodeURIComponent(JSON.stringify(payload));\n\n  return url\n}",
          "key": "LINK_ErrorLogs",
          "multiple": false,
          "type": "code",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "/*\n* This will run JavaScript in the DYNATRACE\n* serverless environment.\n* To generate variable options return string array.\n*/\nexport default async function () {\n  const baseUrl = 'https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.logs/#';\n  var processGroups = $ProcessGroupIDs\n  var processGroupsString = processGroups.map((pg) =\u003e {\n    return `\"$${pg}\"`\n  }).join(\",\");\n  var dqlQuery = `\n  fetch logs\n| filter matchesValue(dt.entity.process_group, array($${processGroupsString})) and loglevel == \"WARN\"\n  `.trim();\n\n  const payload = {\n    version: 2,\n    \"dt.query\": dqlQuery,\n    \"dt.timeframe\": {\n      from: `$${$dt_timeframe_from}`,\n      to: `$${$dt_timeframe_to}`,\n    },\n    showDqlEditor: true,\n    tableConfig: {\n      columns: [\"timestamp\", \"dt.process_group.detected_name\", \"content\", \"loglevel\"],\n    },\n  };\n  const url = baseUrl + encodeURIComponent(JSON.stringify(payload));\n\n  return url\n}",
          "key": "LINK_WarnLogs",
          "multiple": false,
          "type": "code",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "/*\n* This will run JavaScript in the DYNATRACE\n* serverless environment.\n* To generate variable options return string array.\n*/\nexport default async function () {\n  const baseUrl = 'https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.logs/#';\n  var processGroups = $ProcessGroupIDs\n  var processGroupsString = processGroups.map((pg) =\u003e {\n    return `\"$${pg}\"`\n  }).join(\",\");\n  var dqlQuery = `\n  fetch logs\n| filter matchesValue(dt.entity.process_group, array($${processGroupsString})) and contains(content, \"Exception\", caseSensitive:false)\n  `.trim();\n\n  const payload = {\n    version: 2,\n    \"dt.query\": dqlQuery,\n    \"dt.timeframe\": {\n      from: `$${$dt_timeframe_from}`,\n      to: `$${$dt_timeframe_to}`,\n    },\n    showDqlEditor: true,\n    tableConfig: {\n      columns: [\"timestamp\", \"dt.process_group.detected_name\", \"content\", \"loglevel\"],\n    },\n  };\n  const url = baseUrl + encodeURIComponent(JSON.stringify(payload));\n\n  return url\n}",
          "key": "LINK_ExceptionLogs",
          "multiple": false,
          "type": "code",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "/*\n* This will run JavaScript in the DYNATRACE\n* serverless environment.\n* To generate variable options return string array.\n*/\nexport default async function () {\n  const baseUrl = 'https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.logs/#';\n  var processGroups = $ProcessGroupIDs\n  var processGroupsString = processGroups.map((pg) =\u003e {\n    return `\"$${pg}\"`\n  }).join(\",\");\n  var dqlQuery = `\n  fetch logs\n| filter matchesValue(dt.entity.process_group, array($${processGroupsString})) and contains(content, \"stackTrace\", caseSensitive:false)\n| fieldsAdd parse(content, \"\"\"DATA 'stackTrace\\\":' DQS:stackTrace\"\"\")\n| filter stringLength(stackTrace) \u003e 0\n  `.trim();\n\n  const payload = {\n    version: 2,\n    \"dt.query\": dqlQuery,\n    \"dt.timeframe\": {\n      from: `$${$dt_timeframe_from}`,\n      to: `$${$dt_timeframe_to}`,\n    },\n    showDqlEditor: true,\n    tableConfig: {\n      columns: [\"timestamp\", \"dt.process_group.detected_name\", \"content\", \"loglevel\"],\n    },\n  };\n  const url = baseUrl + encodeURIComponent(JSON.stringify(payload));\n\n  return url\n}",
          "key": "LINK_StacktraceLogs",
          "multiple": false,
          "type": "code",
          "version": 2,
          "visible": false
        },
        {
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch spans\n\n// filter specific service\n| filter in(dt.entity.service, $CriticalServiceIDs)\n\n// filter only for request root spans\n| filter request.is_root_span == true\n// | filter isNotNull(span.events)\n// | fieldsAdd span_events = toString(span.events)\n// | filter contains(span_events, \"timed\")\n\n// | filter isNotNull(`request_attribute.CS-Debitor Participant`) or isNotNull(`request_attribute.Exchange-Receiving Participant`)\n| fieldsAdd `request_attribute.CS-Debitor Participant`, `request_attribute.Exchange-Receiving Participant`\n| fields receiving_participant = if(isNotNull(`request_attribute.CS-Debitor Participant`), `request_attribute.CS-Debitor Participant`, else: `request_attribute.Exchange-Receiving Participant`)\n| fields receiving_participant = if(isNull(receiving_participant), \"N/A\", else: receiving_participant)\n| dedup receiving_participant",
          "key": "ReceivingParticipant",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "editable": true,
          "input": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and in(dt.entity.cloud_application_namespace, $TeamNamespaceIDs) or\n  (matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and isNull(dt.entity.cloud_application_namespace)) or\n  (matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $ExtraProblemNamespaceIDs))\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.kubernetes_node], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.node\"\n| lookup [fetch dt.entity.kubernetes_node], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.node\"\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n| summarize {\n\t    affectedNodes = collectDistinct(lookup.affected.entity.nodeentity.name),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespaceentity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name)\n}, \nby:{display_id}\n\n| fields Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedNodes,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))\n| sort  Affected asc",
          "key": "Problem_Entity",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "editable": true,
          "input": "data record(team = $Team)\n| fields team = if(team == \"C\u0026S\", \"C%26S\", else: team)",
          "key": "TeamForLinks",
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
