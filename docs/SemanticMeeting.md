
# SemanticMeeting

A meeting record. The actual field set depends on the server\'s enabled fields and the `data_field_key` parameter.

## Properties

Name | Type
------------ | -------------
`idBigint` | string
`worldidMixed` | string
`sharedGroupIdBigint` | string
`serviceBodyBigint` | string
`serviceBodyName` | string
`weekdayTinyint` | string
`venueType` | string
`startTime` | string
`durationTime` | string
`timeZone` | string
`formats` | string
`langEnum` | string
`longitude` | string
`latitude` | string
`distanceInKm` | string
`distanceInMiles` | string
`meetingName` | string
`locationText` | string
`locationInfo` | string
`locationStreet` | string
`locationCitySubsection` | string
`locationNeighborhood` | string
`locationMunicipality` | string
`locationSubProvince` | string
`locationProvince` | string
`locationPostalCode1` | string
`locationNation` | string
`comments` | string
`trainLines` | string
`busLines` | string
`phoneMeetingNumber` | string
`virtualMeetingLink` | string
`virtualMeetingAdditionalInfo` | string
`contactName1` | string
`contactPhone1` | string
`contactEmail1` | string
`rootServerId` | number
`sourceId` | number
`rootServerUri` | string
`formatSharedIdList` | string
`published` | string
`emailContact` | string

## Example

```typescript
import type { SemanticMeeting } from 'bmlt-server-semantic-client'

// TODO: Update the object below with actual values
const example = {
  "idBigint": null,
  "worldidMixed": null,
  "sharedGroupIdBigint": null,
  "serviceBodyBigint": null,
  "serviceBodyName": null,
  "weekdayTinyint": null,
  "venueType": null,
  "startTime": null,
  "durationTime": null,
  "timeZone": null,
  "formats": null,
  "langEnum": null,
  "longitude": null,
  "latitude": null,
  "distanceInKm": null,
  "distanceInMiles": null,
  "meetingName": null,
  "locationText": null,
  "locationInfo": null,
  "locationStreet": null,
  "locationCitySubsection": null,
  "locationNeighborhood": null,
  "locationMunicipality": null,
  "locationSubProvince": null,
  "locationProvince": null,
  "locationPostalCode1": null,
  "locationNation": null,
  "comments": null,
  "trainLines": null,
  "busLines": null,
  "phoneMeetingNumber": null,
  "virtualMeetingLink": null,
  "virtualMeetingAdditionalInfo": null,
  "contactName1": null,
  "contactPhone1": null,
  "contactEmail1": null,
  "rootServerId": null,
  "sourceId": null,
  "rootServerUri": null,
  "formatSharedIdList": null,
  "published": null,
  "emailContact": null,
} satisfies SemanticMeeting

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as SemanticMeeting
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


