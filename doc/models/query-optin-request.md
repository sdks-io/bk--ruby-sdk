
# Query Optin Request

'query-optin' Request - General Elements

## Structure

`QueryOptinRequest`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `merchant_id` | `String` | Required | Boku-assigned merchant ID. |
| `merchant_optin_id` | `String` | Optional | Merchant-assigned unique opt-in ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `255` |
| `optin_id` | `String` | Optional | Boku-assigned unique opt-in ID.<br><br>**Constraints**: *Maximum Length*: `24` |

## Example (as XML)

```xml
<query-optin-request>
  <merchant-id>gatewaymerchant</merchant-id>
  <optin-id>IVXecDoa2f6Y3oOqp1f7</optin-id>
  <merchant-optin-id>merchant-optin-id6</merchant-optin-id>
</query-optin-request>
```

