
# Register Payment Method Response

## Structure

`RegisterPaymentMethodResponse`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `result` | [`Result`](../../doc/models/result.md) | Required | The 'result' element is defined in every response type. It is used to convey the outcome of an API request. |
| `country` | `String` | Optional | ISO 3166-1 alpha-2 country code.<br><br>**Constraints**: *Pattern*: `^[A-Z]{2}$` |
| `merchant_id` | `String` | Optional | Boku-assigned merchant ID.<br><br>**Constraints**: *Maximum Length*: `50` |
| `merchant_request_id` | `String` | Optional | Merchant-assigned unique request ID.<br><br>**Constraints**: *Maximum Length*: `50` |
| `payment_method` | `String` | Optional | The payment method to be registered. Each Local Payment Method provider will be its own payment method. A list of available values will be provided on demand.<br><br>**Constraints**: *Maximum Length*: `100` |
| `payment_method_status` | [`PaymentMethodStatusEnum`](../../doc/models/payment-method-status-enum.md) | Optional | The status of Payment Method |
| `seller_of_record_id` | `String` | Optional | Boku-generated ID associated with seller of record.<br><br>**Constraints**: *Maximum Length*: `50` |

## Example (as XML)

```xml
<register-payment-method-response>
  <result status="OK">
    <reason-code>0</reason-code>
    <message>Operation Successful</message>
    <retriable>false</retriable>
    <invalid-request-fields>
      <invalid-request-fields path="path0" reason="reason2"></invalid-request-fields>
    </invalid-request-fields>
    <retry-delay>68</retry-delay>
  </result>
  <country>country2</country>
  <merchant-id>merchant-id4</merchant-id>
  <merchant-request-id>merchant-request-id0</merchant-request-id>
  <payment-method>payment-method4</payment-method>
  <payment-method-status>rejected</payment-method-status>
</register-payment-method-response>
```

