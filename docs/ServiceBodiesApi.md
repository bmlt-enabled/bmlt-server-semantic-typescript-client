# ServiceBodiesApi

All URIs are relative to *http://localhost:8000/main_server*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getSemanticServiceBodies**](ServiceBodiesApi.md#getsemanticservicebodies) | **GET** /client_interface/json/?switcher&#x3D;GetServiceBodies | Get service bodies |



## getSemanticServiceBodies

> Array&lt;SemanticServiceBody&gt; getSemanticServiceBodies(services, recursive, parents, rootServerIds)

Get service bodies

### Example

```ts
import {
  Configuration,
  ServiceBodiesApi,
} from 'bmlt-server-semantic-client';
import type { GetSemanticServiceBodiesRequest } from 'bmlt-server-semantic-client';

async function example() {
  console.log("🚀 Testing bmlt-server-semantic-client SDK...");
  const api = new ServiceBodiesApi();

  const body = {
    // string | Service body IDs as comma-separated values. Positive includes, negative excludes. (optional)
    services: services_example,
    // '0' | '1' | Set to `1` to include child service bodies when filtering by `services`. (optional)
    recursive: recursive_example,
    // '0' | '1' | Set to `1` to include parent service bodies in the result. (optional)
    parents: parents_example,
    // Array<number> | Aggregator mode only. Root server IDs, one parameter per ID (e.g. `root_server_ids[]=1&root_server_ids[]=2`). Comma-separated values are not supported. Positive includes, negative excludes. (optional)
    rootServerIds: ...,
  } satisfies GetSemanticServiceBodiesRequest;

  try {
    const data = await api.getSemanticServiceBodies(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **services** | `string` | Service body IDs as comma-separated values. Positive includes, negative excludes. | [Optional] [Defaults to `undefined`] |
| **recursive** | `0`, `1` | Set to &#x60;1&#x60; to include child service bodies when filtering by &#x60;services&#x60;. | [Optional] [Defaults to `undefined`] [Enum: 0, 1] |
| **parents** | `0`, `1` | Set to &#x60;1&#x60; to include parent service bodies in the result. | [Optional] [Defaults to `undefined`] [Enum: 0, 1] |
| **rootServerIds** | `Array<number>` | Aggregator mode only. Root server IDs, one parameter per ID (e.g. &#x60;root_server_ids[]&#x3D;1&amp;root_server_ids[]&#x3D;2&#x60;). Comma-separated values are not supported. Positive includes, negative excludes. | [Optional] |

### Return type

[**Array&lt;SemanticServiceBody&gt;**](SemanticServiceBody.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of service bodies |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

