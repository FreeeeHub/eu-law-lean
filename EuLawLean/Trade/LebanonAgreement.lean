import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Conclusion of the EEC-Lebanon Agreement: Regulation (EEC) No 152/74

Source: Council Regulation (EEC) No 152/74 of 17 December 1973 concluding an Agreement between
the European Economic Community and the Lebanese Republic, OJ L 18, 22.1.1974, p. 1, ELI
<http://data.europa.eu/eli/reg/1974/152/oj>, original text 31974R0152 (never consolidated),
retrieved from CELLAR.

The Agreement was signed in Brussels on 18 December 1972 and the Declarations annexed to the
Final Act on 14 May 1973.

Checked figures and rules:
* Art. 1: the Agreement, its Annexes and Protocol, and the Declarations annexed to the Final
  Act are concluded, adopted and confirmed on behalf of the Community; their texts are annexed
  to the Regulation.
* Art. 2: under Art. 21 of the Agreement, the President of the Council notifies that the
  procedures necessary for entry into force have been completed on the part of the Community.
* Art. 3: in the Joint Committee provided in Art. 14 of the Agreement, the Community is
  represented by the Commission, assisted by the representatives of the Member States.
* Art. 4: entry into force on the third day following publication in the Official Journal;
  binding in its entirety and directly applicable in all Member States.

Assumptions:
* The Agreement and its Annexes are not modelled, only the rules of the Regulation.
* The day of publication does not count in the three-day period, as under Regulation 1182/71.
-/

namespace EuLaw.Trade.LebanonAgreement

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Conclusion of the Agreement (Art. 1) -/

/-- Art. 1: the texts concluded, adopted and confirmed. -/
inductive ConcludedText where
  /-- The Agreement itself. -/
  | agreement
  /-- Its Annexes and Protocol. -/
  | annexesAndProtocol
  /-- The Declarations annexed to the Final Act. -/
  | finalActDeclarations
  deriving DecidableEq, Repr

/-- Art. 1: the three texts concluded by the Regulation. -/
def textsConcluded : List ConcludedText :=
  [.agreement, .annexesAndProtocol, .finalActDeclarations]

/-- Art. 1: three texts are concluded. -/
theorem texts_count : textsConcluded.length = 3 := rfl

/-- Art. 1: the Agreement is among them. -/
theorem agreement_concluded : ConcludedText.agreement ∈ textsConcluded := by decide

/-- Art. 1: the Declarations of the Final Act are among them. -/
theorem declarations_concluded : ConcludedText.finalActDeclarations ∈ textsConcluded := by
  decide

/-- Art. 1: the texts are annexed to the Regulation. -/
def textsAnnexed : Bool := true

/-- Art. 1: the texts are annexed. -/
theorem texts_are_annexed : textsAnnexed = true := rfl

/-! ## Notification of entry into force (Art. 2) -/

/-- Art. 2: the notification is given by the President of the Council, under Art. 21 of the
    Agreement. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 2: the President of the Council notifies. -/
theorem council_president_notifies : mayNotify true = true := rfl

/-- Art. 2: the notification article of the Agreement. -/
def notificationArticle : Nat := 21

/-- Art. 2: the notification is made under Art. 21 of the Agreement. -/
theorem notification_under_art21 : notificationArticle = 21 := rfl

/-! ## Joint Committee (Art. 3) -/

/-- Art. 3: the Joint Committee is provided in Art. 14 of the Agreement. -/
def jointCommitteeArticle : Nat := 14

/-- Art. 3: the Joint Committee is the one of Art. 14 of the Agreement. -/
theorem committee_under_art14 : jointCommitteeArticle = 14 := rfl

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

/-- Art. 3: the Commission alone with one Member State is a valid representation. -/
theorem commission_and_one_state : representationValid ⟨true, 1⟩ = true := by decide

/-- Art. 3: the Commission without any Member State representative is not a valid
    representation. -/
theorem commission_alone_invalid : representationValid ⟨true, 0⟩ = false := by decide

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

/-- Art. 4: the Regulation is binding in its entirety and directly applicable everywhere. -/
def directlyApplicable (_memberState : String) : Bool := true

/-- Art. 4: direct applicability does not depend on the Member State. -/
theorem directly_applicable (s : String) : directlyApplicable s = true := rfl

end EuLaw.Trade.LebanonAgreement
