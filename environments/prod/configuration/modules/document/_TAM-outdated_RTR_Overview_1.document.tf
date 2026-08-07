# ID f8a3addb-b5c2-4a42-9ef9-c4d0a397f28d
resource "dynatrace_document" "_TAM-outdated_RTR_Overview_1" {
  name      = "[TAM-outdated] RTR Overview"
  type      = "dashboard"
  content   = jsonencode({
      "importedWithCode": false,
      "layouts": {
        "1": {
          "h": 2,
          "w": 4,
          "x": 4,
          "y": 0
        },
        "10": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 6
        },
        "11": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 6
        },
        "12": {
          "h": 1,
          "w": 2,
          "x": 2,
          "y": 5
        },
        "13": {
          "h": 1,
          "w": 2,
          "x": 14,
          "y": 5
        },
        "14": {
          "h": 1,
          "w": 2,
          "x": 8,
          "y": 5
        },
        "15": {
          "h": 1,
          "w": 2,
          "x": 20,
          "y": 5
        },
        "16": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 11
        },
        "17": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 11
        },
        "18": {
          "h": 1,
          "w": 2,
          "x": 2,
          "y": 10
        },
        "19": {
          "h": 1,
          "w": 2,
          "x": 8,
          "y": 10
        },
        "20": {
          "h": 1,
          "w": 2,
          "x": 14,
          "y": 10
        },
        "21": {
          "h": 1,
          "w": 2,
          "x": 20,
          "y": 10
        },
        "22": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 11
        },
        "23": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 11
        },
        "26": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 15
        },
        "28": {
          "h": 3,
          "w": 12,
          "x": 0,
          "y": 2
        },
        "29": {
          "h": 3,
          "w": 12,
          "x": 12,
          "y": 2
        },
        "3": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 6
        },
        "6": {
          "h": 2,
          "w": 3,
          "x": 17,
          "y": 0
        },
        "8": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 6
        }
      },
      "settings": {},
      "tiles": {
        "1": {
          "content": "# Exchange\n\n[RTR L1](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/5dcbe0f0-721c-4512-869e-59fa01c0c7e1#from=now%28%29-30m\u0026to=now%28%29\u0026vfilter_Environment=ept\u0026vfilter_Team=+Exchange)",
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
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter clustered_by[dt.entity.kubernetes_cluster] == $ClusterID and in(belongs_to[dt.entity.cloud_application_namespace], array($ExchangeNamespaceIDs))\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"cockroach\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id\n| fieldsAdd affected = if(isNotNull(lookup.affected_entity_ids), \"Un-Healthy\", else: \"Healthy\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 12020206.900000006,
                  "value": "Un-Healthy"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "comparator": "=",
                  "id": 12026869.900000006,
                  "value": "Healthy"
                }
              ],
              "dataMappings": {
                "value": "affected"
              },
              "displayedFields": [
                "name",
                "affected"
              ],
              "truncationMode": "middle"
            },
            "thresholds": []
          }
        },
        "11": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter clustered_by[dt.entity.kubernetes_cluster] == $ClusterID and in(belongs_to[dt.entity.cloud_application_namespace], array($CSNamespaceIDs))\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"cockroach\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id\n| fieldsAdd affected = if(isNotNull(lookup.affected_entity_ids), \"Un-Healthy\", else: \"Healthy\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 12020206.900000006,
                  "value": "Un-Healthy"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "comparator": "=",
                  "id": 12026869.900000006,
                  "value": "Healthy"
                }
              ],
              "dataMappings": {
                "value": "affected"
              },
              "displayedFields": [
                "name",
                "affected"
              ],
              "truncationMode": "middle"
            },
            "thresholds": []
          }
        },
        "12": {
          "content": "# EDB",
          "type": "markdown"
        },
        "13": {
          "content": "# EDB",
          "type": "markdown"
        },
        "14": {
          "content": "# CDB",
          "type": "markdown"
        },
        "15": {
          "content": "# CDB",
          "type": "markdown"
        },
        "16": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter clustered_by[dt.entity.kubernetes_cluster] == $ClusterID and in(belongs_to[dt.entity.cloud_application_namespace], array($ExchangeNamespaceIDs))\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"amq\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id\n| fieldsAdd affected = if(isNotNull(lookup.affected_entity_ids), \"Un-Healthy\", else: \"Healthy\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 12020206.900000006,
                  "value": "Un-Healthy"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "comparator": "=",
                  "id": 12026869.900000006,
                  "value": "Healthy"
                }
              ],
              "dataMappings": {
                "value": "affected"
              },
              "displayedFields": [
                "name",
                "affected"
              ],
              "truncationMode": "middle"
            },
            "thresholds": []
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
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter clustered_by[dt.entity.kubernetes_cluster] == $ClusterID and in(belongs_to[dt.entity.cloud_application_namespace], array($ExchangeNamespaceIDs))\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"kong\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id\n| fieldsAdd affected = if(isNotNull(lookup.affected_entity_ids), \"Un-Healthy\", else: \"Healthy\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 12020206.900000006,
                  "value": "Un-Healthy"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "comparator": "=",
                  "id": 12026869.900000006,
                  "value": "Healthy"
                }
              ],
              "dataMappings": {
                "value": "affected"
              },
              "displayedFields": [
                "name",
                "affected"
              ],
              "truncationMode": "middle"
            },
            "thresholds": []
          }
        },
        "18": {
          "content": "# AMQ",
          "type": "markdown"
        },
        "19": {
          "content": "# Kong",
          "type": "markdown"
        },
        "20": {
          "content": "# AMQ",
          "type": "markdown"
        },
        "21": {
          "content": "# Kong",
          "type": "markdown"
        },
        "22": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "",
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter clustered_by[dt.entity.kubernetes_cluster] == $ClusterID and in(belongs_to[dt.entity.cloud_application_namespace], array($CSNamespaceIDs))\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"amq\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id\n| fieldsAdd affected = if(isNotNull(lookup.affected_entity_ids), \"Un-Healthy\", else: \"Healthy\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 12020206.900000006,
                  "value": "Un-Healthy"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "comparator": "=",
                  "id": 12026869.900000006,
                  "value": "Healthy"
                }
              ],
              "dataMappings": {
                "value": "affected"
              },
              "displayedFields": [
                "name",
                "affected"
              ],
              "truncationMode": "middle"
            },
            "thresholds": []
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
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter clustered_by[dt.entity.kubernetes_cluster] == $ClusterID and in(belongs_to[dt.entity.cloud_application_namespace], array($CSNamespaceIDs))\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"kong\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id\n| fieldsAdd affected = if(isNotNull(lookup.affected_entity_ids), \"Un-Healthy\", else: \"Healthy\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 12020206.900000006,
                  "value": "Un-Healthy"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "comparator": "=",
                  "id": 12026869.900000006,
                  "value": "Healthy"
                }
              ],
              "dataMappings": {
                "value": "affected"
              },
              "displayedFields": [
                "name",
                "affected"
              ],
              "truncationMode": "middle"
            },
            "thresholds": []
          }
        },
        "26": {
          "davis": {},
          "query": "fetch dt.davis.problems\n| filter dt.entity.kubernetes_cluster == array($ClusterID)\n// and in(dt.entity.cloud_application_namespace, array($CSNamespaceIDs))\n\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespaceentity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id)}, \n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n      //   Duration = if((status == \"CLOSED\"),problemClosedDuration,\n      //              else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n                   else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End",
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
            "thresholds": [],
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
          "query": "timeseries { Total = sum(dt.service.request.count), Failed = sum(dt.service.request.failure_count) }, union: TRUE, filter: { matchesValue(dt.entity.kubernetes_cluster, $ClusterID) AND matchesValue(k8s.namespace.name, concat(\"*\", $Environment, \"-rtr-exch*\")) }\n| fields Total = arraySum(Total), Failed = arraySum(Failed)\n| fieldsAdd Availability = (1 - Failed/Total) * 100",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Availability",
              "recordField": "Availability",
              "trend": {
                "isVisible": true
              }
            },
            "thresholds": [],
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
        "29": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { Total = sum(dt.service.request.count), Failed = sum(dt.service.request.failure_count) }, union: TRUE, filter: { matchesValue(dt.entity.kubernetes_cluster, $ClusterID) AND matchesValue(k8s.namespace.name, concat(\"*\", $Environment, \"-rtr-cs*\")) }\n| fields Total = arraySum(Total), Failed = arraySum(Failed)\n| fieldsAdd Availability = (1 - Failed/Total) * 100",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "singleValue": {
              "label": "Availability",
              "recordField": "Availability",
              "trend": {
                "isVisible": true
              }
            },
            "thresholds": [],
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
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter clustered_by[dt.entity.kubernetes_cluster] == $ClusterID and in(belongs_to[dt.entity.cloud_application_namespace], array($ExchangeNamespaceIDs))\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"edb\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id\n| fieldsAdd affected = if(isNotNull(lookup.affected_entity_ids), \"Un-Healthy\", else: \"Healthy\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 12020206.900000006,
                  "value": "Un-Healthy"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "comparator": "=",
                  "id": 12026869.900000006,
                  "value": "Healthy"
                }
              ],
              "dataMappings": {
                "value": "affected"
              },
              "displayedFields": [
                "name",
                "affected"
              ],
              "truncationMode": "middle"
            },
            "thresholds": []
          }
        },
        "6": {
          "content": "# C\u0026S\n\n[RTR L1](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.dashboards/dashboard/5dcbe0f0-721c-4512-869e-59fa01c0c7e1#vfilter_Environment=ept\u0026vfilter_Team=C%26S\u0026from=now%28%29-30m\u0026to=now%28%29)",
          "type": "markdown"
        },
        "8": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "fetch dt.entity.cloud_application\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd belongs_to[dt.entity.cloud_application_namespace]\n| filter clustered_by[dt.entity.kubernetes_cluster] == $ClusterID and in(belongs_to[dt.entity.cloud_application_namespace], array($CSNamespaceIDs))\n| lookup [\n  fetch dt.entity.cloud_application_namespace\n], sourceField: belongs_to[dt.entity.cloud_application_namespace], lookupField: id, prefix: \"ns.\"\n| filter contains(ns.entity.name, \"edb\")\n| lookup [\n  fetch dt.davis.problems\n  | filter event.status == \"ACTIVE\"\n  | expand affected_entity_ids\n], sourceField: id, lookupField:affected_entity_ids\n| fields id,\n  name=entity.name,\n  lookup.affected_entity_ids,\n  event.id=lookup.event.id\n| fieldsAdd affected = if(isNotNull(lookup.affected_entity_ids), \"Un-Healthy\", else: \"Healthy\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "",
          "type": "data",
          "visualization": "honeycomb",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "honeycomb": {
              "colorMode": "custom-colors",
              "customColors": [
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-loglevel-emergency-default, #ae132d)"
                  },
                  "comparator": "=",
                  "id": 12020206.900000006,
                  "value": "Un-Healthy"
                },
                {
                  "color": {
                    "Default": "var(--dt-colors-charts-apdex-excellent-default, #2a7453)"
                  },
                  "comparator": "=",
                  "id": 12026869.900000006,
                  "value": "Healthy"
                }
              ],
              "dataMappings": {
                "value": "affected"
              },
              "displayedFields": [
                "name",
                "affected"
              ],
              "truncationMode": "middle"
            },
            "thresholds": []
          }
        }
      },
      "variables": [
        {
          "defaultValue": "ept",
          "editable": true,
          "input": "ept,sit1,sit2,dev1,dev2",
          "key": "Environment",
          "multiple": false,
          "type": "csv",
          "version": 2,
          "visible": true
        },
        {
          "editable": true,
          "input": "fetch dt.entity.kubernetes_cluster\n| filter contains(entity.name, $EnvironmentStripped) and contains(entity.name, \"app\")\n| fields id",
          "key": "ClusterID",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter clustered_by[dt.entity.kubernetes_cluster] == $ClusterID and contains(entity.name, concat(\"ns-\", $Environment, \"-rtr-exch\"))\n| fields id",
          "key": "ExchangeNamespaceIDs",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "/*\n* This will run JavaScript in the DYNATRACE\n* serverless environment.\n* To generate variable options return string array.\n*/\nexport default async function () {\n  let env = $Environment;\n  return env.substring(0, 3);\n}",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter clustered_by[dt.entity.kubernetes_cluster] == $ClusterID and contains(entity.name, concat(\"ns-\", $Environment, \"-rtr-cs\"))\n| fields id",
          "key": "CSNamespaceIDs",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        }
      ],
      "version": 20
    })
  # private = false
}
