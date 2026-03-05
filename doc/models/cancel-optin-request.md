
# Cancel Optin Request

'cancel-optin' Request - General Parameters

## Structure

`CancelOptinRequest`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `merchant_id` | `String` | Required | Boku-assigned merchant ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `merchant_request_id` | `String` | Required | Merchant-assigned unique request ID.<br><br>Multiple requests received with the same merchant-request-id will be handled idempotently within the idempotency window.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `merchant_optin_id` | `String` | Optional | Merchant-assigned unique opt-in ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `255` |
| `optin_id` | `String` | Optional | Boku-assigned unique opt-in ID for the consumer.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |

## Example (as XML)

```xml
<cancel-optin-request>
  <merchant-id>gatewaymerchant</merchant-id>
  <merchant-request-id>1002006</merchant-request-id>
  <optin-id>IVXecDoa2f6Y3oOqp1f7</optin-id>
  <merchant-optin-id>merchant-optin-id8</merchant-optin-id>
</cancel-optin-request>
```

