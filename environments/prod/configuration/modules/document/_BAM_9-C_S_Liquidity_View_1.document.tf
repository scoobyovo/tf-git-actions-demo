# ID ee3b70a6-e547-43df-bd14-94cf94e7a1b3
resource "dynatrace_document" "_BAM_9-C_S_Liquidity_View_1" {
  name      = "[BAM] 9 - C&S Liquidity View"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "3": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 0
        }
      },
      "settings": {},
      "tiles": {
        "3": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "AccountBalance",
          "query": "fetch bizevents\n| filter event.type == \"BAM_Liquidity_Amounts\"\n| filter in(dt.entity.cloud_application_namespace, $Namespaces)\n| fields parse(auditMessage.eventDetails, \"JSON:eventDetails\")\n| fields SettlementAccountNumber = eventDetails[SettlementAccountNumber],\nOffsetTime = toTimestamp(eventDetails[OffsetTime]),\nAccountBalance = eventDetails[AccountBalance],\nPaymentCapacity = eventDetails[PaymentCapacity],\nCurrency = eventDetails[Currency],\nReserveBalance = eventDetails[ReserveBalance],\nAccountType = eventDetails[AccountType]\n| sort OffsetTime desc\n| filter SettlementAccountNumber != \"1002\"\n| makeTimeseries avg(PaymentCapacity, default:0), by: { SettlementAccountNumber }, time:OffsetTime, interval:1m\n| lookup [\n  fetch bizevents, from: now()-7d\n  | filter event.type == \"BAM_Liquidity_Amounts\"\n  | filter in(dt.entity.cloud_application_namespace, $Namespaces)\n  | filter contains(content, \"\\\"event\\\":\\\"Settlement Engine Registry Cache Refresh\\\"\")\n  | sort timestamp desc\n  | limit 1\n  | fields array = parse(content, \"DATA JSON{JSON_ARRAY{}:eventDetails}:event\")\n  | fields array = array[eventDetails]\n  | expand array\n  | fieldsFlatten array\n  | fieldsFlatten array.accountDetails\n  | fields id = array.id, type = array.type, status = array.status, settlementAccountNumber = array.accountDetails.settlementAccountNumber, currency = array.accountDetails.currency, accountType = array.accountDetails.accountType\n  | filter type == \"DSP\" and status == \"Active\"\n], sourceField:SettlementAccountNumber, lookupField:settlementAccountNumber\n| filter isNotNull(lookup.id)\n| sort `avg(PaymentCapacity, default:0)` asc",
          "querySettings": {
            "defaultSamplingRatio": 10,
            "defaultScanLimitGbytes": 500,
            "enableSampling": false,
            "maxResultMegaBytes": 3,
            "maxResultRecords": 20000
          },
          "timeframe": {
            "tileTimeframe": {
              "from": "2025-06-04T03:22:32.777Z",
              "to": "2025-06-05T03:22:32.777Z"
            },
            "tileTimeframeEnabled": false
          },
          "title": "BAM9-W1-Liquidity Amount per DSP",
          "type": "data",
          "visualization": "barChart",
          "visualizationSettings": {
            "autoSelectVisualization": false,
            "chartSettings": {
              "fieldMapping": {
                "leftAxisValues": [
                  "avg(PaymentCapacity, default:0)"
                ],
                "timestamp": "timeframe"
              },
              "tooltip": {
                "variant": "shared"
              },
              "truncationMode": "middle",
              "xAxisLabel": "timeframe",
              "xAxisScaling": "auto"
            },
            "dataMapping": {
              "displayedFields": [
                "lookup.id"
              ]
            },
            "unitsOverrides": [
              {
                "added": 1749238146741,
                "baseUnit": "cad",
                "decimals": 2,
                "delimiter": true,
                "displayUnit": null,
                "identifier": "avg(PaymentCapacity, default:0)",
                "suffix": "",
                "unitCategory": "currency"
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter (startsWith(entity.name, \"ns\") or startsWith(entity.name, \"rtr\")) and endsWith(entity.name, \"cs\")\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields environment = if($OnPremOrCloud == \"Cloud\", substring(entity.name, from:3, to: indexOf(entity.name, \"-rtr\")),\n  else: substring(entity.name, from: 4, to: if(indexOf(entity.name, \"-cs\") != -1, indexOf(entity.name, \"-cs\"), else: indexOf(entity.name, \"-exch\"))))\n| dedup environment",
          "key": "Environment",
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
          "input": "fetch dt.entity.cloud_application_namespace\n| filter (startsWith(entity.name, \"ns\") or startsWith(entity.name, \"rtr\")) and contains(entity.name, $Environment)\n| fieldsAdd tags\n| expand tags\n| filter matchesValue(tags, concat(\"OnPremOrCloud:\", $OnPremOrCloud))\n| fields id",
          "key": "Namespaces",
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
