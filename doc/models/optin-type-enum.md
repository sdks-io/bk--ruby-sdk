
# Optin Type Enum

Specifies which method to use to perform the opt-in.

## Enumeration

`OptinTypeEnum`

## Fields

| Name | Description |
|  --- | --- |
| `OTP` | Sends a one-time PIN to the consumer via SMS, confirmed via `confirm-optin`. |
| `CARRIERGW` | Verifies the consumer via a ping through the carrier gateway. |
| `HOSTED` | Redirects the consumer to an issuer-provided UI for verification. |
| `SILENTMO` | Verifies the consumer by sending a silent SMS from the device. |

