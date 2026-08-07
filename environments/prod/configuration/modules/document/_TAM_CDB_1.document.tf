# ID 8fb0e6ce-764b-4059-8ad3-4cf1c540e20c
resource "dynatrace_document" "_TAM_CDB_1" {
  name      = "[TAM] CDB"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "14": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 32
        },
        "16": {
          "h": 5,
          "w": 24,
          "x": 0,
          "y": 15
        },
        "17": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 32
        },
        "19": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 32
        },
        "20": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 32
        },
        "21": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 2
        },
        "22": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 31
        },
        "23": {
          "h": 6,
          "w": 8,
          "x": 16,
          "y": 20
        },
        "24": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 7
        },
        "25": {
          "h": 2,
          "w": 12,
          "x": 12,
          "y": 0
        },
        "26": {
          "h": 2,
          "w": 12,
          "x": 0,
          "y": 0
        },
        "27": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 40
        },
        "28": {
          "h": 9,
          "w": 24,
          "x": 0,
          "y": 41
        },
        "29": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 14
        },
        "30": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 3
        },
        "31": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 36
        },
        "32": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 36
        },
        "33": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 26
        },
        "34": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 27
        },
        "35": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 27
        },
        "36": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 27
        },
        "37": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 27
        },
        "38": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 8
        },
        "40": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 8
        },
        "7": {
          "h": 6,
          "w": 16,
          "x": 0,
          "y": 20
        },
        "9": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 3
        }
      },
      "settings": {},
      "tiles": {
        "14": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { max(clock_offset_meannanos), value.A = avg(clock_offset_meannanos, scalar: true) }, by: { k8s.pod.name, k8s.cluster.name }, filter: { matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(dt.entity.cloud_application_namespace, { $NamespaceIDs }) AND matchesValue(dt.entity.cloud_application_instance, { $PodIDs }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "k8s.pod.name",
                  "k8s.cluster.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "dt.entity.kubernetes_cluster in ($ClusterIDs) dt.entity.cloud_application_namespace in ($NamespaceIDs) dt.entity.cloud_application_instance in ($PodIDs) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "max",
                  "key": "clock_offset_meannanos"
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
          "title": "Time Offset",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "max(clock_offset_meannanos)"
                ],
                "timestamp": "timeframe"
              },
              "gapPolicy": "connect",
              "leftYAxisSettings": {
                "label": "clock_offset_meannanos"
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
                "added": 1750278893031,
                "baseUnit": "nanosecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": "millisecond",
                "identifier": "max(clock_offset_meannanos)",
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
          "query": "fetch spans\n| filter matchesValue(db.namespace, $DBServices) and isNotNull(db.query.text)\n| fieldsKeep trace.id, span.id, span.parent_id, subtrace.id, start_time, end_time, dt.entity.cloud_application, duration, code.function, db.namespace, db.query.text\n| fields dt.entity.cloud_application.name = entityName(dt.entity.cloud_application), db.namespace, duration, code.function, db.query.text, start_time, trace.id, span.id, span.parent_id, subtrace.id\n| summarize { average_duration = avg(duration), `99th.percentile.duration` = percentile(duration, 99), max_duration = max(duration), count = count() }, by: { db.namespace, db.query.text }\n| sort average_duration desc",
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
              "columnOrder": [
                "[\"db.namespace\"]",
                "[\"db.query.text\"]",
                "[\"average_duration\"]",
                "[\"99th.percentile.duration\"]",
                "[\"max_duration\"]",
                "[\"count\"]"
              ],
              "columnWidths": {
                "[\"average_duration\"]": 147,
                "[\"db.query.text\"]": 795.16
              },
              "lineWrapIds": [
                [
                  "db.query.text"
                ]
              ],
              "linewrapEnabled": true,
              "sortBy": [
                {
                  "columnId": "[\"max_duration\"]",
                  "direction": "descending"
                }
              ]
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
          "query": "timeseries { avg(dt.kubernetes.persistentvolumeclaim.available), value.A = avg(dt.kubernetes.persistentvolumeclaim.available, scalar: true) }, by: { k8s.cluster.name, k8s.persistent_volume_claim.name }, filter: { matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(dt.entity.cloud_application_namespace, { $NamespaceIDs }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "k8s.cluster.name",
                  "k8s.persistent_volume_claim.name"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "dt.entity.kubernetes_cluster in ($ClusterIDs) dt.entity.cloud_application_namespace in ($NamespaceIDs) ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "avg",
                  "key": "dt.kubernetes.persistentvolumeclaim.available"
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
          "title": "PVC Available",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "avg(dt.kubernetes.persistentvolumeclaim.available)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Kubernetes: PVC - available"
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
                "k8s.cluster.name",
                "k8s.persistent_volume_claim.name"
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
          "query": "timeseries result = sum(dt.kubernetes.container.cpu_usage, default:0, rollup:avg), nonempty:true, by:{dt.entity.kubernetes_cluster, dt.entity.cloud_application_instance}, filter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs) | fieldsAdd metricName = \"Kubernetes: Container - CPU usage\"\n// | append[timeseries result = sum(dt.kubernetes.container.cpu_throttled, default:0, rollup:avg), nonempty:true, by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - CPU throttled\"]\n// | append[timeseries result = sum(dt.kubernetes.container.requests_cpu, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - CPU requests\"]\n// | append[timeseries result = sum(dt.kubernetes.container.limits_cpu, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"CPU limits\"]\n| fieldsAdd pod.name = entityName(dt.entity.cloud_application_instance), cluster.name = entityName(dt.entity.kubernetes_cluster)",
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
                "cluster.name"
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
        "20": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries result=sum(dt.kubernetes.container.memory_working_set, default:0, rollup:avg), nonempty:true, by:{dt.entity.kubernetes_cluster, dt.entity.cloud_application_instance}, filter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs) | fieldsAdd metricName = \"Kubernetes: Container - working set memory\"\n// | append[timeseries result=sum(dt.kubernetes.container.requests_memory, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - memory requests\"]\n// | append[timeseries result=sum(dt.kubernetes.container.limits_memory, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods)  | fieldsAdd metricName = \"Kubernetes: Container - memory limits\"]\n| fieldsAdd pod.name = entityName(dt.entity.cloud_application_instance), cluster.name = entityName(dt.entity.kubernetes_cluster)",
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
                "cluster.name"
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
        "21": {
          "content": "# SQL Connections",
          "type": "markdown"
        },
        "22": {
          "content": "# Infrastructure - Pod",
          "type": "markdown"
        },
        "23": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries {failed_backups = sum(schedules_BACKUP_failed, default: 0, scalar:true)}, by: {dt.entity.kubernetes_cluster, dt.entity.cloud_application_instance}, filter: { in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs) }\n| fieldsAdd pod.name = entityName(dt.entity.cloud_application_instance), cluster.name = entityName(dt.entity.kubernetes_cluster)\n| fieldsRemove timeframe, interval\n| sort cluster.name asc, pod.name asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "timeframe": {
            "tileTimeframe": {
              "from": "now()-30d",
              "to": "now()"
            },
            "tileTimeframeEnabled": false
          },
          "title": "Failed Backup Jobs",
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
                    "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                  },
                  "field": "failed_backups",
                  "value": 1
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                  },
                  "field": "failed_backups",
                  "value": 0
                }
              ]
            },
            "table": {
              "colorThresholdTarget": "background",
              "columnOrder": [
                "[\"dt.entity.kubernetes_cluster\"]",
                "[\"dt.entity.cloud_application_instance\"]",
                "[\"failed_backups\"]",
                "[\"pod.name\"]",
                "[\"cluster.name\"]"
              ],
              "enableThresholdInRow": true,
              "hiddenColumns": [
                [
                  "dt.entity.kubernetes_cluster"
                ],
                [
                  "dt.entity.cloud_application_instance"
                ]
              ],
              "selectedColumnForRowThreshold": "failed_backups"
            },
            "unitsOverrides": [
              {
                "added": 1750349768112,
                "baseUnit": "none",
                "decimals": 0,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "failed_backups",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "24": {
          "content": "# RPC Connections",
          "type": "markdown"
        },
        "25": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace) or\n  matchesValue(dt.entity.service, $DBServiceIDs))\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")\n| summarize closed = countIf(Status == \"🟢 CLOSED\")",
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
        "26": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace) or\n  matchesValue(dt.entity.service, $DBServiceIDs))\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")\n| summarize open = countIf(Status == \"🔴 OPEN\")",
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
        "27": {
          "content": "# Alerts \n\n\n",
          "type": "markdown"
        },
        "28": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace) or \n  matchesValue(dt.entity.service, $DBServiceIDs))\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.kubernetes_node], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.node\"\n| lookup [fetch dt.entity.kubernetes_node], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.node\"\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedNodes = collectDistinct(lookup.affected.entity.nodeentity.name),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedNodes,affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedNodes,affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")",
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
        "29": {
          "content": "# Query Performance Analysis",
          "type": "markdown"
        },
        "30": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { sum(sql_conn_latency_sum), sum(sql_conn_latency_count) }, union: TRUE, by: { k8s.pod.name, k8s.cluster.name }, filter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) AND matchesValue(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs)\n| fieldsAdd C = `sum(sql_conn_latency_sum)`[]/`sum(sql_conn_latency_count)`[]",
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
                  "C"
                ]
              },
              "gapPolicy": "connect",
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
                "added": 1766074441981,
                "baseUnit": "nanosecond",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "C",
                "suffix": "",
                "unitCategory": "time"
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
          "query": "timeseries avg(sys_cpu_combined_percent_normalized), by: {dt.entity.kubernetes_cluster, dt.entity.cloud_application_instance}, filter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs)\n| fieldsAdd dt.entity.cloud_application_instance.name = entityName(dt.entity.cloud_application_instance), dt.entity.kubernetes_cluster.name = entityName(dt.entity.kubernetes_cluster)",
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              }
            },
            "dataMapping": {
              "displayedFields": [
                "dt.entity.cloud_application_instance.name",
                "dt.entity.kubernetes_cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1767972510059,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_cpu_combined_percent_normalized)",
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
          "query": "timeseries avg(sys_rss), by: {dt.entity.kubernetes_cluster, dt.entity.cloud_application_instance}, filter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs)\n| fieldsAdd dt.entity.cloud_application_instance.name = entityName(dt.entity.cloud_application_instance), dt.entity.kubernetes_cluster.name = entityName(dt.entity.kubernetes_cluster)",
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              }
            },
            "dataMapping": {
              "displayedFields": [
                "dt.entity.cloud_application_instance.name",
                "dt.entity.kubernetes_cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1767972510059,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_cpu_combined_percent_normalized)",
                "suffix": "",
                "unitCategory": "percentage"
              },
              {
                "added": 1767973004561,
                "baseUnit": "byte",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_rss)",
                "suffix": "",
                "unitCategory": "data"
              }
            ]
          }
        },
        "33": {
          "content": "# Transaction Volume",
          "type": "markdown"
        },
        "34": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Number of restarts due to an abort by a concurrent transaction (usually due to deadlock)",
          "query": "timeseries max(txn_restarts_txnaborted), by: {dt.entity.kubernetes_cluster, dt.entity.cloud_application_instance}, filter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs)\n| fieldsAdd dt.entity.cloud_application_instance.name = entityName(dt.entity.cloud_application_instance), dt.entity.kubernetes_cluster.name = entityName(dt.entity.kubernetes_cluster)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Aborted - Usually Deadlocks",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              }
            },
            "dataMapping": {
              "displayedFields": [
                "dt.entity.cloud_application_instance.name",
                "dt.entity.kubernetes_cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1767972510059,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_cpu_combined_percent_normalized)",
                "suffix": "",
                "unitCategory": "percentage"
              },
              {
                "added": 1767973004561,
                "baseUnit": "byte",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_rss)",
                "suffix": "",
                "unitCategory": "data"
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
          "description": "",
          "query": "timeseries max(sql_select_count), by: {dt.entity.kubernetes_cluster, dt.entity.cloud_application_instance}, filter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs)\n| fieldsAdd dt.entity.cloud_application_instance.name = entityName(dt.entity.cloud_application_instance), dt.entity.kubernetes_cluster.name = entityName(dt.entity.kubernetes_cluster)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Select",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              }
            },
            "dataMapping": {
              "displayedFields": [
                "dt.entity.cloud_application_instance.name",
                "dt.entity.kubernetes_cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1767972510059,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_cpu_combined_percent_normalized)",
                "suffix": "",
                "unitCategory": "percentage"
              },
              {
                "added": 1767973004561,
                "baseUnit": "byte",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_rss)",
                "suffix": "",
                "unitCategory": "data"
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
          "description": "",
          "query": "timeseries max(sql_update_count), by: {dt.entity.kubernetes_cluster, dt.entity.cloud_application_instance}, filter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs)\n| fieldsAdd dt.entity.cloud_application_instance.name = entityName(dt.entity.cloud_application_instance), dt.entity.kubernetes_cluster.name = entityName(dt.entity.kubernetes_cluster)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Update",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              }
            },
            "dataMapping": {
              "displayedFields": [
                "dt.entity.cloud_application_instance.name",
                "dt.entity.kubernetes_cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1767972510059,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_cpu_combined_percent_normalized)",
                "suffix": "",
                "unitCategory": "percentage"
              },
              {
                "added": 1767973004561,
                "baseUnit": "byte",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_rss)",
                "suffix": "",
                "unitCategory": "data"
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
          "description": "",
          "query": "timeseries max(sql_txn_commit_count), by: {dt.entity.kubernetes_cluster, dt.entity.cloud_application_instance}, filter: in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs)\n| fieldsAdd dt.entity.cloud_application_instance.name = entityName(dt.entity.cloud_application_instance), dt.entity.kubernetes_cluster.name = entityName(dt.entity.kubernetes_cluster)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Commit",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              }
            },
            "dataMapping": {
              "displayedFields": [
                "dt.entity.cloud_application_instance.name",
                "dt.entity.kubernetes_cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1767972510059,
                "baseUnit": "percent",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_cpu_combined_percent_normalized)",
                "suffix": "",
                "unitCategory": "percentage"
              },
              {
                "added": 1767973004561,
                "baseUnit": "byte",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(sys_rss)",
                "suffix": "",
                "unitCategory": "data"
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
          "query": "timeseries {avg_latency = avg(rpc_connection_avg_round_trip_latency)},\nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs),\nby: { node_id, remote_node_id, k8s.cluster.name }\n| fieldsAdd node_id_long = toLong(node_id), remote_node_id_long = toLong(remote_node_id)\n| filterOut remote_node_id_long == 0\n| sort node_id_long asc, remote_node_id_long asc\n| fieldsAdd from_cluster = k8s.cluster.name, from_node_id = node_id, to_node_id = remote_node_id\n| lookup [\n  timeseries {avg_latency = avg(rpc_connection_avg_round_trip_latency)},\n  filter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs),\n  by: { node_id, k8s.cluster.name }\n  | fields node_id, k8s.cluster.name\n], sourceField:remote_node_id, lookupField:node_id, fields: { to_cluster = k8s.cluster.name }\n| fieldsAdd avg_latency = arrayLast(avg_latency)\n| fieldsAdd from_dc = substring(from_cluster, from:indexOf(from_cluster, \"-dc\") + 1),\n  to_dc = substring(to_cluster, from:indexOf(to_cluster, \"-dc\") + 1)\n| fieldsAdd from_node_id = concat(from_dc, \" \", from_node_id),\n  to_node_id = concat(to_dc, \" \", to_node_id)\n| filter isNotNull(to_cluster)\n| fieldsRemove k8s.cluster.name, node_id, remote_node_id, from_cluster, to_cluster\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "RPC Latency",
          "type": "data",
          "visualization": "heatmap",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "axes": {
              "xAxis": {
                "label": "To Node ID",
                "position": "top",
                "showLabel": true
              },
              "yAxis": {
                "label": "From Node ID",
                "showLabel": true
              }
            },
            "colorModeType": {
              "numericColorPalette": "orange-blue",
              "sequentialCustomColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-none-default, #2c2f3f)"
                  },
                  "comparator": "≥",
                  "id": 7207692.1000000015,
                  "value": 0
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "comparator": "≥",
                  "id": 7221949.1000000015,
                  "value": 1
                }
              ]
            },
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "color-palette",
                  "colorPalette": "orange-blue",
                  "comparator": "≥",
                  "field": "",
                  "value": null
                }
              ]
            },
            "dataMapping": {
              "xAxis": "to_node_id",
              "yAxis": "from_node_id"
            },
            "unitsOverrides": [
              {
                "added": 1770998392089,
                "baseUnit": "nanosecond",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(rpc_connection_avg_round_trip_latency, scalar:TRUE)",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1771006900098,
                "baseUnit": "nanosecond",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg_latency",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "40": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries {connection_failures = sum(rpc_connection_failures, scalar:true)},\nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs),\nby: { node_id, remote_node_id, k8s.cluster.name }\n| fieldsAdd node_id_long = toLong(node_id), remote_node_id_long = toLong(remote_node_id)\n| filterOut remote_node_id_long == 0\n| sort node_id_long asc, remote_node_id_long asc\n| fieldsAdd from_cluster = k8s.cluster.name, from_node_id = node_id, to_node_id = remote_node_id\n| lookup [\n  timeseries {connection_failures = sum(rpc_connection_failures, scalar:true)},\n  filter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs),\n  by: { node_id, k8s.cluster.name }\n  | fields node_id, k8s.cluster.name\n], sourceField:remote_node_id, lookupField:node_id, fields: { to_cluster = k8s.cluster.name }\n// | fieldsAdd connection_failures = arrayLast(connection_failures)\n| fieldsAdd from_dc = substring(from_cluster, from:indexOf(from_cluster, \"-dc\") + 1),\n  to_dc = substring(to_cluster, from:indexOf(to_cluster, \"-dc\") + 1)\n| fieldsAdd from_node_id = concat(from_dc, \" \", from_node_id),\n  to_node_id = concat(to_dc, \" \", to_node_id)\n| filter isNotNull(remote_node_id_long)\n| fieldsRemove k8s.cluster.name, node_id, remote_node_id, from_cluster, to_cluster\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "RPC Connection Failures",
          "type": "data",
          "visualization": "heatmap",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "axes": {
              "xAxis": {
                "label": "To Node ID",
                "position": "top",
                "showLabel": true
              },
              "yAxis": {
                "label": "From Node ID",
                "showLabel": true
              }
            },
            "colorModeType": {
              "colorMode": "custom-colors",
              "numericColorPalette": "orange-blue",
              "sequentialCustomColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "comparator": "≥",
                  "id": 7207692.1000000015,
                  "value": 0
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "≥",
                  "id": 7221949.1000000015,
                  "value": 1
                }
              ]
            },
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "field": "",
                  "value": 0
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "field": "",
                  "value": 1
                }
              ]
            },
            "dataMapping": {
              "xAxis": "to_node_id",
              "yAxis": "from_node_id"
            },
            "legend": {
              "showLegend": false
            },
            "unitsOverrides": [
              {
                "added": 1770998392089,
                "baseUnit": "nanosecond",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(rpc_connection_avg_round_trip_latency, scalar:TRUE)",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1771006900098,
                "baseUnit": "nanosecond",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg_latency",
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
            },
            "enabled": false
          },
          "query": "fetch logs\n| filter in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs)\n| filter contains(content, \"exception\", caseSensitive:false) or contains(content, \"error\", caseSensitive:false)\n| fieldsKeep timestamp, loglevel, content, k8s.cluster.name, k8s.pod.name\n| limit 500",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Errors \u0026 Exceptions",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "table": {
              "columnOrder": [
                "[\"timestamp\"]",
                "[\"content\"]",
                "[\"loglevel\"]",
                "[\"k8s.pod.name\"]",
                "[\"k8s.cluster.name\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "content"
                  ],
                  "id": 1748966926700,
                  "value": "log-content"
                }
              ],
              "columnWidths": {
                "[\"content\"]": 516,
                "[\"timestamp\"]": 93
              },
              "lineWrapIds": [
                [
                  "content"
                ],
                [
                  "timestamp"
                ]
              ],
              "linewrapEnabled": true,
              "sortBy": [
                {
                  "columnId": "[\"content\"]",
                  "direction": "ascending"
                }
              ]
            }
          }
        },
        "9": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { sql_conns = max(sql_conns, scalar:true), sql_conn_failures = max(sql_conn_failures, scalar:true) }, \nunion:true,\nby: { dt.entity.kubernetes_cluster, k8s.pod.name },\nfilter: { in(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs) }\n| fieldsAdd  entityName(dt.entity.kubernetes_cluster)\n| fieldsAdd sql_conns_total = sql_conns + sql_conn_failures\n| fieldsAdd successful_connection_percentage = (sql_conns / sql_conns_total) * 100\n| fieldsAdd successful_connection_percentage = if(isNull(successful_connection_percentage), 0, else: successful_connection_percentage)\n| sort dt.entity.kubernetes_cluster.name asc, k8s.pod.name asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "% of Successful SQL Connections",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "color-palette",
                  "colorPalette": "blue",
                  "comparator": "= *value*",
                  "field": "successful_connection_percentage",
                  "type": "string",
                  "value": ""
                }
              ]
            },
            "honeycomb": {
              "colorPalette": "blue",
              "dataMappings": {
                "value": "successful_connection_percentage"
              },
              "displayedFields": [
                "k8s.pod.name",
                "dt.entity.kubernetes_cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1748962814864,
                "baseUnit": "percent",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "successful_connection_percentage",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter (startsWith(entity.name, \"ns\") or startsWith(entity.name, \"rtr\")) and endsWith(entity.name, \"cockroachdb\")\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields environment = if($OnPremOrCloud == \"Cloud\", substring(entity.name, from:3, to: indexOf(entity.name, \"-rtr\")),\n  else: substring(entity.name, from: 4, to: if(indexOf(entity.name, \"-cs\") != -1, indexOf(entity.name, \"-cs\"), else: indexOf(entity.name, \"-exch\"))))\n| dedup environment",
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
          "editable": true,
          "input": "C\u0026S, Exchange",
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
          "defaultValue": [
            "3420b2ac-f1cf-4b24-b62d-61ba1ba8ed05*"
          ],
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster],$ClusterIDs) and matchesValue(entity.name, concat($TeamNamespaceTemplate, \"-cockroachdb\"))\n| fields id",
          "key": "NamespaceIDs",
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
          "input": "fetch dt.entity.service\n| filter contains(entity.name, \"ddsdb\") or contains(entity.name, \"shcrtr\")\n| fieldsAdd databaseHostName = arrayFirst(databaseHostNames)\n| filterOut startsWith(databaseHostName, \"10\")\n| filter contains(databaseHostName, $Environment) and contains(databaseHostName, $TeamStripped)\n| fields entity.name\n| dedup entity.name",
          "key": "DBServices",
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
          "input": "fetch dt.entity.service\n// | filter id == \"SERVICE-3920902AD93933EB\"\n| filter matchesValue(entity.name, $DBServices)\n| fields id",
          "key": "DBServiceIDs",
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
          "input": "fetch dt.entity.cloud_application_instance\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceIDs)\n  and matchesPhrase(entity.name, \"cdb-node\")\n| fields entity.name\n| dedup entity.name",
          "key": "Pods",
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
          "input": "fetch dt.entity.cloud_application_instance\n| filter matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceIDs)\n  and matchesValue(entity.name, $Pods)\n// | fields id",
          "key": "PodIDs",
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
          "input": "timeseries avg(rpc_connection_avg_round_trip_latency, scalar:true), \nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $NamespaceIDs) and matchesValue(dt.entity.cloud_application_instance, $PodIDs),\nby: { node_id }\n| fields node_id = toLong(node_id)\n| sort node_id asc",
          "key": "NodeID",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        }
      ],
      "version": 21
    })
  # private = false
}
