
# MeetingChange


## Properties

Name | Type
------------ | -------------
`dateInt` | string
`dateString` | string
`changeType` | string
`meetingId` | string
`meetingName` | string
`userId` | string
`userName` | string
`serviceBodyId` | string
`serviceBodyName` | string
`details` | { [key: string]: any; }

## Example

```typescript
import type { MeetingChange } from 'bmlt-server-semantic-client'

// TODO: Update the object below with actual values
const example = {
  "dateInt": null,
  "dateString": null,
  "changeType": null,
  "meetingId": null,
  "meetingName": null,
  "userId": null,
  "userName": null,
  "serviceBodyId": null,
  "serviceBodyName": null,
  "details": null,
} satisfies MeetingChange

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as MeetingChange
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


