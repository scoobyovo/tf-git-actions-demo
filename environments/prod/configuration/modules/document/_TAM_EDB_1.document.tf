# ID 3b623e87-e29d-4492-a554-05134e0566ff
resource "dynatrace_document" "_TAM_EDB_1" {
  name      = "[TAM] EDB"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "1": {
          "h": 4,
          "w": 5,
          "x": 4,
          "y": 4
        },
        "10": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 35
        },
        "11": {
          "h": 4,
          "w": 6,
          "x": 12,
          "y": 35
        },
        "12": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 39
        },
        "13": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 35
        },
        "14": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 39
        },
        "15": {
          "h": 4,
          "w": 6,
          "x": 18,
          "y": 35
        },
        "18": {
          "h": 4,
          "w": 8,
          "x": 0,
          "y": 8
        },
        "19": {
          "h": 4,
          "w": 8,
          "x": 8,
          "y": 8
        },
        "2": {
          "h": 4,
          "w": 5,
          "x": 9,
          "y": 4
        },
        "20": {
          "h": 4,
          "w": 8,
          "x": 16,
          "y": 8
        },
        "21": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 26
        },
        "22": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 26
        },
        "23": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 13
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
          "h": 9,
          "w": 24,
          "x": 0,
          "y": 44
        },
        "27": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 12
        },
        "28": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 25
        },
        "29": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 34
        },
        "3": {
          "h": 4,
          "w": 5,
          "x": 14,
          "y": 4
        },
        "30": {
          "h": 1,
          "w": 24,
          "x": 0,
          "y": 43
        },
        "31": {
          "h": 4,
          "w": 4,
          "x": 0,
          "y": 4
        },
        "4": {
          "h": 4,
          "w": 5,
          "x": 19,
          "y": 4
        },
        "40": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 19
        },
        "5": {
          "h": 4,
          "w": 12,
          "x": 0,
          "y": 30
        },
        "7": {
          "h": 4,
          "w": 12,
          "x": 12,
          "y": 30
        },
        "9": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 2
        }
      },
      "settings": {
        "defaultTimeframe": {
          "enabled": true,
          "value": {
            "from": "now()-24h",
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
          "query": "timeseries { \n  Established = sum(postgres.sessions.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_database` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_database`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Established Sessions",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "Established"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
            }
          }
        },
        "10": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Number of times WAL buffers were written out to disk via XLogWrite request",
          "query": "timeseries { \n  sum(postgres.wal_write.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_instance` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_instance`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "WAL Write",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(postgres.wal_write.count)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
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
          "description": "Number of times WAL files were synced to disk via issue_xlog_fsync request",
          "query": "timeseries { \n  sum(postgres.wal_sync.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_instance` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_instance`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "WAL Sync",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(postgres.wal_sync.count)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
            },
            "unitsOverrides": []
          }
        },
        "12": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Number of WAL records generated per minute",
          "query": "timeseries { \n  sum(postgres.wal_records.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_instance` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_instance`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "WAL Records per Minute",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(postgres.wal_records.count)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
            },
            "unitsOverrides": []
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
          "query": "timeseries { \n  sum(postgres.wal_bytes.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_instance` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_instance`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "WAL Bytes",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(postgres.wal_bytes.count)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
            },
            "unitsOverrides": []
          }
        },
        "14": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Number of WAL full page images generated per minute",
          "query": "timeseries { \n  sum(postgres.wal_fpi.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_instance` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_instance`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "WAL FPI per Minute",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(postgres.wal_fpi.count)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
            },
            "unitsOverrides": []
          }
        },
        "15": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Number of times WAL data was written to disk because WAL buffers became full",
          "query": "timeseries { \n  sum(postgres.wal_buffers_full.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_instance` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_instance`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "WAL Buffers Full",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(postgres.wal_buffers_full.count)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
            },
            "unitsOverrides": []
          }
        },
        "18": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Number of WAL records generated per minute",
          "query": "timeseries { \n  sum(postgres.session_time.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_database` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_database`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Time Spent By Sessions",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(postgres.session_time.count)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
            },
            "unitsOverrides": []
          }
        },
        "19": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "Number of WAL records generated per minute",
          "query": "timeseries { \n  sum(postgres.active_time.count)\n}, \nby: { `dt.entity.sql:postgres_database` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_database`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Time Spent Executing SQL Statements",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(postgres.active_time.count)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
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
          "query": "timeseries { \n  Fatal = sum(postgres.sessions_fatal.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_database` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_database`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Fatal Sessions",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "Fatal"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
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
          "description": "Number of WAL records generated per minute",
          "query": "timeseries { \n  sum(postgres.idle_in_transaction_time.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_database` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_database`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Time Spent Idling",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "sum(postgres.idle_in_transaction_time.count)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
            },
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
          "query": "timeseries sum(dt.kubernetes.container.cpu_usage, rollup:sum, rate:1m),\nby: { k8s.pod.name },\nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $NamespaceIDs)",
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
                "k8s.pod.name"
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
          "query": "timeseries sum(dt.kubernetes.container.memory_working_set, rollup:sum, rate:1m),\nby: { k8s.pod.name },\nfilter: matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and matchesValue(dt.entity.cloud_application_namespace, $NamespaceIDs)",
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
                "k8s.pod.name"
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
          "query": "fetch logs \n| filter matchesValue(dt.source_entity, $InstanceID) \n| filter event.group == \"top_queries\"\n| sort timestamp desc\n| filter not contains(content, \"/*dt:ownQuery*/\") | summarize {number = count(),\nsql_id = takeFirst(queryid),\nfetch_exec_plan_for_sql_id = takeFirst(queryid),\ntimestamp = takeFirst(timestamp),\nevent.group = takeFirst(event.group),\nendpoint = takeFirst(endpoint),\ndevice.port = takeFirst(device.port),\ndevice.name = takeFirst(device.name),\ndevice.address = takeFirst(device.address),\ndevice = takeFirst(device),\ninstance.name = takeFirst(database),\nloglevel = takeFirst(loglevel),\ndt.extension.config.id = takeFirst(dt.extension.config.id),\ndt.extension.endpoint.hints = takeFirst(dt.extension.endpoint.hints),\ndt.extension.name = takeFirst(dt.extension.name)},\nby:{content, dbid, database}\n| fields\nsql_id,\nid=concat(sql_id,dbid),\nfetch_exec_plan_for_sql_id,\nevent.group,\nendpoint,\ndevice.port,\ndevice.name,\ndevice.address,\ndevice,\ndatabase,\ninstance.name,\nloglevel,\ndt.extension.config.id,\ndt.extension.endpoint.hints,\ndt.extension.name,\nentity.type=\"sql:postgres_instance\",\ncontent,\ntimestamp\n| join [\n  fetch logs\n  | filter matchesValue(dt.source_entity, $InstanceID)\n    AND matchesValue(event.group, \"top_queries\")\n  | makeTimeseries {calls_timeseries=avg(toDouble(calls)), total_exec_time_timeseries=avg(toDouble(total_exec_time))},\n    by: {queryid, dbid}, interval:5m\n    | fieldsAdd calls_delta = arrayDelta(calls_timeseries), total_exec_time_delta = arrayDelta(total_exec_time_timeseries)\n    | fields calls = arraySum(iCollectArray(if(calls_delta[] \u003e 0, calls_delta[], else: 0))),\n      total_exec_time = arraySum(iCollectArray(if(total_exec_time_delta[] \u003e 0, total_exec_time_delta[], else: 0))),\n      id = concat(queryid, dbid)\n], on:{id}, fields: {calls, total_exec_time}\n| joinNested execution_plan = [\n    fetch logs\n      | filter matchesValue(dt.source_entity, $InstanceID)\n      | filter matchesValue(event.group, \"execution_plans\")\n      | fields exec_plan_timestamp = timestamp, exec_plan_sql_id = sql_id, exec_plan_content = content\n      | dedup exec_plan_sql_id, sort: { exec_plan_timestamp desc }\n    ] , on: { left[sql_id] == right[exec_plan_sql_id] }\n    | joinNested execution_plan_not_obtained =\n      [\n        fetch logs\n          | filter matchesValue(dt.source_entity, $InstanceID)\n          | filter matchesValue(event.group, \"execution_plans\")\n          | fields exec_plan_timestamp = timestamp, exec_plan_sql_id = sql_id, exec_plan_content = content\n          | dedup exec_plan_sql_id, sort: { exec_plan_timestamp desc }\n      ] , on: { left[sql_id] == right[exec_plan_sql_id] }\n    | filter isNotNull(total_exec_time)\n    | fieldsAdd mean_exec_time=total_exec_time/calls\n    | sort total_exec_time desc\n    | limit 100\n| limit 1000\n| fields content, sql_id, database, calls, total_exec_time, mean_exec_time\n| filterOut calls == 0\n| sort mean_exec_time desc",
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
                "[\"content\"]",
                "[\"sql_id\"]",
                "[\"database\"]",
                "[\"calls\"]",
                "[\"total_exec_time\"]",
                "[\"mean_exec_time\"]"
              ],
              "columnTypeOverrides": [
                {
                  "fields": [
                    "content"
                  ],
                  "id": 1752845005600,
                  "value": "log-content"
                }
              ],
              "columnWidths": {
                "[\"calls\"]": 96
              },
              "rowDensity": "default",
              "sortBy": [
                {
                  "columnId": "[\"mean_exec_time\"]",
                  "direction": "descending"
                }
              ]
            },
            "unitsOverrides": [
              {
                "added": 1752845600267,
                "baseUnit": "millisecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "total_exec_time",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1752845609577,
                "baseUnit": "millisecond",
                "decimals": 2,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "mean_exec_time",
                "suffix": "",
                "unitCategory": "time"
              },
              {
                "added": 1752845617591,
                "baseUnit": "count",
                "decimals": 0,
                "delimiter": false,
                "displayUnit": null,
                "identifier": "calls",
                "suffix": "",
                "unitCategory": "unspecified"
              }
            ]
          }
        },
        "24": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace)) or\n  matchesValue(dt.entity.service, $DBServices)\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")\n| summarize closed = countIf(Status == \"🟢 CLOSED\")",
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
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace)) or\n  matchesValue(dt.entity.service, $DBServices)\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")\n| summarize open = countIf(Status == \"🔴 OPEN\")",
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
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "query": "fetch dt.davis.problems\n| filter matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and in(dt.entity.cloud_application_namespace, $NamespaceIDs) or\n  (matchesValue(dt.entity.kubernetes_cluster, $ClusterIDs) and isNull(dt.entity.cloud_application_namespace)) or\n  matchesValue(dt.entity.service, $DBServices)\n// Lookup for affected_entity_ids and root_cause_entity_id Start\n| expand affected_entity_ids\n| expand root_cause_entity_id\n| lookup [fetch dt.entity.kubernetes_node], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.node\"\n| lookup [fetch dt.entity.kubernetes_node], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.node\"\n| lookup [fetch dt.entity.service], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.services\"\n| lookup [fetch dt.entity.service], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.services\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.pgi\"\n| lookup [fetch dt.entity.process_group_instance], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.pgi\"\n| lookup [fetch dt.entity.application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.applications\"\n| lookup [fetch dt.entity.application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.applications\"\n| lookup [fetch dt.entity.mobile_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.mobile\"\n| lookup [fetch dt.entity.mobile_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.mobile\"\n| lookup [fetch dt.entity.custom_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customapplication\"\n| lookup [fetch dt.entity.custom_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplication\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.cloud_application_namespace], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.cloudapplicationnamespace1\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.synthetictest\"\n| lookup [fetch dt.entity.synthetic_test], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.synthetictest\"\n| lookup [fetch dt.entity.http_check], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.httpcheck\"\n| lookup [fetch dt.entity.http_check], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.httpcheck\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.kubernetescluster\"\n| lookup [fetch dt.entity.kubernetes_cluster], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.kubernetescluster\"\n| lookup [fetch dt.entity.host], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hosts\"\n| lookup [fetch dt.entity.host], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hosts\"\n| lookup [fetch dt.entity.custom_device], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.customdevices\"\n| lookup [fetch dt.entity.custom_device], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.customdevices\"\n| lookup [fetch dt.entity.hypervisor], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.hypervisor\"\n| lookup [fetch dt.entity.hypervisor], sourceField:root_cause_entity_id, lookupField: id, prefix:\"lookup.rootcause.entity.hypervisor\"\n| lookup [fetch dt.entity.environment], sourceField:affected_entity_ids, lookupField: id, prefix:\"lookup.affected.entity.environment\"\n// Lookup for affected_entity_ids and root_cause_entity_id End\n\n// Summarzation Start - Group Probem Events by Problem ID\n| summarize {startTime = takeFirst(event.start),\n            endTime = takeFirst(event.end),\n            problemClosedDuration = takeFirst(resolved_problem_duration),\n            status = takeFirst(event.status),\n            event.name = takeFirst(event.name),\n            severityLevel = takeFirst(event.category),\n            affected = takeFirst(affected_entity_ids),\n            rootCause = takeFirst(root_cause_entity_id),\n            dt.davis.is_duplicate = takeFirst(dt.davis.is_duplicate),\n            affectedNodes = collectDistinct(lookup.affected.entity.nodeentity.name),\n            affectedServices = collectDistinct(lookup.affected.entity.servicesentity.name),\n            affectedPGI = collectDistinct(lookup.affected.entity.pgientity.name),\n            affectedApplications = collectDistinct(lookup.affected.entity.applicationsentity.name),\n            affectedMobile = collectDistinct(lookup.affected.entity.mobileentity.name),\n            affectedCustomApplication = collectDistinct(lookup.affected.entity.customapplicationentity.name),\n            affectedCloudApplication = collectDistinct(lookup.affected.entity.cloudapplicationentity.name),\n            affectedCloudApplicationNamespace = collectDistinct(lookup.affected.entity.cloudapplicationnamespace1entity.name),\n            affectedSyntheticTest = collectDistinct(lookup.affected.entity.synthetictestentity.name),\n            affectedHttpCheck = collectDistinct(lookup.affected.entity.httpcheckentity.name),\n            affectedKubernetesCluster = collectDistinct(lookup.affected.entity.kubernetesclusterentity.name),\n            affectedHosts = collectDistinct(lookup.affected.entity.hostsentity.name),\n            affectedCustomDevices = collectDistinct(lookup.affected.entity.customdevicesentity.name),\n            affectedHypervisor = collectDistinct(lookup.affected.entity.hypervisorentity.name),\n            affectedEnvironment = collectDistinct(lookup.affected.entity.environmententity.name),\n            rootCauseServices = collectDistinct(lookup.rootcause.entity.servicesentity.name),\n            rootCausePGI = collectDistinct(lookup.rootcause.entity.pgientity.name),\n            rootCauseApplications = collectDistinct(lookup.rootcause.entity.applicationsentity.name),\n            rootCauseMobile = collectDistinct(lookup.rootcause.entity.mobileentity.name),\n            rootCauseCustomApplication = collectDistinct(lookup.rootcause.entity.customapplicationentity.name),\n            rootCauseSyntheticTest = collectDistinct(lookup.rootcause.entity.synthetictestentity.name),\n            rootCauseHttpCheck = collectDistinct(lookup.rootcause.entity.httpcheckentity.name),\n            rootCauseHosts = collectDistinct(lookup.rootcause.entity.hostsentity.name),\n            rootCauseCustomDevices = collectDistinct(lookup.rootcause.entity.customdevicesentity.name),\n            event.kind = takeFirst(event.kind),\n            event.id = takeFirst(event.id),\n            event.description = takeFirst(event.description)},\n            by:{display_id}\n| filter `dt.davis.is_duplicate` == false\n| fieldsAdd currentTime = toTimestamp(now())\n| fieldsAdd status = if((status == \"ACTIVE\"),\"OPEN\", \n                else:if((status == \"CLOSED\"), \"CLOSED\"))\n// Summarzation End - Group Probem Events by Problem ID\n\n// Dashboard Fitlers Start\n\n// | filter in(\"ALL\",$Status) OR in($Status, severityLevel)\n// | filter in(\"ALL\",$Severity) OR in($Severity, severityLevel)\n// Dashboard Fitlers End\n\n// Final Result Start\n| fields Status = if((status == \"OPEN\"),\"🔴 OPEN\", \n                  else:if((status == \"CLOSED\"),\"🟢 CLOSED\")),\n         Problem = concat(display_id,\" - \",event.name),         \n         Severity = severityLevel,\n         Type = (event.name),\n         AffectedCount = arraySize(arrayRemoveNulls(arrayConcat(affectedNodes,affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment))),\n         Affected = arrayRemoveNulls(arrayConcat(affectedNodes,affectedApplications,affectedMobile,affectedCustomApplication,affectedCloudApplication,affectedCloudApplicationNamespace,affectedSyntheticTest,affectedHttpCheck,affectedServices,affectedPGI,affectedKubernetesCluster,affectedHosts,affectedHypervisor,affectedCustomDevices,affectedEnvironment)),\n         RootCause = arrayRemoveNulls(arrayConcat(rootCauseServices,rootCauseHosts)),\n         StartTime = startTime,\n         EndTime =  if((status == \"OPEN\"),\"In Progress\", \n                    else:if((status == \"CLOSED\"),endTime)),   \n         Duration = if((status == \"CLOSED\"),problemClosedDuration,\n                    else:if((status == \"OPEN\"), currentTime-startTime)),\n\n         // `Duration (min)` = if((status == \"CLOSED\"),problemClosedDuration/60000000000,\n         //           else:if((status == \"OPEN\"), toLong(currentTime-startTime)/60000000000)),\n      \n         \n         event.id,\n         event.kind,\n         event.description\n| sort StartTime, direction:\"descending\"\n| sort Status, direction:\"ascending\"\n// Final Result End\n| filterOut matchesValue(Affected, \"openshift-storage\") and matchesPhrase(event.description, \"ocs-deviceset-odf-storage-class\")",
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
              ],
              "sortBy": [
                {
                  "columnId": "[\"Problem\"]",
                  "direction": "descending"
                }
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
        "27": {
          "content": "# Statement Performance Analysis",
          "type": "markdown"
        },
        "28": {
          "content": "# Infrastructure - Pod",
          "type": "markdown"
        },
        "29": {
          "content": "# Write-Ahead Logging",
          "type": "markdown"
        },
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { \n  Killed = sum(postgres.sessions_killed.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_database` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_database`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Killed Sessions",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "Killed"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
            }
          }
        },
        "30": {
          "content": "# Alerts \n\n\n",
          "type": "markdown"
        },
        "31": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries {max = avg(max_conn), used = avg(used)}, by: {device}, filter: matchesPhrase(device, $Instance)\n| fieldsAdd database = substring(device, from: indexOf(device, \"5432:\") + 5)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Connections",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "legend": {
                "hidden": true
              },
              "seriesOverrides": [
                {
                  "override": {
                    "geometry": "line"
                  },
                  "seriesId": [
                    "ept_exch_ods",
                    "max"
                  ]
                },
                {
                  "override": {
                    "geometry": "line"
                  },
                  "seriesId": [
                    "ept_exch_oltp",
                    "max"
                  ]
                }
              ],
              "tooltip": {
                "variant": "shared"
              }
            },
            "dataMapping": {
              "displayedFields": [
                "database",
                "max",
                "used"
              ]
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
          "query": "timeseries { \n  Abandoned = sum(postgres.sessions_abandoned.count)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_database` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_database`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Abandoned Sessions",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "Abandoned"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
              ]
            }
          }
        },
        "40": {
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
                  "columnId": "[\"average_duration\"]",
                  "direction": "descending"
                }
              ]
            }
          }
        },
        "5": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { avg(dt.kubernetes.persistentvolumeclaim.available), value.A = avg(dt.kubernetes.persistentvolumeclaim.available, scalar: true) }, by: { k8s.persistent_volume_claim.name }, filter: { matchesValue(dt.entity.kubernetes_cluster, { $ClusterIDs }) AND matchesValue(dt.entity.cloud_application_namespace, { $NamespaceIDs }) }",
          "queryConfig": {
            "subQueries": [
              {
                "by": [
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
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": true
          }
        },
        "7": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries { \n  avg(postgres.tablespace.size)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_tablespace` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_tablespace`)",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Tablespace Size",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "avg(postgres.tablespace.size)"
                ],
                "timestamp": "timeframe"
              },
              "leftYAxisSettings": {
                "label": "Established sessions • Fatal error terminated sessions • Killed sessions • Abandoned sessions"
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
                "database.name"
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
          "query": "timeseries { \n  max(postgres.recovery.state, scalar:true)\n}, \nunion: TRUE, \nby: { `dt.entity.sql:postgres_instance` },\nfilter: { matchesValue(`dt.entity.sql:postgres_instance`, $InstanceID) }\n| fieldsAdd database.name = entityName(`dt.entity.sql:postgres_instance`)\n| fieldsAdd value = if(`max(postgres.recovery.state, scalar:TRUE)` == 1, \"Recovery\", else: \"Other\")",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Instance Recovery Mode",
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
                    "Default": "var(--dt-colors-charts-status-ideal-default, #2f6863)"
                  },
                  "field": "value",
                  "value": "Other"
                },
                {
                  "colorMode": "custom-color",
                  "comparator": "=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-status-critical-default, #c4233b)"
                  },
                  "field": "value",
                  "value": "Recovery"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "label": "max(postgres.recovery.state)",
              "labelMode": "none",
              "recordField": "value",
              "sparklineSettings": {
                "record": "max(postgres.recovery.state)"
              },
              "trend": {
                "isVisible": false
              }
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter (startsWith(entity.name, \"ns\") or startsWith(entity.name, \"rtr\")) \n  and not(startsWith(entity.name, \"ns-rtr\"))\n  and (endsWith(entity.name, \"app-edb\")\n  or endsWith(entity.name, \"app-edb-ods\")\n  or endsWith(entity.name, \"app-edb-oltp\"))\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields environment = if($OnPremOrCloud == \"Cloud\", substring(entity.name, from:3, to: indexOf(entity.name, \"-rtr\")),\n  else: substring(entity.name, from: 4, to: if(indexOf(entity.name, \"-cs\") != -1, indexOf(entity.name, \"-cs\"), else: indexOf(entity.name, \"-exch\"))))\n| dedup environment",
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
          "input": "/*\n* This will run JavaScript in the DYNATRACE\n* serverless environment.\n* To generate variable options return string array.\n*/\nexport default async function () {\n  let team = $Team;\n  if (team == \"C\u0026S\") {\n    return \"CS\";\n  } else {\n    return \"EXCH\"\n  }\n}",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter matchesPhrase(entity.name, $Environment)\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields dt.entity.kubernetes_cluster = clustered_by[dt.entity.kubernetes_cluster]\n| fieldsAdd cluster.name = entityName(dt.entity.kubernetes_cluster)\n| filter matchesPhrase(cluster.name, \"app\") or matchesPhrase(cluster.name, \"np\") or matchesPhrase(cluster.name, \"pp\")\n| fieldsRemove cluster.name\n| dedup dt.entity.kubernetes_cluster",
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
          "input": "data record()\n| fieldsAdd template = if($OnPremOrCloud == \"Cloud\", concat(\"ns-\", $Environment, \"-rtr-\", lower($TeamStripped)), else: concat(\"rtr-\", $Environment, \"-\", lower($TeamStripped)))",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| fieldsAdd clustered_by[dt.entity.kubernetes_cluster]\n| filter matchesValue(clustered_by[dt.entity.kubernetes_cluster], $ClusterIDs)\n  and contains(entity.name, $TeamNamespaceTemplate)\n  and (endsWith(entity.name, \"app-edb\")\n  or endsWith(entity.name, \"app-edb-ods\")\n  or endsWith(entity.name, \"app-edb-oltp\"))\n| fields id",
          "key": "NamespaceIDs",
          "multiple": true,
          "type": "query",
          "version": 2,
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch `dt.entity.sql:postgres_instance`\n| fieldsAdd tags = toString(tags)\n| filter matchesPhrase(tags, concat(\"Team:\", $TeamStripped)) \n  and matchesPhrase(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n  and matchesPhrase(tags, concat(\"Environment:\", $Environment))\n| fieldsAdd dc = if(indexOf(entity.name, \".dc\") != -1, substring(entity.name, from: indexOf(entity.name, \".dc\") + 3, to: indexOf(entity.name, \".dc\") + 4), else: \"N/A\")\n| filter matchesValue(dc, $DataCenter)\n| fields entity.name\n| dedup entity.name",
          "key": "Instance",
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
          "input": "fetch `dt.entity.sql:postgres_instance`\n| filter entity.name == $Instance\n| fields id",
          "key": "InstanceID",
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
          "input": "fetch dt.entity.service\n| filter contains(entity.name, \"ods\") or contains(entity.name, \"oltp\") or startsWith(entity.name, \"edb-cs-app\")\n| fieldsAdd databaseHostName = arrayFirst(databaseHostNames)\n| filter isNotNull(databaseHostName)\n| filter contains(databaseHostName, $Environment) and contains(databaseHostName, lower($TeamStripped))\n| fields entity.name\n| dedup entity.name",
          "key": "DBServices",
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
