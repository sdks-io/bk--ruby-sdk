
# Optin Response Hosted

Provides information for proceeding with a hosted opt-in.

## Structure

`OptinResponseHosted`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `optin_url` | `String` | Required | Boku-provided URL for the opt-in UI presented to the consumer.<br><br>**Constraints**: *Maximum Length*: `2048` |
| `qr_info` | [`OptinResponseQrInfo`](../../doc/models/optin-response-qr-info.md) | Optional | - |

## Example (as XML)

```xml
<hosted>
  <optin-url>https://www.issuer.com/optin/2032405</optin-url>
  <qr-info>
    <source>source2</source>
    <type>qr-content</type>
  </qr-info>
</hosted>
```

