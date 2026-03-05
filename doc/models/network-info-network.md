
# Network Info Network

## Structure

`NetworkInfoNetwork`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `country` | `String` | Required | - |
| `id` | `String` | Required | - |
| `name` | `String` | Required | - |
| `logo` | `String` | Optional | - |
| `mcc_mnc_mappings` | [`Array[MccMncMapping]`](../../doc/models/mcc-mnc-mapping.md) | Optional | - |
| `payment_method` | `String` | Optional | - |
| `status` | [`StatusEnum`](../../doc/models/status-enum.md) | Optional | - |

## Example (as XML)

```xml
<NetworkInfoNetwork country="country4" id="id0" name="name0" logo="logo4" payment-method="payment-method2" status="pending">
  <mcc-mnc-mappings>
    <mcc-mnc-mappings mcc="mcc8" mnc="mnc0"></mcc-mnc-mappings>
  </mcc-mnc-mappings>
</NetworkInfoNetwork>
```

