# ID e87a4e4c-42b8-4364-afd7-426d304de8f5
resource "dynatrace_document" "_TAM_Kong_1" {
  name      = "[TAM] Kong"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "0": {
          "h": 4,
          "w": 4,
          "x": 0,
          "y": 4
        },
        "1": {
          "h": 4,
          "w": 4,
          "x": 8,
          "y": 4
        },
        "10": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 36
        },
        "11": {
          "h": 4,
          "w": 4,
          "x": 20,
          "y": 4
        },
        "12": {
          "h": 4,
          "w": 4,
          "x": 20,
          "y": 14
        },
        "13": {
          "h": 2,
          "w": 16,
          "x": 0,
          "y": 2
        },
        "14": {
          "h": 2,
          "w": 8,
          "x": 16,
          "y": 2
        },
        "15": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 8
        },
        "16": {
          "h": 4,
          "w": 4,
          "x": 0,
          "y": 9
        },
        "17": {
          "h": 4,
          "w": 4,
          "x": 8,
          "y": 9
        },
        "18": {
          "h": 2,
          "w": 12,
          "x": 0,
          "y": 0
        },
        "19": {
          "h": 2,
          "w": 12,
          "x": 12,
          "y": 0
        },
        "2": {
          "h": 4,
          "w": 4,
          "x": 12,
          "y": 4
        },
        "20": {
          "h": 4,
          "w": 4,
          "x": 12,
          "y": 9
        },
        "21": {
          "h": 4,
          "w": 4,
          "x": 16,
          "y": 9
        },
        "22": {
          "h": 4,
          "w": 4,
          "x": 20,
          "y": 9
        },
        "26": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 26
        },
        "28": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 26
        },
        "29": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 31
        },
        "3": {
          "h": 4,
          "w": 4,
          "x": 16,
          "y": 4
        },
        "30": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 31
        },
        "31": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 18
        },
        "32": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 30
        },
        "33": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 35
        },
        "34": {
          "h": 4,
          "w": 4,
          "x": 4,
          "y": 4
        },
        "35": {
          "h": 4,
          "w": 4,
          "x": 4,
          "y": 9
        },
        "36": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 25
        },
        "37": {
          "h": 4,
          "w": 4,
          "x": 4,
          "y": 14
        },
        "4": {
          "h": 4,
          "w": 4,
          "x": 0,
          "y": 14
        },
        "5": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 13
        },
        "6": {
          "h": 4,
          "w": 4,
          "x": 16,
          "y": 14
        },
        "7": {
          "h": 4,
          "w": 4,
          "x": 8,
          "y": 14
        },
        "8": {
          "h": 4,
          "w": 4,
          "x": 12,
          "y": 14
        },
        "9": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 19
        }
      },
      "settings": {
        "defaultTimeframe": {
          "enabled": true,
          "value": {
            "from": "now()-2h",
            "to": "now()"
          }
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
          "query": "timeseries sum(dt.service.request.count), filter: matchesValue(dt.entity.service, $KongServiceID), by: {dt.entity.service, k8s.cluster.name}, interval:1m\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "service.name",
                "k8s.cluster.name"
              ]
            }
          }
        },
        "1": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg(dt.service.request.response_time), filter: matchesValue(dt.entity.service, $KongServiceID), by: {dt.entity.service, k8s.cluster.name}, interval:1m\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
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
                "service.name",
                "k8s.cluster.name"
              ]
            }
          }
        },
        "10": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceID) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace))\n\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.kubernetes_node], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.node\"\n| lookup [fetch dt.entity.kubernetes_node], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.node\"\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedNodes = collectDistinct(lookup.affected.entity.nodeentity.name),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedNodes,affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedNodes,affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")",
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
            "unitsOverrides": []
          }
        },
        "11": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch logs\n| filter matchesValue(dt.entity.process_group, $KongProcessGroup) and \n  (contains(content, \"exception\") or\n  loglevel == \"ERROR\" or\n  loglevel == \"WARN\")\n| makeTimeseries {exception = countIf(contains(content, \"exception\"), default:0), warn = countIf(loglevel == \"WARN\", default:0), error = countIf(loglevel == \"ERROR\", default:0)}, by: { k8s.cluster.name }",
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
              "colorPalette": "log-level",
              "fieldMapping": {
                "leftAxisValues": [
                  "exception",
                  "warn",
                  "error"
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "color-palette",
                  "colorPalette": "log-level",
                  "comparator": "= *value*",
                  "field": "DT.name",
                  "type": "string",
                  "value": ""
                }
              ]
            },
            "dataMapping": {
              "displayedFields": [
                "exception",
                "warn",
                "error",
                "k8s.cluster.name"
              ]
            }
          }
        },
        "12": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch logs\n| filter matchesValue(dt.entity.process_group, $Downstream_ServiceProcessGroups) and \n  (contains(content, \"exception\") or\n  loglevel == \"ERROR\" or\n  loglevel == \"WARN\")\n| makeTimeseries {exception = countIf(contains(content, \"exception\"), default:0), warn = countIf(loglevel == \"WARN\", default:0), error = countIf(loglevel == \"ERROR\", default:0)}, by: { dt.entity.process_group, k8s.cluster.name}\n| lookup [\n  fetch dt.entity.service\n  | filter in(id, $Downstream_ServiceIDs)\n  | fieldsAdd process_group = runs_on[dt.entity.process_group]\n], sourceField:dt.entity.process_group, lookupField:process_group, fields:entity.name",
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
              "colorPalette": "log-level",
              "fieldMapping": {
                "leftAxisValues": [
                  "exception",
                  "warn",
                  "error"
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "color-palette",
                  "colorPalette": "log-level",
                  "comparator": "= *value*",
                  "field": "DT.name",
                  "type": "string",
                  "value": ""
                }
              ]
            },
            "dataMapping": {
              "displayedFields": [
                "entity.name",
                "exception",
                "warn",
                "error",
                "k8s.cluster.name"
              ]
            }
          }
        },
        "13": {
          "content": "## Kong Service",
          "type": "markdown"
        },
        "14": {
          "content": "### Helpful Links\n\n[Services Classic](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.classic.services/ui/entity/$KongServiceID?gtf=$dt_timeframe_from+to+$dt_timeframe_to\u0026gf=all)\n[Error Logs](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.logs/#%7B%22version%22%3A1%2C%22dt.query%22%3A%22fetch%20logs%5Cn%7C%20filter%20matchesValue%28dt.entity.process_group%2C%20%5C%22$KongProcessGroup%5C%22%29%20and%20loglevel%20%3D%3D%20%5C%22ERROR%5C%22%22%2C%22dt.timeframe%22%3A%7B%22from%22%3A%22$dt_timeframe_from%22%2C%22to%22%3A%22$dt_timeframe_to%22%7D%2C%22filterFieldQuery%22%3A%22%22%2C%22dt.segments%22%3A%5B%5D%2C%22showDqlEditor%22%3Atrue%2C%22tableConfig%22%3A%7B%22visibleColumns%22%3A%5B%22timestamp%22%2C%22content%22%2C%22status%22%5D%2C%22columnOrder%22%3A%5B%22timestamp%22%2C%22content%22%2C%22dt.entity.cloud_application%22%2C%22dt.entity.cloud_application_instance%22%2C%22dt.entity.cloud_application_namespace%22%2C%22dt.entity.container_group%22%2C%22dt.entity.container_group_instance%22%2C%22dt.entity.host%22%2C%22dt.entity.kubernetes_cluster%22%2C%22dt.entity.kubernetes_node%22%2C%22dt.entity.process_group%22%2C%22dt.entity.process_group_instance%22%2C%22dt.kubernetes.cluster.name%22%2C%22dt.source_entity%22%2C%22host.name%22%2C%22k8s.cluster.name%22%2C%22k8s.container.name%22%2C%22k8s.deployment.name%22%2C%22k8s.namespace.name%22%2C%22k8s.pod.name%22%2C%22k8s.pod.uid%22%2C%22log.source%22%2C%22loglevel%22%2C%22process.technology%22%2C%22status%22%2C%22OperatorVersion%22%2C%22dt.openpipeline.pipelines%22%2C%22dt.process_group.detected_name%22%2C%22k8s.cluster.uid%22%2C%22k8s.node.name%22%2C%22log.iostream%22%2C%22dt.host_group.id%22%2C%22dt.entity.host_group%22%2C%22dt.openpipeline.source%22%5D%2C%22columnAttributes%22%3A%7B%22columnWidths%22%3A%7B%22content%22%3A1493%7D%2C%22lineWraps%22%3A%7B%7D%2C%22tableLineWrap%22%3Afalse%7D%7D%7D)\n[Warn Logs](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.logs/#%7B%22version%22%3A1%2C%22dt.query%22%3A%22fetch%20logs%5Cn%7C%20filter%20matchesValue%28dt.entity.process_group%2C%20%5C%22$KongProcessGroup%5C%22%29%20and%20loglevel%20%3D%3D%20%5C%22WARN%5C%22%22%2C%22dt.timeframe%22%3A%7B%22from%22%3A%22$dt_timeframe_from%22%2C%22to%22%3A%22$dt_timeframe_to%22%7D%2C%22filterFieldQuery%22%3A%22%22%2C%22dt.segments%22%3A%5B%5D%2C%22showDqlEditor%22%3Atrue%2C%22tableConfig%22%3A%7B%22visibleColumns%22%3A%5B%22timestamp%22%2C%22content%22%2C%22status%22%5D%2C%22columnOrder%22%3A%5B%22timestamp%22%2C%22content%22%2C%22dt.entity.cloud_application%22%2C%22dt.entity.cloud_application_instance%22%2C%22dt.entity.cloud_application_namespace%22%2C%22dt.entity.container_group%22%2C%22dt.entity.container_group_instance%22%2C%22dt.entity.host%22%2C%22dt.entity.kubernetes_cluster%22%2C%22dt.entity.kubernetes_node%22%2C%22dt.entity.process_group%22%2C%22dt.entity.process_group_instance%22%2C%22dt.kubernetes.cluster.name%22%2C%22dt.source_entity%22%2C%22host.name%22%2C%22k8s.cluster.name%22%2C%22k8s.container.name%22%2C%22k8s.deployment.name%22%2C%22k8s.namespace.name%22%2C%22k8s.pod.name%22%2C%22k8s.pod.uid%22%2C%22log.source%22%2C%22loglevel%22%2C%22process.technology%22%2C%22status%22%2C%22OperatorVersion%22%2C%22dt.openpipeline.pipelines%22%2C%22dt.process_group.detected_name%22%2C%22k8s.cluster.uid%22%2C%22k8s.node.name%22%2C%22log.iostream%22%2C%22dt.host_group.id%22%2C%22dt.entity.host_group%22%2C%22dt.openpipeline.source%22%5D%2C%22columnAttributes%22%3A%7B%22columnWidths%22%3A%7B%22content%22%3A1493%7D%2C%22lineWraps%22%3A%7B%7D%2C%22tableLineWrap%22%3Afalse%7D%7D%7D)\n[Exception Logs](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.logs/#%7B%22version%22%3A1%2C%22dt.query%22%3A%22fetch%20logs%5Cn%7C%20filter%20matchesValue%28dt.entity.process_group%2C%20%5C%22$KongProcessGroup%5C%22%29%20and%20contains%28content%2C%20%5C%22Exception%5C%22%2C%20caseSensitive%3Afalse%29%22%2C%22dt.timeframe%22%3A%7B%22from%22%3A%22$dt_timeframe_from%22%2C%22to%22%3A%22$dt_timeframe_to%22%7D%2C%22filterFieldQuery%22%3A%22%22%2C%22dt.segments%22%3A%5B%5D%2C%22showDqlEditor%22%3Atrue%2C%22tableConfig%22%3A%7B%22visibleColumns%22%3A%5B%22timestamp%22%2C%22content%22%2C%22status%22%5D%2C%22columnOrder%22%3A%5B%22timestamp%22%2C%22content%22%2C%22dt.entity.cloud_application%22%2C%22dt.entity.cloud_application_instance%22%2C%22dt.entity.cloud_application_namespace%22%2C%22dt.entity.container_group%22%2C%22dt.entity.container_group_instance%22%2C%22dt.entity.host%22%2C%22dt.entity.kubernetes_cluster%22%2C%22dt.entity.kubernetes_node%22%2C%22dt.entity.process_group%22%2C%22dt.entity.process_group_instance%22%2C%22dt.kubernetes.cluster.name%22%2C%22dt.source_entity%22%2C%22host.name%22%2C%22k8s.cluster.name%22%2C%22k8s.container.name%22%2C%22k8s.deployment.name%22%2C%22k8s.namespace.name%22%2C%22k8s.pod.name%22%2C%22k8s.pod.uid%22%2C%22log.source%22%2C%22loglevel%22%2C%22process.technology%22%2C%22status%22%2C%22OperatorVersion%22%2C%22dt.openpipeline.pipelines%22%2C%22dt.process_group.detected_name%22%2C%22k8s.cluster.uid%22%2C%22k8s.node.name%22%2C%22log.iostream%22%2C%22dt.host_group.id%22%2C%22dt.entity.host_group%22%5D%2C%22columnAttributes%22%3A%7B%22columnWidths%22%3A%7B%22content%22%3A1493%7D%2C%22lineWraps%22%3A%7B%7D%2C%22tableLineWrap%22%3Afalse%7D%7D%7D)",
          "type": "markdown"
        },
        "15": {
          "content": "## Kong Pods",
          "type": "markdown"
        },
        "16": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter in(dt.entity.service, $KongServiceID)\n| filter request.is_root_span == true\n| makeTimeseries { requests=count() }, interval:1m, by:{k8s.pod.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
            "autoSelectVisualization": false,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "start",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "k8s.pod.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": []
          }
        },
        "17": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter in(dt.entity.service, $KongServiceID)\n| filter request.is_root_span == true\n| makeTimeseries { avg_response_time = avg(duration) }, interval:1m, by:{k8s.pod.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "start",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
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
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1754498374728,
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
        "18": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceID) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace))\n\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")\n| summarize open = countIf(Status == \"🔴 OPEN\")",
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
            "unitsOverrides": []
          }
        },
        "19": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceID) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace))\n\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")\n| summarize closed = countIf(Status == \"🟢 CLOSED\")",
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
            "unitsOverrides": []
          }
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries percentile(dt.service.request.response_time, 99.9), filter: matchesValue(dt.entity.service, $KongServiceID), by: {dt.entity.service, k8s.cluster.name}, interval:1m\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
            "chartSettings": {
              "legend": {
                "hidden": true
              },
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
                "service.name",
                "k8s.cluster.name"
              ]
            }
          }
        },
        "20": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter in(dt.entity.service, $KongServiceID)\n| filter request.is_root_span == true\n| makeTimeseries { avg_response_time = percentile(duration, 99.9) }, interval:1m, by:{k8s.pod.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "start",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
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
                "k8s.cluster.name",
                "k8s.pod.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1754498374728,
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
        "21": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch spans\n| filter in(dt.entity.service, $KongServiceID)\n| filter request.is_root_span == true and (span.status_code == \"error\" OR span.is_exit_by_exception) and http.response.status_code \u003e 200\n| makeTimeseries { requests=count(default: 0) }, interval:1m, by:{http.response.status_code, k8s.pod.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "start",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "http.response.status_code",
                "k8s.pod.name",
                "k8s.cluster.name"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1754498374728,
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
        "22": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch logs\n| filter matchesValue(dt.entity.process_group, $KongProcessGroup) and \n  (contains(content, \"exception\") or\n  loglevel == \"ERROR\" or\n  loglevel == \"WARN\")\n| makeTimeseries {exception = countIf(contains(content, \"exception\"), default:0), warn = countIf(loglevel == \"WARN\", default:0), error = countIf(loglevel == \"ERROR\", default:0)}, by: { k8s.pod.name, k8s.cluster.name }",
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
              "colorPalette": "log-level",
              "fieldMapping": {
                "leftAxisValues": [
                  "exception",
                  "warn",
                  "error"
                ],
                "timestamp": "timeframe"
              },
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "start",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "analyzedTimeframe"
            },
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "color-palette",
                  "colorPalette": "log-level",
                  "comparator": "= *value*",
                  "field": "DT.name",
                  "type": "string",
                  "value": ""
                }
              ]
            },
            "dataMapping": {
              "displayedFields": [
                "k8s.pod.name",
                "exception",
                "warn",
                "error",
                "k8s.cluster.name"
              ]
            }
          }
        },
        "26": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $KongServiceID) and request.is_root_span == true \n| fields trace.id, span.id, start_time, end_time, duration, endpoint.name, k8s.cluster.name\n| lookup [\n  fetch spans\n  | filter matchesValue(dt.entity.service, $KongServiceID) and span.kind != \"client\"\n  | fields span.parent_id, duration\n  | summarize duration = sum(duration), by: {span.parent_id}\n], sourceField:span.id, lookupField:span.parent_id, prefix: \"called_service.\"\n// | filter  duration \u003e called_service.duration\n| fieldsAdd kong_extra_duration = duration - called_service.duration\n| fieldsRemove called_service.span.parent_id, duration, called_service.duration\n| makeTimeseries avg(kong_extra_duration), by: { k8s.cluster.name }",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "timeframe": {
            "tileTimeframe": {
              "from": "now()-24h",
              "to": "now()"
            },
            "tileTimeframeEnabled": false
          },
          "title": "Average Response Time Difference",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "unitsOverrides": [
              {
                "added": 1754683211598,
                "baseUnit": "nanosecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(kong_extra_duration)",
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
          "description": "This panel shows the difference between kong's average response time, and the average response time of the downstream services.\nIf the panel shows a positive value, then the average response time of kong is greater than the downstream services.\nIf the panel shows a negative value, then the average response time of downstream services is greater than kong.",
          "query": "fetch spans\n| filter matchesValue(dt.entity.service, $KongServiceID) and request.is_root_span == true \n| fields trace.id, span.id, start_time, end_time, duration, endpoint.name, k8s.cluster.name\n| lookup [\n  fetch spans\n  | filter matchesValue(dt.entity.service, $KongServiceID) and span.kind != \"client\"\n  | fields span.parent_id, duration\n  | summarize duration = sum(duration), by: {span.parent_id}\n], sourceField:span.id, lookupField:span.parent_id, prefix: \"called_service.\"\n// | filter  duration \u003e called_service.duration\n| fieldsAdd kong_extra_duration = duration - called_service.duration\n| fieldsRemove called_service.span.parent_id, duration, called_service.duration\n// | makeTimeseries avg(kong_extra_duration)\n| limit 2000",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 3000
          },
          "timeframe": {
            "tileTimeframe": {
              "from": "now()-24h",
              "to": "now()"
            },
            "tileTimeframeEnabled": false
          },
          "title": "Response Time Difference - Table",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "table": {
              "columnOrder": [
                "[\"trace.id\"]",
                "[\"span.id\"]",
                "[\"start_time\"]",
                "[\"end_time\"]",
                "[\"endpoint.name\"]",
                "[\"k8s.cluster.name\"]",
                "[\"kong_extra_duration\"]"
              ],
              "hiddenColumns": [
                [
                  "trace.id"
                ],
                [
                  "span.id"
                ],
                [
                  "start_time"
                ],
                [
                  "end_time"
                ]
              ],
              "hideColumnsForLargeResults": false,
              "sortBy": [
                {
                  "columnId": "[\"kong_extra_duration\"]",
                  "direction": "descending"
                }
              ]
            },
            "unitsOverrides": [
              {
                "added": 1754683211598,
                "baseUnit": "nanosecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "avg(kong_extra_duration)",
                "suffix": "",
                "unitCategory": "time"
              }
            ]
          }
        },
        "29": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries result = sum(dt.kubernetes.container.cpu_usage, default:0, rollup:avg), nonempty:true, by:{dt.entity.cloud_application_instance, k8s.cluster.name}, filter: matchesValue(dt.entity.cloud_application_namespace, $NamespaceID) | fieldsAdd metricName = \"Kubernetes: Container - CPU usage\"\n// | append[timeseries result = sum(dt.kubernetes.container.cpu_throttled, default:0, rollup:avg), nonempty:true, by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - CPU throttled\"]\n// | append[timeseries result = sum(dt.kubernetes.container.requests_cpu, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - CPU requests\"]\n// | append[timeseries result = sum(dt.kubernetes.container.limits_cpu, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"CPU limits\"]\n| fieldsAdd pod.name = entityName(dt.entity.cloud_application_instance)",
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
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(dt.service.request.failure_count), filter: http.response.status_code \u003e 200 and matchesValue(dt.entity.service, $KongServiceID), by: {dt.entity.service, http.response.status_code, k8s.cluster.name}, interval:1m\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
              "legend": {
                "hidden": true
              },
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "http.response.status_code",
                "k8s.cluster.name"
              ]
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
          "query": "timeseries result=sum(dt.kubernetes.container.memory_working_set, default:0, rollup:avg), nonempty:true, by:{dt.entity.cloud_application_instance, k8s.cluster.name}, filter: matchesValue(dt.entity.cloud_application_namespace, $NamespaceID) | fieldsAdd metricName = \"Kubernetes: Container - working set memory\"\n// | append[timeseries result=sum(dt.kubernetes.container.requests_memory, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods) | fieldsAdd metricName = \"Kubernetes: Container - memory requests\"]\n// | append[timeseries result=sum(dt.kubernetes.container.limits_memory, rollup:avg), by:{dt.entity.cloud_application_instance}, filter: in(dt.entity.cloud_application_instance, $Pods)  | fieldsAdd metricName = \"Kubernetes: Container - memory limits\"]\n| fieldsAdd pod.name = entityName(dt.entity.cloud_application_instance)",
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
        "31": {
          "content": "# Request Endpoints",
          "type": "markdown"
        },
        "32": {
          "content": "# Infrastructure - Pod",
          "type": "markdown"
        },
        "33": {
          "content": "# Alerts \n\n\n",
          "type": "markdown"
        },
        "34": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries requests = sum(dt.service.request.count), filter: matchesValue(dt.entity.service, $KongServiceID), by: {dt.entity.service, k8s.cluster.name}, interval:1m\n| fieldsAdd service.name = entityName(dt.entity.service)\n| fieldsAdd requests = requests[]/60",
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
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
                "added": 1773154289309,
                "baseUnit": "count_per_second",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "requests",
                "suffix": "",
                "unitCategory": "unspecified"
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
          "query": "fetch spans\n| filter in(dt.entity.service, $KongServiceID)\n| filter request.is_root_span == true\n| makeTimeseries { requests=count() }, interval:1m, by:{k8s.pod.name, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)\n| fieldsAdd requests = requests[]/60",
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
            "autoSelectVisualization": false,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "start",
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
                "added": 1773154385533,
                "baseUnit": "count_per_second",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "requests",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "36": {
          "content": "## Response Time Attributed to Kong",
          "type": "markdown"
        },
        "37": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries requests = sum(dt.service.request.count), filter: matchesValue(dt.entity.service, $Downstream_ServiceIDs), by: {dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)\n| fieldsAdd requests = requests[]/60",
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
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
                "added": 1773166434168,
                "baseUnit": "count_per_second",
                "decimals": null,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "requests",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(dt.service.request.count), filter: matchesValue(dt.entity.service, $Downstream_ServiceIDs), by: {dt.entity.service, k8s.cluster.name}\n// | append [\n//   timeseries sum(dt.service.request.count), filter: matchesValue(dt.entity.service, $Downstream_ServiceIDs), by: {dt.entity.service}\n//   | fieldsAdd k8s.cluster.name = \"ALL-DC\"\n//   | fieldsAdd service.name = entityName(dt.entity.service)\n// ]\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "service.name",
                "k8s.cluster.name"
              ]
            }
          }
        },
        "5": {
          "content": "## Downstream Services",
          "type": "markdown"
        },
        "6": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries sum(dt.service.request.failure_count), filter: http.response.status_code \u003e 200 and matchesValue(dt.entity.service, $Downstream_ServiceIDs), by: {http.response.status_code, dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Errors",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "dataMapping": {
              "displayedFields": [
                "k8s.cluster.name",
                "service.name"
              ]
            }
          }
        },
        "7": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg(dt.service.request.response_time), filter: matchesValue(dt.entity.service, $Downstream_ServiceIDs), by: {dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "service.name",
                "k8s.cluster.name"
              ]
            }
          }
        },
        "8": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries percentile(dt.service.request.response_time, 99.9), filter: matchesValue(dt.entity.service, $Downstream_ServiceIDs), by: {dt.entity.service, k8s.cluster.name}\n| fieldsAdd service.name = entityName(dt.entity.service)",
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
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "tooltip": {
                "variant": "shared"
              },
              "xAxisScaling": "analyzedTimeframe"
            },
            "dataMapping": {
              "displayedFields": [
                "service.name",
                "k8s.cluster.name"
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
          "query": "// fetch spans\n// | filter matchesValue(dt.entity.service, $KongServiceID)\n// | summarize {requests = count(), avg_response_time = avg(duration), p99.9_response_time = percentile(duration, 99.9), max_response_time = max(duration), min_response_time = min(duration), errors = countIf(request.is_failed == true)}, by: {endpoint.name, dt.entity.service, k8s.cluster.name}\n// | fieldsAdd drilldown = if(\n//   isNull(endpoint.name), concat(\"[Traces](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.distributedtracing/explorer?tf=\", $dt_timeframe_from, \";\", $dt_timeframe_to, \"\u0026filter=dt.entity.service+%3D+\", dt.entity.service, \")\"), \n//   else:concat(\"[Traces](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.distributedtracing/explorer?tf=\", $dt_timeframe_from, \";\", $dt_timeframe_to, \"\u0026filter=dt.entity.service+%3D+\", dt.entity.service, \"+AND+endpoint.name+%3D+\\\"\", encodeUrl(endpoint.name) , \"\\\")\"))\n// | filterOut isNull(endpoint.name)\n\nfetch spans\n| filter matchesValue(dt.entity.service, $KongServiceID)\n| filterOut isNull(endpoint.name)\n| fields span.id, duration, endpoint.name, dt.entity.service, k8s.cluster.name, http.response.status_code\n| lookup [\n  fetch spans\n  | filter matchesValue(dt.entity.service, $KongServiceID) and span.kind == \"client\"\n  | fields span.parent_id, span.id, url.path\n  | lookup [\n    fetch spans\n    | filter matchesValue(dt.entity.service, $Downstream_ServiceIDs) and span.kind == \"server\"\n    | fields span.parent_id, dt.entity.service, url.path\n  ], sourceField:span.id, lookupField:span.parent_id, prefix: \"layer2.\"\n], sourceField:span.id, lookupField:span.parent_id, prefix: \"layer1.\"\n// | filter matchesValue(layer1.layer2.dt.entity.service, $Downstream_ServiceIDs)\n| summarize {requests = count(), avg_response_time = avg(duration), p99.9_response_time = percentile(duration, 99.9), max_response_time = max(duration), min_response_time = min(duration), errors = countIf(http.response.status_code \u003e 200)}, by: {endpoint.name, dt.entity.service, k8s.cluster.name, layer1.layer2.dt.entity.service}\n| fieldsAdd downstream.service = entityName(layer1.layer2.dt.entity.service, type:\"dt.entity.service\")\n| append [\n  fetch spans\n  | filter matchesValue(dt.entity.service, $KongServiceID)\n  | filterOut isNull(endpoint.name)\n  | fields span.id, duration, endpoint.name, dt.entity.service, http.response.status_code\n  | lookup [\n    fetch spans\n    | filter matchesValue(dt.entity.service, $KongServiceID) and span.kind == \"client\"\n    | fields span.parent_id, span.id, url.path\n    | lookup [\n      fetch spans\n      | filter matchesValue(dt.entity.service, $Downstream_ServiceIDs) and span.kind == \"server\"\n      | fields span.parent_id, dt.entity.service, url.path\n    ], sourceField:span.id, lookupField:span.parent_id, prefix: \"layer2.\"\n  ], sourceField:span.id, lookupField:span.parent_id, prefix: \"layer1.\"\n  // | filter matchesValue(layer1.layer2.dt.entity.service, $Downstream_ServiceIDs)\n  | fieldsAdd downstream.service = entityName(layer1.layer2.dt.entity.service, type:\"dt.entity.service\"), k8s.cluster.name = \"ALL-DC\"\n  | summarize {requests = count(), avg_response_time = avg(duration), p99.9_response_time = percentile(duration, 99.9), max_response_time = max(duration), min_response_time = min(duration), errors = countIf(http.response.status_code \u003e 200)}, by: {endpoint.name, downstream.service, k8s.cluster.name}\n]\n| fieldsAdd seconds_in_timerange = toLong(($dt_timeframe_to - $dt_timeframe_from) / 1000000000)\n| fieldsAdd requests_per_second = toDouble(requests)/toDouble(seconds_in_timerange)\n| fieldsRemove seconds_in_timerange",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 2000,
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
                  "comparator": "≥",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "field": "Latency_p90",
                  "metadata": {
                    "applyTo": "cell",
                    "fields": [
                      "Latency_p90"
                    ]
                  },
                  "value": 500000
                }
              ]
            },
            "table": {
              "columnOrder": [
                "[\"endpoint.name\"]",
                "[\"dt.entity.service\"]",
                "[\"k8s.cluster.name\"]",
                "[\"layer1.layer2.dt.entity.service\"]",
                "[\"requests\"]",
                "[\"avg_response_time\"]",
                "[\"p99.9_response_time\"]",
                "[\"max_response_time\"]",
                "[\"min_response_time\"]",
                "[\"errors\"]",
                "[\"downstream.service\"]",
                "[\"requests_per_second\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "drilldown"
                  ],
                  "id": 2243588.599999994,
                  "value": "markdown"
                }
              ],
              "columnWidths": {
                "[\"Availability\"]": 96.02,
                "[\"Endpoint\"]": 244,
                "[\"Errors\"]": 66.88,
                "[\"Latency_p50\"]": 106.8,
                "[\"Latency_p90\"]": 109,
                "[\"Service\"]": 330.19,
                "[\"Throughput\"]": 98.41,
                "[\"drilldown\"]": 127,
                "[\"endpoint.name\"]": 314
              },
              "hiddenColumns": [
                [
                  "dt.entity.service"
                ],
                [
                  "layer1.layer2.dt.entity.service"
                ]
              ],
              "hideColumnsForLargeResults": false,
              "lineWrapIds": [
                [
                  "endpoint.name"
                ]
              ],
              "linewrapEnabled": true,
              "rowDensity": "default",
              "sortBy": [
                {
                  "columnId": "[\"endpoint.name\"]",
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
              },
              {
                "added": 1774493593190,
                "baseUnit": "count_per_second",
                "decimals": 1,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "requests_per_second",
                "suffix": "",
                "unitCategory": "unspecified"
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter (startsWith(entity.name, \"ns\") or startsWith(entity.name, \"rtr\")) and (contains(entity.name, \"cs-kong\") or contains(entity.name, \"exch-kong\"))\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields environment = if($OnPremOrCloud == \"Cloud\", substring(entity.name, from:3, to: indexOf(entity.name, \"-rtr\")),\n  else: substring(entity.name, from: 4, to: if(indexOf(entity.name, \"-cs\") != -1, indexOf(entity.name, \"-cs\"), else: indexOf(entity.name, \"-exch\"))))\n| dedup environment",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs) and contains(entity.name, $TeamNamespaceTemplate) and contains(entity.name, \"kong\") and contains(entity.name, \"dp\")\n| fields entity.name\n| dedup entity.name",
          "key": "Namespace",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs) and contains(entity.name, $TeamNamespaceTemplate) and matchesValue(entity.name, $Namespace)\n| fields id",
          "key": "NamespaceID",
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
          "input": "fetch dt.entity.service\n| filter entity.name == \"kong:8443\" and matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs) and matchesValue(belongs_to[dt.entity.cloud_application_namespace], $NamespaceID)\n// | filter if($TeamStripped == \"cs\", matchesValue(id, array(\"SERVICE-1E7E37187A4A30C2\")), else: matchesValue(id, array(\"SERVICE-DCD7387BF52842EB\", \"SERVICE-C0856ADD063DEF02\")))\n| fields id",
          "key": "KongServiceID",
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
          "input": "fetch dt.entity.service\n| filter matchesValue(id, $KongServiceID)\n| fields calls = calls[dt.entity.service]\n| expand calls\n| lookup [\n  fetch dt.entity.service\n  | fieldsAdd dt.entity.cloud_application_namespace = arrayFirst(belongs_to[dt.entity.cloud_application_namespace])\n], sourceField:calls, lookupField:id, fields: { entity.name, dt.entity.cloud_application_namespace }\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n  | filter matchesPhrase(entity.name, $Environment)\n  | fieldsAdd tags\n  | expand tags\n  | filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n  | fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n  // | fieldsAdd cluster.name = entityName(dt.entity.kubernetes_cluster)\n  // | filter matchesPhrase(cluster.name, \"app\") or matchesPhrase(cluster.name, \"np\")\n  // | fieldsRemove cluster.name\n  | fieldsAdd dt.entity.kubernetes_cluster.name = entityName(dt.entity.kubernetes_cluster)\n  // | fields dt.entity.kubernetes_cluster.name\n  | fieldsAdd dc = if(contains(dt.entity.kubernetes_cluster.name, \"-dc\"), substring(dt.entity.kubernetes_cluster.name, from:lastIndexOf(dt.entity.kubernetes_cluster.name, \"-dc\") + 3), else: \"N/A\")\n  // | dedup dc\n], sourceField:dt.entity.cloud_application_namespace, lookupField:id, fields: {dc}\n| fields dc\n| dedup dc",
          "key": "Downstream_DataCenter",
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
          "input": "fetch dt.entity.kubernetes_cluster\n| fieldsAdd tags \n| fieldsAdd tagsString = toString(tags)\n| fieldsAdd dc = if(matchesValue($DataCenter, \"N/A\"), \"N/A\", else: substring(tagsString, from:indexOf(tagsString, \"DataCenter:\") + 11, to: indexOf(tagsString, \"DataCenter:\") + 12)) \n| filter matchesValue(id, $AllClusterIDs) and matchesValue(dc, $Downstream_DataCenter)\n| fields id",
          "key": "Downstream_ClusterIDs",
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
          "input": "fetch dt.entity.service\n| filter matchesValue(id, $KongServiceID)\n| fields calls = calls[dt.entity.service]\n| expand calls\n| lookup [\n  fetch dt.entity.service\n  | fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n], sourceField:calls, lookupField:id, fields:{ entity.name, dt.entity.kubernetes_cluster }\n// | filterOut \n// matchesPhrase(entity.name, \"background threads\") or\n// matchesPhrase(entity.name, \"Unknown queue\") or \n// matchesPhrase(entity.name, \"MessagingMessage\") or \n// matchesPhrase(entity.name, \"SpringBoot\")\n| filter matchesValue(dt.entity.kubernetes_cluster, $Downstream_ClusterIDs)\n| fields entity.name\n// | fields entity.name = substring(entity.name, from:0, to:indexOf(entity.name, \"*\"))\n| dedup entity.name",
          "key": "Downstream_Services",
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
          "input": "fetch dt.entity.service\n| filter matchesValue(id, $KongServiceID)\n| fields calls = calls[dt.entity.service]\n| expand calls\n| lookup [\n  fetch dt.entity.service\n  | fieldsAdd dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n], sourceField:calls, lookupField:id, fields:{ entity.name, dt.entity.kubernetes_cluster }\n| filter in(entity.name, $Downstream_Services)\n| filterOut \nmatchesPhrase(entity.name, \"background threads\") or\nmatchesPhrase(entity.name, \"Unknown queue\") or \nmatchesPhrase(entity.name, \"MessagingMessage\") or \nmatchesPhrase(entity.name, \"SpringBoot\")\n| filter matchesValue(dt.entity.kubernetes_cluster, $Downstream_ClusterIDs)\n| fields calls",
          "key": "Downstream_ServiceIDs",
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
          "input": "fetch dt.entity.service\n| filter in(id, $Downstream_ServiceIDs)\n| fieldsAdd process_group = runs_on[dt.entity.process_group]\n| fields process_group",
          "key": "Downstream_ServiceProcessGroups",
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
          "input": "fetch dt.entity.service\n| filter in(id, $KongServiceID)\n| fieldsAdd process_group = runs_on[dt.entity.process_group]\n| fields process_group",
          "key": "KongProcessGroup",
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
