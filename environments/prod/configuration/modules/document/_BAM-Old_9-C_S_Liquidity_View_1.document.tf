# ID fbeb0a79-9cec-4ed1-973a-d2915b5a3834
resource "dynatrace_document" "_BAM-Old_9-C_S_Liquidity_View_1" {
  name      = "[BAM - Old] 9 - C&S Liquidity View"
  type      = "dashboard"
  content   = jsonencode({
      "annotations": [],
      "importedWithCode": false,
      "layouts": {
        "4": {
          "h": 6,
          "w": 24,
          "x": 0,
          "y": 0
        }
      },
      "settings": {},
      "tiles": {
        "4": {
          "davis": {
            "davisVisualization": {
              "isAvailable": true
            },
            "enabled": false
          },
          "description": "AccountBalance",
          "query": "fetch logs\n| filter in(dt.entity.cloud_application_namespace, $Namespaces)\n| filter contains(content, \"\\\"event\\\":\\\"Sweep\\\"\")\n| fields SettlementAccountNumber = parse(content, \"DATA JSON{JSON{STRING:SettlementAccountNumber}:eventDetails}:event\"), \nOffsetTime = parse(content, \"DATA JSON{JSON{STRING:OffsetTime}:eventDetails}:event\"), \nAccountBalance = parse(content, \"DATA JSON{JSON{DOUBLE:AccountBalance}:eventDetails}:event\"),\nPaymentCapacity = parse(content, \"DATA JSON{JSON{DOUBLE:PaymentCapacity}:eventDetails}:event\"),\nCurrency = parse(content, \"DATA JSON{JSON{STRING:Currency}:eventDetails}:event\"),\nReserveBalance = parse(content, \"DATA JSON{JSON{DOUBLE:ReserveBalance}:eventDetails}:event\"),\nAccountType = parse(content, \"DATA JSON{JSON{STRING:AccountType}:eventDetails}:event\")\n| fields SettlementAccountNumber = SettlementAccountNumber[eventDetails][SettlementAccountNumber],\nOffsetTime = toTimestamp(OffsetTime[eventDetails][OffsetTime]),\nAccountBalance = AccountBalance[eventDetails][AccountBalance],\nPaymentCapacity = PaymentCapacity[eventDetails][PaymentCapacity],\nCurrency = Currency[eventDetails][Currency],\nReserveBalance = ReserveBalance[eventDetails][ReserveBalance],\nAccountType = AccountType[eventDetails][AccountType]\n| sort OffsetTime desc\n| filter SettlementAccountNumber != \"1002\"\n| makeTimeseries avg(PaymentCapacity, default:0), by: { SettlementAccountNumber }, time:OffsetTime, interval:1m\n| lookup [\n  fetch logs\n  | filter in(dt.entity.cloud_application_namespace, $Namespaces)\n  | filter contains(content, \"\\\"event\\\":\\\"Settlement Engine Registry Cache Refresh\\\"\")\n  | sort timestamp desc\n  | limit 1\n  | fields array = parse(content, \"DATA JSON{JSON_ARRAY{}:eventDetails}:event\")\n  | fields array = array[eventDetails]\n  | expand array\n  | fieldsFlatten array\n  | fieldsFlatten array.accountDetails\n  | fields id = array.id, type = array.type, status = array.status, settlementAccountNumber = array.accountDetails.settlementAccountNumber, currency = array.accountDetails.currency, accountType = array.accountDetails.accountType\n  | filter type == \"DSP\" and status == \"Active\"\n], sourceField:SettlementAccountNumber, lookupField:settlementAccountNumber\n| filter isNotNull(lookup.id)",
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
