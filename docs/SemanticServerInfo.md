
# SemanticServerInfo


## Properties

Name | Type
------------ | -------------
`version` | string
`versionInt` | string
`langs` | string
`nativeLang` | string
`centerLongitude` | string
`centerLatitude` | string
`centerZoom` | string
`defaultDuration` | string
`regionBias` | string
`charSet` | string
`distanceUnits` | string
`semanticAdmin` | string
`emailEnabled` | string
`emailIncludesServiceBodies` | string
`changesPerMeeting` | string
`meetingStatesAndProvinces` | string
`meetingCountiesAndSubProvinces` | string
`availableKeys` | string
`googleApiKey` | string
`aggregatorModeEnabled` | [SemanticServerInfoAggregatorModeEnabled](SemanticServerInfoAggregatorModeEnabled.md)

## Example

```typescript
import type { SemanticServerInfo } from 'bmlt-server-semantic-client'

// TODO: Update the object below with actual values
const example = {
  "version": null,
  "versionInt": null,
  "langs": null,
  "nativeLang": null,
  "centerLongitude": null,
  "centerLatitude": null,
  "centerZoom": null,
  "defaultDuration": null,
  "regionBias": null,
  "charSet": null,
  "distanceUnits": null,
  "semanticAdmin": null,
  "emailEnabled": null,
  "emailIncludesServiceBodies": null,
  "changesPerMeeting": null,
  "meetingStatesAndProvinces": null,
  "meetingCountiesAndSubProvinces": null,
  "availableKeys": null,
  "googleApiKey": null,
  "aggregatorModeEnabled": null,
} satisfies SemanticServerInfo

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as SemanticServerInfo
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


