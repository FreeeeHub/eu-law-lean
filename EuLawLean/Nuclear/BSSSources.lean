import EuLawLean.Nuclear.BSS

/-!
# Directive 2013/59/Euratom: control of radioactive sources (Arts. 85 to 91)

Council Directive 2013/59/Euratom of 5 December 2013, Chapter IX, Section 2, with Annex XV.
ELI: <http://data.europa.eu/eli/dir/2013/59/oj>. Extends `BSS.lean`, where the activity values
defining high-activity sealed sources (HASS) are modelled.

Text read on 11 December 2026: the adopted text as reproduced on legislation.gov.uk (EUR-Lex
returned a truncated page). The corrigenda in the consolidated version 02013L0059-20140117
concern Art. 58 and Annex III, not the provisions modelled here.

## What is modelled

* Events that an undertaking must notify (Arts. 85(3), 86(4), Annex XV(d)).
* Content of the undertaking's source records (Arts. 85(2), 86(2)).
* The transfer information system (Art. 86(3)).
* Preconditions of authorisation and content of the licence for a HASS (Arts. 87, 88).
* Submission of HASS records and the authority's register (Arts. 89, 90).
* Duties of the holder of a HASS and disused sources (Art. 91, Annex XV).

Not modelled: the information fields of Annex XIV and the marking details of Annex XVI.
-/

namespace EuLaw.Nuclear.BSS.Sources

/-! ## Notification of events (Arts. 85(3), 86(4), Annex XV(d)) -/

/-- The kinds of source. A HASS is a sealed source with an extra layer of duties. -/
inductive Kind where
  | unsealed
  | sealedSource
  | hass
  deriving DecidableEq, Repr

/-- Events named by the notification duties. `significant` records whether a spill or a
    leakage is significant. -/
inductive Event where
  | loss
  | theft
  | spill (significant : Bool)
  | leakage (significant : Bool)
  | unauthorisedUse
  | unauthorisedRelease
  deriving DecidableEq, Repr

/-- Must the undertaking promptly notify the competent authority?
    Art. 85(3) (unsealed): loss, theft, significant spill, unauthorised use or release.
    Art. 86(4) (sealed): loss, significant leakage, theft, unauthorised use.
    Annex XV(d) (HASS) names "leakage" without "significant", so any leakage counts. -/
def mustNotify : Kind → Event → Bool
  | _, .loss | _, .theft | _, .unauthorisedUse => true
  | .unsealed, .spill s => s
  | .unsealed, .unauthorisedRelease => true
  | .sealedSource, .leakage s => s
  | .hass, .leakage _ => true
  | _, _ => false

/-- Loss, theft and unauthorised use are notifiable for every kind of source. -/
theorem loss_theft_use_always (k : Kind) :
    mustNotify k .loss = true ∧ mustNotify k .theft = true ∧
      mustNotify k .unauthorisedUse = true := by
  cases k <;> exact ⟨rfl, rfl, rfl⟩

/-- A minor leakage is notifiable for a HASS (Annex XV(d)) but not for another sealed source
    (Art. 86(4)). -/
theorem minor_leakage_only_hass :
    mustNotify .hass (.leakage false) = true ∧
      mustNotify .sealedSource (.leakage false) = false := ⟨rfl, rfl⟩

/-- Every event notifiable for a sealed source is notifiable if the source is a HASS. -/
theorem hass_at_least_as_strict (e : Event) (h : mustNotify .sealedSource e = true) :
    mustNotify .hass e = true := by
  cases e <;> simp_all [mustNotify]

/-! ## Records of the undertaking (Arts. 85(2), 86(2)) and transfers (Art. 86(3)) -/

/-- Entries of a source record. -/
inductive RecordItem where
  | location
  | transfer
  | disposal
  | discharge
  deriving DecidableEq, Repr

/-- Art. 85(2) lists discharge for unsealed sources; Art. 86(2) does not for sealed ones. -/
def requiredRecordItems : Kind → List RecordItem
  | .unsealed => [.location, .transfer, .disposal, .discharge]
  | .sealedSource | .hass => [.location, .transfer, .disposal]

/-- Art. 85(2) applies "as appropriate and as far as practicable"; Art. 86(2) is unqualified. -/
def recordDutyQualified : Kind → Bool
  | .unsealed => true
  | .sealedSource | .hass => false

/-- Art. 86(3): the Member State must be informed of transfers of HASS and, "where necessary",
    of individual transfers of other sealed sources. -/
def transferReported (k : Kind) (necessary : Bool) : Bool :=
  match k with
  | .hass => true
  | .sealedSource => necessary
  | .unsealed => false

/-! ## Authorisation and licence of a HASS (Arts. 87 and 88) -/

/-- Art. 87(a), (b): what must be in place before authorisation. -/
structure Preconditions where
  /-- Art. 87(a): safe management and control, including once disused. -/
  managementArrangements : Bool
  /-- Art. 87(b): financial security or equivalent for the disused source, also covering
      insolvency or cessation of the undertaking. -/
  financialSecurity : Bool
  deriving DecidableEq, Repr

