
# Begin Single Charge Response Hosted

## Structure

`BeginSingleChargeResponseHosted`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `redirect_url` | `String` | Required | URL, where the user should be redirected to so the charge, can be authorized<br><br>**Constraints**: *Maximum Length*: `2048` |
| `qr_info` | [`BeginSingleChargeResponseQrInfo`](../../doc/models/begin-single-charge-response-qr-info.md) | Optional | - |

## Example (as XML)

```xml
<hosted>
  <redirect-url>https://www.superwallet.com/authorize</redirect-url>
  <qr-info>
    <source>source2</source>
    <type>qr-content</type>
  </qr-info>
</hosted>
```

