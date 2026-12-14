import EuLawLean.Time.Calendar
import EuLawLean.Migration.Return

/-!
# European travel document for return: Regulation (EU) 2016/1953

Source: Regulation (EU) 2016/1953 of the European Parliament and of the Council of 26 October
2016 on the establishment of a European travel document for the return of illegally staying
third-country nationals, and repealing the Council Recommendation of 30 November 1994, OJ L 311,
17.11.2016, p. 13, ELI <http://data.europa.eu/eli/reg/2016/1953/oj>, original text 32016R1953
(never consolidated), retrieved from CELLAR.

The Regulation harmonises only the format, security features and technical specifications of the
European travel document for return; it does not harmonise the rules on its issuance.

Checked figures and rules:
* Art. 1: a uniform European travel document for return, with format, security features and
  technical specifications.
* Art. 2: definitions taken from Directive 2008/115/EC Art. 3, points 1, 3 and 4.
* Art. 3(1): the model of the Annex and four groups of information (personal data, photograph,
  issuing authority and validity, departure and arrival).
* Art. 3(2): in an official language of the issuing Member State and, where appropriate, in
  English and French. Art. 3(3): valid for a single journey until arrival in the third country.
  Art. 3(4): additional documents may be attached. Art. 3(5): delegated acts to amend the
  format.
* Art. 4(1): the security features and technical specifications of Regulation 333/2002 Art. 2.
  Art. 4(2): Member States send a specimen to the Commission and the other Member States.
* Art. 5: issued free of charge.
* Art. 6(2): delegation from 7 December 2016. Art. 6(6): two months for objection, extendable
  by two months.
* Art. 7: repeal of the 1994 Recommendation.
* Art. 8: Commission review by 8 December 2018, in the assessment under Directive 2008/115/EC
  Art. 19.
* Art. 9: entry into force on the twentieth day following publication (OJ, 17 November 2016, so
  7 December 2016).

Assumptions:
* Whether English and French are appropriate is an input.
* The content of the model of the Annex is summarised by the four information groups of
  Art. 3(1).
-/

namespace EuLaw.Migration.TravelDocumentReturn

open EuLaw.Time

/-! ## The document (Arts. 1 to 3) -/

/-- Art. 3(1): the four groups of information on the document. -/
inductive Field where
  /-- (a): name, surname, date of birth, sex, nationality, distinguishing marks, address if
      known. -/
  | personalData
  /-- (b): photograph. -/
  | photograph
  /-- (c): issuing authority, date and place of issue, period of validity. -/
  | issueData
  /-- (d): departure and arrival. -/
  | departureArrival
  deriving DecidableEq, Repr

/-- Art. 3(1): the four information groups. -/
def requiredFields : List Field := [.personalData, .photograph, .issueData, .departureArrival]

/-- Art. 3(1): the document has four information groups. -/
theorem requiredFields_length : requiredFields.length = 4 := rfl

/-- Art. 3(1): every field is required. -/
theorem all_fields_required (f : Field) : f ∈ requiredFields := by
  cases f <;> decide

/-- Art. 3(2): the official language of the issuing Member State is mandatory; English and
    French are added where appropriate. -/
def languagesProvided (officialHome english french : Bool) : Bool :=
  officialHome && (english || french || true)

/-- Art. 3(2): without the official language, the document is not in order. -/
theorem official_language_needed (e f : Bool) : languagesProvided false e f = false := by
  simp [languagesProvided]

/-- Art. 3(2): with the official language, the document is in order whatever the optional
    languages. -/
theorem official_language_suffices : languagesProvided true false false = true := rfl

/-- Art. 3(3): validity for a single journey, up to arrival. -/
def journeyValid (journeys : Nat) (arrived : Bool) : Bool :=
  journeys == 1 && !arrived

/-- Art. 3(3): a second journey is outside the validity. -/
theorem no_second_journey (a : Bool) : journeyValid 2 a = false := rfl

/-- Art. 3(3): after arrival, the document is no longer valid. -/
theorem not_after_arrival (j : Nat) : journeyValid j true = false := by
  simp [journeyValid]

/-- Art. 3(3): a single journey before arrival is valid. -/
theorem single_journey_valid : journeyValid 1 false = true := rfl

