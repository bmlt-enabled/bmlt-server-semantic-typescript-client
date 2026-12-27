
# SemanticMeetingChange


## Properties

Name | Type
------------ | -------------
`dateInt` | string
`dateString` | string
`changeType` | string
`changeId` | string
`meetingId` | string
`meetingName` | string
`userId` | string
`userName` | string
`serviceBodyId` | string
`serviceBodyName` | string
`meetingExists` | string
`details` | string
`jsonData` | [SemanticMeetingChangeJsonData](SemanticMeetingChangeJsonData.md)

## Example

```typescript
import type { SemanticMeetingChange } from 'bmlt-server-semantic-client'

// TODO: Update the object below with actual values
const example = {
  "dateInt": null,
  "dateString": null,
  "changeType": null,
  "changeId": null,
  "meetingId": null,
  "meetingName": null,
  "userId": null,
  "userName": null,
  "serviceBodyId": null,
  "serviceBodyName": null,
  "meetingExists": null,
  "details": null,
  "jsonData": null,
} satisfies SemanticMeetingChange

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as SemanticMeetingChange
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


