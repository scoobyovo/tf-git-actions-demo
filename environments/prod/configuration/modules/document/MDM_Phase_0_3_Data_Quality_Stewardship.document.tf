# ID 43d00e04-dc92-476d-b377-a818c2a83011
resource "dynatrace_document" "MDM_Phase_0_3_Data_Quality_Stewardship" {
  name      = "MDM Phase 0 — 3. Data Quality & Stewardship"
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
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.transaction\" and errorCategory == \"VALIDATION\" | summarize rejections   = count(),\n            transactions = countDistinctExact(transaction),\n            by:{errorCode, errorText}\n| sort rejections desc | limit 10\n",
          "title": "Top validation failures by reason code (M14)",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {}
        },
        "1": {
          "position": {
            "h": 10,
            "w": 10,
            "x": 14,
            "y": 0
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.transaction\" | makeTimeseries duplicates = countIf(errorCode == \"DRECERR 603\"),\n                 total      = count(),\n                 interval:1h\n| fieldsAdd duplicateRatePct = 100.0 * duplicates[] / total[] | fields timeframe, interval, duplicateRatePct\n",
          "title": "Duplicate submission rate (M24)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {}
        },
        "2": {
          "content": "## Stewardship — suspected duplicate lifecycle\nSOW scope element 4: *capture suspected duplicates and display task creation, status\nand closure dynamics.* `DRECERR 603` above is the detection signal; the funnel below\nis what happens to it. A rejection rate that is flat while the open-task backlog ages\nmeans detection is working and **resolution is not**.\n\n*All tiles here are limited to 24 hours.* Dynatrace rejects logs and business events\nolder than 24h, so a week-over-week view cannot be backfilled — it has to accumulate\nforward. Run the simulator on a schedule and widen these to `-7d` once the history\nexists. The catalog's \"compare top ten rejection codes to prior week\" target on M14\ntherefore needs a week of elapsed time, not a bigger backfill.\n",
          "position": {
            "h": 3,
            "w": 24,
            "x": 0,
            "y": 10
          },
          "type": "markdown"
        },
        "3": {
          "position": {
            "h": 9,
            "w": 12,
            "x": 0,
            "y": 13
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.stewardship.task\" | summarize tasks = count(), by:{status} | sort tasks desc\n",
          "title": "Stewardship task funnel (SOW 4)",
          "type": "data",
          "visualization": "barChart",
          "visualizationSettings": {}
        },
        "4": {
          "position": {
            "h": 9,
            "w": 12,
            "x": 12,
            "y": 13
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.stewardship.task\"\n      and status == \"IN_REVIEW\"\n      and isNotNull(ageBucket)\n| summarize openTasks = count(), by:{ageBucket} | sort ageBucket asc\n",
          "title": "Open task age — tasks in review (SOW 4)",
          "type": "data",
          "visualization": "barChart",
          "visualizationSettings": {}
        },
        "5": {
          "position": {
            "h": 9,
            "w": 24,
            "x": 0,
            "y": 22
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.transaction\" and errorCategory == \"VALIDATION\" | makeTimeseries rejections = count(), by:{errorCode}, interval:1h\n",
          "title": "Rejection trend by reason code (M14)",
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
