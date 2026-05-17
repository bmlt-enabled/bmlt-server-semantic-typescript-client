
# GetSearchResults200ResponseOneOf


## Properties

Name | Type
------------ | -------------
`meetings` | [Array&lt;SemanticMeeting&gt;](SemanticMeeting.md)
`formats` | [Array&lt;SemanticFormat&gt;](SemanticFormat.md)

## Example

```typescript
import type { GetSearchResults200ResponseOneOf } from 'bmlt-server-semantic-client'

// TODO: Update the object below with actual values
const example = {
  "meetings": null,
  "formats": null,
} satisfies GetSearchResults200ResponseOneOf

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as GetSearchResults200ResponseOneOf
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


