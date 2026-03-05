
# Forex Request

## Structure

`ForexRequest`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `from` | `String` | Required | Source ISO 4217 three-letter currency code.<br><br>**Constraints**: *Pattern*: `^[A-Z]{3}$` |
| `merchant_id` | `String` | Required | Boku-assigned merchant ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `to` | `String` | Required | Destination ISO 4217 three-letter currency code.<br><br>**Constraints**: *Pattern*: `^[A-Z]{3}$` |

## Example (as XML)

```xml
<forex-request>
  <from>from8</from>
  <merchant-id>merchant-id8</merchant-id>
  <to>to2</to>
</forex-request>
```

