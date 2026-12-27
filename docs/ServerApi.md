# ServerApi

All URIs are relative to *http://localhost:8000/main_server*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getCoverageArea**](ServerApi.md#getcoveragearea) | **GET** /client_interface/json/?switcher&#x3D;GetCoverageArea | Get the geographic coverage bounding box for this server |
| [**getSemanticServerInfo**](ServerApi.md#getsemanticserverinfo) | **GET** /client_interface/json/?switcher&#x3D;GetServerInfo | Get server information |



## getCoverageArea

> Array&lt;GetCoverageArea200ResponseInner&gt; getCoverageArea()

Get the geographic coverage bounding box for this server

### Example

```ts
import {
  Configuration,
  ServerApi,
} from 'bmlt-server-semantic-client';
import type { GetCoverageAreaRequest } from 'bmlt-server-semantic-client';

async function example() {
  console.log("🚀 Testing bmlt-server-semantic-client SDK...");
  const api = new ServerApi();

  try {
    const data = await api.getCoverageArea();
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**Array&lt;GetCoverageArea200ResponseInner&gt;**](GetCoverageArea200ResponseInner.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Single-element array holding the bounding box for the area covered by this server\&#39;s meetings |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getSemanticServerInfo

> Array&lt;SemanticServerInfo&gt; getSemanticServerInfo()

Get server information

### Example

```ts
import {
  Configuration,
  ServerApi,
} from 'bmlt-server-semantic-client';
import type { GetSemanticServerInfoRequest } from 'bmlt-server-semantic-client';

async function example() {
  console.log("🚀 Testing bmlt-server-semantic-client SDK...");
  const api = new ServerApi();

  try {
    const data = await api.getSemanticServerInfo();
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**Array&lt;SemanticServerInfo&gt;**](SemanticServerInfo.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Server metadata such as version, language and geocoding settings. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

