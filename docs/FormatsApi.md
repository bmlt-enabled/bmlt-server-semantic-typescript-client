# FormatsApi

All URIs are relative to *http://localhost:8000/main_server*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getSemanticFormats**](FormatsApi.md#getsemanticformats) | **GET** /client_interface/json/?switcher&#x3D;GetFormats | Get meeting formats |



## getSemanticFormats

> Array&lt;SemanticFormat&gt; getSemanticFormats(langEnum, showAll, formatIds, keyStrings, rootServerIds)

Get meeting formats

### Example

```ts
import {
  Configuration,
  FormatsApi,
} from 'bmlt-server-semantic-client';
import type { GetSemanticFormatsRequest } from 'bmlt-server-semantic-client';

async function example() {
  console.log("🚀 Testing bmlt-server-semantic-client SDK...");
  const api = new FormatsApi();

  const body = {
    // string | Language code for translated format names (en, de, fr, es, it, pl, pt, sv, dk, fa). (optional)
    langEnum: langEnum_example,
    // '0' | '1' | Set to `1` to include all formats (including ones not currently used by any meeting). (optional)
    showAll: showAll_example,
    // string | Format IDs to include (positive) or exclude (negative). Comma-separated. (optional)
    formatIds: 1,2,-3,
    // string | Format key strings to filter by. Comma-separated. (optional)
    keyStrings: O,C,
    // string | Aggregator mode only. Comma-separated root server IDs. Positive includes, negative excludes. (optional)
    rootServerIds: rootServerIds_example,
  } satisfies GetSemanticFormatsRequest;

  try {
    const data = await api.getSemanticFormats(body);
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
| **langEnum** | `string` | Language code for translated format names (en, de, fr, es, it, pl, pt, sv, dk, fa). | [Optional] [Defaults to `undefined`] |
| **showAll** | `0`, `1` | Set to &#x60;1&#x60; to include all formats (including ones not currently used by any meeting). | [Optional] [Defaults to `undefined`] [Enum: 0, 1] |
| **formatIds** | `string` | Format IDs to include (positive) or exclude (negative). Comma-separated. | [Optional] [Defaults to `undefined`] |
| **keyStrings** | `string` | Format key strings to filter by. Comma-separated. | [Optional] [Defaults to `undefined`] |
| **rootServerIds** | `string` | Aggregator mode only. Comma-separated root server IDs. Positive includes, negative excludes. | [Optional] [Defaults to `undefined`] |

### Return type

[**Array&lt;SemanticFormat&gt;**](SemanticFormat.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of formats |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

