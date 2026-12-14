import EuLawLean.Time.Reg1182_71

/-!
# Facilitated transit documents: Regulation (EC) No 694/2003

Source: Council Regulation (EC) No 694/2003 of 14 April 2003 on uniform formats for Facilitated
Transit Documents (FTD) and Facilitated Rail Transit Documents (FRTD) provided for in
Regulation (EC) No 693/2003, OJ L 99, 17.4.2003, p. 15, ELI
<http://data.europa.eu/eli/reg/2003/694/oj>, consolidated version 02003R0694-20231227 (as
amended by Regulation (EU) 2023/2667), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1) and (2): FTD and FRTD are issued in the digital format of Regulation 1683/95, with
  the data fields of Annexes I and II, have the same value as limited territorial validity
  visas with the purpose of transit, and clearly indicate which document they are.
* Art. 2: technical specifications on the 2D barcode encoding, the facial image, the printable
  version and other filling rules; the specifications may be secret and then restricted to
  authorised persons.
* Art. 4: committee with Decision 1999/468/EC Arts. 5 and 7, the period of Art. 5(6) being two
  months.
* Art. 5: the holder may verify the personal particulars and have them corrected or deleted.
* Art. 6: the digital format is issued no later than one year after the adoption of the
  technical specifications; the need for the photograph was to be determined by the end of
  2005.
* Art. 7: entry into force on the day following publication (OJ, 17 April 2003, so 18 April
  2003).

Assumptions:
* The data fields are enumerated from the Annexes; their formats are inputs.
* Whether the holder's data are inaccurate is an input.

Not modelled: the exact layout of the digital format and the 2D barcode content.
-/

namespace EuLaw.Migration.FacilitatedTransitDocuments

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Documents and fields (Art. 1 and Annexes I and II) -/

/-- The two documents. -/
inductive DocumentType where
  | ftd
  | frtd
  deriving DecidableEq, Repr

/-- The data fields of the Annexes. -/
inductive Field where
  | issuingMemberState
  | surnameName
  | surnameAtBirth
  | dateBirth
  | countryPlaceBirth
  | sex
  | nationality
  | nationalityAtBirth
  | travelDocTypeNumber
  | travelDocIssuingAuthority
  | travelDocDates
  | issuingAuthority
  | decisionPlaceDate
  | documentNumber
  | territory
  | validityDates
  | entriesAuthorised
  | transitDuration
  | remarks
  | facialImage
  | trainDepartureFirst
  | trainDepartureSecond
  deriving DecidableEq, Repr

/-- Annex I: the fields of the digital FTD. -/
def ftdFields : List Field :=
  [.issuingMemberState, .surnameName, .surnameAtBirth, .dateBirth, .countryPlaceBirth, .sex,
   .nationality, .nationalityAtBirth, .travelDocTypeNumber, .travelDocIssuingAuthority,
   .travelDocDates, .issuingAuthority, .decisionPlaceDate, .documentNumber, .territory,
   .validityDates, .entriesAuthorised, .transitDuration, .remarks, .facialImage]

/-- Annex II: the fields of the digital FRTD. -/
def frtdFields : List Field :=
  [.issuingMemberState, .surnameName, .surnameAtBirth, .dateBirth, .countryPlaceBirth, .sex,
   .nationality, .nationalityAtBirth, .travelDocTypeNumber, .travelDocIssuingAuthority,
   .travelDocDates, .trainDepartureFirst, .trainDepartureSecond, .issuingAuthority,
   .decisionPlaceDate, .documentNumber, .territory, .validityDates, .transitDuration, .remarks,
   .facialImage]

/-- Art. 1, Annexes I and II: the FTD lists twenty fields, the FRTD twenty-one (two train
    departure times instead of the number of entries). -/
theorem fields_length : ftdFields.length = 20 ∧ frtdFields.length = 21 := by decide

/-- Annex I: the FTD has no train departure time. -/
theorem ftd_no_train_times : Field.trainDepartureFirst ∉ ftdFields ∧
    Field.trainDepartureSecond ∉ ftdFields := by decide

/-- Annex II: the FRTD has no number of authorised entries. -/
theorem frtd_no_entries : Field.entriesAuthorised ∉ frtdFields := by decide

