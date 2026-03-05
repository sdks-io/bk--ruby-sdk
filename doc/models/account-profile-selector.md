
# Account Profile Selector

Account Profile Selector - General elements

## Structure

`AccountProfileSelector`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `acr` | `String` | Optional | Issuer's charge token. |
| `merchant_optin_id` | `String` | Optional | Merchant-assigned unique opt-in ID.<br><br>**Constraints**: *Minimum Length*: `1`, *Maximum Length*: `255` |
| `msisdn` | `String` | Optional | Consumer's mobile phone number normalized into international MSISDN format: country code + mobile phone number |
| `network_id` | `String` | Optional | Carrier payment method's Network ID. |
| `optin_id` | `String` | Optional | Boku-assigned unique opt-in ID. |

## Example (as XML)

```xml
<AccountProfileSelector optin-id="FAHVkwAAABNDTgAAAAAAAA" msisdn="15555551212" acr="" network-id="my-network">
  <merchant-optin-id>merchant-optin-id8</merchant-optin-id>
</AccountProfileSelector>
```

