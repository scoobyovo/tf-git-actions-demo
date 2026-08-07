# ID dd8b578b-5078-4ae5-b63c-d73bba61b215
resource "dynatrace_document" "Copy_of_TAM-WIP_RTRREQ-740_RTRREQ-739_1" {
  name      = "Copy of [TAM-WIP] RTRREQ-740 & RTRREQ-739"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "13": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 1
        },
        "15": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 5
        },
        "16": {
          "h": 2,
          "w": 6,
          "x": 12,
          "y": 1
        },
        "17": {
          "h": 4,
          "w": 7,
          "x": 0,
          "y": 9
        },
        "18": {
          "h": 2,
          "w": 6,
          "x": 12,
          "y": 3
        },
        "19": {
          "h": 4,
          "w": 7,
          "x": 0,
          "y": 13
        },
        "20": {
          "h": 2,
          "w": 6,
          "x": 18,
          "y": 3
        },
        "21": {
          "h": 2,
          "w": 6,
          "x": 18,
          "y": 1
        },
        "22": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 21
        },
        "23": {
          "h": 4,
          "w": 6,
          "x": 0,
          "y": 17
        },
        "24": {
          "h": 1,
          "w": 12,
          "x": 0,
          "y": 0
        },
        "25": {
          "h": 1,
          "w": 12,
          "x": 12,
          "y": 0
        },
        "26": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 5
        },
        "27": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 17
        },
        "28": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 21
        },
        "29": {
          "h": 4,
          "w": 6,
          "x": 6,
          "y": 1
        }
      },
      "settings": {},
      "tiles": {
        "13": {
          "input": "vu9U3hXa3q0AAAABAClidWlsdGluOmludGVybmFsLnNlcnZpY2UubGV2ZWwub2JqZWN0aXZlcwAGdGVuYW50AAZ0ZW5hbnQAJGVlNmNmNmUzLTVhMzYtMzU2YS1hYjljLWNlNjA3MzVhMGViY77vVN4V2t6t",
          "title": "Credit Transfer INBOUND [Exchange]",
          "type": "slo",
          "visualizationSettings": {
            "columns": [
              "status",
              "target"
            ],
            "options": {
              "colorizeBackground": false,
              "showLabels": true
            }
          }
        },
        "15": {
          "input": "vu9U3hXa3q0AAAABAClidWlsdGluOmludGVybmFsLnNlcnZpY2UubGV2ZWwub2JqZWN0aXZlcwAGdGVuYW50AAZ0ZW5hbnQAJGIyNGE4NTg3LTRhZDAtMzVmNi1hYjg0LTM1NmI1YWM3YTk3Nr7vVN4V2t6t",
          "title": "Payment Capacity Reservation [Exchange]",
          "type": "slo",
          "visualizationSettings": {
            "columns": [
              "status",
              "target"
            ],
            "options": {
              "colorizeBackground": false,
              "showLabels": true
            }
          }
        },
        "16": {
          "input": "vu9U3hXa3q0AAAABAClidWlsdGluOmludGVybmFsLnNlcnZpY2UubGV2ZWwub2JqZWN0aXZlcwAGdGVuYW50AAZ0ZW5hbnQAJDNjYWI2OWFmLWQ2MzEtMzI4NS05NjM5LTk1MmE0MGIwZTJjZb7vVN4V2t6t",
          "title": "Payment Capacity Reservation [C\u0026S]",
          "type": "slo",
          "visualizationSettings": {
            "columns": [
              "status",
              "target"
            ],
            "options": {
              "colorizeBackground": false,
              "showLabels": true
            }
          }
        },
        "17": {
          "input": "vu9U3hXa3q0AAAABAClidWlsdGluOmludGVybmFsLnNlcnZpY2UubGV2ZWwub2JqZWN0aXZlcwAGdGVuYW50AAZ0ZW5hbnQAJDA0MTRiMDVlLTRmNmUtM2M2Ny05YmRhLTJlNjUyYTA0MWJlM77vVN4V2t6t",
          "title": "Payment Capacity Transfer Commit (STLD) [Exchange]",
          "type": "slo",
          "visualizationSettings": {
            "columns": [
              "status",
              "target"
            ],
            "options": {
              "colorizeBackground": false,
              "showLabels": true
            }
          }
        },
        "18": {
          "input": "vu9U3hXa3q0AAAABAClidWlsdGluOmludGVybmFsLnNlcnZpY2UubGV2ZWwub2JqZWN0aXZlcwAGdGVuYW50AAZ0ZW5hbnQAJDQ5YjdiZGVmLTJkYTMtM2MyZi1hMmRmLTJlZjY0YzY1YTAzZb7vVN4V2t6t",
          "title": "Payment Capacity Transfer Commit (STLD) [C\u0026S]",
          "type": "slo",
          "visualizationSettings": {
            "columns": [
              "status",
              "target"
            ],
            "options": {
              "colorizeBackground": false,
              "showLabels": true
            }
          }
        },
        "19": {
          "input": "vu9U3hXa3q0AAAABAClidWlsdGluOmludGVybmFsLnNlcnZpY2UubGV2ZWwub2JqZWN0aXZlcwAGdGVuYW50AAZ0ZW5hbnQAJDJlMGRmYzg2LTgzZDItMzZhMi1iMzljLTI3MzdkYjU3NDY5Y77vVN4V2t6t",
          "title": "Payment Capacity Reservation Reversal (REVD) [Exchange]",
          "type": "slo",
          "visualizationSettings": {
            "columns": [
              "status",
              "target"
            ],
            "options": {
              "colorizeBackground": false,
              "showLabels": true
            }
          }
        },
        "20": {
          "input": "vu9U3hXa3q0AAAABAClidWlsdGluOmludGVybmFsLnNlcnZpY2UubGV2ZWwub2JqZWN0aXZlcwAGdGVuYW50AAZ0ZW5hbnQAJDE0ZTI1YzVmLTBiNzQtMzJkNy05MTczLTMyOGFlMTM3ZTJkZb7vVN4V2t6t",
          "title": "Payment Capacity Reservation Reversal (REVD) [C\u0026S]",
          "type": "slo",
          "visualizationSettings": {
            "columns": [
              "status",
              "target"
            ],
            "options": {
              "colorizeBackground": false,
              "showLabels": true
            }
          }
        },
        "21": {
          "input": "vu9U3hXa3q0AAAABAClidWlsdGluOmludGVybmFsLnNlcnZpY2UubGV2ZWwub2JqZWN0aXZlcwAGdGVuYW50AAZ0ZW5hbnQAJDk0ZmZjZDE5LTdlNjgtM2E0Zi05YmFiLTQzNTNmMjNhZTYyYr7vVN4V2t6t",
          "title": "Payment Capacity Transfer w/o Reservation [C\u0026S]",
          "type": "slo",
          "visualizationSettings": {
            "columns": [
              "status",
              "target"
            ],
            "options": {
              "colorizeBackground": false,
              "showLabels": true
            }
          }
        },
        "22": {
          "input": "vu9U3hXa3q0AAAABAClidWlsdGluOmludGVybmFsLnNlcnZpY2UubGV2ZWwub2JqZWN0aXZlcwAGdGVuYW50AAZ0ZW5hbnQAJDJkYTEzOGEyLTUzZWItMzg1Zi05OGY5LTBmM2E3Zjk0YTM4Mb7vVN4V2t6t",
          "title": "Settlement Outcome Notification (ca)",
          "type": "slo",
          "visualizationSettings": {
            "columns": [
              "status",
              "target"
            ],
            "options": {
              "colorizeBackground": false,
              "showLabels": true
            }
          }
        },
        "23": {
          "input": "vu9U3hXa3q0AAAABAClidWlsdGluOmludGVybmFsLnNlcnZpY2UubGV2ZWwub2JqZWN0aXZlcwAGdGVuYW50AAZ0ZW5hbnQAJGJiNzQwZDUyLTRhOWMtM2M3Ni05MThkLWNiNmFjZjUyZTBlML7vVN4V2t6t",
          "title": "Settlement Outcome Notification (da)",
          "type": "slo",
          "visualizationSettings": {
            "columns": [
              "status",
              "target"
            ],
            "options": {
              "colorizeBackground": false,
              "showLabels": true
            }
          }
        },
        "24": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"#RTRREQ-739 - Exchange\" )",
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
            "coloring": {
              "colorRules": [
                {
                  "colorMode": "custom-color",
                  "comparator": "!=",
                  "customColor": {
                    "Default": "var(--dt-colors-charts-categorical-color-01-default, #134fc9)"
                  },
                  "field": "a",
                  "value": "0"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "isIconVisible": true,
              "label": "a",
              "labelMode": "none",
              "prefixIcon": "ServiceLevelObjectivesIcon",
              "recordField": "a",
              "trend": {
                "isVisible": true
              }
            }
          }
        },
        "25": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "data record(a=\"#RTRREQ-740 - C\u0026S\" )",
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
            "coloring": {
              "colorRules": [
                {
                  "color": "var(--dt-colors-charts-loglevel-debug-default, #8b6ecf)",
                  "colorMode": "single-color",
                  "comparator": "!=",
                  "field": "a",
                  "type": "string",
                  "value": "0"
                }
              ]
            },
            "singleValue": {
              "colorThresholdTarget": "background",
              "isIconVisible": true,
              "label": "a",
              "labelMode": "none",
              "prefixIcon": "ServiceLevelObjectivesIcon",
              "recordField": "a",
              "trend": {
                "isVisible": true
              }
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
          "query": "timeseries avg(transfer.duration), \n  by: { endpoint.name },\n  filter: { endpoint.name == \"/settlement-engine/reservation\" }",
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
            "autoSelectVisualization": false
          }
        },
        "27": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg(transfer.duration), \n  by: { k8.workload.name, url.path },\n  filter: {url.path == \"/payments/settlement-advice-da\" }",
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
            "autoSelectVisualization": true
          }
        },
        "28": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg(transfer.duration), \n  by: { k8.workload.name, url.path },\n  filter: {url.path == \"/payments/settlement-advice-ca\" }",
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
            "autoSelectVisualization": true
          }
        },
        "29": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "query": "timeseries avg(transfer.duration), \n  by: { k8.workload.name, url.path },\n  filter: {endpoint.name == \"/payments\" }",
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
            "autoSelectVisualization": true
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
          "visible": false
        },
        {
          "editable": true,
          "input": "fetch dt.entity.cloud_application_namespace\n| filter (startsWith(entity.name, \"ns\") or startsWith(entity.name, \"rtr\")) and endsWith(entity.name, \"cs\") or endsWith(entity.name, \"exch-api\")\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields environment = if($OnPremOrCloud == \"Cloud\", substring(entity.name, from:3, to: indexOf(entity.name, \"-rtr\")),\n  else: substring(entity.name, from: 4, to: if(indexOf(entity.name, \"-cs\") != -1, indexOf(entity.name, \"-cs\"), else: indexOf(entity.name, \"-exch\"))))\n| dedup environment",
          "key": "Environment",
          "multiple": false,
          "type": "query",
          "version": 2,
          "visible": false
        }
      ],
      "version": 21
    })
  # private = false
}
