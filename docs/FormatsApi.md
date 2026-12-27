# FormatsApi

All URIs are relative to *http://localhost:8000/main_server*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getSemanticFormats**](FormatsApi.md#getsemanticformats) | **GET** /client_interface/json/?switcher&#x3D;GetFormats | Get meeting formats |



## getSemanticFormats

> Array&lt;SemanticFormat&gt; getSemanticFormats(langEnum, langEnum2, showAll, formatIds, keyStrings, rootServerIds)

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
    // string | Language code for translated format names (da, de, el, en, es, fa, fi, fr, it, pl, pt, ru, sv). Defaults to the server language. (optional)
    langEnum: langEnum_example,
    // Array<string> | Return formats in several languages, one parameter per language code (e.g. `lang_enum[]=en&lang_enum[]=es`). Use instead of `lang_enum`. (optional)
    langEnum2: ...,
    // '0' | '1' | Set to `1` to include all formats (including ones not currently used by any meeting). (optional)
    showAll: showAll_example,
    // string | Format IDs to include (positive) or exclude (negative). Comma-separated. (optional)
    formatIds: 1,2,-3,
    // Array<string> | Format key strings to filter by, one parameter per key (e.g. `key_strings[]=O&key_strings[]=C`). Comma-separated values are not supported. (optional)
    keyStrings: ...,
    // Array<number> | Aggregator mode only. Root server IDs, one parameter per ID (e.g. `root_server_ids[]=1&root_server_ids[]=2`). Comma-separated values are not supported. Positive includes, negative excludes. (optional)
    rootServerIds: ...,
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
| **langEnum** | `string` | Language code for translated format names (da, de, el, en, es, fa, fi, fr, it, pl, pt, ru, sv). Defaults to the server language. | [Optional] [Defaults to `undefined`] |
| **langEnum2** | `Array<string>` | Return formats in several languages, one parameter per language code (e.g. &#x60;lang_enum[]&#x3D;en&amp;lang_enum[]&#x3D;es&#x60;). Use instead of &#x60;lang_enum&#x60;. | [Optional] |
| **showAll** | `0`, `1` | Set to &#x60;1&#x60; to include all formats (including ones not currently used by any meeting). | [Optional] [Defaults to `undefined`] [Enum: 0, 1] |
| **formatIds** | `string` | Format IDs to include (positive) or exclude (negative). Comma-separated. | [Optional] [Defaults to `undefined`] |
| **keyStrings** | `Array<string>` | Format key strings to filter by, one parameter per key (e.g. &#x60;key_strings[]&#x3D;O&amp;key_strings[]&#x3D;C&#x60;). Comma-separated values are not supported. | [Optional] |
| **rootServerIds** | `Array<number>` | Aggregator mode only. Root server IDs, one parameter per ID (e.g. &#x60;root_server_ids[]&#x3D;1&amp;root_server_ids[]&#x3D;2&#x60;). Comma-separated values are not supported. Positive includes, negative excludes. | [Optional] |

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

