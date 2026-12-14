import EuLawLean.Time.Calendar

/-!
# Advance passenger information for external border checks: Regulation (EU) 2025/12

Source: Regulation (EU) 2025/12 of the European Parliament and of the Council of 19 December 2024
on the collection and transfer of advance passenger information for enhancing and facilitating
external border checks, amending Regulations (EU) 2018/1726 and (EU) 2019/817, and repealing
Council Directive 2004/82/EC, OJ L, 2025/12, 8.1.2025, ELI
<http://data.europa.eu/eli/reg/2025/12/oj>, original text 32025R0012 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: collection by air carriers, transfer to the router, transmission from the router to
  the border authorities; without prejudice to Regulations 2016/679 and 2018/1725.
* Art. 2: scope, air carriers conducting flights into the Union.
* Art. 4(1): code-shared flights, the transferring carrier is the operating one.
* Art. 4(2): eight categories of passenger data (a) to (h), including the PNR record locator,
  seating, baggage and a capture-method code.
* Art. 4(3): nine items of flight information (a) to (i), including the flight number, airport
  codes, departure and arrival times and the transfer format.
* Art. 8(1) and (2): retention of 48 hours by carriers and by border authorities, with
  immediate permanent deletion, and an exceptional additional 48 hours for passengers who did
  not present themselves.
* Art. 46: entry into force on the twentieth day following publication (OJ, 8 January 2025, so
  28 January 2025); application two years after the router starts operations.

Assumptions:
* The router start date is an input.
* The data categories are an enumeration; their formats are inputs.

Not modelled: the means of collection (Art. 5), the carrier obligations (Art. 6), processing
by the authorities (Art. 7), correction and updating (Art. 9), fundamental rights (Art. 10),
the router (Arts. 11 to 16), logs (Art. 17), data protection (Art. 18), passenger information
(Art. 19), security and audits (Arts. 20 to 22), connections (Arts. 23, 24), eu-LISA tasks
(Arts. 25 to 27), the governance bodies (Arts. 28 to 31), costs and liability (Arts. 32, 33),
start and voluntary use of the router (Arts. 34, 35), supervision (Art. 36), penalties
(Art. 37), statistics (Art. 38), handbook (Art. 39), repeal of Directive 2004/82/EC (Art. 40),
amendments (Arts. 41, 42), committee and delegation (Arts. 43, 44) and monitoring (Art. 45).
-/

namespace EuLaw.Migration.APIRouter

open EuLaw.Time

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2: air carriers conducting flights into the Union. -/
def inScope (airCarrier flightIntoUnion : Bool) : Bool :=
  airCarrier && flightIntoUnion

/-- Art. 2: a flight not into the Union is outside the Regulation. -/
theorem not_into_union (a : Bool) : inScope a false = false := by
  cases a <;> rfl

/-- Art. 1: the three stages of the data flow. -/
inductive Stage where
  | collection
  | transferToRouter
  | transmissionToAuthorities
  deriving DecidableEq, Repr

/-- Art. 1: the three stages. -/
def stages : List Stage := [.collection, .transferToRouter, .transmissionToAuthorities]

/-- Art. 1: three stages. -/
theorem stages_length : stages.length = 3 := rfl

/-! ## API data (Art. 4) -/

/-- Art. 4(2): the passenger data categories. -/
inductive PassengerDatum where
  | surnameAndNames
  | birthSexNationality
  | travelDocument
  | travelDocumentExpiry
  | pnrRecordLocator
  | seating
  | baggage
  | captureMethod
  deriving DecidableEq, Repr

/-- Art. 4(2): the eight passenger data categories (a) to (h). -/
def passengerData : List PassengerDatum :=
  [.surnameAndNames, .birthSexNationality, .travelDocument, .travelDocumentExpiry,
   .pnrRecordLocator, .seating, .baggage, .captureMethod]

/-- Art. 4(2): eight categories. -/
theorem passengerData_length : passengerData.length = 8 := rfl

/-- Art. 4(3): the flight information items. -/
inductive FlightInformation where
  | flightNumber
  | borderCrossingPoint
  | arrivalAirport
  | departureAirport
  | initialEmbarkation
  | departureTime
  | arrivalTime
  | carrierContact
  | transferFormat
  deriving DecidableEq, Repr

/-- Art. 4(3): the nine flight information items (a) to (i). -/
def flightInformation : List FlightInformation :=
  [.flightNumber, .borderCrossingPoint, .arrivalAirport, .departureAirport, .initialEmbarkation,
   .departureTime, .arrivalTime, .carrierContact, .transferFormat]

/-- Art. 4(3): nine items. -/
theorem flightInformation_length : flightInformation.length = 9 := rfl

/-- Art. 4(1): on a code-shared flight, the operating carrier transfers the data. -/
def transferringCarrier (_codeShared operating : Bool) : Bool :=
  operating

/-- Art. 4(1): the operating carrier is the transferring one. -/
theorem operating_carrier_transfers (o : Bool) : transferringCarrier true o = o := rfl

/-! ## Retention (Art. 8) -/

/-- Art. 8: the ordinary retention is 48 hours. -/
def retentionHours : Nat := 48

/-- Art. 8(2): the exceptional extension is another 48 hours. -/
def extensionHours : Nat := 48

/-- Art. 8(2): the maximum is 96 hours. -/
theorem maxRetentionHours : retentionHours + extensionHours = 96 := rfl

/-- Art. 8: data may be retained up to 48 hours, or 96 for passengers who did not present
    themselves. -/
def mayRetain (hours : Nat) (notPresented : Bool) : Bool :=
  decide (hours ≤ retentionHours) || (notPresented && decide (hours ≤ retentionHours + extensionHours))

/-- Art. 8(2): the extension is only for passengers who did not present themselves. -/
theorem no_extension_if_present : mayRetain 72 false = false := by decide

/-- Art. 8(2): the extension applies to absent passengers. -/
theorem extension_if_absent : mayRetain 72 true = true := by decide

/-- Art. 8: after 96 hours, no retention in any case. -/
theorem no_retention_after_96 (b : Bool) : mayRetain 97 b = false := by
  cases b <;> rfl

/-! ## Entry into force and application (Art. 46) -/

/-- OJ publication on 8 January 2025. -/
def published : Date := ⟨2025, 1, 8⟩

/-- Art. 46: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 46: 28 January 2025. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2025, 1, 28⟩ := by decide

/-- Art. 46: application two years after the router starts operations. -/
def applicationDate (routerStart : Date) : Date :=
  routerStart.addMonths 24

/-- Art. 46: application with a router start on 1 July 2025. -/
theorem application_example : applicationDate ⟨2025, 7, 1⟩ = ⟨2027, 7, 1⟩ := by decide

end EuLaw.Migration.APIRouter
