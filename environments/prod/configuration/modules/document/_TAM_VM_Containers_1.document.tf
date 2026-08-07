# ID 89dc0f02-fd18-41a3-9c6a-362b35f00fcf
resource "dynatrace_document" "_TAM_VM_Containers_1" {
  name      = "[TAM] VM Containers"
  type      = "dashboard"
  content   = jsonencode({
      "importedWithCode": false,
      "layouts": {
        "2": {
          "h": 5,
          "w": 12,
          "x": 12,
          "y": 2
        },
        "4": {
          "h": 5,
          "w": 12,
          "x": 0,
          "y": 2
        },
        "5": {
          "h": 2,
          "w": 16,
          "x": 0,
          "y": 0
        },
        "6": {
          "h": 2,
          "w": 8,
          "x": 16,
          "y": 0
        },
        "7": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 7
        }
      },
      "settings": {},
      "tiles": {
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { `Memory Usage` = avg(dt.containers.memory.resident_set_bytes), value.A = avg(dt.containers.memory.resident_set_bytes, scalar: true) }, by: { dt.entity.container_group_instance }, filter: { matchesValue(dt.entity.container_group_instance, $ContainerID) }\n| fieldsAdd dt.entity.container_group_instance.name = entityName(dt.entity.container_group_instance)",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
                  "dt.entity.container_group_instance"
                ],
                "convertToValue": "Avg",
                "datatype": "metrics",
                "filter": "dt.entity.container_group_instance = $ContainerID ",
                "id": "A",
                "isEnabled": true,
                "metric": {
                  "aggregation": "avg",
                  "alias": "Memory Usage",
                  "key": "dt.containers.memory.resident_set_bytes"
                }
              }
            ],
            "version": "19.2.2"
          },
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Container Memory Usage",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": true,
            "chartSettings": {
              "legend": {
                "hidden": true
              }
            }
          }
        },
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "/*\nWarning:\n - Agent version 1.285+ is required for container metrics.\n*/\ntimeseries { \n  usage_user_time = avg(dt.containers.cpu.usage_user_time), \n  usage_system_time = avg(dt.containers.cpu.usage_system_time)\n}, \nby: { dt.entity.container_group_instance }, \nfilter: { dt.entity.container_group_instance == $ContainerID }\n| fieldsAdd usage_milli_cores = (usage_user_time[] + usage_system_time[] ) / 60000000\n| fieldsRemove usage_user_time, usage_system_time\n// | join [ timeseries limits_cpu = avg(dt.kubernetes.container.limits_cpu, filter: { dt.entity.container_group_instance == \"CONTAINER_GROUP_INSTANCE-AA3B75DE27F90AC3\" }), by: { Container, dt.entity.container_group_instance } ], on: { Container, dt.entity.container_group_instance }, fields: { limits_cpu, Container, dt.entity.container_group_instance }, kind: outer\n// | join [ timeseries throttled_time = avg(dt.containers.cpu.throttled_time, rollup: sum, rate: 1m), by: { Container, dt.entity.container_group_instance }, filter: { dt.entity.container_group_instance == \"CONTAINER_GROUP_INSTANCE-AA3B75DE27F90AC3\" }\n//        | fieldsAdd throttled_milli_cores = throttled_time[] / 60000000\n//        | fieldsRemove throttled_time ], on: { Container, dt.entity.container_group_instance }, fields: { throttled_milli_cores, Container, dt.entity.container_group_instance }, kind: outer\n| fieldsAdd dt.entity.container_group_instance.name = entityName(dt.entity.container_group_instance)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Container CPU Usage",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "legend": {
                "hidden": true
              }
            },
            "thresholds": [
              {
                "field": "usage_milli_cores",
                "id": "0",
                "isEnabled": true,
                "rules": [
                  {
                    "color": "#7dc540",
                    "comparator": "≥",
                    "id": "0",
                    "label": ""
                  },
                  {
                    "color": "#f5d30f",
                    "comparator": "≥",
                    "id": "1",
                    "label": ""
                  },
                  {
                    "color": "#dc172a",
                    "comparator": "≥",
                    "id": "2",
                    "label": ""
                  }
                ],
                "title": ""
              }
            ],
            "unitsOverrides": [
              {
                "added": 1759350990673,
                "baseUnit": "none",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "usage_milli_cores",
                "suffix": "",
                "unitCategory": "unspecified"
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
          "query": "fetch dt.entity.container_group_instance\n| fieldsAdd host = belongs_to[dt.entity.host]\n| filter host == $VMID and id == $ContainerID\n| fields containerImageName",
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
            "autoSelectVisualization": false
          }
        },
        "6": {
          "content": "### Helpful Links\n[Classic Host](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.classic.hosts/ui/entity/$VMID?gtf=$dt_timeframe_from+to+$dt_timeframe_to\u0026gf=all)\n[New Host](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.infraops/explorer/Hosts?timeframeStart=$dt_timeframe_from\u0026timeframeEnd=$dt_timeframe_to\u0026perspective=Default\u0026sort=healthIndicators%3Adescending\u0026fullPageId=$VMID)\n\n[Container](https://sgp67269.apps.dynatrace.com/ui/apps/dynatrace.classic.hosts/ui/entity/$ContainerID?gtf=$dt_timeframe_from+to+$dt_timeframe_to\u0026gf=all)",
          "type": "markdown"
        },
        "7": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "/*\nWarning:\n - Agent version 1.285+ is required for container metrics.\n*/\ntimeseries { \n  usage_user_time = avg(dt.containers.cpu.usage_user_time, scalar:true), \n  usage_system_time = avg(dt.containers.cpu.usage_system_time, scalar:true),\n  `Memory Usage` = avg(dt.containers.memory.resident_set_bytes, scalar:true)\n}, \nby: { dt.entity.container_group_instance }, \nfilter: { dt.entity.host == $VMID }\n| fieldsAdd usage_milli_cores = (usage_user_time + usage_system_time ) / 60000000\n| fieldsRemove usage_user_time, usage_system_time\n// | join [ timeseries limits_cpu = avg(dt.kubernetes.container.limits_cpu, filter: { dt.entity.container_group_instance == \"CONTAINER_GROUP_INSTANCE-AA3B75DE27F90AC3\" }), by: { Container, dt.entity.container_group_instance } ], on: { Container, dt.entity.container_group_instance }, fields: { limits_cpu, Container, dt.entity.container_group_instance }, kind: outer\n// | join [ timeseries throttled_time = avg(dt.containers.cpu.throttled_time, rollup: sum, rate: 1m), by: { Container, dt.entity.container_group_instance }, filter: { dt.entity.container_group_instance == \"CONTAINER_GROUP_INSTANCE-AA3B75DE27F90AC3\" }\n//        | fieldsAdd throttled_milli_cores = throttled_time[] / 60000000\n//        | fieldsRemove throttled_time ], on: { Container, dt.entity.container_group_instance }, fields: { throttled_milli_cores, Container, dt.entity.container_group_instance }, kind: outer\n| fieldsAdd dt.entity.container_group_instance.name = entityName(dt.entity.container_group_instance)",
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
                "[\"timeframe\",\"start\"]",
                "[\"timeframe\",\"end\"]",
                "[\"interval\"]",
                "[\"dt.entity.container_group_instance.name\"]",
                "[\"usage_milli_cores\"]",
                "[\"Memory Usage\"]",
                "[\"dt.entity.container_group_instance\"]"
              ],
              "hiddenColumns": [
                [
                  "timeframe",
                  "start"
                ],
                [
                  "timeframe",
                  "end"
                ],
                [
                  "interval"
                ],
                [
                  "dt.entity.container_group_instance"
                ]
              ],
              "sortBy": [
                {
                  "columnId": "[\"Memory Usage\"]",
                  "direction": "descending"
                }
              ]
            },
            "unitsOverrides": [
              {
                "added": 1759774533243,
                "baseUnit": "byte",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "Memory Usage",
                "suffix": "",
                "unitCategory": "data"
              },
              {
                "added": 1759774541226,
                "baseUnit": "millicore",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "usage_milli_cores",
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
          "input": "fetch dt.entity.host\n| filter isNull(kubernetesLabels)\n| fields entity.name",
          "key": "VM",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "editable": true,
          "input": "fetch dt.entity.host\n| filter isNull(kubernetesLabels) and entity.name == $VM\n| fields id",
          "key": "VMID",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.container_group_instance\n| fieldsAdd host = belongs_to[dt.entity.host], containerNames\n| filter host == $VMID\n| fields containerNames",
          "key": "Container",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": true
        },
        {
          "editable": true,
          "input": "fetch dt.entity.container_group_instance\n| fieldsAdd host = belongs_to[dt.entity.host], containerNames\n| filter host == $VMID and matchesValue(containerNames, $Container)\n| fields id",
          "key": "ContainerID",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        }
      ],
      "version": 20
    })
  # private = false
}