/-- Annexes I and II: both documents carry the facial image and the transit duration. -/
theorem common_fields : Field.facialImage ∈ ftdFields ∧ Field.facialImage ∈ frtdFields ∧
    Field.transitDuration ∈ ftdFields ∧ Field.transitDuration ∈ frtdFields := by decide

/-- Art. 1(1) and (2): the document has the value of a limited territorial validity visa for
    transit. -/
def equivalentToLTV (purposeTransit : Bool) : Bool :=
  purposeTransit

/-- Art. 1: a document not limited to transit is not equivalent. -/
theorem not_equivalent_without_transit : equivalentToLTV false = false := rfl

/-- Art. 1: a transit-purpose document is equivalent. -/
theorem equivalent_with_transit : equivalentToLTV true = true := rfl

/-! ## Technical specifications (Art. 2) -/

/-- Art. 2(1): the technical specifications. -/
inductive Specification where
  /-- 2D barcode encoding of the information. -/
  | barcode2D
  /-- The facial image. -/
  | facialImage
  /-- The printable version. -/
  | printableVersion
  /-- Other filling rules. -/
  | fillingRules
  deriving DecidableEq, Repr

/-- Art. 2(1): four specification items. -/
def specifications : List Specification :=
  [.barcode2D, .facialImage, .printableVersion, .fillingRules]

/-- Art. 2(1): four items. -/
theorem specifications_length : specifications.length = 4 := rfl

/-- Art. 2(2): a secret specification is available only to authorised persons. -/
def specificationAvailable (secret authorised : Bool) : Bool :=
  !secret || authorised

/-- Art. 2(2): a secret specification is not available to unauthorised persons. -/
theorem secret_not_public : specificationAvailable true false = false := by
  simp [specificationAvailable]

/-- Art. 2(2): a public specification is available to everyone. -/
theorem public_specification (a : Bool) : specificationAvailable false a = true := by
  simp [specificationAvailable]

/-! ## Committee (Art. 4) -/

/-- Art. 4(2): the period of Decision 1999/468/EC Art. 5(6) is two months. -/
def committeePeriodMonths : Nat := 2

/-- Art. 4(2): two months. -/
theorem committeePeriod_eq : committeePeriodMonths = 2 := rfl

/-! ## Rights of the holder (Art. 5) -/

/-- Art. 5: the holder may verify the particulars and have inaccurate ones corrected or
    deleted. -/
def holderMayVerify (holder : Bool) : Bool := holder

/-- Art. 5: only the holder verifies the particulars. -/
theorem only_holder_verifies : holderMayVerify false = false := rfl

/-- Art. 5: inaccurate particulars are corrected or deleted. -/
def correctionAllowed (inaccurate : Bool) : Bool :=
  inaccurate

/-- Art. 5: no correction of accurate particulars. -/
theorem no_correction_accurate : correctionAllowed false = false := rfl

/-! ## Dates (Arts. 6 and 7) -/

/-- Art. 6: the digital format is issued no later than one year after the technical
    specifications are adopted. -/
def digitalIssueDeadline (hol : List Date) (specsAdopted : Date) : Nat :=
  periodEnd hol specsAdopted (.months 12)

/-- Art. 6: the deadline is at least one year after adoption. -/
theorem digitalIssueDeadline_ge (hol : List Date) (s : Date) :
    (s.addMonths 12).toDays ≤ digitalIssueDeadline hol s := by
  unfold digitalIssueDeadline
  exact lastDay_le_periodEnd hol s (.months 12)

/-- Art. 6: the need for the photograph was to be determined by the end of 2005. -/
def photographDecisionDate : Date := ⟨2005, 12, 31⟩

/-- OJ publication on 17 April 2003. -/
def published : Date := ⟨2003, 4, 17⟩

/-- Art. 7: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 7: 18 April 2003. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2003, 4, 18⟩ := by decide

/-- Art. 6 and 7: the photograph decision date comes after entry into force. -/
theorem photograph_after_entry : entryIntoForce < photographDecisionDate := by decide

end EuLaw.Migration.FacilitatedTransitDocuments
