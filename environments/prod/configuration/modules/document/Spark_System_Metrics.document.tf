# ID d879f582-1e11-486d-8f08-56d13a706eed
resource "dynatrace_document" "Spark_System_Metrics" {
  name      = "Spark System Metrics"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "1": {
          "h": 2,
          "w": 24,
          "x": 0,
          "y": 0
        },
        "10": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 26
        },
        "11": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 26
        },
        "13": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 32
        },
        "14": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 32
        },
        "15": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 38
        },
        "16": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 44
        },
        "17": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 44
        },
        "18": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 50
        },
        "19": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 50
        },
        "2": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 2
        },
        "3": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 2
        },
        "4": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 8
        },
        "5": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 8
        },
        "6": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 14
        },
        "7": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 14
        },
        "8": {
          "h": 6,
          "w": 12,
          "x": 0,
          "y": 20
        },
        "9": {
          "h": 6,
          "w": 12,
          "x": 12,
          "y": 20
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
        "1": {
          "content": "## Spark System Metrics (aggregated)\nMirrors Grafana **Spark System Metrics**. Per-host drilldowns: **Host CPU Usage**, **Host Memory Pressure**, **Host Network Throughput**, **Host Disk Throughput**, **Host System Load**, **Host Hard Page Faults**, **Host GPU Metrics**, **Host GC Metrics**.\n\n**Phase 1 OTLP tiles** (bottom section): use a **2h** timeframe centered on a chapter run. **Active Executions** = stacked bars, 5s, `max(spark.executions.active.*)` — concurrent open executions (same semantics as Grafana Active Executions OTel). **Stage Shuffle** uses Grail counter keys `*.count` with `rate:1s`. **Stage Failures / Spill** use OTLP gauges (`spark.stage.outcomes.failures`, `spark.stage.outcomes.spill.*`); flat zero is valid when chapters do not fail or spill.",
          "type": "markdown"
        },
        "10": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries core=avg(system.gpu.utilization.core_percent)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Average GPU Utilization",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "11": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries vram=avg(system.gpu.utilization.memory_percent)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Average VRAM Utilization",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "13": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries temp=avg(system.gpu.temperature_c.edge)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "GPU Thermals",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "14": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries gc_act=sum(dt.runtime.jvm.gc.total_activation_count)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "GC Activation Count",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "15": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries pf=sum(dt.host.memory.avail.pfps)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Total Page Fault Rate (major and minor faults, faults/s)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "16": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries interval: 5s, {app=max(spark.executions.active.app, default: 0), job=max(spark.executions.active.job, default: 0), stage=max(spark.executions.active.stage, default: 0), task=max(spark.executions.active.task, default: 0), sql=max(spark.executions.active.sql, default: 0)}",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Active Executions",
          "type": "data",
          "visualization": "barChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "legend": {
                "position": "bottom",
                "showLegend": true
              },
              "stacked": true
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
          "query": "timeseries interval: 5s, {read=sum(spark.stage.shuffle.read.bytes.count, rate:1s, default: 0), write=sum(spark.stage.shuffle.write.bytes.count, rate:1s, default: 0)}",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Stage Shuffle (Write Positive)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "18": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries interval: 5s, failures=max(spark.stage.outcomes.failures, default: 0)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Stage Failures",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "19": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries interval: 5s, {mem=max(spark.stage.outcomes.spill.memory.bytes, default: 0), disk=max(spark.stage.outcomes.spill.disk.bytes, default: 0)}",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Stage Spill",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries cpu=avg(dt.host.cpu.usage)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Average System Compute Use",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries mem=avg(dt.host.memory.usage)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Average System Memory Pressure",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries {rx=sum(dt.host.net.nic.bytes_rx), tx=sum(dt.host.net.nic.bytes_tx)}\n| fieldsAdd tx = tx[] * -1",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Total Network Throughput",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "5": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries {read=sum(dt.host.disk.bytes_read), write=sum(dt.host.disk.bytes_written)}\n| fieldsAdd write = write[] * -1",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Total Disk Throughput",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "6": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries load=sum(dt.host.cpu.load)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Total System Load Trend",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "7": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries gc_ms=sum(dt.runtime.jvm.gc.total_collection_time)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Total GC Pause Time",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "8": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries heap=sum(dt.runtime.jvm.memory_pool.used)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "Total JVM Heap Used (GC reclaimed proxy)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "9": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries susp=sum(dt.runtime.jvm.gc.suspension_time)",
          "querySettings": {
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "subType": "dql-builder-metrics",
          "title": "GC Suspension Time (ms)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        }
      }
    })
  # private = false
}