/-- Art. 3(4): additional documents may be attached. -/
def additionalDocumentsAllowed (_attached : Nat) : Bool := true

/-- Art. 3(4): no number of attached documents is excluded. -/
theorem additional_always_allowed (n m : Nat) :
    additionalDocumentsAllowed n = additionalDocumentsAllowed m := rfl

/-! ## Technical specifications (Art. 4) -/

/-- Art. 4(2): the specimen is sent to the Commission and to the other Member States. -/
def specimenForwarded (toCommission toMemberStates : Bool) : Bool :=
  toCommission && toMemberStates

/-- Art. 4(2): no specimen without the Commission. -/
theorem specimen_needs_commission (m : Bool) : specimenForwarded false m = false := rfl

/-- Art. 4(2): no specimen without the other Member States. -/
theorem specimen_needs_member_states (c : Bool) : specimenForwarded c false = false := by
  cases c <;> rfl

/-! ## Fees (Art. 5) -/

/-- Art. 5: the document is issued free of charge. -/
def fee (_thirdCountryNational : Bool) : Nat := 0

/-- Art. 5: no fee is ever due. -/
theorem no_fee (t : Bool) : fee t = 0 := rfl

/-! ## Delegation (Art. 6) -/

/-- Art. 6(2): delegation from 7 December 2016. -/
def delegationFrom : Date := ⟨2016, 12, 7⟩

/-- Art. 6(6): two months for an objection. -/
def objectionMonths : Nat := 2

/-- Art. 6(6): the period may be extended by two months. -/
def extensionMonths : Nat := 2

/-- Art. 6(6): the maximum objection period is four months. -/
theorem max_objection : objectionMonths + extensionMonths = 4 := rfl

/-- Art. 6(6): a delegated act enters into force after the objection period without
    objection, or earlier when both institutions announce no objection. -/
def delegatedActInForce (objected announcedNoObjection : Bool) : Bool :=
  !objected || announcedNoObjection

/-- Art. 6(6): an objection keeps the delegated act out of force. -/
theorem objection_blocks (h : announcedNoObjection = false) :
    delegatedActInForce true announcedNoObjection = false := by
  simp [delegatedActInForce, h]

/-! ## Repeal, review and entry into force (Arts. 7 to 9) -/

/-- Art. 7: the 1994 Recommendation applies only before its repeal. -/
def oldRecommendationApplies (repealed : Bool) : Bool :=
  !repealed

/-- Art. 7: after the repeal it does not apply. -/
theorem old_recommendation_repealed : oldRecommendationApplies true = false := rfl

/-- Art. 8: the Commission reviews by 8 December 2018. -/
def reviewDate : Date := ⟨2018, 12, 8⟩

/-- Art. 9: publication on 17 November 2016. -/
def published : Date := ⟨2016, 11, 17⟩

/-- Art. 9: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 9: 7 December 2016, the date Art. 6(2) uses for the delegation. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2016, 12, 7⟩ := by decide

/-- Art. 6(2) and 9: the delegation runs from the entry into force. -/
theorem delegation_from_entry : delegationFrom = entryIntoForce := by decide

/-- Art. 9: entry into force after publication. -/
theorem published_before_entry : published < entryIntoForce := by decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1): a third-country national as defined in Art. 3(1) of Directive 2008/115/EC. -/
abbrev isThirdCountryNational := EuLaw.Migration.Return.isThirdCountryNational

/-- Art. 2(2): return as defined in Art. 3(3) of Directive 2008/115/EC. -/
abbrev isReturn := EuLaw.Migration.Return.isReturn

/-- Art. 2(3): a return decision as defined in Art. 3(4) of Directive 2008/115/EC. -/
abbrev isReturnDecision := EuLaw.Migration.Return.Decision.isReturnDecision

/-- Art. 2: the definitions are those of the Return Directive, so a decision that does not
    impose an obligation to return cannot ground a European travel document for return. -/
theorem returnDecision_needs_obligation (a b : Bool) :
    isReturnDecision ⟨a, b, false⟩ = false := by
  cases a <;> cases b <;> rfl

end EuLaw.Migration.TravelDocumentReturn
