# MeetingsApi

All URIs are relative to *http://localhost:8000/main_server*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getChanges**](MeetingsApi.md#getchanges) | **GET** /client_interface/json/?switcher&#x3D;GetChanges | Get meeting changes within a date range |
| [**getSearchResults**](MeetingsApi.md#getsearchresults) | **GET** /client_interface/json/?switcher&#x3D;GetSearchResults | Search for meetings |



## getChanges

> Array&lt;SemanticMeetingChange&gt; getChanges(startDate, endDate, meetingId, serviceBodyId)

Get meeting changes within a date range

### Example

```ts
import {
  Configuration,
  MeetingsApi,
} from 'bmlt-server-semantic-client';
import type { GetChangesRequest } from 'bmlt-server-semantic-client';

async function example() {
  console.log("🚀 Testing bmlt-server-semantic-client SDK...");
  const api = new MeetingsApi();

  const body = {
    // Date | Start date (inclusive) in YYYY-MM-DD format. (optional)
    startDate: 2013-10-20,
    // Date | End date (inclusive) in YYYY-MM-DD format. (optional)
    endDate: 2013-10-20,
    // number | Restrict to changes for a single meeting. (optional)
    meetingId: 56,
    // number | Restrict to changes within a single service body. (optional)
    serviceBodyId: 56,
  } satisfies GetChangesRequest;

  try {
    const data = await api.getChanges(body);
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
| **startDate** | `Date` | Start date (inclusive) in YYYY-MM-DD format. | [Optional] [Defaults to `undefined`] |
| **endDate** | `Date` | End date (inclusive) in YYYY-MM-DD format. | [Optional] [Defaults to `undefined`] |
| **meetingId** | `number` | Restrict to changes for a single meeting. | [Optional] [Defaults to `undefined`] |
| **serviceBodyId** | `number` | Restrict to changes within a single service body. | [Optional] [Defaults to `undefined`] |

### Return type

[**Array&lt;SemanticMeetingChange&gt;**](SemanticMeetingChange.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of meeting changes |  -  |
| **422** | Unprocessable request — a parameter is invalid, or the address could not be geocoded. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getSearchResults

> GetSearchResults200Response getSearchResults(meetingIds, weekdays, venueTypes, formats, formatsComparisonOperator, services, recursive, getUsedFormats, getFormatsOnly, searchString, stringSearchIsAnAddress, searchStringRadius, startsAfterH, startsAfterM, startsBeforeH, startsBeforeM, endsBeforeH, endsBeforeM, minDurationH, minDurationM, maxDurationH, maxDurationM, latVal, longVal, geoWidth, geoWidthKm, sortResultsByDistance, meetingKey, meetingKeyValue, meetingKeyValue2, dataFieldKey, sortKeys, sortKey, pageSize, pageNum, advancedPublished, langEnum, rootServerIds)

Search for meetings

Search meetings with extensive filtering (location, day, time, format, service body, text). In aggregator mode at least one filter parameter is required, otherwise the response will be an empty array.

### Example

```ts
import {
  Configuration,
  MeetingsApi,
} from 'bmlt-server-semantic-client';
import type { GetSearchResultsRequest } from 'bmlt-server-semantic-client';

async function example() {
  console.log("🚀 Testing bmlt-server-semantic-client SDK...");
  const api = new MeetingsApi();

  const body = {
    // string | Comma-separated meeting IDs. Positive values include, negative values exclude (e.g. `123,456,-789`). (optional)
    meetingIds: meetingIds_example,
    // string | Days of week as comma-separated values. 1=Sunday … 7=Saturday. Negative values exclude. (optional)
    weekdays: 2,3,4,
    // string | Venue type filter, comma-separated. 1=In-person, 2=Virtual, 3=Hybrid. Negative values exclude. (optional)
    venueTypes: venueTypes_example,
    // string | Format IDs as comma-separated values. Positive includes, negative excludes. (optional)
    formats: formats_example,
    // 'AND' | 'OR' | Logical operator for combining multiple `formats` values. Defaults to AND. (optional)
    formatsComparisonOperator: formatsComparisonOperator_example,
    // string | Service body IDs as comma-separated values. Positive includes, negative excludes. (optional)
    services: services_example,
    // '0' | '1' | Set to `1` to include child service bodies when filtering by `services`. (optional)
    recursive: recursive_example,
    // '1' | Set to `1` to also return the formats used by the matched meetings (alters response shape to `{meetings, formats}`). Any value enables this, including `0`; omit it to disable. (optional)
    getUsedFormats: getUsedFormats_example,
    // '1' | Set to `1` to return only the formats used by the matched meetings (alters response shape to `{formats}`). Takes precedence over `get_used_formats`. Any value enables this, including `0`; omit it to disable. (optional)
    getFormatsOnly: getFormatsOnly_example,
    // string | Free-text search string. URL-encode the value. (optional)
    searchString: searchString_example,
    // '0' | '1' | Set to `1` to interpret `SearchString` as an address to geocode. Uses the geocoding provider configured on the server: the BMLT Geo API, or Google, which requires a Google API key. (optional)
    stringSearchIsAnAddress: stringSearchIsAnAddress_example,
    // number | Radius for address searches. Positive = distance (miles or km depending on server). Negative integer = auto-radius. (optional)
    searchStringRadius: 8.14,
    // number | Earliest start hour (0–23). (optional)
    startsAfterH: 56,
    // number | Earliest start minute (0–59). (optional)
    startsAfterM: 56,
    // number | Latest start hour (0–23). (optional)
    startsBeforeH: 56,
    // number | Latest start minute (0–59). (optional)
    startsBeforeM: 56,
    // number | Latest end hour (0–23). (optional)
    endsBeforeH: 56,
    // number | Latest end minute (0–59). (optional)
    endsBeforeM: 56,
    // number | Minimum duration, hours portion. (optional)
    minDurationH: 56,
    // number | Minimum duration, minutes portion (0–59). (optional)
    minDurationM: 56,
    // number | Maximum duration, hours portion. (optional)
    maxDurationH: 56,
    // number | Maximum duration, minutes portion (0–59). (optional)
    maxDurationM: 56,
    // number | Latitude for geographic search. (optional)
    latVal: 3.4,
    // number | Longitude for geographic search. (optional)
    longVal: 3.4,
    // number | Search radius in miles. Negative integer = auto-radius. (optional)
    geoWidth: 8.14,
    // number | Search radius in kilometers. Negative integer = auto-radius. (optional)
    geoWidthKm: 8.14,
    // '0' | '1' | Set to `1` to sort results by distance from `lat_val`/`long_val`. (optional)
    sortResultsByDistance: sortResultsByDistance_example,
    // string | Field key to filter on (used with `meeting_key_value`). (optional)
    meetingKey: meetingKey_example,
    // string | Value to match against the field named by `meeting_key`. To match any of several values, use `meeting_key_value[]` instead. (optional)
    meetingKeyValue: meetingKeyValue_example,
    // Array<string> | Values to match against the field named by `meeting_key`, one parameter per value (e.g. `meeting_key_value[]=Boston&meeting_key_value[]=Salem`). (optional)
    meetingKeyValue2: ...,
    // string | Comma-separated list of fields to include in each returned meeting (whitelist). (optional)
    dataFieldKey: id_bigint,meeting_name,weekday_tinyint,start_time,
    // string | Comma-separated list of fields to sort by. (optional)
    sortKeys: sortKeys_example,
    // 'weekday' | 'time' | 'town' | 'state' | 'weekday_state' | Predefined sort alias. (optional)
    sortKey: sortKey_example,
    // number | Number of results per page. (optional)
    pageSize: 56,
    // number | Page number, 1-based. Only meaningful when `page_size` is set. (optional)
    pageNum: 56,
    // -1 | 0 | 1 | Published-status filter. `1` (the default) returns only published meetings. `0` returns both. `-1` returns only unpublished. (optional)
    advancedPublished: 56,
    // string | Language code for translated format names (da, de, el, en, es, fa, fi, fr, it, pl, pt, ru, sv). Defaults to the server language. (optional)
    langEnum: langEnum_example,
    // Array<number> | Aggregator mode only. Root server IDs, one parameter per ID (e.g. `root_server_ids[]=1&root_server_ids[]=2`). Comma-separated values are not supported. Positive includes, negative excludes. (optional)
    rootServerIds: ...,
  } satisfies GetSearchResultsRequest;

  try {
    const data = await api.getSearchResults(body);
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
| **meetingIds** | `string` | Comma-separated meeting IDs. Positive values include, negative values exclude (e.g. &#x60;123,456,-789&#x60;). | [Optional] [Defaults to `undefined`] |
| **weekdays** | `string` | Days of week as comma-separated values. 1&#x3D;Sunday … 7&#x3D;Saturday. Negative values exclude. | [Optional] [Defaults to `undefined`] |
| **venueTypes** | `string` | Venue type filter, comma-separated. 1&#x3D;In-person, 2&#x3D;Virtual, 3&#x3D;Hybrid. Negative values exclude. | [Optional] [Defaults to `undefined`] |
| **formats** | `string` | Format IDs as comma-separated values. Positive includes, negative excludes. | [Optional] [Defaults to `undefined`] |
| **formatsComparisonOperator** | `AND`, `OR` | Logical operator for combining multiple &#x60;formats&#x60; values. Defaults to AND. | [Optional] [Defaults to `&#39;AND&#39;`] [Enum: AND, OR] |
| **services** | `string` | Service body IDs as comma-separated values. Positive includes, negative excludes. | [Optional] [Defaults to `undefined`] |
| **recursive** | `0`, `1` | Set to &#x60;1&#x60; to include child service bodies when filtering by &#x60;services&#x60;. | [Optional] [Defaults to `undefined`] [Enum: 0, 1] |
| **getUsedFormats** | `1` | Set to &#x60;1&#x60; to also return the formats used by the matched meetings (alters response shape to &#x60;{meetings, formats}&#x60;). Any value enables this, including &#x60;0&#x60;; omit it to disable. | [Optional] [Defaults to `undefined`] [Enum: 1] |
| **getFormatsOnly** | `1` | Set to &#x60;1&#x60; to return only the formats used by the matched meetings (alters response shape to &#x60;{formats}&#x60;). Takes precedence over &#x60;get_used_formats&#x60;. Any value enables this, including &#x60;0&#x60;; omit it to disable. | [Optional] [Defaults to `undefined`] [Enum: 1] |
| **searchString** | `string` | Free-text search string. URL-encode the value. | [Optional] [Defaults to `undefined`] |
| **stringSearchIsAnAddress** | `0`, `1` | Set to &#x60;1&#x60; to interpret &#x60;SearchString&#x60; as an address to geocode. Uses the geocoding provider configured on the server: the BMLT Geo API, or Google, which requires a Google API key. | [Optional] [Defaults to `undefined`] [Enum: 0, 1] |
| **searchStringRadius** | `number` | Radius for address searches. Positive &#x3D; distance (miles or km depending on server). Negative integer &#x3D; auto-radius. | [Optional] [Defaults to `undefined`] |
| **startsAfterH** | `number` | Earliest start hour (0–23). | [Optional] [Defaults to `undefined`] |
| **startsAfterM** | `number` | Earliest start minute (0–59). | [Optional] [Defaults to `undefined`] |
| **startsBeforeH** | `number` | Latest start hour (0–23). | [Optional] [Defaults to `undefined`] |
| **startsBeforeM** | `number` | Latest start minute (0–59). | [Optional] [Defaults to `undefined`] |
| **endsBeforeH** | `number` | Latest end hour (0–23). | [Optional] [Defaults to `undefined`] |
| **endsBeforeM** | `number` | Latest end minute (0–59). | [Optional] [Defaults to `undefined`] |
| **minDurationH** | `number` | Minimum duration, hours portion. | [Optional] [Defaults to `undefined`] |
| **minDurationM** | `number` | Minimum duration, minutes portion (0–59). | [Optional] [Defaults to `undefined`] |
| **maxDurationH** | `number` | Maximum duration, hours portion. | [Optional] [Defaults to `undefined`] |
| **maxDurationM** | `number` | Maximum duration, minutes portion (0–59). | [Optional] [Defaults to `undefined`] |
| **latVal** | `number` | Latitude for geographic search. | [Optional] [Defaults to `undefined`] |
| **longVal** | `number` | Longitude for geographic search. | [Optional] [Defaults to `undefined`] |
| **geoWidth** | `number` | Search radius in miles. Negative integer &#x3D; auto-radius. | [Optional] [Defaults to `undefined`] |
| **geoWidthKm** | `number` | Search radius in kilometers. Negative integer &#x3D; auto-radius. | [Optional] [Defaults to `undefined`] |
| **sortResultsByDistance** | `0`, `1` | Set to &#x60;1&#x60; to sort results by distance from &#x60;lat_val&#x60;/&#x60;long_val&#x60;. | [Optional] [Defaults to `undefined`] [Enum: 0, 1] |
| **meetingKey** | `string` | Field key to filter on (used with &#x60;meeting_key_value&#x60;). | [Optional] [Defaults to `undefined`] |
| **meetingKeyValue** | `string` | Value to match against the field named by &#x60;meeting_key&#x60;. To match any of several values, use &#x60;meeting_key_value[]&#x60; instead. | [Optional] [Defaults to `undefined`] |
| **meetingKeyValue2** | `Array<string>` | Values to match against the field named by &#x60;meeting_key&#x60;, one parameter per value (e.g. &#x60;meeting_key_value[]&#x3D;Boston&amp;meeting_key_value[]&#x3D;Salem&#x60;). | [Optional] |
| **dataFieldKey** | `string` | Comma-separated list of fields to include in each returned meeting (whitelist). | [Optional] [Defaults to `undefined`] |
| **sortKeys** | `string` | Comma-separated list of fields to sort by. | [Optional] [Defaults to `undefined`] |
| **sortKey** | `weekday`, `time`, `town`, `state`, `weekday_state` | Predefined sort alias. | [Optional] [Defaults to `undefined`] [Enum: weekday, time, town, state, weekday_state] |
| **pageSize** | `number` | Number of results per page. | [Optional] [Defaults to `undefined`] |
| **pageNum** | `number` | Page number, 1-based. Only meaningful when &#x60;page_size&#x60; is set. | [Optional] [Defaults to `1`] |
| **advancedPublished** | `-1`, `0`, `1` | Published-status filter. &#x60;1&#x60; (the default) returns only published meetings. &#x60;0&#x60; returns both. &#x60;-1&#x60; returns only unpublished. | [Optional] [Defaults to `1`] [Enum: -1, 0, 1] |
| **langEnum** | `string` | Language code for translated format names (da, de, el, en, es, fa, fi, fr, it, pl, pt, ru, sv). Defaults to the server language. | [Optional] [Defaults to `undefined`] |
| **rootServerIds** | `Array<number>` | Aggregator mode only. Root server IDs, one parameter per ID (e.g. &#x60;root_server_ids[]&#x3D;1&amp;root_server_ids[]&#x3D;2&#x60;). Comma-separated values are not supported. Positive includes, negative excludes. | [Optional] |

### Return type

[**GetSearchResults200Response**](GetSearchResults200Response.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Meeting search results. May be a bare array of meetings, a &#x60;{formats}&#x60; envelope when &#x60;get_formats_only&#x3D;1&#x60;, or a &#x60;{meetings, formats}&#x60; envelope when &#x60;get_used_formats&#x3D;1&#x60;. |  -  |
| **400** | Bad request — usually a missing required parameter. |  -  |
| **422** | Unprocessable request — a parameter is invalid, or the address could not be geocoded. |  -  |
| **500** | Internal server error — for example, a geocoding failure when &#x60;StringSearchIsAnAddress&#x3D;1&#x60;. |  -  |
| **502** | The geocoding service returned an unexpected error. |  -  |
| **503** | The geocoding service is temporarily unavailable. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

