# Account Resources

```ruby
account_resources_controller = client.account_resources
```

## Class Name

`AccountResourcesController`


# Get Optin Account Profile

**DISCLAIMER: This API or element is use-case specific and not needed for generic usage of our payment product. Please disregard unless otherwise directed to include in your integration.**

The account profile is designed to be a batch API (i.e. each call can request and return multiple account-profile records) but it can also be used for single account-profile record requests.

For each input `selector` element in the request, there is always exactly one `record` element in the response even if no corresponding account profile was found. Each `record` element in the response contains the exact `selector` element from the request that was used to process that record. The ordering of elements in the response always corresponds directly to the ordering of elements in the request, i.e. response.records[42].selector equals request.selectors[42].

```ruby
def get_optin_account_profile(body)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`AccountProfileRequest`](../../doc/models/account-profile-request.md) | Body, Required | - |

## Response Type

[`AccountProfileResponse`](../../doc/models/account-profile-response.md)

## Example Usage

```ruby
body = AccountProfileRequest.new(
  'GB',
  'gatewaymerchant',
  [
    AccountProfileSelector.new(
      nil,
      nil,
      nil,
      nil,
      '535763050955802561:US'
    ),
    AccountProfileSelector.new(
      nil,
      nil,
      nil,
      nil,
      '535763059545737153:US'
    )
  ],
  true
)

result = account_resources_controller.get_optin_account_profile(body)
puts result
```

## Example Response *(as XML)*

```xml
<account-profile-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
  <records>
    <records>
      <selector optin-id="EnSzVQAAACRERQAAAAAAAA"></selector>
      <result>ok</result>
      <optin-id>EnSzVQAAACRERQAAAAAAAA</optin-id>
      <optin-state>
        <optin-status>active</optin-status>
        <network-id>62f270</network-id>
        <msisdn>4915111240002</msisdn>
        <msisdn-tail>0002</msisdn-tail>
        <country>GB</country>
      </optin-state>
      <account-profile>
        <local-data>
          <local-data key="successful-transaction-value"></local-data>
          <local-data key="successful-transaction"></local-data>
          <local-data key="account-blacklisted"></local-data>
          <local-data key="integrator-other-merchant-purchase"></local-data>
          <local-data key="refunded"></local-data>
          <local-data key="successful-transaction-count"></local-data>
          <local-data key="refund-count"></local-data>
          <local-data key="refund-value"></local-data>
          <local-data key="integrator-account-tenure"></local-data>
        </local-data>
        <carrier-data>
          <carrier-data key="account-type"></carrier-data>
          <carrier-data key="eligibility"></carrier-data>
        </carrier-data>
      </account-profile>
    </records>
    <records>
      <selector optin-id="EnhtbwAAAAFERQAAAAAAAA"></selector>
      <result>ok</result>
      <optin-id>EnhtbwAAAAFERQAAAAAAAA</optin-id>
      <optin-state>
        <optin-status>active</optin-status>
        <network-id>62f270</network-id>
        <msisdn>4915111240005</msisdn>
        <msisdn-tail>0005</msisdn-tail>
        <country>GB</country>
      </optin-state>
      <account-profile>
        <local-data>
          <local-data key="successful-transaction-value"></local-data>
          <local-data key="successful-transaction"></local-data>
          <local-data key="account-blacklisted"></local-data>
          <local-data key="integrator-other-merchant-purchase"></local-data>
          <local-data key="refunded"></local-data>
          <local-data key="successful-transaction-count"></local-data>
          <local-data key="refund-count"></local-data>
          <local-data key="refund-value"></local-data>
          <local-data key="integrator-account-tenure"></local-data>
        </local-data>
        <carrier-data>
          <carrier-data key="account-type"></carrier-data>
          <carrier-data key="eligibility"></carrier-data>
        </carrier-data>
      </account-profile>
    </records>
  </records>
</account-profile-response>
```

