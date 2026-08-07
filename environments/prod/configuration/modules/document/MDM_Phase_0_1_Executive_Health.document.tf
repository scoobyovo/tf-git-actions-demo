# ID 8b452bd5-f17b-45d5-9276-b0ae6f2a95b6
resource "dynatrace_document" "MDM_Phase_0_1_Executive_Health" {
  name      = "MDM Phase 0 — 1. Executive Health"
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
        },
        "6": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 0
        },
        "7": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 0
        },
        "8": {
          "h": 6,
          "w": 8,
          "x": 0,
          "y": 0
        },
        "9": {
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
            "h": 5,
            "w": 6,
            "x": 0,
            "y": 0
          },
          "query": "fetch bizevents, from:-7d | filter event.type == \"mdm.availability.probe\" | summarize availabilityPct = 100.0 * countIf(outcome == \"UP\") / count()\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Service availability (M10)",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {}
        },
        "1": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 5,
            "w": 6,
            "x": 6,
            "y": 0
          },
          "query": "fetch bizevents, from:-7d | filter event.type == \"mdm.transaction\" | summarize systemFaultRatePct = 100.0 * countIf(errorCategory == \"SYSTEM\") / count()\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "System-fault error rate (M4)",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {}
        },
        "2": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 5,
            "w": 6,
            "x": 12,
            "y": 0
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.transaction\" | summarize transactions = count()\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Transaction volume, 24 h (M1)",
          "type": "data",
          "visualization": "singleValue",
          "visualizationSettings": {}
        },
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 5,
            "w": 6,
            "x": 18,
            "y": 0
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"cis.journey\" | summarize started   = countIf(stage == \"CIS_CAPTURE\"),\n            committed = countIf(stage == \"DB_COMMIT\")\n| fieldsAdd journeySuccessPct = 100.0 * committed / started | fields journeySuccessPct\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Journey completion rate (M26)",
          "type": "data",
          "visualization": "singleValue",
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
            "w": 14,
            "x": 0,
            "y": 5
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.transaction\" | makeTimeseries transactions = count(), by:{transaction}, interval:1h\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Transaction volume per hour, by transaction (M1)",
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
            "w": 10,
            "x": 14,
            "y": 5
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.transaction\" | makeTimeseries faults = countIf(errorCategory == \"SYSTEM\"),\n                 total  = count(),\n                 by:{transaction}, interval:1h\n| fieldsAdd errorRatePct = 100.0 * faults[] / total[] | fields timeframe, interval, transaction, errorRatePct\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "System-fault error rate by transaction (M2)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {}
        },
        "6": {
          "content": "## Business impact\nDerived from the response payload and the `DefaultMaintainPartyStrategyImpl:handleAddParty`\ncall-flow line in SystemOut.log — this closes the **\"Business Metrics — needs further\ninvestigation\"** item left open in the MDM IST Logging Assessment.\n**All four depend on INFO-level business logging and are IST-only** until Service Activity\nMonitoring or a business-event stream is enabled in production.\n",
          "position": {
            "h": 2,
            "w": 24,
            "x": 0,
            "y": 14
          },
          "type": "markdown"
        },
        "7": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 9,
            "x": 0,
            "y": 16
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.transaction\"\n      and resultCode == \"SUCCESS\"\n      and isNotNull(operation)\n| fieldsAdd record = concat(operation, \" \", entity) | makeTimeseries records = count(), by:{record}, interval:1h\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Customer records mastered (new M33)",
          "type": "data",
          "visualization": "lineChart",
          "visualizationSettings": {}
        },
        "8": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 9,
            "x": 9,
            "y": 16
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.transaction\"\n      and operation == \"ADD\"\n      and resultCode != \"SUCCESS\"\n| summarize customersBlocked = count(), by:{errorCode, errorText, entity} | sort customersBlocked desc | limit 10\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Blocked customer onboardings by reason (new M34)",
          "type": "data",
          "visualization": "table",
          "visualizationSettings": {}
        },
        "9": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            }
          },
          "position": {
            "h": 9,
            "w": 6,
            "x": 18,
            "y": 16
          },
          "query": "fetch bizevents, from:-24h | filter event.type == \"mdm.transaction\" | summarize transactions = count(), by:{clientSystem} | sort transactions desc\n",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 1,
            "maxResultRecords": 1000
          },
          "title": "Channel mix — volume by client system (M30)",
          "type": "data",
          "visualization": "pieChart",
          "visualizationSettings": {}
        }
      },
      "variables": [],
      "version": 21
    })
  # private = false
}
