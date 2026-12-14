import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Conclusion of the EEC-Mexico Agreement: Regulation (EEC) No 2411/75

Source: Council Regulation (EEC) No 2411/75 of 16 September 1975 on the conclusion of the
Agreement between the European Economic Community and the United Mexican States,
OJ L 247, 23.9.1975, p. 10, ELI <http://data.europa.eu/eli/reg/1975/2411/oj>, original text
31975R2411 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement between the Community and the United Mexican States, whose text is
  annexed to the Regulation, is concluded on behalf of the Community.
* Art. 2: the President of the Council notifies the other Contracting Party, in accordance with
  Art. 12 of the Agreement, of the completion of the procedures necessary for entry into force.
* Art. 3: in the Joint Committee provided in Art. 6 of the Agreement, the Community is
  represented by the Commission, assisted by representatives of the Member States.
* Art. 4: entry into force on the third day following publication in the Official Journal;
  binding in its entirety and directly applicable in all Member States.

Assumptions:
* The Agreement and its Annexes are not modelled, only the rules of the Regulation.
* The day of publication does not count in the three-day period, as under Regulation 1182/71.
-/

namespace EuLaw.Trade.MexicoAgreement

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
def notificationArticle : Nat := 12

/-- Art. 2: the notification is made under Art. 12 of the Agreement. -/
theorem notification_under_art12 : notificationArticle = 12 := rfl

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 2: the President of the Council notifies. -/
theorem council_president_notifies : mayNotify true = true := rfl

/-! ## Joint Committee (Art. 3) -/

/-- Art. 3: the Joint Committee is provided in Art. 6 of the Agreement. -/
def jointCommitteeArticle : Nat := 6

/-- Art. 3: the Joint Committee is the one of Art. 6 of the Agreement. -/
theorem committee_under_art6 : jointCommitteeArticle = 6 := rfl

/-- Art. 3: the representation of the Community in the Joint Committee. -/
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

end EuLaw.Trade.MexicoAgreement
