# ID ce5efe49-5f5f-4981-8f12-165b7dc97f90
resource "dynatrace_document" "_TAM_RTR_Performance_and_Availability_1" {
  name      = "[TAM] RTR Performance and Availability"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "1": {
          "h": 1,
          "w": 12,
          "x": 0,
          "y": 1
        },
        "10": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 4
        },
        "11": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 4
        },
        "16": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 8
        },
        "17": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 8
        },
        "22": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 8
        },
        "23": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 8
        },
        "26": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 33
        },
        "28": {
          "h": 2,
          "w": 2,
          "x": 0,
          "y": 2
        },
        "3": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 4
        },
        "30": {
          "h": 2,
          "w": 3,
          "x": 4,
          "y": 2
        },
        "31": {
          "h": 2,
          "w": 2,
          "x": 10,
          "y": 2
        },
        "32": {
          "h": 2,
          "w": 2,
          "x": 2,
          "y": 2
        },
        "33": {
          "h": 2,
          "w": 2,
          "x": 14,
          "y": 2
        },
        "34": {
          "h": 2,
          "w": 2,
          "x": 22,
          "y": 2
        },
        "35": {
          "h": 2,
          "w": 3,
          "x": 16,
          "y": 2
        },
        "36": {
          "h": 2,
          "w": 2,
          "x": 12,
          "y": 2
        },
        "37": {
          "h": 1,
          "w": 12,
          "x": 0,
          "y": 0
        },
        "38": {
          "h": 1,
          "w": 12,
          "x": 12,
          "y": 0
        },
        "39": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 29
        },
        "41": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 32
        },
        "42": {
          "h": 1,
          "w": 12,
          "x": 0,
          "y": 12
        },
        "43": {
          "h": 1,
          "w": 12,
          "x": 12,
          "y": 12
        },
        "46": {
          "h": 2,
          "w": 2,
          "x": 0,
          "y": 30
        },
        "47": {
          "h": 2,
          "w": 2,
          "x": 2,
          "y": 30
        },
        "48": {
          "h": 2,
          "w": 2,
          "x": 4,
          "y": 30
        },
        "49": {
          "h": 2,
          "w": 2,
          "x": 6,
          "y": 30
        },
        "50": {
          "h": 2,
          "w": 2,
          "x": 8,
          "y": 30
        },
        "51": {
          "h": 2,
          "w": 2,
          "x": 10,
          "y": 30
        },
        "54": {
          "h": 3,
          "w": 4,
          "x": 12,
          "y": 26
        },
        "55": {
          "h": 3,
          "w": 4,
          "x": 8,
          "y": 26
        },
        "56": {
          "h": 3,
          "w": 4,
          "x": 4,
          "y": 26
        },
        "58": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 25
        },
        "59": {
          "h": 2,
          "w": 2,
          "x": 12,
          "y": 30
        },
        "6": {
          "h": 1,
          "w": 12,
          "x": 12,
          "y": 1
        },
        "60": {
          "h": 2,
          "w": 2,
          "x": 14,
          "y": 30
        },
        "61": {
          "h": 2,
          "w": 2,
          "x": 16,
          "y": 30
        },
        "63": {
          "h": 5,
          "w": 12,
          "x": 0,
          "y": 20
        },
        "64": {
          "h": 5,
          "w": 12,
          "x": 12,
          "y": 20
        },
        "65": {
          "h": 7,
          "w": 12,
          "x": 0,
          "y": 13
        },
        "66": {
          "h": 7,
          "w": 12,
          "x": 12,
          "y": 13
        },
        "67": {
          "h": 3,
          "w": 4,
          "x": 0,
          "y": 26
        },
        "68": {
          "h": 2,
          "w": 3,
          "x": 18,
          "y": 30
        },
        "69": {
          "h": 2,
          "w": 3,
          "x": 7,
          "y": 2
        },
        "70": {
          "h": 2,
          "w": 3,
          "x": 19,
          "y": 2
        },
        "8": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 4
        }
      },
      "settings": {},
      "tiles": {
        "1": {
          "content": "[Drilldown](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/5dcbe0f0-721c-4512-869e-59fa01c0c7e1#from=$dt_timeframe_from\u0026to=$dt_timeframe_to\u0026vFilter_OnPremOrCloud=$OnPremOrCloud\u0026vfilter_Environment=$Environment\u0026vfilter_Team=Exchange)",
          "type": "markdown"
        },
        "10": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], array($ExchangeNamespaceIDs)) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_STATEFUL_SET\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"cockroach\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n  | fieldsAdd severityValue = if(event.category == \"AVAILABILITY\", 1, \n    else: if(event.category == \"ERROR\", 2, \n      else: if(event.category == \"SLOWDOWN\", 3, \n        else: if(event.category == \"RESOURCE_CONTENTION\", 4, \n          else: if(event.category == \"CUSTOM_ALERT\", 5,\n            else: 0\n          )\n        )\n      )\n    )\n  )\n  | sort severityValue asc\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category,\n  severityValue = lookup.severityValue\n| fieldsAdd severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc, name asc",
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
                  "id": 4679296.399999976,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 4682872.199999988,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 4687702.099999964,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 4693099.5,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 4697301.599999964,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 4703932.399999976,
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
        "11": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], array($CSNamespaceIDs)) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_STATEFUL_SET\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"cockroach\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n  | fieldsAdd severityValue = if(event.category == \"AVAILABILITY\", 1, \n    else: if(event.category == \"ERROR\", 2, \n      else: if(event.category == \"SLOWDOWN\", 3, \n        else: if(event.category == \"RESOURCE_CONTENTION\", 4, \n          else: if(event.category == \"CUSTOM_ALERT\", 5,\n            else: 0\n          )\n        )\n      )\n    )\n  )\n  | sort severityValue asc\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category,\n  severityValue = lookup.severityValue\n| fieldsAdd severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc, name asc",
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
                  "id": 4873205.399999976,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 4876892.199999988,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 4881344.299999952,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 4890560.299999952,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 4894618.199999988,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 4902751.599999964,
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
        "16": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], array($ExchangeNamespaceIDs)) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_STATEFUL_SET\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter endsWith(ns.entity.name, \"amq\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n  | fieldsAdd severityValue = if(event.category == \"AVAILABILITY\", 1, \n    else: if(event.category == \"ERROR\", 2, \n      else: if(event.category == \"SLOWDOWN\", 3, \n        else: if(event.category == \"RESOURCE_CONTENTION\", 4, \n          else: if(event.category == \"CUSTOM_ALERT\", 5,\n            else: 0\n          )\n        )\n      )\n    )\n  )\n  | sort severityValue asc\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category,\n  severityValue = lookup.severityValue\n| fieldsAdd severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc, name asc",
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
                  "id": 4968653.199999988,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 4972320.299999952,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 4978443.099999964,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 4982124.099999964,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 4985849.5,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 4992799.299999952,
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
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], array($ExchangeNamespaceIDs)) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_DEPLOYMENT\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"kong\") and not(contains(ns.entity.name, \"edb\"))\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n  | fieldsAdd severityValue = if(event.category == \"AVAILABILITY\", 1, \n    else: if(event.category == \"ERROR\", 2, \n      else: if(event.category == \"SLOWDOWN\", 3, \n        else: if(event.category == \"RESOURCE_CONTENTION\", 4, \n          else: if(event.category == \"CUSTOM_ALERT\", 5,\n            else: 0\n          )\n        )\n      )\n    )\n  )\n  | sort severityValue asc\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category,\n  severityValue = lookup.severityValue\n| fieldsAdd severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc, name asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Kong API Gateway",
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
                  "id": 5056371.299999952,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 5059900,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 5065109.299999952,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 5067862.099999964,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 5071058.199999988,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 5078359.099999964,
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
        "22": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], array($CSNamespaceIDs)) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_STATEFUL_SET\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter endsWith(ns.entity.name, \"amq\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n  | fieldsAdd severityValue = if(event.category == \"AVAILABILITY\", 1, \n    else: if(event.category == \"ERROR\", 2, \n      else: if(event.category == \"SLOWDOWN\", 3, \n        else: if(event.category == \"RESOURCE_CONTENTION\", 4, \n          else: if(event.category == \"CUSTOM_ALERT\", 5,\n            else: 0\n          )\n        )\n      )\n    )\n  )\n  | sort severityValue asc\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category,\n  severityValue = lookup.severityValue\n| fieldsAdd severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc, name asc",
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
                  "id": 5138063.199999988,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 5141510.399999976,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 5146204.099999964,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 5148993,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 5153043,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 5159715,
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
        "23": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], array($CSNamespaceIDs)) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_DEPLOYMENT\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"kong\") and not(contains(ns.entity.name, \"edb\"))\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n  | fieldsAdd severityValue = if(event.category == \"AVAILABILITY\", 1, \n    else: if(event.category == \"ERROR\", 2, \n      else: if(event.category == \"SLOWDOWN\", 3, \n        else: if(event.category == \"RESOURCE_CONTENTION\", 4, \n          else: if(event.category == \"CUSTOM_ALERT\", 5,\n            else: 0\n          )\n        )\n      )\n    )\n  )\n  | sort severityValue asc\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category,\n  severityValue = lookup.severityValue\n| fieldsAdd severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc, name asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Kong API Gateway",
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
                  "id": 4209946.799999952,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 4371546.399999976,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 4379842,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 4386505.599999964,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 4391999,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 4432071,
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
        "26": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs)\nand in(dt.entity.cloud_application_namespace, array($CSNamespaceIDs, $ExchangeNamespaceIDs))\n\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.kubernetes_node], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.node\"\n| lookup [fetch dt.entity.kubernetes_node], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.node\"\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedNodes = collectDistinct(lookup.affected.entity.nodeentity.name),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespaceentity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseNodes = collectDistinct(lookup.rootcause.entity.nodeentity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id)}, \n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedNodes,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedNodes,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseNodes,rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n      //   Duration = if((status == \"CLOSED\"),problemClosedDuration,\n      //              else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration,\n                   else:if((status == \"OPEN\"), currentTime-startTime)),\n      \n         \n         event.id,\n         event.kind\n// | filter matchesValue(Affected, $Problem_Entity)\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End",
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
              "hiddenColumns": [
                [
                  "AffectedCount"
                ],
                [
                  "Type"
                ],
                [
                  "Severity"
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
                "added": 1746128715663,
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
        "28": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { Total = sum(dt.service.request.count), Failed = sum(dt.service.request.failure_count) }, union: TRUE, filter: { matchesValue(dt.entity.cloud_application_namespace, array($ExchangeServicesNamespaceIDs, $ExchangeKongNamespaceIDs)) and isNotNull(entityName(dt.entity.service)) }\n| fields Total = arraySum(Total), Failed = arraySum(Failed)\n| fieldsAdd Availability = (1 - Failed/Total) * 100",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Availability",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Availability",
              "labelMode": "none",
              "recordField": "Availability",
              "trend": {
                "isVisible": true
              }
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
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster], belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], $ExchangeNamespaceIDs) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_POD\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter (endsWith(ns.entity.name, \"app-edb\"))\n  or endsWith(ns.entity.name, \"app-edb-ods\")\n  or endsWith(ns.entity.name, \"app-edb-oltp\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n  | fieldsAdd severityValue = if(event.category == \"AVAILABILITY\", 1, \n    else: if(event.category == \"ERROR\", 2, \n      else: if(event.category == \"SLOWDOWN\", 3, \n        else: if(event.category == \"RESOURCE_CONTENTION\", 4, \n          else: if(event.category == \"CUSTOM_ALERT\", 5,\n            else: 0\n          )\n        )\n      )\n    )\n  )\n  | sort severityValue asc\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category,\n  severityValue = lookup.severityValue\n| fieldsAdd severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc, name asc",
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
                  "id": 4574259.5,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 4579158.699999988,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 4584457.199999988,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 4598675.799999952,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 4604059.799999952,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 4610997.599999964,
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
        "30": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { Total = sum(dt.service.request.count), Failed = sum(dt.service.request.failure_count) }, union: TRUE, filter: { matchesValue(dt.entity.cloud_application_namespace, array($ExchangeServicesNamespaceIDs, $ExchangeKongNamespaceIDs)) and isNotNull(entityName(dt.entity.service)) }\n| fields Total = arraySum(Total), Failed = arraySum(Failed)\n| fieldsAdd Availability = (Failed/Total) * 100",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "API Error Rate",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Availability",
              "labelMode": "none",
              "recordField": "Availability",
              "trend": {
                "isVisible": true
              }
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
        "31": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { Total = sum(dt.service.request.count), Failed = sum(dt.service.request.failure_count) }, union: TRUE, filter: { matchesValue(dt.entity.cloud_application_namespace, array($ExchangeServicesNamespaceIDs, $ExchangeKongNamespaceIDs)) and isNotNull(entityName(dt.entity.service)) }\n| fields Total = arraySum(Total), Failed = arraySum(Failed)\n| fieldsAdd Availability = (1 - Failed/Total) * 100",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "API Success Rate",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "labelMode": "none",
              "recordField": "Availability",
              "trend": {
                "isLabelVisible": true,
                "isVisible": true,
                "trendField": "Availability"
              }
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
        "32": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { duration = percentile(dt.service.request.response_time, 95, scalar: true) }, filter: { matchesValue(dt.entity.cloud_application_namespace, array($ExchangeServicesNamespaceIDs, $ExchangeKongNamespaceIDs)) and isNotNull(entityName(dt.entity.service)) }",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Response Time (P95)",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Availability",
              "labelMode": "none",
              "recordField": "duration",
              "trend": {
                "isVisible": true,
                "trendField": "duration"
              }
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
        "33": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { duration = percentile(dt.service.request.response_time, 95, scalar: true) }, filter: { matchesValue(dt.entity.cloud_application_namespace, array($CSServicesNamespaceIDs, $CSKongNamespaceIDs)) and isNotNull(entityName(dt.entity.service)) }",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Response Time (P95)",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Availability",
              "labelMode": "none",
              "recordField": "duration",
              "trend": {
                "isVisible": true,
                "trendField": "duration"
              }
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
        "34": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { Total = sum(dt.service.request.count), Failed = sum(dt.service.request.failure_count) }, union: TRUE, filter: { matchesValue(dt.entity.cloud_application_namespace, array($CSServicesNamespaceIDs, $CSKongNamespaceIDs)) and isNotNull(entityName(dt.entity.service)) }\n| fields Total = arraySum(Total), Failed = arraySum(Failed)\n| fieldsAdd Availability = (1 - Failed/Total) * 100",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "API Success Rate",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "labelMode": "none",
              "recordField": "Availability",
              "trend": {
                "isLabelVisible": true,
                "isVisible": true,
                "trendField": "Availability"
              }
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
        "35": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { Total = sum(dt.service.request.count), Failed = sum(dt.service.request.failure_count) }, union: TRUE, filter: { matchesValue(dt.entity.cloud_application_namespace, array($CSServicesNamespaceIDs, $CSKongNamespaceIDs)) and isNotNull(entityName(dt.entity.service)) }\n| fields Total = arraySum(Total), Failed = arraySum(Failed)\n| fieldsAdd Availability = (Failed/Total) * 100",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "API Error Rate",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Availability",
              "labelMode": "none",
              "recordField": "Availability",
              "trend": {
                "isVisible": true
              }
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
        "36": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { Total = sum(dt.service.request.count), Failed = sum(dt.service.request.failure_count) }, union: TRUE, filter: { matchesValue(dt.entity.cloud_application_namespace, array($CSServicesNamespaceIDs, $CSKongNamespaceIDs)) and isNotNull(entityName(dt.entity.service)) }\n| fields Total = arraySum(Total), Failed = arraySum(Failed)\n| fieldsAdd Availability = (1 - Failed/Total) * 100",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Availability",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Availability",
              "labelMode": "none",
              "recordField": "Availability",
              "trend": {
                "isVisible": true
              }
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
        "37": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Exchange Application Layer Health\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": "#FFFFFF",
                  "field": "a",
                  "value": "Hop by Hop Health"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "isIconVisible": true,
              "label": "a",
              "labelMode": "none",
              "prefixIcon": "AppsIcon",
              "recordField": "a",
              "trend": {
                "isVisible": false
              }
            }
          }
        },
        "38": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"C\u0026S Application Layer Health\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": "#FFFFFF",
                  "field": "a",
                  "value": "Hop by Hop Health"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "isIconVisible": true,
              "label": "a",
              "labelMode": "none",
              "prefixIcon": "AppsIcon",
              "recordField": "a",
              "trend": {
                "isVisible": false
              }
            }
          }
        },
        "39": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Infrastructure \u0026 Network Health\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-03-default, #627cfe)"
                  },
                  "field": "a",
                  "value": "Infrastructure \u0026 Network Health"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "isIconVisible": true,
              "label": "a",
              "labelMode": "none",
              "prefixIcon": "NetworkDevicesIcon",
              "recordField": "a",
              "trend": {
                "isVisible": false
              }
            }
          }
        },
        "41": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"All Detected Problems\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-color-15-default, #9033a3)"
                  },
                  "field": "a",
                  "value": "All Detected Problems"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "a",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a",
              "trend": {
                "isVisible": false
              }
            }
          }
        },
        "42": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Key Services\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": "#FFFFFF",
                  "field": "a",
                  "value": "Hop by Hop Health"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "isIconVisible": true,
              "label": "a",
              "labelMode": "none",
              "prefixIcon": "CellsIcon",
              "recordField": "a",
              "trend": {
                "isVisible": false
              }
            }
          }
        },
        "43": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Key Services\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": "#FFFFFF",
                  "field": "a",
                  "value": "Hop by Hop Health"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "isIconVisible": true,
              "label": "a",
              "labelMode": "none",
              "prefixIcon": "CellsIcon",
              "recordField": "a",
              "trend": {
                "isVisible": false
              }
            }
          }
        },
        "46": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Firewall\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "field": "a",
                  "value": "Firewall"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "47": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Load Balancer\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "field": "a",
                  "value": "Load Balancer"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "48": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Router\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "field": "a",
                  "value": "Router"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "49": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"DNS\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-security-risk-level-muted-default, #84859a)"
                  },
                  "field": "a",
                  "value": "DNS"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "50": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"NTP\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-security-risk-level-muted-default, #84859a)"
                  },
                  "field": "a",
                  "value": "NTP"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "51": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Storage\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-security-risk-level-muted-default, #84859a)"
                  },
                  "field": "a",
                  "value": "Storage"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "54": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Vault\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-security-risk-level-muted-default, #84859a)"
                  },
                  "field": "a",
                  "value": "Vault"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "55": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"SFTP\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-security-risk-level-muted-default, #84859a)"
                  },
                  "field": "a",
                  "value": "SFTP"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "56": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Service Mesh\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-security-risk-level-muted-default, #84859a)"
                  },
                  "field": "a",
                  "value": "Service Mesh"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "58": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Platform Layer Health\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-02-default, #84859a)"
                  },
                  "field": "a",
                  "value": "Platform Layer Health"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "isIconVisible": true,
              "label": "a",
              "labelMode": "none",
              "prefixIcon": "NetworkDevicesIcon",
              "recordField": "a",
              "trend": {
                "isVisible": false
              }
            }
          }
        },
        "59": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"VPN Connections\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-security-risk-level-muted-default, #84859a)"
                  },
                  "field": "a",
                  "value": "VPN Connections"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "6": {
          "content": "[Drilldown](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/5dcbe0f0-721c-4512-869e-59fa01c0c7e1#from=$dt_timeframe_from\u0026to=$dt_timeframe_to\u0026vFilter_OnPremOrCloud=$OnPremOrCloud\u0026vfilter_Environment=$Environment\u0026vfilter_Team=C%26S)",
          "type": "markdown"
        },
        "60": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Transit Gateway\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-security-risk-level-muted-default, #84859a)"
                  },
                  "field": "a",
                  "value": "Transit Gateway"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "61": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"Dell Hardware\")",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "field": "a",
                  "value": "Dell Hardware"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "a"
            }
          }
        },
        "63": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries {latency_avg = avg(dt.service.request.response_time, rollup:avg),\n           latency_p99 = percentile(dt.service.request.response_time, 99),\n           Throughput = sum(dt.service.request.count), \n           errors = sum(dt.service.request.failure_count)},\n           by:{dt.entity.service},\n           filter: matchesValue(dt.entity.cloud_application_namespace, $ExchangeNamespaceIDs) and isNotNull(entityName(dt.entity.service))\n\n| fieldsAdd Service = entityName(dt.entity.service)\n| fieldsAdd Latency_avg = arrayAvg(latency_avg),\n            Latency_p99 = arrayAvg(latency_p99),\n            Throughput = arraySum(Throughput), \n            Errors = arraySum(errors),\n            dt.entity.service\n| fieldsAdd Availability = 100 - (Errors/Throughput) *100\n\n\n| fields Service,\n         Status = if(Latency_avg \u003e 500000 or Errors \u003e 0 , \"🔴 Unhealthy \",  else: \"✅ Healthy\"),\n         // StatusSort = if(Availability \u003c 98.00, 0, else: 1),\n         // Availability,\n         Throughput,\n         Errors,\n         Latency_avg,\n         Latency_p99,\n         dt.entity.service,\n         service_details = concat(\"[Service Details](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.classic.services/ui/entity/\", dt.entity.service, \"?gtf=\", $dt_timeframe_from, \"+to+\", $dt_timeframe_to, \"\u0026gf=all\u0026sessionId=F9tGzQtCVXszPALJ)\"),\n         rtr_l2_drilldown = concat(\"[RTR L2](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/a14f2245-c1c4-4afb-985b-92d0165cf584#vfilter_Environment=\", $Environment, \"\u0026vfilter_Team=\", encodeUrl(\"Exchange\"), \"\u0026vfilter_Services=\", encodeUrl(Service), \"\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=)\")\n| sort Status asc\n// | fieldsRemove StatusSort\n| filterOut matchesPhrase(Service, \"background threads\") or\n            matchesPhrase(Service, \"Health\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "\u003e",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "field": "Latency_avg",
                  "value": 500000
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≤",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "Latency_avg",
                  "value": 500000
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "\u003e",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "Latency_p99",
                  "value": 500000
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≤",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "Latency_p99",
                  "value": 500000
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "\u003e",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "Errors",
                  "value": 0
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "Errors",
                  "value": 0
                }
              ]
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnOrder": [
                "[\"Service\"]",
                "[\"Status\"]",
                "[\"Throughput\"]",
                "[\"Errors\"]",
                "[\"Latency_avg\"]",
                "[\"Latency_p99\"]",
                "[\"dt.entity.service\"]",
                "[\"service_details\"]",
                "[\"rtr_l2_drilldown\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "service_details",
                    "rtr_l2_drilldown"
                  ],
                  "id": 2243588.599999994,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"Availability\"]": 99.02,
                "[\"Errors\"]": 64.88,
                "[\"Latency_p50\"]": 106.8,
                "[\"Latency_p90\"]": 109,
                "[\"Latency_p99\"]": 106,
                "[\"Service\"]": 263.19,
                "[\"Throughput\"]": 98.41,
                "[\"drilldown\"]": 87,
                "[\"rtr_l2_drilldown\"]": 149.38
              },
              "hiddenColumns": [
                [
                  "dt.entity.service"
                ]
              ],
              "hideColumnsForLargeResults": false,
              "lineWrapIds": [
                [
                  "Service"
                ],
                [
                  "Latency_p99"
                ],
                [
                  "drilldown"
                ]
              ],
              "linewrapEnabled": true,
              "rowDensity": "default"
            },
            "unitsOverrides": [
              {
                "added": 1714406692260,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Availability",
                "suffix": "",
                "unitCategory": "percentage"
              },
              {
                "added": 1714406730982,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Latency_avg",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1715003431114,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Latency_p99",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1718630613563,
                "baseUnit": "none",
                "decimals": 0,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Requests",
                "suffix": "",
                "unitCategory": "unspecified"
              },
              {
                "added": 1718630622004,
                "baseUnit": "none",
                "decimals": 0,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Errors",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "64": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries {latency_avg = avg(dt.service.request.response_time, rollup:avg),\n           latency_p99 = percentile(dt.service.request.response_time, 99),\n           Throughput = sum(dt.service.request.count), \n           errors = sum(dt.service.request.failure_count)},\n           by:{dt.entity.service},\n           filter: matchesValue(dt.entity.cloud_application_namespace, $CSNamespaceIDs) and isNotNull(entityName(dt.entity.service))\n\n| fieldsAdd Service = entityName(dt.entity.service)\n| fieldsAdd Latency_avg = arrayAvg(latency_avg),\n            Latency_p99 = arrayAvg(latency_p99),\n            Throughput = arraySum(Throughput), \n            Errors = arraySum(errors),\n            dt.entity.service\n| fieldsAdd Availability = 100 - (Errors/Throughput) *100\n\n\n| fields Service,\n         Status = if(Latency_avg \u003e 500000 or Errors \u003e 0 , \"🔴 Unhealthy \",  else: \"✅ Healthy\"),\n         // StatusSort = if(Availability \u003c 98.00, 0, else: 1),\n         // Availability,\n         Throughput,\n         Errors,\n         Latency_avg,\n         Latency_p99,\n         dt.entity.service,\n         service_details = concat(\"[Service Details](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.classic.services/ui/entity/\", dt.entity.service, \"?gtf=\", $dt_timeframe_from, \"+to+\", $dt_timeframe_to, \"\u0026gf=all\u0026sessionId=F9tGzQtCVXszPALJ)\"),\n         rtr_l2_drilldown = concat(\"[RTR L2](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/a14f2245-c1c4-4afb-985b-92d0165cf584#vfilter_Environment=\", $Environment, \"\u0026vfilter_Team=\", encodeUrl(\"C\u0026S\"), \"\u0026vfilter_Services=\", encodeUrl(Service), \"\u0026from=\", $dt_timeframe_from, \"\u0026to=\", $dt_timeframe_to, \"\u0026tileIds=)\")\n| sort Status desc\n// | fieldsRemove StatusSort\n| filterOut matchesPhrase(Service, \"background threads\") or\n            matchesPhrase(Service, \"Health\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 100,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "\u003e",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "field": "Latency_avg",
                  "value": 500000
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≤",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "Latency_avg",
                  "value": 500000
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "\u003e",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "Latency_p99",
                  "value": 500000
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≤",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "Latency_p99",
                  "value": 500000
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "\u003e",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "Errors",
                  "value": 0
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "Errors",
                  "value": 0
                }
              ]
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnOrder": [
                "[\"Service\"]",
                "[\"Status\"]",
                "[\"Throughput\"]",
                "[\"Errors\"]",
                "[\"Latency_avg\"]",
                "[\"Latency_p99\"]",
                "[\"dt.entity.service\"]",
                "[\"service_details\"]",
                "[\"rtr_l2_drilldown\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "service_details",
                    "rtr_l2_drilldown"
                  ],
                  "id": 2243588.599999994,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"Availability\"]": 99.02,
                "[\"Errors\"]": 89.88,
                "[\"Latency_p50\"]": 106.8,
                "[\"Latency_p90\"]": 109,
                "[\"Latency_p99\"]": 106,
                "[\"Service\"]": 384.19,
                "[\"Throughput\"]": 98.41,
                "[\"drilldown\"]": 87,
                "[\"rtr_l2_drilldown\"]": 149.38
              },
              "hiddenColumns": [
                [
                  "dt.entity.service"
                ]
              ],
              "hideColumnsForLargeResults": false,
              "lineWrapIds": [
                [
                  "Service"
                ],
                [
                  "Latency_p99"
                ],
                [
                  "drilldown"
                ]
              ],
              "linewrapEnabled": true,
              "rowDensity": "default",
              "sortBy": [
                {
                  "columnId": "[\"Errors\"]",
                  "direction": "descending"
                }
              ]
            },
            "unitsOverrides": [
              {
                "added": 1714406692260,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Availability",
                "suffix": "",
                "unitCategory": "percentage"
              },
              {
                "added": 1714406730982,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Latency_avg",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1715003431114,
                "baseUnit": "microsecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Latency_p99",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1718630613563,
                "baseUnit": "none",
                "decimals": 0,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Requests",
                "suffix": "",
                "unitCategory": "unspecified"
              },
              {
                "added": 1718630622004,
                "baseUnit": "none",
                "decimals": 0,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Errors",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "65": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Row for each pod. Show pod age, sort by age\nShow workload, pod status, pod ready, events, annotation \"app.kubernetes.io/version\"",
          "query": "fetch dt.entity.cloud_application_instance\n| fieldsAdd pod.age = timeframe(resourceCreationTimestamp, to: if(isNull(resourceDeletionTimestamp), now(), else:resourceDeletionTimestamp)), \n  pod.phase = cloudApplicationInstancePhase, \n  condition = currentCondition,\n  pod.resourceDeletionTimestamp = resourceDeletionTimestamp,\n  dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster],\n  dt.entity.cloud_application_namespace = belongs_to[dt.entity.cloud_application_namespace]\n| fieldsAdd pod.state = if((isNotNull(pod.resourceDeletionTimestamp) AND (pod.phase == \"RUNNING\")), \"TERMINATING\", else:pod.phase)\n| parse condition, \"\"\"'{type=' ld:pod.condition ',' ld\"\"\"\n| fieldsAdd cluster.name = entityName(dt.entity.kubernetes_cluster),\n  namespace.name = entityName(dt.entity.cloud_application_namespace),\n  pod.name = entity.name,\n  age = toDuration(pod.age)\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and startsWith(namespace.name, if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-\"), else: concat(\"rtr-\", $Environment, \"-\"))) and\n(\n  endsWith(namespace.name, \"exch-api\") or \n  endsWith(namespace.name, \"exch-reports\") or\n  endsWith(namespace.name, \"exch-portal\")\n)\n| fieldsRemove entity.name, pod.phase, condition, pod.age\n| sort age asc",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "pod.state",
                  "value": "RUNNING"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-warning-default, #eea53c)"
                  },
                  "field": "pod.state",
                  "value": "PENDING"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "pod.state",
                  "value": "TERMINATING"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "pod.condition",
                  "value": "Ready"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-warning-default, #eea53c)"
                  },
                  "field": "pod.condition",
                  "value": "Initialized"
                }
              ]
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnOrder": [
                "[\"id\"]",
                "[\"pod.resourceDeletionTimestamp\"]",
                "[\"dt.entity.kubernetes_cluster\"]",
                "[\"dt.entity.cloud_application_namespace\"]",
                "[\"pod.name\"]",
                "[\"pod.state\"]",
                "[\"pod.condition\"]",
                "[\"age\"]",
                "[\"namespace.name\"]",
                "[\"cluster.name\"]"
              ],
              "hiddenColumns": [
                [
                  "id"
                ],
                [
                  "pod.resourceDeletionTimestamp"
                ],
                [
                  "dt.entity.kubernetes_cluster"
                ],
                [
                  "dt.entity.cloud_application_namespace"
                ]
              ],
              "hideColumnsForLargeResults": false,
              "lineWrapIds": [
                [
                  "entity.name"
                ],
                [
                  "dt.entity.cloud_application_namespace.name"
                ],
                [
                  "age"
                ]
              ]
            }
          }
        },
        "66": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Row for each pod. Show pod age, sort by age\nShow workload, pod status, pod ready, events, annotation \"app.kubernetes.io/version\"",
          "query": "fetch dt.entity.cloud_application_instance\n| fieldsAdd pod.age = timeframe(resourceCreationTimestamp, to: if(isNull(resourceDeletionTimestamp), now(), else:resourceDeletionTimestamp)), \n  pod.phase = cloudApplicationInstancePhase, \n  condition = currentCondition,\n  pod.resourceDeletionTimestamp = resourceDeletionTimestamp,\n  dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster],\n  dt.entity.cloud_application_namespace = belongs_to[dt.entity.cloud_application_namespace]\n| fieldsAdd pod.state = if((isNotNull(pod.resourceDeletionTimestamp) AND (pod.phase == \"RUNNING\")), \"TERMINATING\", else:pod.phase)\n| parse condition, \"\"\"'{type=' ld:pod.condition ',' ld\"\"\"\n| fieldsAdd cluster.name = entityName(dt.entity.kubernetes_cluster),\n  namespace.name = entityName(dt.entity.cloud_application_namespace),\n  pod.name = entity.name,\n  age = toDuration(pod.age)\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and startsWith(namespace.name, if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-\"), else: concat(\"rtr-\", $Environment, \"-\"))) and\n(\n  endsWith(namespace.name, \"cs\")\n)\n| fieldsRemove entity.name, pod.phase, condition, pod.age\n| sort age asc",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "pod.state",
                  "value": "RUNNING"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-warning-default, #eea53c)"
                  },
                  "field": "pod.state",
                  "value": "PENDING"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "pod.state",
                  "value": "TERMINATING"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6862)"
                  },
                  "field": "pod.condition",
                  "value": "Ready"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-warning-default, #eea53c)"
                  },
                  "field": "pod.condition",
                  "value": "Initialized"
                }
              ]
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnOrder": [
                "[\"id\"]",
                "[\"pod.resourceDeletionTimestamp\"]",
                "[\"dt.entity.kubernetes_cluster\"]",
                "[\"dt.entity.cloud_application_namespace\"]",
                "[\"pod.name\"]",
                "[\"pod.state\"]",
                "[\"pod.condition\"]",
                "[\"age\"]",
                "[\"namespace.name\"]",
                "[\"cluster.name\"]"
              ],
              "hiddenColumns": [
                [
                  "id"
                ],
                [
                  "pod.resourceDeletionTimestamp"
                ],
                [
                  "dt.entity.kubernetes_cluster"
                ],
                [
                  "dt.entity.cloud_application_namespace"
                ]
              ],
              "hideColumnsForLargeResults": false,
              "lineWrapIds": [
                [
                  "entity.name"
                ],
                [
                  "dt.entity.cloud_application_namespace.name"
                ],
                [
                  "age"
                ]
              ]
            }
          }
        },
        "67": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch dt.entity.kubernetes_cluster\n| filter matchesValue(id, $ClusterIDs)\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind\n| fieldsAdd affected = if(isNotNull(lookup.affected_entity_ids), \"Un-Healthy\", else: \"Healthy\")\n| sort name asc\n| summarize alert_count = countIf(isNotNull(event.id))\n| fieldsAdd label = if(alert_count == 0, \"OCP Clusters Healthy\", else: \"OCP Clusters Un-Healthy\")",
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
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "field": "label",
                  "value": "OCP Clusters Healthy"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "label",
                  "value": "OCP Clusters Un-Healthy"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "label"
            }
          }
        },
        "68": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch dt.entity.kubernetes_node\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs)\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind\n| fieldsAdd affected = if(isNotNull(lookup.affected_entity_ids), \"Un-Healthy\", else: \"Healthy\")\n| sort name asc\n| summarize alert_count = countIf(isNotNull(event.id))\n| fieldsAdd label = if(alert_count == 0, \"OCP Nodes Healthy\", else: \"OCP Nodes Un-Healthy\")",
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
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "field": "label",
                  "value": "OCP Nodes Healthy"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c62239)"
                  },
                  "field": "label",
                  "value": "OCP Nodes Un-Healthy"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "🔒 SECURITY",
              "labelMode": "none",
              "prefixIcon": "",
              "recordField": "label"
            }
          }
        },
        "69": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { Failed = sum(dt.service.request.failure_count, scalar:true) }, union: TRUE, filter: { matchesValue(dt.entity.cloud_application_namespace, array($ExchangeServicesNamespaceIDs, $ExchangeKongNamespaceIDs)) and isNotNull(entityName(dt.entity.service)) }",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "API Error Count",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Availability",
              "labelMode": "none",
              "recordField": "Failed",
              "trend": {
                "isVisible": true
              }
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
              },
              {
                "added": 1770920136156,
                "baseUnit": "count",
                "decimals": 0,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Failed",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "70": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { Failed = sum(dt.service.request.failure_count, scalar:true) }, union: TRUE, filter: { matchesValue(dt.entity.cloud_application_namespace, array($CSServicesNamespaceIDs, $CSKongNamespaceIDs)) and isNotNull(entityName(dt.entity.service)) }",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "API Error Count",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Availability",
              "labelMode": "none",
              "recordField": "Failed",
              "trend": {
                "isVisible": true
              }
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
              },
              {
                "added": 1770920217720,
                "baseUnit": "count",
                "decimals": 0,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Failed",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "8": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster], belongs_to[dt.entity.cloud_application_namespace]\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(belongs_to[dt.entity.cloud_application_namespace], $CSNamespaceIDs) and matchesValue(cloudApplicationDeploymentTypes, \"KUBERNETES_POD\")\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter endsWith(ns.entity.name, \"app-edb\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n  | fieldsAdd severityValue = if(event.category == \"AVAILABILITY\", 1, \n    else: if(event.category == \"ERROR\", 2, \n      else: if(event.category == \"SLOWDOWN\", 3, \n        else: if(event.category == \"RESOURCE_CONTENTION\", 4, \n          else: if(event.category == \"CUSTOM_ALERT\", 5,\n            else: 0\n          )\n        )\n      )\n    )\n  )\n  | sort severityValue asc\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id,\n  event.kind=lookup.event.kind,\n  cluster = k8s.cluster.name,\n  severityLevel = lookup.event.category,\n  severityValue = lookup.severityValue\n| fieldsAdd severityLevel = if(isNull(severityLevel), \"NONE\", else: severityLevel)\n| sort cluster asc, name asc",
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
                  "id": 4788218.399999976,
                  "value": "NONE"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 4791919.699999988,
                  "value": "AVAILABILITY"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "comparator": "=",
                  "id": 4796265.399999976,
                  "value": "ERROR"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-fair-default, #a9780f)"
                  },
                  "comparator": "=",
                  "id": 4800358.299999952,
                  "value": "SLOWDOWN"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-fireplace-color-06-default, #9033a3)"
                  },
                  "comparator": "=",
                  "id": 4803605.299999952,
                  "value": "RESOURCE_CONTENTION"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "comparator": "=",
                  "id": 4810388.199999988,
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
        }
      },
      "variables": [
        {
          "defaultValue": "OnPrem",
          "editable": true,
          "input": "OnPrem,Cloud",
          "key": "OnPremOrCloud",
          "multiple": false,
          "type": "csv",
          "version": 2,
          "visible": true
        },
        {
          "defaultValue": "uat1",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter matchesPhrase(entity.name, $Environment)\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n// | fieldsAdd cluster.name = entityName(dt.entity.kubernetes_cluster)\n// | filter matchesPhrase(cluster.name, \"app\") or matchesPhrase(cluster.name, \"np\")\n// | fieldsRemove cluster.name\n| dedup dt.entity.kubernetes_cluster",
          "key": "AllClusterIDs",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter matchesPhrase(entity.name, $Environment)\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n// | fieldsAdd cluster.name = entityName(dt.entity.kubernetes_cluster)\n// | filter matchesPhrase(cluster.name, \"app\") or matchesPhrase(cluster.name, \"np\")\n// | fieldsRemove cluster.name\n| fieldsAdd dt.entity.kubernetes_cluster.name = entityName(dt.entity.kubernetes_cluster)\n| fields dt.entity.kubernetes_cluster.name\n| fields dc = if(contains(dt.entity.kubernetes_cluster.name, \"-dc\"), substring(dt.entity.kubernetes_cluster.name, from:lastIndexOf(dt.entity.kubernetes_cluster.name, \"-dc\") + 3), else: \"N/A\")\n| dedup dc",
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
          "key": "ClusterIDs",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "data record()\n| fieldsAdd template = if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-exch\"), else: concat(\"rtr-\", $Environment, \"-exch\"))",
          "key": "ExchangeNamespaceTemplate",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs) \nand matchesPhrase(entity.name, $ExchangeNamespaceTemplate)\n| fields id",
          "key": "ExchangeNamespaceIDs",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs) \nand (\n  matchesValue(entity.name, concat($ExchangeNamespaceTemplate, \"-api\")) or\n  matchesValue(entity.name, concat($ExchangeNamespaceTemplate, \"-reports\")) or\n  matchesValue(entity.name, concat($ExchangeNamespaceTemplate, \"-portal\"))\n)\n| fields id",
          "key": "ExchangeServicesNamespaceIDs",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs) and contains(entity.name, $ExchangeNamespaceTemplate) and contains(entity.name, \"kong\") and contains(entity.name, \"dp\")\n| fields id",
          "key": "ExchangeKongNamespaceIDs",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "data record()\n| fieldsAdd template = if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-cs\"), else: concat(\"rtr-\", $Environment, \"-cs\"))",
          "key": "CSNamespaceTemplate",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs) \nand matchesPhrase(entity.name, $CSNamespaceTemplate)\n| fields id",
          "key": "CSNamespaceIDs",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs) \nand matchesValue(entity.name, $CSNamespaceTemplate)\n| fields id",
          "key": "CSServicesNamespaceIDs",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs) and contains(entity.name, $CSNamespaceTemplate) and contains(entity.name, \"kong\") and contains(entity.name, \"dp\")\n| fields id",
          "key": "CSKongNamespaceIDs",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs)\nand in(dt.entity.cloud_application_namespace, array($CSNamespaceIDs, $ExchangeNamespaceIDs))\n\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.kubernetes_node], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.node\"\n| lookup [fetch dt.entity.kubernetes_node], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.node\"\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n| summarize {\n\t    affectedNodes = collectDistinct(lookup.affected.entity.nodeentity.name),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespaceentity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name)\n}, \nby:{display_id}\n\n| fields Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedNodes,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))\n| sort  Affected asc",
          "key": "Problem_Entity",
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
