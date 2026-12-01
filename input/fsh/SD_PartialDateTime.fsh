// =============================================================================
// Proposed backward-compatible VRDR 2.2 enhancement for partial time
//
// Design:
// - Retains the existing VRDR 2.2 PartialDateTime canonical URL.
// - Retains Date-Year, Date-Month, Date-Day, and Date-Time.
// - Retains the existing Date-Time/valueTime representation.
// - Uses the FHIR Core Data Absent Reason extension already used by VRDR 2.2.
// - Does NOT introduce a dependency on VR Common Library.
// - Adds inline hour/minute/second slices.
// - Legacy "time" and component-level hour/minute/second are mutually exclusive.
// - Component-level partial time contains hour, minute, and second.
// - Each component contains either:
//      1. a numeric value; or
//      2. no numeric value plus data-absent-reason.
// =============================================================================


// =============================================================================
// INVARIANTS
// =============================================================================

Invariant: vrdr-pdt-representation
Description: """
PartialDateTime SHALL contain exactly one time representation:
either the legacy Date-Time extension or the component-level
hour/minute/second representation. The two representations SHALL NOT
be used together.
"""
Severity: #error
Expression: """
(extension.where(url =
'http://hl7.org/fhir/us/vrdr/StructureDefinition/Date-Time').exists()
 and
 extension.where(url = 'hour').empty()
 and
 extension.where(url = 'minute').empty()
 and
 extension.where(url = 'second').empty())
or
(extension.where(url =
'http://hl7.org/fhir/us/vrdr/StructureDefinition/Date-Time').empty()
 and
 extension.where(url = 'hour').exists()
 and
 extension.where(url = 'minute').exists()
 and
 extension.where(url = 'second').exists())
"""


Invariant: vrdr-partial-time-component-value-or-dar
Description: """
A partial-time component SHALL contain either a numeric value or a
FHIR Core data-absent-reason extension, but SHALL NOT contain both.
"""
Severity: #error
Expression: """
value.hasValue().xor(
  value.extension.where(
    url = 'http://hl7.org/fhir/StructureDefinition/data-absent-reason'
  ).exists()
)
"""


// =============================================================================
// EXISTING VRDR 2.2 PARTIAL DATE
// =============================================================================

Extension: PartialDate
Id: PartialDate
Title: "Partial Date"
Description: "Provides values of a partial date (Extension)"

* insert boilerplate
* insert WGExtension
* insert ExtensionContextResource(date)
* insert ExtensionContextResource(dateTime)

* . ^short = "Partial Date"
* . ^definition = "Provides a partial date."

* extension contains
    DateYear named year 1..1 and
    DateMonth named month 1..1 and
    DateDay named day 1..1

* extension[day] ^short = "Date Day"
* extension[day] ^definition =
    "The day portion (DD) of the partial date."

* extension[year] ^short = "Date Year"
* extension[year] ^definition =
    "The year portion (YYYY) of the partial date."

* extension[month] ^short = "Date Month"
* extension[month] ^definition =
    "The month portion (MM) of the partial date."


// =============================================================================
// MODIFIED VRDR 2.2 PARTIAL DATE TIME
// =============================================================================

Extension: PartialDateTime
Id: PartialDateTime
Title: "Partial Date Time"
Description: "Provides values of a partial dateTime (Extension)"

* insert boilerplate
* insert WGExtension
* insert ExtensionContextResource(date)
* insert ExtensionContextResource(dateTime)

* . ^short = "Partial Date Time"

* . ^definition = """
Provides a partial date and time.

The time portion may be represented using either the existing VRDR 2.2
Date-Time extension or the component-level hour, minute, and second
extensions.

The two time representations are mutually exclusive.
"""


// -----------------------------------------------------------------------------
// Existing VRDR 2.2 children plus new component-level partial-time children.
//
// Existing time changes from 1..1 to 0..1 solely to permit the new
// component-level representation.
// -----------------------------------------------------------------------------

* extension contains
    DateYear named year 1..1 and
    DateMonth named month 1..1 and
    DateDay named day 1..1 and
    DateTime named time 0..1 and
    hour 0..1 and
    minute 0..1 and
    second 0..1


// -----------------------------------------------------------------------------
// Existing date/time slices
// -----------------------------------------------------------------------------

* extension[day] ^short = "Date Day"
* extension[day] ^definition =
    "The day portion (DD) of the partial date."

* extension[year] ^short = "Date Year"
* extension[year] ^definition =
    "The year portion (YYYY) of the partial date."

* extension[month] ^short = "Date Month"
* extension[month] ^definition =
    "The month portion (MM) of the partial date."

* extension[time] ^short = "Date Time"

* extension[time] ^definition = """
The existing VRDR 2.2 time representation. When this slice is present,
the hour, minute, and second component-level slices SHALL NOT be present.
"""


// =============================================================================
// NEW: HOUR
// =============================================================================

* extension[hour] ^short = "Time Hour"

* extension[hour] ^definition = """
The hour portion (HH) of a component-level partial time.

Valid values are 0 through 23.

Numeric zero represents hour 00 and SHALL NOT be interpreted as
unknown.

When the hour is unknown, the primitive numeric value SHALL be absent
and the FHIR Core data-absent-reason extension SHALL be present.
"""

