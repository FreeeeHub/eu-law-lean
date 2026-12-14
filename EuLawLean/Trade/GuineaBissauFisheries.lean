import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Conclusion of the EEC-Guinea Bissau fisheries Agreement: Regulation (EEC) No 2213/80

Source: Council Regulation (EEC) No 2213/80 of 27 June 1980 on the conclusion of the Agreement
between the Government of the Republic of Guinea Bissau and the European Economic Community on
fishing off the coast of Guinea Bissau, and of the exchanges of letters referring thereto,
OJ L 226, 29.8.1980, p. 33, ELI <http://data.europa.eu/eli/reg/1980/2213/oj>, original text
31980R2213 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement on fishing off the coast of Guinea Bissau and the two exchanges of
  letters are approved on behalf of the Community, and the instruments are annexed.
* Art. 2: the President of the Council gives the notification provided for in Art. 18 of the
  Agreement; the date of entry into force is published by the General Secretariat of the
  Council.
* Art. 3: Decision 80/255/EEC is repealed.
* Art. 4: entry into force on the third day following publication in the Official Journal;
  binding in its entirety and directly applicable in all Member States.

Assumptions:
* The Agreement and the exchanges of letters are not modelled, only the rules of the
  Regulation.
* The day of publication does not count in the three-day period, as under Regulation 1182/71.
-/

namespace EuLaw.Trade.GuineaBissauFisheries

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Approval of the instruments (Art. 1) -/

/-- Art. 1: the approved instruments. -/
inductive Instrument where
  /-- The Agreement on fishing off the coast of Guinea Bissau. -/
  | agreement
  /-- The first exchange of letters. -/
  | firstExchange
  /-- The second exchange of letters. -/
  | secondExchange
  deriving DecidableEq, Repr

/-- Art. 1: the Agreement and the two exchanges of letters. -/
def instruments : List Instrument := [.agreement, .firstExchange, .secondExchange]

/-- Art. 1: three instruments are approved. -/
theorem instruments_count : instruments.length = 3 := rfl

/-- Art. 1: the Agreement is among them. -/
theorem agreement_approved : Instrument.agreement ∈ instruments := by decide

/-- Art. 1: the instruments are annexed to the Regulation. -/
def instrumentsAnnexed : Bool := true

/-- Art. 1: the instruments are annexed. -/
theorem instruments_are_annexed : instrumentsAnnexed = true := rfl

/-! ## Notification (Art. 2) -/

/-- Art. 2: the notification article of the Agreement. -/
def notificationArticle : Nat := 18

/-- Art. 2: the notification is made under Art. 18 of the Agreement. -/
theorem notification_under_art18 : notificationArticle = 18 := rfl

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 2: the President of the Council notifies. -/
theorem council_president_notifies : mayNotify true = true := rfl

/-- Art. 2: the date of entry into force is published by the General Secretariat of the
    Council. -/
def datePublished (published : Bool) : Bool := published

/-- Art. 2: without publication the date is not known from the Official Journal. -/
theorem no_date_without_publication : datePublished false = false := rfl

/-! ## Repeal (Art. 3) -/

/-- Art. 3: the decision repealed. -/
def repealedDecision : String := "80/255/EEC"

/-- Art. 3: whether a decision is repealed. -/
def isRepealed (decision : String) : Bool := decision == repealedDecision

/-- Art. 3: Decision 80/255/EEC is repealed. -/
theorem old_decision_repealed : isRepealed "80/255/EEC" = true := rfl

/-- Art. 3: no other decision is repealed by this Article. -/
theorem other_decision_kept : isRepealed "2015/2446" = false := rfl

/-! ## Entry into force (Art. 4) -/

/-- Art. 4: the third day following publication. -/
def entryIntoForceDays : Nat := 3

/-- Art. 4: the day of entry into force, under Regulation 1182/71. -/
def entryIntoForce (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days entryIntoForceDays)

/-- Art. 4: entry into force is at least three days after publication. -/
theorem entryIntoForce_ge (hol : List Date) (publication : Date) :
    publication.toDays + 3 ≤ entryIntoForce hol publication := by
  unfold entryIntoForce entryIntoForceDays
  exact days_le_periodEnd hol publication 3

/-- Art. 4: entry into force comes after publication. -/
theorem entry_after_publication (hol : List Date) (publication : Date) :
    publication.toDays < entryIntoForce hol publication := by
  have := entryIntoForce_ge hol publication
  omega

/-- Art. 4: the Regulation is directly applicable, so no national transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- Art. 4: no Member State transposes the Regulation. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

/-- Art. 4: the Regulation is directly applicable in every Member State. -/
def directlyApplicable (_memberState : String) : Bool := true

/-- Art. 4: direct applicability does not depend on the Member State. -/
theorem directly_applicable (s : String) : directlyApplicable s = true := rfl

end EuLaw.Trade.GuineaBissauFisheries
