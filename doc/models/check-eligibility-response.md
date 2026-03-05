
# Check Eligibility Response

'check-eligibility' Response - General Elements

## Structure

`CheckEligibilityResponse`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `merchant_id` | `String` | Required | Boku-assigned merchant ID. |
| `optin_id` | `String` | Required | Boku-assigned consumer opt-in ID. |
| `result` | [`Result`](../../doc/models/result.md) | Required | The 'result' element is defined in every response type. It is used to convey the outcome of an API request. |
| `eligibility_status` | [`EligibilityStatusEnum`](../../doc/models/eligibility-status-enum.md) | Optional | Eligibility status of the consumer. Provided if result.status == OK. |

## Example (as XML)

```xml
<check-eligibility-response>
  <merchant-id>merchant-id4</merchant-id>
  <optin-id>optin-id0</optin-id>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
    <invalid-request-fields>
      <invalid-request-fields path="path0" reason="reason2"></invalid-request-fields>
    </invalid-request-fields>
    <retry-delay>68</retry-delay>
  </result>
  <eligibility-status>eligible</eligibility-status>
</check-eligibility-response>
```

