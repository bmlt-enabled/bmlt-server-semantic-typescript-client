
# SemanticFormat


## Properties

Name | Type
------------ | -------------
`keyString` | string
`nameString` | string
`descriptionString` | string
`lang` | string
`id` | string
`worldId` | string
`rootServerId` | number
`rootServerUri` | string
`formatTypeEnum` | string

## Example

```typescript
import type { SemanticFormat } from 'bmlt-server-semantic-client'

// TODO: Update the object below with actual values
const example = {
  "keyString": null,
  "nameString": null,
  "descriptionString": null,
  "lang": null,
  "id": null,
  "worldId": null,
  "rootServerId": null,
  "rootServerUri": null,
  "formatTypeEnum": null,
} satisfies SemanticFormat

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as SemanticFormat
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


