
# Resend Otp Request

'otp-resend' Request

## Structure

`ResendOtpRequest`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `merchant_id` | `String` | Required | Boku-assigned merchant ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `merchant_request_id` | `String` | Required | Merchant-assigned unique request ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `country` | `String` | Optional | ISO 3166-1 alpha-2 country code.<br><br>**Constraints**: *Pattern*: `^[A-Z]{2}$` |
| `merchant_optin_id` | `String` | Optional | Merchant-assigned unique opt-in ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `255` |
| `optin_id` | `String` | Optional | Boku-assigned consumer opt-in ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `optin_request_id` | `String` | Optional | The merchant-assigned ID used as `merchant-request-id` in the original opt-in call, carrier-gw URL, or silent-mo SMS.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `50` |
| `verify_session_id` | `Integer` | Optional | Boku-assigned device verification session ID.<br><br>**Constraints**: `>= 1`, `<= 9.223372036854776E+18` |

## Example (as XML)

```xml
<resend-otp-request>
  <country>GB</country>
  <merchant-id>my-merchant</merchant-id>
  <merchant-request-id>2032405</merchant-request-id>
  <optin-id>436278</optin-id>
  <optin-request-id>jhkl5438kk4</optin-request-id>
  <verify-session-id>5437890456</verify-session-id>
  <merchant-optin-id>merchant-optin-id2</merchant-optin-id>
</resend-otp-request>
```

