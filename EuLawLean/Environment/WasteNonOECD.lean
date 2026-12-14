import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Shipments of waste to certain non-OECD countries: Regulation (EC) No 1420/1999

Source: Council Regulation (EC) No 1420/1999 of 29 April 1999 establishing common rules and
procedures to apply to shipments to certain non-OECD countries of certain types of waste,
OJ L 166, 1.7.1999, p. 6, ELI <http://data.europa.eu/eli/reg/1999/1420/oj>, consolidated text
01999R1420-20050211, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: exports of Annex II wastes to the countries listed in Annex A are prohibited.
* Art. 2: the control procedure of Art. 15 of Regulation 259/93 applies to exports to Annex B
  countries, for wastes destined for recovery only.
* Art. 3: on request of the destination country the applicable procedure is amended; the
  Commission informs the Member States within 21 days of the request and submits its proposal to
  the Committee within three months; exceptional circumstances (war, natural disaster, UN
  embargo) also allow an amendment; Annexes A and B are regularly reviewed.
* Art. 4: the procedures are periodically reviewed, the first time no later than nine months
  after publication.
* Art. 5: the Commission reviews and amends the Regulation to align it with Regulation 259/93.
* Art 6: entry into force on the 90th day following publication; binding and directly
  applicable.

Assumptions:
* Annexes A and B are lists of countries, represented by a three-valued destination list.
* Whether a waste is an Annex II waste and whether it is destined for recovery are inputs.
-/

namespace EuLaw.Environment.WasteNonOECD

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Destination lists (Arts. 1 and 2) -/

/-- The destination list of a country in this Regulation. -/
inductive DestinationList where
  /-- Annex A: no shipments wished. -/
  | annexA
  /-- Annex B: the control procedure applies. -/
  | annexB
  /-- Not listed. -/
  | unlisted
  deriving DecidableEq, Repr

/-- Art. 1: exports to Annex A countries are prohibited. -/
def exportProhibited : DestinationList → Bool
  | .annexA => true
  | .annexB => false
  | .unlisted => false

/-- Art. 1: exports to an Annex A country are prohibited. -/
theorem annexA_prohibited : exportProhibited .annexA = true := rfl

/-- Art. 1: exports to an Annex B country are not prohibited by Art. 1. -/
theorem annexB_not_prohibited : exportProhibited .annexB = false := rfl

/-- Art. 2: the control procedure of Regulation 259/93 applies to Annex B countries, for
    recovery only. -/
def controlProcedure (list : DestinationList) (recovery : Bool) : Bool :=
  (list == .annexB) && recovery

/-- Art. 2: the procedure applies to an Annex B country for recovery. -/
theorem procedure_annexB_recovery : controlProcedure .annexB true = true := rfl

/-- Art. 2: it does not apply to waste destined for disposal. -/
theorem no_procedure_disposal (l : DestinationList) : controlProcedure l false = false := by
  cases l <;> rfl

/-- Art. 2: it does not apply to an Annex A country. -/
theorem no_procedure_annexA (r : Bool) : controlProcedure .annexA r = false := by
  cases r <;> rfl

/-! ## Amendment on request of the destination country (Art. 3) -/

/-- Art. 3(3): the Member States are informed within 21 days of the request. -/
def informationDays : Nat := 21

/-- Art. 3(3): the end of that period, under Regulation 1182/71. -/
def informationDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.days informationDays)

theorem informationDeadline_ge (hol : List Date) (d : Date) :
    d.toDays + 21 ≤ informationDeadline hol d := by
  unfold informationDeadline informationDays
  exact days_le_periodEnd hol d 21

/-- Art. 3(3): the proposal goes to the Committee within three months. -/
def submissionMonths : Nat := 3

/-- Art. 3(3): the end of that period, under Regulation 1182/71. -/
def submissionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months submissionMonths)

theorem submissionDeadline_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ submissionDeadline hol d := by
  unfold submissionDeadline submissionMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-- Art. 3(3): the information precedes the submission. -/
theorem information_before_submission : informationDays < 30 * submissionMonths := by
  decide

/-- Art. 3(4): exceptional circumstances that may amend the procedure. -/
inductive Exceptional where
  /-- War. -/
  | war
  /-- A natural disaster. -/
  | naturalDisaster
  /-- A trade embargo decided by the United Nations. -/
  | unEmbargo
  deriving DecidableEq, Repr

/-- Art. 3(4): each exceptional circumstance allows an amendment. -/
def mayAmend (_e : Exceptional) : Bool := true

/-- Art. 3(4): war allows an amendment. -/
theorem war_amends : mayAmend .war = true := rfl

/-! ## Reviews and entry into force (Arts. 4 to 6) -/

/-- Art. 4: the first review within nine months of publication. -/
def firstReviewMonths : Nat := 9

/-- Art. 4: the end of that period, under Regulation 1182/71. -/
def firstReviewDeadline (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.months firstReviewMonths)

theorem firstReview_ge (hol : List Date) (d : Date) :
    (d.addMonths 9).toDays ≤ firstReviewDeadline hol d := by
  unfold firstReviewDeadline firstReviewMonths
  exact lastDay_le_periodEnd hol d (.months 9)

/-- Art. 5: the Regulation is aligned with Regulation 259/93. -/
def alignedWith : String := "259/93"

/-- Art. 5: the alignment target is Regulation 259/93. -/
theorem aligned_target : alignedWith = "259/93" := rfl

/-- Art. 6: entry into force on the 90th day following publication. -/
def entryDays : Nat := 90

/-- Art. 6: the day of entry into force, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days entryDays)

/-- Art. 6: entry into force is at least 90 days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) :
    d.toDays + 90 ≤ entryDate hol d := by
  unfold entryDate entryDays
  exact days_le_periodEnd hol d 90

/-- Art. 6: the Regulation is directly applicable, so no national transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- Art. 6: direct applicability does not depend on the Member State. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Environment.WasteNonOECD
