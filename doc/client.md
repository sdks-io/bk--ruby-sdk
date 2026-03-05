
# Client Class Documentation

The following parameters are configurable for the API Client:

| Parameter | Type | Description |
|  --- | --- | --- |
| country | `String` | Country code in ISO 3166-1-alpha-2 standard<br>*Default*: `'gb'` |
| environment | [`Environment`](../README.md#environments) | The API environment. <br> **Default: `Environment.MERCHANT_TEST_ENVIRONMENT`** |
| connection | `Faraday::Connection` | The Faraday connection object passed by the SDK user for making requests |
| adapter | `Faraday::Adapter` | The Faraday adapter object passed by the SDK user for performing http requests |
| timeout | `Float` | The value to use for connection timeout. <br> **Default: 60** |
| max_retries | `Integer` | The number of times to retry an endpoint call if it fails. <br> **Default: 0** |
| retry_interval | `Float` | Pause in seconds between retries. <br> **Default: 1** |
| backoff_factor | `Float` | The amount to multiply each successive retry's interval amount by in order to provide backoff. <br> **Default: 2** |
| retry_statuses | `Array` | A list of HTTP statuses to retry. <br> **Default: [408, 413, 429, 500, 502, 503, 504, 521, 522, 524]** |
| retry_methods | `Array` | A list of HTTP methods to retry. <br> **Default: %i[get put]** |
| http_callback | `HttpCallBack` | The Http CallBack allows defining callables for pre and post API calls. |
| proxy_settings | [`ProxySettings`](../doc/proxy-settings.md) | Optional proxy configuration to route HTTP requests through a proxy server. |

The API client can be initialized as follows:

## Code-Based Client Initialization

```ruby
require 'boku_direct_payments_api'
include BokuDirectPaymentsApi

client = Client.new(
  environment: Environment::MERCHANT_TEST_ENVIRONMENT,
  country: 'gb'
)
```

## Environment-Based Client Initialization

```ruby
require 'boku_direct_payments_api'
include BokuDirectPaymentsApi

# Create client from environment
client = Client.from_env
```

See the [`Environment-Based Client Initialization`](../doc/environment-based-client-initialization.md) section for details.

## Boku Direct Payments API Client

The gateway for the SDK. This class acts as a factory for the Controllers and also holds the configuration of the SDK.

## Controllers

| Name | Description |
|  --- | --- |
| consumer_registration | Gets ConsumerRegistrationController |
| charge | Gets ChargeController |
| refund | Gets RefundController |
| account_resources | Gets AccountResourcesController |
| forex | Gets ForexController |
| fund_check | Gets FundCheckController |
| config_resources | Gets ConfigResourcesController |
| seller_of_record | Gets SellerOfRecordController |

