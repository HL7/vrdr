Instance: InjuryIncident-Example1
InstanceOf: InjuryIncident
Usage: #example
Description: "InjuryIncident-Example1 (with literal transportationRole)"
* insert AddMetaProfile(InjuryIncident)
//* extension[injuryLocationReference].valueReference = Reference(InjuryLocation-Example1)
* status = #final
* subject = Reference(Decedent-Example1)
* effectiveDateTime = "2019-11-02T13:00:00-05:00"
* valueCodeableConcept.text  = "drug toxicity"
* component[workInjuryIndicator].valueCodeableConcept = $v2-0136#N "No"
* component[placeOfInjury].valueCodeableConcept.text = "Home"
* component[transportationRole].valueCodeableConcept = $v3-NullFlavor#OTH "Other"
* component[transportationRole].valueCodeableConcept.text = "Hoverboard Rider"

Instance: InjuryIncident-Example2
InstanceOf: InjuryIncident
Usage: #example
Description: "InjuryIncident-Example2 (with coded transportationRole)"
* insert AddMetaProfile(InjuryIncident)
//* extension[injuryLocationReference].valueReference = Reference(InjuryLocation-Example1)
* status = #final
* subject = Reference(Decedent-Example1)
* effectiveDateTime = "2019-11-02T13:00:00-05:00"
* valueCodeableConcept.text  = "drug toxicity"
* component[workInjuryIndicator].valueCodeableConcept = $v2-0136#N "No"
* component[placeOfInjury].valueCodeableConcept.text = "Home"
* component[transportationRole].valueCodeableConcept = $sct#257518000 "Pedestrian"

Instance: InjuryLocation-Example1
InstanceOf: InjuryLocation
Usage: #example
Description: "InjuryLocation-Example1"
* insert AddMetaProfile(InjuryLocation)
* description = "5590 Lockwood Drive 20621 US"
* name = "Home"
* address.text = "5590 Lockwood Drive 20621 US"

Instance: InjuryIncident-ExamplePartialTime1
InstanceOf: Observation
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/vrdr/StructureDefinition/vrdr-injury-incident"
* status = #final
* code = $loinc#11374-6
* component[0].code = $loinc#69444-8
* component[=].valueCodeableConcept = $v2-0136#N "No"
* component[+].code = $loinc#69450-5
* component[=].valueCodeableConcept.text = "Home"
* component[+].code = $loinc#69451-3
* component[=].valueCodeableConcept = $v3-NullFlavor#OTH "Other"
* component[=].valueCodeableConcept.text = "Hoverboard Rider"
* subject = Reference(Patient/Decedent-Example1)
* effectiveDateTime = "2019-11-02T13:00:00-05:00"
* effectiveDateTime.extension.url = "http://hl7.org/fhir/StructureDefinition/time-precision"
* effectiveDateTime.extension.valueCode = #h
* valueCodeableConcept.text = "drug toxicity"

Instance: InjuryIncident-ExamplePartialTime2
InstanceOf: Observation
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/vrdr/StructureDefinition/vrdr-injury-incident"
* status = #final
* code = $loinc#11374-6
* component[0].code = $loinc#69444-8
* component[=].valueCodeableConcept = $v2-0136#N "No"
* component[+].code = $loinc#69450-5
* component[=].valueCodeableConcept.text = "Home"
* component[+].code = $loinc#69451-3
* component[=].valueCodeableConcept = $v3-NullFlavor#OTH "Other"
* component[=].valueCodeableConcept.text = "Hoverboard Rider"
* subject = Reference(Patient/Decedent-Example1)
* effectiveDateTime.extension.url = "http://hl7.org/fhir/us/vrdr/StructureDefinition/PartialDateTime"
* effectiveDateTime.extension.extension[0].url = "http://hl7.org/fhir/us/vrdr/StructureDefinition/Date-Year"
* effectiveDateTime.extension.extension[=].valueUnsignedInt = 2019
* effectiveDateTime.extension.extension[+].url = "http://hl7.org/fhir/us/vrdr/StructureDefinition/Date-Month"
* effectiveDateTime.extension.extension[=].valueUnsignedInt = 11
* effectiveDateTime.extension.extension[+].url = "http://hl7.org/fhir/us/vrdr/StructureDefinition/Date-Day"
* effectiveDateTime.extension.extension[=].valueUnsignedInt.extension.url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* effectiveDateTime.extension.extension[=].valueUnsignedInt.extension.valueCode = #unknown
* effectiveDateTime.extension.extension[+].url = "http://hl7.org/fhir/us/vrdr/StructureDefinition/Date-Time"
* effectiveDateTime.extension.extension[=].valueTime = "13:00:00"
* effectiveDateTime.extension.extension[=].valueTime.extension.url = "http://hl7.org/fhir/StructureDefinition/time-precision"
* effectiveDateTime.extension.extension[=].valueTime.extension.valueCode = #h
* valueCodeableConcept.text = "drug toxicity"


Instance: InjuryIncident-PartialTime-MissingMinsExample
InstanceOf: InjuryIncident
Title: "Injury Incident with Component-Level Partial Time"
Description: "The injury occurred on November 2, 2019 during hour 13; minute and second are unknown."
Usage: #example

* status = #final
* code = http://loinc.org#11374-6
* subject.reference = "Patient/Decedent-Example1"

// Preserve the portion that native FHIR dateTime can represent faithfully.
* effectiveDateTime = "2019-11-02"

// Existing VRDR 2.2 PartialDateTime parent and date-component child URLs.
* effectiveDateTime.extension[PartialDateTime].extension[year].valueUnsignedInt = 2019
* effectiveDateTime.extension[PartialDateTime].extension[month].valueUnsignedInt = 11
* effectiveDateTime.extension[PartialDateTime].extension[day].valueUnsignedInt = 2

// New inline partial-time representation. These serialize with relative child
// URLs "hour", "minute", and "second".
* effectiveDateTime.extension[PartialDateTime].extension[hour].valueUnsignedInt = 13
* effectiveDateTime.extension[PartialDateTime].extension[minute].valueUnsignedInt.extension[dataabsent].valueCode = #unknown
* effectiveDateTime.extension[PartialDateTime].extension[second].valueUnsignedInt.extension[dataabsent].valueCode = #unknown

* valueCodeableConcept.text = "drug toxicity"

* component[workInjuryIndicator].code = http://loinc.org#69444-8
* component[workInjuryIndicator].valueCodeableConcept = http://terminology.hl7.org/CodeSystem/v2-0136#N "No"

* component[placeOfInjury].code = http://loinc.org#69450-5
* component[placeOfInjury].valueCodeableConcept.text = "Home"

* component[transportationRole].code = http://loinc.org#69451-3
* component[transportationRole].valueCodeableConcept = http://terminology.hl7.org/CodeSystem/v3-NullFlavor#OTH "Other"
* component[transportationRole].valueCodeableConcept.text = "Hoverboard Rider"
