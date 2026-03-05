# Fund-Check

```ruby
fund_check_controller = client.fund_check
```

## Class Name

`FundCheckController`


# Schedule Fund Check

**DISCLAIMER: This API or element is use-case specific and not needed for generic usage of our payment product. Please disregard unless otherwise directed to include in your integration.**

The 'fund-check' request schedules a balance check for a given optin for the amount send in request. If there is not enough balance, sms is send for further user action to top-up balance. Sms will only be send once every seven days for any number of fund-check request.

```ruby
def schedule_fund_check(body)
```

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `body` | [`FundCheckRequest`](../../doc/models/fund-check-request.md) | Body, Required | - |

## Response Type

[`FundCheckResponse`](../../doc/models/fund-check-response.md)

## Example Usage

```ruby
body = FundCheckRequest.new(
  12.34,
  'GBP',
  'payment-gatewaytest',
  nil,
  'IVXecDoa2f6Y3oOqp1f7'
)

result = fund_check_controller.schedule_fund_check(body)
puts result
```

## Example Response *(as XML)*

```xml
<fund-check-response>
  <merchant-id>payment-gateway-test</merchant-id>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
  </result>
</fund-check-response>
```

