
# SemanticMeetingChangeJsonData

Meeting field values before and after the change. Empty when neither is available.

## Properties

Name | Type
------------ | -------------
`before` | { [key: string]: any; }
`after` | { [key: string]: any; }

## Example

```typescript
import type { SemanticMeetingChangeJsonData } from 'bmlt-server-semantic-client'

// TODO: Update the object below with actual values
const example = {
  "before": null,
  "after": null,
} satisfies SemanticMeetingChangeJsonData

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as SemanticMeetingChangeJsonData
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


