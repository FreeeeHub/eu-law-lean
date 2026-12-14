import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Conclusion of the EEC-Bangladesh Commercial Cooperation Agreement: Regulation (EEC) No
2785/76

Source: Council Regulation (EEC) No 2785/76 of 16 November 1976 on the conclusion of the
Commercial Cooperation Agreement between the European Economic Community and the People's
Republic of Bangladesh, OJ L 319, 19.11.1976, p. 1, ELI
<http://data.europa.eu/eli/reg/1976/2785/oj>, original text 31976R2785 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Commercial Cooperation Agreement with the People's Republic of Bangladesh is
  concluded on behalf of the Community, and its text is annexed to the Regulation.
* Art. 2: the President of the Council notifies the other Contracting Party, in accordance with
  Art. 15 of the Agreement, of the completion of the procedures necessary for entry into force.
* Art. 3: in the Joint Commission provided in Art. 8 of the Agreement, the Community is
  represented by the Commission, assisted by representatives of the Member States.
* Art. 4: entry into force on the third day following publication in the Official Journal;
  binding in its entirety and directly applicable in all Member States. The date of entry into
  force of the Agreement is published separately (footnote).

Assumptions:
* The Agreement and its Annex are not modelled, only the rules of the Regulation.
* The day of publication does not count in the three-day period, as under Regulation 1182/71.
-/

namespace EuLaw.Trade.BangladeshAgreement

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Conclusion of the Agreement (Art. 1) -/

/-- Art. 1: the Agreement is concluded on behalf of the Community. -/
def agreementConcluded : Bool := true

/-- Art. 1: the Agreement is concluded. -/
theorem agreement_is_concluded : agreementConcluded = true := rfl

/-- Art. 1: the text of the Agreement is annexed to the Regulation. -/
def textAnnexed : Bool := true

/-- Art. 1: the text is annexed. -/
theorem text_annexed : textAnnexed = true := rfl

/-! ## Notification of entry into force (Art. 2) -/

/-- Art. 2: the notification article of the Agreement. -/
def notificationArticle : Nat := 15

/-- Art. 2: the notification is made under Art. 15 of the Agreement. -/
theorem notification_under_art15 : notificationArticle = 15 := rfl

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 2: the President of the Council notifies. -/
theorem council_president_notifies : mayNotify true = true := rfl

/-- Art. 2: the date of entry into force of the Agreement is published separately. -/
def agreementDatePublished (published : Bool) : Bool := published

/-- Art. 2: without publication the date is not known from the Official Journal. -/
theorem no_date_without_publication : agreementDatePublished false = false := rfl

/-! ## Joint Commission (Art. 3) -/

/-- Art. 3: the Joint Commission is provided in Art. 8 of the Agreement. -/
def jointCommissionArticle : Nat := 8

/-- Art. 3: the Joint Commission is the one of Art. 8 of the Agreement. -/
theorem commission_under_art8 : jointCommissionArticle = 8 := rfl

/-- Art. 3: the representation of the Community in the Joint Commission. -/
structure Representation where
  /-- Whether the Commission leads the representation. -/
  commission : Bool
  /-- The number of Member State representatives assisting it. -/
  memberStates : Nat
  deriving DecidableEq, Repr

/-- Art. 3: the representation is valid with the Commission assisted by at least one Member
    State representative. -/
def representationValid (r : Representation) : Bool :=
  r.commission && decide (0 < r.memberStates)

/-- Art. 3: without the Commission there is no valid representation. -/
theorem without_commission_invalid (n : Nat) : representationValid ⟨false, n⟩ = false := by
  cases n <;> rfl

/-- Art. 3: the Commission cannot represent the Community alone. -/
theorem commission_alone_invalid : representationValid ⟨true, 0⟩ = false := by decide

/-- Art. 3: the Commission with one Member State representative is valid. -/
theorem commission_and_one_state : representationValid ⟨true, 1⟩ = true := by decide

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

end EuLaw.Trade.BangladeshAgreement
