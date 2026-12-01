Instance: DeathDate-Example1
InstanceOf: DeathDate
Usage: #example
Description: "DeathDate-Example1 - complete death date and time and complete date and time pronounced dead"
* insert AddMetaProfile(DeathDate)
* subject = Reference(Decedent-Example1)
* effectiveDateTime = "2020-11-12T16:39:40-05:00"
* performer = Reference(Certifier-Example1)
// Complete date and time of death.
* valueDateTime = "2020-11-12T16:39:40-05:00"
// Complete date and time pronounced dead.
* component[datetimePronouncedDead].valueDateTime = "2020-11-12T16:39:40-05:00"
* component[placeOfDeath].valueCodeableConcept = $sct#16983000 "Death in hospital"

Instance: DeathDate-Example2-UnkDateTime
InstanceOf: DeathDate
Usage: #example
Description: "DeathDate-Example2 - death date with known year and month, unknown day and time, and no date/time pronounced dead."
* insert AddMetaProfile(DeathDate)
* subject = Reference(Decedent-Example1)
* performer = Reference(Certifier-Example1)
// Date of death is known to year and month precision.
* valueDateTime = "2020-11"
// Day of death is unknown.
* valueDateTime.extension[partialDateTime].extension[day].valueUnsignedInt.extension[dataabsent].valueCode = #unknown
// Month of death is known.
* valueDateTime.extension[partialDateTime].extension[month].valueUnsignedInt = 11
// Year of death is known.
* valueDateTime.extension[partialDateTime].extension[year].valueUnsignedInt = 2020
// Time of death is unknown.
* valueDateTime.extension[partialDateTime].extension[time].valueTime.extension[dataabsent].valueCode = #unknown
// effectiveDateTime is intentionally absent.
// datetimePronouncedDead component is intentionally absent.
* component[placeOfDeath].valueCodeableConcept = $sct#16983000 "Death in hospital"

Instance: DeathDate-Example3-MortRoster
InstanceOf: DeathDate
Usage: #example
Description: "DeathDate-Example3 - Stripped down for Mortality Roster"
* insert AddMetaProfile(DeathDate)
* subject = Reference(Decedent-Example3)
// effectiveDateTime intentionally omitted because the complete
// date/time of death is not known.
// performer intentionally omitted for the Mortality Roster example.
// The death date is known to year and month precision.
* valueDateTime = "2020-11"
// Day of death is unknown.
* valueDateTime.extension[partialDateTime].extension[day].valueUnsignedInt.extension[dataabsent].valueCode = #unknown
// Month of death is known.
* valueDateTime.extension[partialDateTime].extension[month].valueUnsignedInt = 11
// Year of death is known.
* valueDateTime.extension[partialDateTime].extension[year].valueUnsignedInt = 2020
// Time of death is unknown.
* valueDateTime.extension[partialDateTime].extension[time].valueTime.extension[dataabsent].valueCode = #unknown
// datetimePronouncedDead intentionally omitted.
// placeOfDeath intentionally omitted.


Instance: DeathDate-Example4-UnkMin
InstanceOf: DeathDate
Usage: #example
Description: "DeathDate-Example4-UnkMin - complete death date with known death hour and unknown death minute and second"
* insert AddMetaProfile(DeathDate)
* subject = Reference(Decedent-Example1)
* performer = Reference(Certifier-Example1)
// -----------------------------------------------------------------------------
// Death date: November 12, 2020
//
// Death time:
//   Hour   = 12
//   Minute = unknown
//   Second = unknown
//
// The native valueDateTime carries the date components that are known.
// The PartialDateTime extension carries the component-level partial time.
// -----------------------------------------------------------------------------
* valueDateTime = "2020-11-12"
* valueDateTime.extension[partialDateTime].extension[day].valueUnsignedInt = 12
* valueDateTime.extension[partialDateTime].extension[month].valueUnsignedInt = 11
* valueDateTime.extension[partialDateTime].extension[year].valueUnsignedInt = 2020
// Hour is known.
* valueDateTime.extension[partialDateTime].extension[hour].valueUnsignedInt = 12
// Minute is explicitly unknown.
* valueDateTime.extension[partialDateTime].extension[minute].valueUnsignedInt.extension[dataabsent].valueCode = #unknown
// Second is explicitly unknown.
* valueDateTime.extension[partialDateTime].extension[second].valueUnsignedInt.extension[dataabsent].valueCode = #unknown
// -----------------------------------------------------------------------------
// Date pronounced dead: November 12, 2020
//
// No pronouncement time is asserted.
// -----------------------------------------------------------------------------
* component[datetimePronouncedDead].valueDateTime = "2020-11-12"
// -----------------------------------------------------------------------------
// Place of death
// -----------------------------------------------------------------------------
* component[placeOfDeath].valueCodeableConcept = $sct#16983000 "Death in hospital"

