
# Check Eligibility Request

'check-eligibility' Request - General Parameters

## Structure

`CheckEligibilityRequest`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `merchant_id` | `String` | Required | Boku-assigned merchant ID. |
| `country` | `String` | Optional | ISO 3166-1 alpha-2 country code.<br><br>**Constraints**: *Pattern*: `^[A-Z]{2}$` |
| `merchant_optin_id` | `String` | Optional | Merchant-assigned unique opt-in ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `255` |
| `optin_id` | `String` | Optional | Boku-assigned consumer opt-in ID. |

## Example (as XML)

```xml
<check-eligibility-request>
  <merchant-id>merchant-id4</merchant-id>
  <country>country2</country>
  <merchant-optin-id>merchant-optin-id4</merchant-optin-id>
  <optin-id>optin-id0</optin-id>
</check-eligibility-request>
```

