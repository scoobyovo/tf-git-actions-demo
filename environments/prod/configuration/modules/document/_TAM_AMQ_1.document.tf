# ID ac8f5326-8f7c-4387-976b-1bc27098ae30
resource "dynatrace_document" "_TAM_AMQ_1" {
  name      = "[TAM] AMQ"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "0": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 3
        },
        "10": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 17
        },
        "11": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 17
        },
        "12": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 17
        },
        "13": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 17
        },
        "14": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 22
        },
        "15": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 22
        },
        "16": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 22
        },
        "17": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 22
        },
        "18": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 40
        },
        "19": {
          "h": 4,
          "w": 24,
          "x": 0,
          "y": 44
        },
        "22": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 48
        },
        "23": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 48
        },
        "24": {
          "h": 2,
          "w": 12,
          "x": 12,
          "y": 0
        },
        "25": {
          "h": 2,
          "w": 12,
          "x": 0,
          "y": 0
        },
        "26": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 39
        },
        "27": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 2
        },
        "28": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 7
        },
        "29": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 16
        },
        "30": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 21
        },
        "31": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 52
        },
        "32": {
          "h": 9,
          "w": 24,
          "x": 0,
          "y": 53
        },
        "33": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 40
        },
        "34": {
          "h": 4,
          "w": 8,
          "x": 0,
          "y": 8
        },
        "35": {
          "h": 4,
          "w": 4,
          "x": 8,
          "y": 12
        },
        "36": {
          "h": 4,
          "w": 4,
          "x": 16,
          "y": 12
        },
        "37": {
          "h": 4,
          "w": 4,
          "x": 12,
          "y": 12
        },
        "38": {
          "h": 4,
          "w": 4,
          "x": 20,
          "y": 12
        },
        "39": {
          "h": 4,
          "w": 8,
          "x": 8,
          "y": 8
        },
        "4": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 3
        },
        "40": {
          "h": 4,
          "w": 8,
          "x": 16,
          "y": 8
        },
        "41": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 33
        },
        "42": {
          "h": 5,
          "w": 12,
          "x": 0,
          "y": 28
        },
        "43": {
          "h": 5,
          "w": 12,
          "x": 12,
          "y": 28
        },
        "44": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 26
        },
        "5": {
          "h": 4,
          "w": 8,
          "x": 0,
          "y": 12
        }
      },
      "settings": {},
      "tiles": {
        "0": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { max(artemis_connection_count), value.A = avg(artemis_connection_count, scalar: true) }, by: { k8s.namespace.name, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "k8s.namespace.name",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "max",
                  "key": "artemis_connection_count"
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
          "title": "Connections",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "10": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { max(artemis_delivering_message_count), value.A = avg(artemis_delivering_message_count, scalar: true) }, by: { address, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }) AND matchesValue(queue, { $Queue }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "address",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) address in ($Address)  queue in ($Queue) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "max",
                  "key": "artemis_delivering_message_count"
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
          "title": "Delivering Messages",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "11": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { avg(artemis_delivering_persistent_size), value.A = avg(artemis_delivering_persistent_size, scalar: true) }, by: { address, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }) AND matchesValue(queue, { $Queue }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "address",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) address in ($Address)  queue in ($Queue) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "avg",
                  "key": "artemis_delivering_persistent_size"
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
          "title": "Average Delivering Size",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "unitsOverrides": [
              {
                "added": 1752585205624,
                "baseUnit": "byte",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(artemis_delivering_persistent_size)",
                "suffix": "",
                "unitCategory": "data"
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
          "query": "timeseries { max(artemis_delivering_durable_message_count), value.A = avg(artemis_delivering_durable_message_count, scalar: true) }, by: { address, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }) AND matchesValue(queue, { $Queue }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "address",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) address in ($Address)  queue in ($Queue) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "max",
                  "key": "artemis_delivering_durable_message_count"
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
          "title": "Delivering Durable Messages",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "13": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { avg(artemis_delivering_durable_persistent_size), value.A = avg(artemis_delivering_durable_persistent_size, scalar: true) }, by: { address, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }) AND matchesValue(queue, { $Queue }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "address",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) address in ($Address)  queue in ($Queue) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "avg",
                  "key": "artemis_delivering_durable_persistent_size"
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
          "title": "Average Delivering Durable Size",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "unitsOverrides": [
              {
                "added": 1752585205624,
                "baseUnit": "byte",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(artemis_delivering_durable_persistent_size)",
                "suffix": "",
                "unitCategory": "data"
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
          "query": "timeseries { max(artemis_scheduled_message_count), value.A = avg(artemis_scheduled_message_count, scalar: true) }, by: { address, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }) AND matchesValue(queue, { $Queue }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "address",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) address in ($Address)  queue in ($Queue) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "max",
                  "key": "artemis_scheduled_message_count"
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
          "title": "Scheduled Messages",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "15": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { avg(artemis_scheduled_persistent_size), value.A = avg(artemis_scheduled_persistent_size, scalar: true) }, by: { address, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }) AND matchesValue(queue, { $Queue }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "address",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) address in ($Address)  queue in ($Queue) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "avg",
                  "key": "artemis_scheduled_persistent_size"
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
          "title": "Average Scheduled Size",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "unitsOverrides": [
              {
                "added": 1752585205624,
                "baseUnit": "byte",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(artemis_delivering_persistent_size)",
                "suffix": "",
                "unitCategory": "data"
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
          "query": "timeseries { max(artemis_scheduled_durable_message_count), value.A = avg(artemis_scheduled_durable_message_count, scalar: true) }, by: { address, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }) AND matchesValue(queue, { $Queue }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "address",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) address in ($Address)  queue in ($Queue) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "max",
                  "key": "artemis_scheduled_durable_message_count"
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
          "title": "Scheduled Durable Messages",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "17": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { avg(artemis_scheduled_durable_persistent_size), value.A = avg(artemis_scheduled_durable_persistent_size, scalar: true) }, by: { address, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }) AND matchesValue(queue, { $Queue }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "address",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) address in ($Address)  queue in ($Queue) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "avg",
                  "key": "artemis_scheduled_durable_persistent_size"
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
          "title": "Average Scheduled Durable Size",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "unitsOverrides": [
              {
                "added": 1752585205624,
                "baseUnit": "byte",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(artemis_delivering_durable_persistent_size)",
                "suffix": "",
                "unitCategory": "data"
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
          "query": "timeseries sum(dt.kubernetes.container.cpu_usage, rollup:sum, rate:1m),\nby: { k8s.pod.name, k8s.cluster.name },\nfilter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(k8s.namespace.name, $Namespace)",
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(dt.kubernetes.container.cpu_usage, rollup:sum, rate:1m)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Kubernetes: Container - CPU usage"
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
                "k8s.pod.name",
                "k8s.cluster.name"
              ]
            }
          }
        },
        "19": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(dt.kubernetes.container.memory_working_set, rollup:sum, rate:1m),\nby: { k8s.pod.name, k8s.cluster.name },\nfilter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(k8s.namespace.name, $Namespace)",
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(dt.kubernetes.container.memory_working_set, rollup:sum, rate:1m)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Kubernetes: Container - CPU usage"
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
                "k8s.pod.name",
                "k8s.cluster.name"
              ]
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
          "query": "timeseries { read = avg(dt.process.io.bytes_read), write = avg(dt.process.io.bytes_written) },\nfilter: matchesValue(k8s.pod.uid, $PodUIDs),\nby: { k8s.pod.uid, dt.entity.kubernetes_cluster }\n| lookup [\n  fetch dt.entity.cloud_application_instance\n  | filter matchesValue(resourceUid, $PodUIDs)\n], sourceField:k8s.pod.uid, lookupField:resourceUid,  fields: { entity.name}\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "I/O Read \u0026 Write",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "entity.name",
                "read",
                "write",
                "k8s.cluster.name"
              ]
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
          "query": "timeseries { read = avg(dt.process.io.req_bytes_read), write = avg(dt.process.io.req_bytes_write) },\nfilter: matchesValue(k8s.pod.uid, $PodUIDs),\nby: { k8s.pod.uid, dt.entity.kubernetes_cluster }\n| lookup [\n  fetch dt.entity.cloud_application_instance\n  | filter matchesValue(resourceUid, $PodUIDs)\n], sourceField:k8s.pod.uid, lookupField:resourceUid,  fields: { entity.name}\n| fieldsAdd k8s.cluster.name = entityName(dt.entity.kubernetes_cluster)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "I/O Requested Read \u0026 Write",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "entity.name",
                "read",
                "write",
                "k8s.cluster.name"
              ]
            }
          }
        },
        "24": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace.name, $Namespace) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace))\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")\n| summarize closed = countIf(Status == \"🟢 CLOSED\")",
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
        "25": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace.name, $Namespace) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace))\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")\n| summarize open = countIf(Status == \"🔴 OPEN\")",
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
        "26": {
          "content": "# Infrastructure - Pod",
          "type": "markdown"
        },
        "27": {
          "content": "# Connections \u0026 Consumers",
          "type": "markdown"
        },
        "28": {
          "content": "# Messages",
          "type": "markdown"
        },
        "29": {
          "content": "# Delivering",
          "type": "markdown"
        },
        "30": {
          "content": "# Scheduled",
          "type": "markdown"
        },
        "31": {
          "content": "# Alerts \n\n\n",
          "type": "markdown"
        },
        "32": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $NamespaceIDs)) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace))\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.kubernetes_node], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.node\"\n| lookup [fetch dt.entity.kubernetes_node], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.node\"\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedNodes = collectDistinct(lookup.affected.entity.nodeentity.name),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedNodes,affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedNodes,affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")",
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
        "33": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries result = sum(dt.kubernetes.container.cpu_throttled, default:0, rollup:avg), nonempty:true, by:{k8s.pod.name, k8s.cluster.name}, filter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(k8s.namespace.name, $Namespace) \n| fieldsAdd metricName = \"Kubernetes: Container - CPU throttled\"",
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
                "k8s.pod.name",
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
        "34": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries max(artemis_message_count), by: { address, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }) AND matchesValue(queue, { $Queue }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "address",
                  "k8s.cluster.name"
                ],
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) address in ($Address)  queue in ($Queue) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "max",
                  "key": "artemis_message_count"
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
          "title": "Queue Depth",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "35": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(artemis_messages_added),\nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) \n  and matchesValue(k8s.namespace.name, $Namespace)\n  and matchesValue(broker, $Broker)\n  and matchesValue(address, $Address),\nby: { address, k8s.cluster.name }\n| fieldsAdd delta = arrayDelta(`sum(artemis_messages_added)`)\n| fieldsRemove `sum(artemis_messages_added)`",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Messages Added",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "36": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(artemis_messages_killed),\nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) \n  and matchesValue(k8s.namespace.name, $Namespace)\n  and matchesValue(broker, $Broker)\n  and matchesValue(address, $Address),\nby: { address, k8s.cluster.name }\n| fieldsAdd delta = arrayDelta(`sum(artemis_messages_killed)`)\n| fieldsRemove `sum(artemis_messages_killed)`",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Messages Killed",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "37": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(artemis_messages_acknowledged),\nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) \n  and matchesValue(k8s.namespace.name, $Namespace)\n  and matchesValue(broker, $Broker)\n  and matchesValue(address, $Address),\nby: { address, k8s.cluster.name }\n| fieldsAdd delta = arrayDelta(`sum(artemis_messages_acknowledged)`)\n| fieldsRemove `sum(artemis_messages_acknowledged)`",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Messages Acknowledged",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "38": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(artemis_messages_expired),\nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) \n  and matchesValue(k8s.namespace.name, $Namespace)\n  and matchesValue(broker, $Broker)\n  and matchesValue(address, $Address),\nby: { address, k8s.cluster.name }\n| fieldsAdd delta = arrayDelta(`sum(artemis_messages_expired)`)\n| fieldsRemove `sum(artemis_messages_expired)`",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Messages Expired",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "39": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(artemis_routed_message_count),\nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) \n  and matchesValue(k8s.namespace.name, $Namespace)\n  and matchesValue(broker, $Broker)\n  and matchesValue(address, $Address),\nby: { address, k8s.cluster.name }\n| fieldsAdd delta = arrayDelta(`sum(artemis_routed_message_count)`)\n| fieldsRemove `sum(artemis_routed_message_count)`",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Routed Messages",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries max(artemis_consumer_count), by: { address, k8s.cluster.name }, filter: { matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "address",
                  "k8s.cluster.name"
                ],
                "datatype": "metrics",
                "filter": "k8s.namespace.name in ($Namespace) dt.entity.kubernetes_cluster in ($ClusterIDs) broker in ($Broker) address in ($Address)  ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "max",
                  "key": "artemis_consumer_count"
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
          "title": "Consumers",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "40": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(artemis_unrouted_message_count),\nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) \n  and matchesValue(k8s.namespace.name, $Namespace)\n  and matchesValue(broker, $Broker)\n  and matchesValue(address, $Address),\nby: { address, k8s.cluster.name }\n| fieldsAdd delta = arrayDelta(`sum(artemis_unrouted_message_count)`)\n| fieldsRemove `sum(artemis_unrouted_message_count)`",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Unrouted Messages",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "41": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter span.kind == \"producer\" and code.function == \"send\"\n| fieldsKeep trace.id, span.id, span.parent_id, subtrace.id, start_time, end_time, dt.entity.cloud_application_namespace, dt.entity.kubernetes_cluster, duration, code.function, messaging.destination.name\n| fields dt.entity.cloud_application_namespace.name = entityName(dt.entity.cloud_application_namespace), dt.entity.kubernetes_cluster, messaging.destination.name, duration, code.function, start_time, trace.id, span.id, span.parent_id, subtrace.id\n| filter startsWith(dt.entity.cloud_application_namespace.name, $TeamNamespaceTemplate) and\n  matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs)\n| filter matchesValue(messaging.destination.name, $Address)\n| summarize { average_duration = avg(duration), `99th.percentile.duration` = percentile(duration, 99), max_duration = max(duration), count = count() }, by: { messaging.destination.name }\n| sort average_duration desc",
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
              "hideColumnsForLargeResults": true,
              "sortBy": [
                {
                  "columnId": "[\"messaging.destination.name\"]",
                  "direction": "ascending"
                }
              ]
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
          "query": "fetch spans\n| filter span.kind == \"producer\" and code.function == \"send\"\n| fieldsKeep trace.id, span.id, span.parent_id, subtrace.id, start_time, end_time, dt.entity.cloud_application_namespace, dt.entity.kubernetes_cluster, duration, code.function, messaging.destination.name\n| fields dt.entity.cloud_application_namespace.name = entityName(dt.entity.cloud_application_namespace), dt.entity.kubernetes_cluster, messaging.destination.name, duration, code.function, start_time, trace.id, span.id, span.parent_id, subtrace.id\n| filter startsWith(dt.entity.cloud_application_namespace.name, $TeamNamespaceTemplate) and\n  matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs)\n| makeTimeseries { average_duration = avg(duration) }, by: { messaging.destination.name }\n| sort messaging.destination.name desc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Avg Response Time",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "unitsOverrides": [
              {
                "added": 1772831170079,
                "baseUnit": "nanosecond",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "average_duration",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "43": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter span.kind == \"producer\" and code.function == \"send\"\n| fieldsKeep trace.id, span.id, span.parent_id, subtrace.id, start_time, end_time, dt.entity.cloud_application_namespace, dt.entity.kubernetes_cluster, duration, code.function, messaging.destination.name\n| fields dt.entity.cloud_application_namespace.name = entityName(dt.entity.cloud_application_namespace), dt.entity.kubernetes_cluster, messaging.destination.name, duration, code.function, start_time, trace.id, span.id, span.parent_id, subtrace.id\n| filter startsWith(dt.entity.cloud_application_namespace.name, $TeamNamespaceTemplate) and\n  matchesValue(dt.entity.kubernetes_cluster, $AllClusterIDs)\n| makeTimeseries { `99th.percentile.duration` = percentile(duration, 99) }, by: { messaging.destination.name }\n| sort messaging.destination.name desc",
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
            "autoSelectVisualization": true,
            "unitsOverrides": [
              {
                "added": 1772831170079,
                "baseUnit": "nanosecond",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "99th.percentile.duration",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "44": {
          "content": "# Response Times \n\nPanels in this section only filter data based on the following variables: OnPremOrCloud, Environment, Team",
          "type": "markdown"
        },
        "5": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { \n  acknowledged = max(artemis_messages_acknowledged, scalar:true), \n  added = max(artemis_messages_added, scalar:true),\n  expired = max(artemis_messages_expired, scalar:true),\n  killed = max(artemis_messages_killed, scalar:true)\n},\nby: { address, k8s.cluster.name },\nfilter: matchesValue(k8s.namespace.name, { $Namespace }) AND matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(broker, { $Broker }) AND matchesValue(address, { $Address }),\nunion: true",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Messages States",
          "type": "data",
          "visualization": "categoricalBarChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "categoricalBarChartSettings": {
                "categoryAxisLabel": "address",
                "isCategoryLabelVisible": false,
                "isValueLabelVisible": false,
                "layout": "vertical",
                "tooltipVariant": "grouped",
                "valueAxis": [
                  "acknowledged",
                  "added",
                  "expired",
                  "killed"
                ],
                "valueAxisLabel": "acknowledged,added,expired,killed"
              },
              "categoryOverrides": {
                "acknowledged": {
                  "added": 4146337.5999999996,
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-swamps-color-01-default, #006650)"
                  }
                },
                "added": {
                  "added": 4152178.5999999996,
                  "color": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  }
                },
                "expired": {
                  "added": 4140526.5999999996,
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  }
                },
                "killed": {
                  "added": 4135427.5999999996,
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-unacceptable-default, #cd3741)"
                  }
                }
              },
              "truncationMode": "middle"
            },
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-unacceptable-default, #cd3741)"
                  },
                  "field": "killed",
                  "value": null
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-poor-default, #d56b1a)"
                  },
                  "field": "expired",
                  "value": null
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-swamps-color-01-default, #006650)"
                  },
                  "field": "acknowledged",
                  "value": null
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-themed-blue-steel-color-05-default, #134fc9)"
                  },
                  "field": "added",
                  "value": null
                }
              ]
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter endsWith(entity.name, \"amq\") and\n  if($OnPremOrCloud == \"Cloud\", startsWith(entity.name, \"ns\"), else: startsWith(entity.name, \"rtr\"))\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields environment = if($OnPremOrCloud == \"Cloud\", substring(entity.name, from:3, to: indexOf(entity.name, \"-rtr\")),\n  else: substring(entity.name, from: 4, to: if(indexOf(entity.name, \"-cs\") != -1, indexOf(entity.name, \"-cs\"), else: indexOf(entity.name, \"-exch\"))))\n| dedup environment",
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
          "defaultValue": "C\u0026S",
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
          "input": "data record()\n| fieldsAdd template = if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-\", $TeamStripped), else: concat(\"rtr-\", $Environment, \"-\", $TeamStripped))",
          "key": "TeamNamespaceTemplate",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster],$ClusterIDs) and matchesPhrase(entity.name, $TeamNamespaceTemplate) and endsWith(entity.name, \"amq\")\n| fields entity.name\n| dedup entity.name",
          "key": "Namespace",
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
          "input": "fetch dt.entity.cloud_application_instance\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs) and matchesValue(namespaceName, $Namespace)\n| fields resourceUid",
          "key": "PodUIDs",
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
          "input": "timeseries max(artemis_routed_message_count), by: { broker }, filter: matchesValue(k8s.namespace.name, $Namespace) AND matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs)\n| fields broker\n| dedup broker",
          "key": "Broker",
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
          "input": "timeseries max(artemis_routed_message_count), by: { address }, filter: matchesValue(k8s.namespace.name, $Namespace) and matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and matchesValue(broker, $Broker)\n| fields address\n| dedup address",
          "key": "Address",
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
          "input": "timeseries max(artemis_consumer_count), by: { queue }, filter: matchesValue(k8s.namespace.name, $Namespace) and matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and matchesValue(broker, $Broker) and matchesValue(address, $Address)\n| fields queue\n// | filter startsWith(queue, \"queue\")\n| dedup queue",
          "key": "Queue",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster],$ClusterIDs) and matchesPhrase(entity.name, $TeamNamespaceTemplate) and matchesValue(entity.name, $Namespace)\n| fields id",
          "key": "NamespaceIDs",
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
