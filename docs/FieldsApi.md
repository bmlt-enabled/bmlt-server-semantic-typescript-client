# FieldsApi

All URIs are relative to *http://localhost:8000/main_server*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getFieldKeys**](FieldsApi.md#getfieldkeys) | **GET** /client_interface/json/?switcher&#x3D;GetFieldKeys | Get all available field keys |
| [**getFieldValues**](FieldsApi.md#getfieldvalues) | **GET** /client_interface/json/?switcher&#x3D;GetFieldValues | Get distinct values for a field |



## getFieldKeys

> Array&lt;GetFieldKeys200ResponseInner&gt; getFieldKeys()

Get all available field keys

### Example

```ts
import {
  Configuration,
  FieldsApi,
} from 'bmlt-server-semantic-client';
import type { GetFieldKeysRequest } from 'bmlt-server-semantic-client';

async function example() {
  console.log("🚀 Testing bmlt-server-semantic-client SDK...");
  const api = new FieldsApi();

  try {
    const data = await api.getFieldKeys();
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

[**Array&lt;GetFieldKeys200ResponseInner&gt;**](GetFieldKeys200ResponseInner.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of field key descriptors |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getFieldValues

> Array&lt;GetFieldValues200ResponseInner&gt; getFieldValues(meetingKey, specificFormats, allFormats)

Get distinct values for a field

### Example

```ts
import {
  Configuration,
  FieldsApi,
} from 'bmlt-server-semantic-client';
import type { GetFieldValuesRequest } from 'bmlt-server-semantic-client';

async function example() {
  console.log("🚀 Testing bmlt-server-semantic-client SDK...");
  const api = new FieldsApi();

  const body = {
    // string | Field key whose distinct values should be returned.
    meetingKey: location_municipality,
    // string | Comma-separated list of format IDs to limit the field values to. (optional)
    specificFormats: specificFormats_example,
    // '0' | '1' | Set to `1` to include all formats (not just `specific_formats`). (optional)
    allFormats: allFormats_example,
  } satisfies GetFieldValuesRequest;

  try {
    const data = await api.getFieldValues(body);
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
| **meetingKey** | `string` | Field key whose distinct values should be returned. | [Defaults to `undefined`] |
| **specificFormats** | `string` | Comma-separated list of format IDs to limit the field values to. | [Optional] [Defaults to `undefined`] |
| **allFormats** | `0`, `1` | Set to &#x60;1&#x60; to include all formats (not just &#x60;specific_formats&#x60;). | [Optional] [Defaults to `undefined`] [Enum: 0, 1] |

### Return type

[**Array&lt;GetFieldValues200ResponseInner&gt;**](GetFieldValues200ResponseInner.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of distinct values and the meetings that use them. Each item has two properties: &#x60;ids&#x60;, and one named after the requested &#x60;meeting_key&#x60; that holds the value (e.g. &#x60;{\&quot;location_municipality\&quot;: \&quot;Boston\&quot;, \&quot;ids\&quot;: \&quot;1,2\&quot;}&#x60;). Empty values are returned as &#x60;NULL&#x60;. |  -  |
| **400** | Bad request — usually a missing required parameter. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