/-- Art. 87: both preconditions are cumulative. -/
def mayAuthorise (p : Preconditions) : Bool :=
  p.managementArrangements && p.financialSecurity

/-- No financial security, no authorisation (Art. 87(b)). -/
theorem no_authorisation_without_security (p : Preconditions)
    (h : p.financialSecurity = false) : mayAuthorise p = false := by
  simp [mayAuthorise, h]

/-- Art. 88(a) to (g): the items a HASS licence must include. -/
inductive LicenceItem where
  | responsibilities
  | staffCompetencies
  | performanceCriteria
  | emergencyProcedures
  | workProcedures
  | maintenance
  | disusedSources
  deriving DecidableEq, Repr

/-- The seven items of Art. 88. The Article says "not be limited to", so more may be added. -/
def licenceItems : List LicenceItem :=
  [.responsibilities, .staffCompetencies, .performanceCriteria, .emergencyProcedures,
   .workProcedures, .maintenance, .disusedSources]

/-- A licence is complete when it includes every item of Art. 88. -/
def licenceComplete (items : List LicenceItem) : Bool :=
  licenceItems.all (items.contains ·)

/-- A complete licence contains each of the items. -/
theorem complete_has_item (items : List LicenceItem) (h : licenceComplete items = true)
    (i : LicenceItem) : items.contains i = true := by
  have hi : i ∈ licenceItems := by cases i <;> decide
  exact List.all_eq_true.mp h i hi

/-! ## Records and register (Arts. 89 and 90) -/

/-- Art. 89(a) to (e), and a request by the authority. -/
inductive Trigger where
  | onRequest
  | recordCreated
  | periodicInterval
  | sheetChanged
  | closedAfterTransfer
  | closedNoSourcesLeft
  deriving DecidableEq, Repr

/-- Art. 89(a), (d), (e) say "without undue delay"; (b), (c) and requests do not. -/
def withoutUndueDelay : Trigger → Bool
  | .recordCreated | .closedAfterTransfer | .closedNoSourcesLeft => true
  | .onRequest | .periodicInterval | .sheetChanged => false

/-- Art. 89(d): on closing a record after a transfer, the copy names the receiving
    undertaking or waste facility. -/
def mustNameRecipient : Trigger → Bool
  | .closedAfterTransfer => true
  | _ => false

/-- The activities that may be known for a source, in Bq. -/
structure ActivityData where
  atManufacture : Option Nat
  atFirstPlacing : Option Nat
  atAcquisition : Option Nat
  deriving DecidableEq, Repr

/-- Art. 90: the register holds the activity at manufacture or, if unknown, at first placing on
    the market or at acquisition. Assumption: the Article puts the last two side by side
    ("or"); the first placing is preferred here. -/
def registeredActivity (d : ActivityData) : Option Nat :=
  d.atManufacture.or (d.atFirstPlacing.or d.atAcquisition)

/-- A known activity at manufacture always prevails. -/
theorem manufacture_prevails (d : ActivityData) (a : Nat) (h : d.atManufacture = some a) :
    registeredActivity d = some a := by
  simp [registeredActivity, h]

/-! ## Holder duties (Art. 91 and Annex XV) -/

/-- Annex XV(a) to (g), applied by Art. 91(1), and the marking duty of Art. 91(2). -/
structure HolderCompliance where
  /-- Annex XV(a): regular integrity tests such as leak tests. -/
  integrityTests : Bool
  /-- Annex XV(b): regular verification of presence and apparent good condition. -/
  presenceChecks : Bool
  /-- Annex XV(c): documented measures against unauthorised access, loss, theft and fire. -/
  securityMeasures : Bool
  /-- Annex XV(d): prompt notification and integrity check after damaging events. -/
  eventNotification : Bool
  /-- Annex XV(e): disused sources removed without undue delay. -/
  disusedRemoval : Bool
  /-- Annex XV(f): recipient's licence checked before a transfer. -/
  recipientChecked : Bool
  /-- Annex XV(g): prompt notification of unintended exposure. -/
  exposureNotification : Bool
  /-- Art. 91(2): identification and marking as in Annex XVI. -/
  marked : Bool
  deriving DecidableEq, Repr

/-- All duties of Art. 91 are cumulative. -/
def holderCompliant (c : HolderCompliance) : Bool :=
  c.integrityTests && c.presenceChecks && c.securityMeasures && c.eventNotification &&
    c.disusedRemoval && c.recipientChecked && c.exposureNotification && c.marked

/-- Where a disused HASS goes. -/
inductive Destination where
  | supplier
  | storageOrDisposalFacility
  | authorisedUndertaking
  /-- Anything else, including keeping the source. -/
  | other
  deriving DecidableEq, Repr

/-- Annex XV(e): one of the three destinations, "unless otherwise agreed by the competent
    authority". -/
def destinationAllowed (d : Destination) (authorityAgrees : Bool) : Bool :=
  match d with
  | .supplier | .storageOrDisposalFacility | .authorisedUndertaking => true
  | .other => authorityAgrees

/-- Without the authority's agreement, a disused source cannot simply be kept. -/
theorem keeping_needs_agreement : destinationAllowed .other false = false := rfl

end EuLaw.Nuclear.BSS.Sources
