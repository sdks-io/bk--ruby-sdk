# Consumer Registration

```ruby
consumer_registration_controller = client.consumer_registration
```

## Class Name

`ConsumerRegistrationController`

## Methods

* [Optin](../../doc/controllers/consumer-registration.md#optin)
* [Validate Optin](../../doc/controllers/consumer-registration.md#validate-optin)
* [Confirm Optin](../../doc/controllers/consumer-registration.md#confirm-optin)
* [Cancel Optin](../../doc/controllers/consumer-registration.md#cancel-optin)
* [Check Eligibility](../../doc/controllers/consumer-registration.md#check-eligibility)
* [Verify Device](../../doc/controllers/consumer-registration.md#verify-device)
* [Confirm Verify Device](../../doc/controllers/consumer-registration.md#confirm-verify-device)
* [Get Msisdn Network](../../doc/controllers/consumer-registration.md#get-msisdn-network)
* [Get Optin Info](../../doc/controllers/consumer-registration.md#get-optin-info)
* [Query Optin](../../doc/controllers/consumer-registration.md#query-optin)
* [Resend Otp](../../doc/controllers/consumer-registration.md#resend-otp)


# Optin

The `optin` API call is one of two ways to initiate the opt-in process. The other is `optin-info`, which uses cached information when available.
While `optin` can be used to initiate all opt-ins, it is only _required_ for the following cases:

- One-time Pin (OTP) opt-ins – to trigger sending an OTP SMS to the device.
- Carrier gateway opt-ins* – when `optin-info` does not return a static URL and a unique URL must be generated per opt-in.
  After a successful `optin` call, the opt-in typically enters the `pending-validate` status.

### Supported Optin Types

- `otp` – Sends a one-time PIN to the consumer via SMS, confirmed via `confirm-optin`.
- `hosted` – Redirects the consumer to an issuer-provided UI for verification.
- `carrier-gw`* – Verifies the consumer via a ping through the carrier gateway.
- `silent-mo`* – Verifies the consumer by sending a silent SMS from the device.

_*These optin types are use-case specific and not required for most integrations. Only include them if explicitly directed._

### Related Methods

The `optin` method is used in conjunction with the following to complete consumer approval:

- `validate-optin` – Validates the phone number (billing account) the consumer is registering as a payment method.
- `submit-optin-parameters` – Submits carrier-specific parameters such as an account PIN, if required.
- `confirm-optin` – Finalizes the opt-in and activates it for billing.

### OTP Optin Defaults

For OTP-based opt-ins using Boku-managed PINs, the following defaults apply:

- PIN length: 4 digits
- Validity period: 300 seconds
- Maximum attempts: 3 (_Note: Carrier-managed PINs may follow different rules_).

```ruby
def optin(body)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`OptinRequest`](../../doc/models/optin-request.md) | Body, Required | - |

## Response Type

[`OptinResponse`](../../doc/models/optin-response.md)

## Example Usage

```ruby
body = OptinRequest.new(
  'GB',
  '10203040',
  'gatewaymerchant',
  '2032405',
  OptinTypeEnum::HOSTED,
  OptinAcceptNetworks.new(
    []
  ),
  nil,
  OptinRequestHosted.new(
    'https://merchant.com/redirect/2032405',
    OptinRequestQrInfo.new(
      envrr
    )
  ),
  nil,
  '15555551212',
  nil,
  nil,
  'superwallet',
  SellerOfRecord.new,
  nil,
  nil,
  OptinTerms.new(
    envrr,
    nil,
    nil,
    [],
    nil,
    DateTimeHelper.from_rfc3339(nil)
  )
)

result = consumer_registration_controller.optin(body)
puts result
```

## Example Response *(as XML)*

```xml
<optin-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
  <timestamp>2015-02-40 04:44:16</timestamp>
  <merchant-id>gatewaymerchant</merchant-id>
  <merchant-request-id>2032405</merchant-request-id>
  <optin-id>IVXecDoa2f6Y3oOqp1f7</optin-id>
  <optin-state>
    <optin-status>pending-validate</optin-status>
    <country>GB</country>
    <network-id>gb-super</network-id>
    <account-identifier>te****st@boku.com</account-identifier>
    <issuer-unique-user-id>cc1c4f3</issuer-unique-user-id>
  </optin-state>
  <optin-type>hosted</optin-type>
  <hosted>
    <optin-url>https://www.issuer.com/optin/2032405</optin-url>
  </hosted>
  <payment-method>superwallet</payment-method>
</optin-response>
```


# Validate Optin

**DISCLAIMER: This API or element is use-case specific and not needed for generic usage of our payment product. Please disregard unless otherwise directed to include in your integration.**

The main purpose of an opt-in is to identify and verify the payment method that the end-user wants to register. In the process, the user confirms that they have control over the corresponding payment method. Once an opt-in has begun via an `optin` API call, the `validate-optin` call is used to complete this verification and in most cases retrieve the end-user details such as the account identifier of the user.

Specifically for each opt-in type:

* **otp**: Submit the OTP, and if correct receive confirmation that the user owns the MSISDN and handset.
  **Note**: default configuration on Boku-mananged PIN for the number of OTP verification attempts is 3 and the default PIN expiration is 300 seconds.
* **carrier-gw**: Confirm receipt of the carrier-gw URL call on Boku's servers, and retrieve the MSISDN via a secure channel if the carrier-gw URL call itself is not sufficiently secured. Potentially block on an asynchronous user identification callback from the carrier.
* **silent-mo**: Block upon receipt of the silent MO SMS if not yet received, and once complete retrieve the received MSISDN details.
* **hosted**: Confirm successful authentication via opt-in UI, and retrieve the account identifier of the user.

After a successful `validate-optin` call, an opt-in should usually be in status `pending-confirm` awaiting a call to `confirm-optin`. In the case of a OTP opt-in, if the PIN expires, a new opt-in will need to be initiated with a new 'optin' request.

```ruby
def validate_optin(body)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`ValidateOptinRequest`](../../doc/models/validate-optin-request.md) | Body, Required | - |

## Response Type

[`ValidateOptinResponse`](../../doc/models/validate-optin-response.md)

## Example Usage

```ruby
body = ValidateOptinRequest.new(
  'gatewaymerchant',
  '2032405',
  OptinTypeEnum::HOSTED,
  nil,
  'IVXecDoa2f6Y3oOqp1f7',
  nil,
  '1234',
  Timeout.new
)

result = consumer_registration_controller.validate_optin(body)
puts result
```

## Example Response *(as XML)*

```xml
<validate-optin-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
  <merchant-id>gatewaymerchant</merchant-id>
  <merchant-request-id>2032405</merchant-request-id>
  <optin-id>IVXecDoa2f6Y3oOqp1f7</optin-id>
  <optin-state>
    <optin-status>pending-confirm</optin-status>
    <country>GB</country>
    <network-id>gb-super</network-id>
    <account-identifier>te****st@boku.com</account-identifier>
    <issuer-unique-user-id>cc1c4f3</issuer-unique-user-id>
  </optin-state>
  <optin-type>hosted</optin-type>
  <payment-method>superwallet</payment-method>
</validate-optin-response>
```


# Confirm Optin

Assuming an opt-in is in state `pending-confirm` (i.e. all necessary information about the end-user has already been collected), this call confirms that the opt-in should be activated for billing (after a successful call, optin-status should be `active`).

**Note**

* In some cases, such as a carrier-gw opt-in where sufficient information was returned in the carrier-gw URL call response, `confirm-optin` may be called directly without first calling `validate-optin`.
* If `include-account-profile` is already set to true during `validate-optin`, Boku recommends that merchant sets the `include-account-profile` to false during `confirm-optin` to optimize the optin flow time as account-profile requires an external call to the carrier.

```ruby
def confirm_optin(body)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`ConfirmOptinRequest`](../../doc/models/confirm-optin-request.md) | Body, Required | - |

## Response Type

[`ConfirmOptinResponse`](../../doc/models/confirm-optin-response.md)

## Example Usage

```ruby
body = ConfirmOptinRequest.new(
  'gatewaymerchant',
  '1002004',
  nil,
  'IVXecDoa2f6Y3oOqp1f7'
)

result = consumer_registration_controller.confirm_optin(body)
puts result
```

## Example Response *(as XML)*

```xml
<confirm-optin-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
  <timestamp>2015-02-40 04:44:16</timestamp>
  <merchant-id>gatewaymerchant</merchant-id>
  <merchant-request-id>1002004</merchant-request-id>
  <optin-request-id>1002001</optin-request-id>
  <optin-id>IVXecDoa2f6Y3oOqp1f7</optin-id>
  <optin-state>
    <optin-status>active</optin-status>
    <country>GB</country>
    <network-id>gb-super</network-id>
    <account-identifier>te****st@boku.com</account-identifier>
    <issuer-unique-user-id>cc1c4f3</issuer-unique-user-id>
  </optin-state>
  <optin-type>hosted</optin-type>
  <payment-method>superwallet</payment-method>
</confirm-optin-response>
```


# Cancel Optin

The purpose of the ‘cancel-optin’ API is for deactivating the consumer’s opt-in stored by Boku and the issuer.

A merchant can use this method in the following possible scenarios:

* User contacts the merchant requesting to remove their payment method
* Merchant determines that the consumer’s billing account has encountered a permanent error   that should not be retried in the future

A cancel-optin request **must** be sent when a user removes the payment method from the merchant account. Various payment methods enforce a 1:1 mapping, that is, a single payment method account can only be associated to a single merchant account. In the case that the merchant does not call cancel-optin, a user would be unable to associate their payment method account with any other merchant account, even though the user has already requested to remove the payment method from the merchant account.

The 'optin-id' received from the 'optin' request at the time the consumer added their payment method must be supplied in the 'cancel-optin' request.

```ruby
def cancel_optin(body)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`CancelOptinRequest`](../../doc/models/cancel-optin-request.md) | Body, Required | - |

## Response Type

[`CancelOptinResponse`](../../doc/models/cancel-optin-response.md)

## Example Usage

```ruby
body = CancelOptinRequest.new(
  'gatewaymerchant',
  '1002006',
  nil,
  'IVXecDoa2f6Y3oOqp1f7'
)

result = consumer_registration_controller.cancel_optin(body)
puts result
```

## Example Response *(as XML)*

```xml
<cancel-optin-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
  <merchant-id>gatewaymerchant</merchant-id>
  <merchant-request-id>1002006</merchant-request-id>
  <optin-id>IVXecDoa2f6Y3oOqp1f7</optin-id>
  <optin-state>
    <optin-status>closed</optin-status>
    <country>GB</country>
    <network-id>gb-super</network-id>
  </optin-state>
  <optin-type>hosted</optin-type>
</cancel-optin-response>
```


# Check Eligibility

**DISCLAIMER: This API or element is use-case specific and not needed for generic usage of our payment product. Please disregard unless otherwise directed to include in your integration.**

Check the carrier billing eligibility of a previously authenticated consumer.  The request requires an optin-id.  The eligibility check consists of checking the account status of the consumer as well as the billing eligibility.

```ruby
def check_eligibility(body)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`CheckEligibilityRequest`](../../doc/models/check-eligibility-request.md) | Body, Required | - |

## Response Type

[`CheckEligibilityResponse`](../../doc/models/check-eligibility-response.md)

## Example Usage

```ruby
body = CheckEligibilityRequest.new(
  'gatewaymerchant',
  'GB',
  nil,
  'CDrOpAAAB8FVUwAAAAAAAA'
)

result = consumer_registration_controller.check_eligibility(body)
puts result
```

## Example Response *(as XML)*

```xml
<check-eligibility-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>successful</message>
    <retriable>true</retriable>
  </result>
  <eligibility-status>eligible</eligibility-status>
  <merchant-id>gatewaymerchant</merchant-id>
  <optin-id>CDrOpAAAB8FVUwAAAAAAAA</optin-id>
</check-eligibility-response>
```


# Verify Device

**DISCLAIMER: This API or element is use-case specific and not needed for generic usage of our payment product. Please disregard unless otherwise directed to include in your integration.**

Sends a PIN code via SMS to device associated with consumer's active opt-in to verify the consumer still controls the device.

For OTP validity semantics, see the 'optin' API method.

For resend functionality see the 'resend-otp' API method.

```ruby
def verify_device(body: nil)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`VerifyDeviceRequest`](../../doc/models/verify-device-request.md) | Body, Optional | - |

## Response Type

[`VerifyDeviceResponse`](../../doc/models/verify-device-response.md)

## Example Usage

```ruby
body = VerifyDeviceRequest.new(
  'gatewaymerchant',
  '1426034257650',
  'GB',
  nil,
  'CDrOpAAAB8FVUwAAAAAAAA'
)

result = consumer_registration_controller.verify_device(body: body)
puts result
```

## Example Response *(as XML)*

```xml
<verify-device-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
  <merchant-id>gatewaymerchant</merchant-id>
  <merchant-request-id>1426034257650</merchant-request-id>
  <optin-id>CDrOpAAAB8FVUwAAAAAAAA</optin-id>
  <verify-session-id>593013513312536513</verify-session-id>
</verify-device-response>
```


# Confirm Verify Device

**DISCLAIMER: This API or element is use-case specific and not needed for generic usage of our payment product. Please disregard unless otherwise directed to include in your integration.**

Confirm consumer has received PIN code sent to device associated with the active approval.

```ruby
def confirm_verify_device(body: nil)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`ConfirmVerifyDeviceRequest`](../../doc/models/confirm-verify-device-request.md) | Body, Optional | - |

## Response Type

[`ConfirmVerifyDeviceResponse`](../../doc/models/confirm-verify-device-response.md)

## Example Usage

```ruby
body = ConfirmVerifyDeviceRequest.new(
  'gatewaymerchant',
  '1426034257651',
  '1234',
  593013513312536513,
  nil,
  nil,
  'CDrOpAAAB8FVUwAAAAAAAA'
)

result = consumer_registration_controller.confirm_verify_device(body: body)
puts result
```

## Example Response *(as XML)*

```xml
<confirm-verify-device-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
  <merchant-id>gatewaymerchant</merchant-id>
  <merchant-request-id>1426034257651</merchant-request-id>
  <optin-id>CDrOpAAAB8FVUwAAAAAAAA</optin-id>
  <verify-session-id>593013513312536513</verify-session-id>
</confirm-verify-device-response>
```


# Get Msisdn Network

**DISCLAIMER: This API or element is use-case specific and not needed for generic usage of our payment product. Please disregard unless otherwise directed to include in your integration.**

The purpose of the ‘msisdn-network’ API is to identify the mobile operator network for a provided msisdn. If the mobile operator network is successfully determined, a Boku network identifier is returned.

```ruby
def get_msisdn_network(body)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`MsisdnNetworkRequest`](../../doc/models/msisdn-network-request.md) | Body, Required | - |

## Response Type

[`MsisdnNetworkResponse`](../../doc/models/msisdn-network-response.md)

## Example Usage

```ruby
body = MsisdnNetworkRequest.new(
  'GB',
  'gatewaymerchant',
  '12064591122'
)

result = consumer_registration_controller.get_msisdn_network(body)
puts result
```

## Example Response *(as XML)*

```xml
<msisdn-network-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
  <country>GB</country>
  <msisdn>12064591122</msisdn>
  <network-id>13f050</network-id>
</msisdn-network-response>
```


# Get Optin Info

The 'optin-info' call returns available opt-in methods on a per-carrier basis, for all supported carriers. Namely, while the 'network-info' request returns all carrier networks in a country, the 'optin-info' request returns only carrier networks that support carrier billing with the merchant. The returned data is intended to be used for selecting from available opt-in methods, and where possible allow a client device to initiate an opt-in using only the data returned by this call, rather than having to make a round-trip call to `optin`. The data returned from 'optin-info' is not specific to any one specific transaction or set of parameters, and is designed to be reused across multiple opt-ins.

# Referenced opt-in methods

Several opt-in methods are provided. The appropriate opt-in method will vary based on consumer platform and consumer connectivity.

The use of a one-time PIN optin can be used with consumers on any platform and with any connectivity.  The carrier gateway method and the silent MO methods can be used to optimize the experience of consumers on mobile devices.

| Optin Method | Platform | Connectivity |
|--------------|----------|--------------|
| **opt**: send a one-time PIN to the end-user via SMS, which will be confirmed via confirm-optin | Any | Carrier data network, Wifi |
| **carrier-gw**: attempt to verify the consumer using a ping through a carrier gateway | Mobile device | Carrier data network |
| **silent-mo**: verify the consumer by sending a silent SMS from the device | Mobile device | Carrier data network, WiFi |

# 'optin-info' caching

The `optin-info` data is relatively static, and usually only changes due to either a carrier system migration (changing URL or short-code), or in rare cases an emergency re-routing of traffic via an alternate route in the case of carrier outages. Therefore, optin-info data is cacheable for relatively long periods - Boku recommends roughly 5 minutes. HTTP cache control headers are provided with the response which, if followed, implement Boku's recommended caching strategy.

# 'optin-info' placeholder values

The `client-call` `url` and `send-sms` body returned by an optin-info call may contain values that must be filled out at runtime specific to the current request in the form of '{placeholder-name}'.

When using these strings, all placeholders must be replaced. If an unknown placeholder is encountered, the containing element should be treated as invalid.

The current list of placeholder values is as follows:

* **merchant-request-id**: This value has the same semantics as the `merchant-request-id` value in an `optin-request`. It must be replaced with a ID unique to each usage of the URL / SMS message / etc.

```ruby
def get_optin_info(merchant_id)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `merchant_id` | `String` | Template, Required | - |

## Response Type

[`OptinInfo`](../../doc/models/optin-info.md)

## Example Usage

```ruby
merchant_id = 'merchantId6'

result = consumer_registration_controller.get_optin_info(merchant_id)
puts result
```

## Example Response *(as XML)*

```xml
<optin-info>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>true</retriable>
  </result>
  <optin-network id="my-network-1">
    <optin-types>
      <carrier-gw>
        <client-call method="GET" url="http://example.com"></client-call>
      </carrier-gw>
      <silent-mo>
        <send-sms destination="1234"></send-sms>
      </silent-mo>
      <hosted></hosted>
    </optin-types>
  </optin-network>
  <optin-network id="my-network-2">
    <optin-types>
      <otp></otp>
    </optin-types>
  </optin-network>
</optin-info>
```


# Query Optin

Retrieves the status and all details of optin matching the given request criteria.

Requires the following values to be exclusively provided: optin-id, merchant-id

```ruby
def query_optin(body: nil)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`QueryOptinRequest`](../../doc/models/query-optin-request.md) | Body, Optional | - |

## Response Type

[`QueryOptinResponse`](../../doc/models/query-optin-response.md)

## Example Usage

```ruby
body = QueryOptinRequest.new(
  'gatewaytest',
  nil,
  'FhK6JwAAAA5XRgAAAAAAAA'
)

result = consumer_registration_controller.query_optin(body: body)
puts result
```

## Example Response *(as XML)*

```xml
<query-optin-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
  <timestamp>2024-09-25 21:20:55</timestamp>
  <merchant-id>gatewaytest</merchant-id>
  <optin-id>FhK6JwAAAA5XRgAAAAAAAA</optin-id>
  <optin-state>
    <optin-status>active</optin-status>
    <network-id>gb-super</network-id>
    <country>GB</country>
    <msisdn-tail>1212</msisdn-tail>
    <account-identifier>te****st@boku.com</account-identifier>
    <issuer-unique-user-id>cc1c4f3</issuer-unique-user-id>
  </optin-state>
</query-optin-response>
```


# Resend Otp

When a user has started an opt-in using the `otpin` method or a re-verification session using `verify-device` method, they may subsequently request the OTP to be re-sent. This may be required if network related issues prevented the successful delivery of the OTP message to the user. Currently 'resend-otp' is limited to three calls per unique opt-in. The PIN expiration is not reset when this method is called.

```ruby
def resend_otp(body: nil)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`ResendOtpRequest`](../../doc/models/resend-otp-request.md) | Body, Optional | - |

## Response Type

[`ResendOtpResponse`](../../doc/models/resend-otp-response.md)

## Example Usage

```ruby
body = ResendOtpRequest.new(
  'my-merchant',
  '1002006',
  'GB',
  nil,
  '436278',
  'jhkl5438kk4',
  5437890456
)

result = consumer_registration_controller.resend_otp(body: body)
puts result
```

## Example Response *(as XML)*

```xml
<resend-otp-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
  <merchant-id>my-merchant</merchant-id>
  <merchant-request-id>ktl54fd96534</merchant-request-id>
  <optin-id>543798789</optin-id>
</resend-otp-response>
```

