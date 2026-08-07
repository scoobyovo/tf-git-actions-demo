# ID eefd628d-f43e-4d71-9a05-74cef0d05c99
resource "dynatrace_document" "MDM_Phase_0_4_CIS_API_MDM_Journey" {
  name      = "MDM Phase 0 — 4. CIS → API → MDM Journey"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "layouts": {
        "0": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 0
        },
        "1": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 0
        },
        "2": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 0
        },
        "3": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 0
        },
        "4": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 0
        },
        "5": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 0
        }
      },
      "settings": {},
      "tiles": {
        "0": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 12,
            "x": 0,
            "y": 0
          },
          "query": "fetch bizevents, from:-6h | filter event.type == \"cis.journey\" | summarize p50    = percentile(stageLatencyMs, 50),\n            p95    = percentile(stageLatencyMs, 95),\n            events = count(),\n            by:{stage}\n| sort p95 desc\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Journey latency by stage — p50 / p95 (M5, M17)",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {
            "autoSelectVisualization": false
          }
        },
        "1": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 12,
            "x": 12,
            "y": 0
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"cis.journey\" | summarize entered = count(),\n            failed  = countIf(outcome == \"FAIL\"),\n            by:{stage}\n| fieldsAdd successPct = round(100.0 * toDouble(entered - failed) / toDouble(entered), decimals:3) | sort entered desc\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Journey funnel — volume and drop-off by stage (M26)",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {}
        },
        "2": {
          "content": "## CIS → MDM sync lag\nThe metric catalog specifies M9 as MQ queue depth and oldest-message age, which needs\nmetric ingest and a Dynatrace agent on MQ. Neither is in scope here, so lag is measured\n**per message** instead: the elapsed time between the feeder enqueuing a request and MDM\npicking it up, carried on the `cis.journey` business event as `queueLagMs`.\nThis is a stronger signal than queue depth — it is the actual data-freshness number —\nbut it only counts messages that *were* processed, so it must be read alongside the\nbacklog estimate on the right, which is what reveals messages that never arrived.\n**Thresholds below (5 min amber / 30 min red) are placeholders** pending ratification\nagainst the business's real data-freshness expectation, per the catalog note on M9.\n",
          "position": {
            "h": 4,
            "w": 24,
            "x": 0,
            "y": 9
          },
          "type": "markdown"
        },
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 14,
            "x": 0,
            "y": 13
          },
          "query": "fetch bizevents, from:-6h | filter event.type == \"cis.journey\"\n      and stage == \"MDM_MAINTAIN\"\n      and isNotNull(queueLagMs)\n| makeTimeseries p50Ms = percentile(queueLagMs, 50),\n                 p95Ms = percentile(queueLagMs, 95),\n                 maxMs = max(queueLagMs),\n                 interval:5m\n| fieldsAdd p50Sec = p50Ms[] / 1000.0,\n            p95Sec = p95Ms[] / 1000.0,\n            maxSec = maxMs[] / 1000.0\n| fields timeframe, interval, p50Sec, p95Sec, maxSec\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Message lag CIS → MDM — p50 / p95 / max (M9 substitute)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {}
        },
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 10,
            "x": 14,
            "y": 13
          },
          "query": "fetch bizevents, from:-6h | filter event.type == \"cis.journey\" | makeTimeseries enqueued  = countIf(stage == \"API_GATEWAY\"),\n                 processed = countIf(stage == \"MDM_MAINTAIN\"),\n                 interval:5m\n| fieldsAdd backlog = enqueued[] - processed[] | fields timeframe, interval, enqueued, processed, backlog\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "In-flight backlog estimate — enqueued minus processed (M8 substitute)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {}
        },
        "5": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 24,
            "x": 0,
            "y": 22
          },
          "query": "fetch bizevents, from:-6h | filter event.type == \"cis.journey\" | makeTimeseries p95 = percentile(stageLatencyMs, 95), by:{stage}, interval:5m\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Stage latency trend — where the time is going",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {}
        }
      },
      "variables": [],
      "version": 21
    })
  # private = false
}