// This is a simple extension. Nested extensions are not permitted on the
// Extension itself; primitive extensions remain permitted on valueUnsignedInt.
* extension[hour].extension 0..0

* extension[hour].value[x] 1..1
* extension[hour].value[x] only unsignedInt

* extension[hour].valueUnsignedInt ^minValueInteger = 0
* extension[hour].valueUnsignedInt ^maxValueInteger = 23

// Same FHIR Core DAR extension pattern already used by VRDR 2.2.
* extension[hour].valueUnsignedInt.extension contains
    $DataAbsentReason named dataabsent 0..1

* extension[hour] obeys vrdr-partial-time-component-value-or-dar


// =============================================================================
// NEW: MINUTE
// =============================================================================

* extension[minute] ^short = "Time Minute"

* extension[minute] ^definition = """
The minute portion (MM) of a component-level partial time.

Valid values are 0 through 59.

Numeric zero represents minute 00 and SHALL NOT be interpreted as
unknown.

When the minute is unknown, the primitive numeric value SHALL be absent
and the FHIR Core data-absent-reason extension SHALL be present.
"""

* extension[minute].extension 0..0

* extension[minute].value[x] 1..1
* extension[minute].value[x] only unsignedInt

* extension[minute].valueUnsignedInt ^minValueInteger = 0
* extension[minute].valueUnsignedInt ^maxValueInteger = 59

* extension[minute].valueUnsignedInt.extension contains
    $DataAbsentReason named dataabsent 0..1

* extension[minute] obeys vrdr-partial-time-component-value-or-dar


// =============================================================================
// NEW: SECOND
// =============================================================================

* extension[second] ^short = "Time Second"

* extension[second] ^definition = """
The second portion (SS) of a component-level partial time.

Valid values are 0 through 59.

Numeric zero represents second 00 and SHALL NOT be interpreted as
unknown.

When the second is unknown, the primitive numeric value SHALL be absent
and the FHIR Core data-absent-reason extension SHALL be present.
"""

* extension[second].extension 0..0

* extension[second].value[x] 1..1
* extension[second].value[x] only unsignedInt

* extension[second].valueUnsignedInt ^minValueInteger = 0
* extension[second].valueUnsignedInt ^maxValueInteger = 59

* extension[second].valueUnsignedInt.extension contains
    $DataAbsentReason named dataabsent 0..1

* extension[second] obeys vrdr-partial-time-component-value-or-dar


// -----------------------------------------------------------------------------
// Require one and only one time representation.
// -----------------------------------------------------------------------------

* obeys vrdr-pdt-representation


// =============================================================================
// EXISTING VRDR 2.2 DATE YEAR
// =============================================================================

Extension: DateYear
Id: Date-Year
Title: "Date Year"
Description: "The year portion (YYYY) of the partial date. (Extension)"

* insert WGExtension
* insert ExtensionContextResource(Extension)

* value[x] 1..1
* value[x] only unsignedInt

* valueUnsignedInt ^minValueInteger = 0
* valueUnsignedInt ^maxValueInteger = 9998

* valueUnsignedInt.extension contains
    $DataAbsentReason named dataabsent 0..1


// =============================================================================
// EXISTING VRDR 2.2 DATE MONTH
// =============================================================================

Extension: DateMonth
Id: Date-Month
Title: "Date Month"
Description: "The month portion (MM) of the partial date. (Extension)"

* insert WGExtension
* insert ExtensionContextResource(Extension)

* value[x] 1..1
* value[x] only unsignedInt

* valueUnsignedInt ^minValueInteger = 1
* valueUnsignedInt ^maxValueInteger = 12

* valueUnsignedInt.extension contains
    $DataAbsentReason named dataabsent 0..1


// =============================================================================
// EXISTING VRDR 2.2 DATE DAY
// =============================================================================

Extension: DateDay
Id: Date-Day
Title: "Date Day"
Description: "The day portion (DD) of the partial date. (Extension)"

* insert WGExtension
* insert ExtensionContextResource(Extension)

* value[x] 1..1
* value[x] only unsignedInt

* value[x] ^definition =
    "Specifies the day portion of a partial date."

* valueUnsignedInt ^minValueInteger = 1
* valueUnsignedInt ^maxValueInteger = 31

* valueUnsignedInt.extension contains
    $DataAbsentReason named dataabsent 0..1


// =============================================================================
// EXISTING VRDR 2.2 DATE TIME
// =============================================================================
//
// Intentionally retained to preserve the existing VRDR 2.2 wire format.
//
// Existing implementations may continue to use:
//
//   Date-Time
//       valueTime
//
// New implementations that need component-level partial time may instead
// use hour/minute/second on PartialDateTime.
// =============================================================================

Extension: DateTime
Id: Date-Time
Title: "Date Time"
Description: "The time portion of the partial date. (Extension)"

* insert WGExtension
* insert ExtensionContextResource(Extension)

* value[x] 1..1
* value[x] only time

* value[x] ^definition =
    "Specifies the time portion of a partial date."

* valueTime.extension contains
    $DataAbsentReason named dataabsent 0..1 and
    $TimePrecision named timePrecision 0..1