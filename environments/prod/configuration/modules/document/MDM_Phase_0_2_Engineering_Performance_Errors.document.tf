# ID acf06683-1dbf-4b0b-ba4c-807a90bd6335
resource "dynatrace_document" "MDM_Phase_0_2_Engineering_Performance_Errors" {
  name      = "MDM Phase 0 — 2. Engineering: Performance & Errors"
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
          "y": 6
        },
        "2": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 12
        },
        "3": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 18
        },
        "4": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 24
        },
        "5": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 30
        }
      },
      "settings": {},
      "tiles": {
        "0": {
          "position": {
            "h": 10,
            "w": 14,
            "x": 0,
            "y": 0
          },
          "query": "fetch bizevents, from:-6h | filter event.type == \"mdm.transaction\" and transaction == \"bnsMaintainParty\" | makeTimeseries p50 = percentile(serviceTimeMs, 50),\n                 p90 = percentile(serviceTimeMs, 90),\n                 p95 = percentile(serviceTimeMs, 95),\n                 interval:5m\n",
          "title": "Response time percentiles — bnsMaintainParty (M5)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {}
        },
        "1": {
          "position": {
            "h": 10,
            "w": 10,
            "x": 14,
            "y": 0
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.transaction\" | summarize p50   = percentile(serviceTimeMs, 50),\n            p95   = percentile(serviceTimeMs, 95),\n            maxMs = max(serviceTimeMs),\n            calls = count(),\n            by:{transaction}\n| fieldsAdd spreadRatio = round(toDouble(p95) / toDouble(p50), decimals:2) | sort p95 desc | limit 5\n",
          "title": "Top 5 slowest transactions by p95 (M6)",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {}
        },
        "2": {
          "content": "**Reading these two together.** A rising `p95` with a flat `p50` — a climbing\n`spreadRatio` — means a *subset* of requests has found a slow path, not that the\nwhole service degraded. That is the signature of a degraded index or a hot partition,\nand it stays invisible to an average-latency or SLA-breach alert until it is severe.\n",
          "position": {
            "h": 2,
            "w": 24,
            "x": 0,
            "y": 10
          },
          "type": "markdown"
        },
        "3": {
          "position": {
            "h": 9,
            "w": 14,
            "x": 0,
            "y": 12
          },
          "query": "fetch logs, from:-24h | filter mdm.env == \"IST\" and loglevel == \"ERROR\" | fieldsAdd component =\n    if(contains(content, \"SSLHandshake\") or contains(content, \"SSLC0008E\"), \"SECURITY\",\n    else: if(contains(content, \"MDBRequestRec\") or contains(content, \"CDKME2005E\")\n             or contains(content, \"jmsadapter\"), \"MESSAGING\",\n    else: if(contains(content, \"BNSSQLBuilder\") or contains(content, \"DB2\")\n             or contains(content, \"SQLC\"), \"DATABASE\",\n    else: \"APPLICATION\")))\n| makeTimeseries errors = count(), by:{component}, interval:1h\n",
          "title": "Errors by system component (M7)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {}
        },
        "4": {
          "position": {
            "h": 9,
            "w": 10,
            "x": 14,
            "y": 12
          },
          "query": "fetch logs, from:-24h | filter mdm.env == \"IST\" and loglevel == \"ERROR\" | summarize occurrences = count(),\n            lastSeen    = max(timestamp),\n            by:{mdm.component}\n| sort occurrences desc | limit 15\n",
          "title": "Critical error signatures (M25)",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {}
        },
        "5": {
          "position": {
            "h": 8,
            "w": 24,
            "x": 0,
            "y": 21
          },
          "query": "fetch logs, from:-6h | filter mdm.env == \"IST\" and loglevel == \"ERROR\" | fields timestamp, mdm.component, mdm.thread, mdm.transaction, content | sort timestamp desc | limit 50\n",
          "title": "Recent ERROR log records — raw evidence",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {}
        }
      },
      "variables": [],
      "version": 21
    })
  # private = false
}
