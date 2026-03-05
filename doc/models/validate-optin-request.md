
# Validate Optin Request

'validate-optin' Request - General Parameters

## Structure

`ValidateOptinRequest`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `merchant_id` | `String` | Required | Boku-assigned merchant ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `merchant_request_id` | `String` | Required | Merchant-assigned unique request ID.<br><br>Multiple requests received with the same merchant-request-id will be handled idempotently within the idempotency window.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `optin_type` | [`OptinTypeEnum`](../../doc/models/optin-type-enum.md) | Required | Specifies which method to use to perform the opt-in. |
| `merchant_optin_id` | `String` | Optional | Merchant-assigned unique opt-in ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `255` |
| `optin_id` | `String` | Optional | Boku-assigned unique opt-in ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `optin_request_id` | `String` | Optional | The merchant-assigned ID used as `merchant-request-id` in the original opt-in request.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `otp` | `String` | Optional | **Required if optin-type == OTP**.<br><br>One-time PIN entered by consumer. This parameter has a minimum size of 4 characters.<br><br>**Constraints**: *Minimum Length*: `4`, *Maximum Length*: `10` |
| `timeout` | [`Timeout`](../../doc/models/timeout.md) | Optional | Specifies how long to block waiting for a response |

## Example (as XML)

```xml
<validate-optin-request>
  <merchant-id>gatewaymerchant</merchant-id>
  <merchant-request-id>2032405</merchant-request-id>
  <optin-id>IVXecDoa2f6Y3oOqp1f7</optin-id>
  <optin-type>hosted</optin-type>
  <merchant-optin-id>merchant-optin-id0</merchant-optin-id>
  <optin-request-id>optin-request-id0</optin-request-id>
  <otp>otp2</otp>
  <timeout></timeout>
</validate-optin-request>
```

