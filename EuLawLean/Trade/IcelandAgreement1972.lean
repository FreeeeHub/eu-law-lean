import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Conclusion of the EEC-Iceland Agreement: Regulation (EEC) No 2842/72

Source: Council Regulation (EEC) No 2842/72 of 19 December 1972 concluding an Agreement between
the European Economic Community and the Republic of Iceland and adopting provisions for its
implementation, OJ L 301, 31.12.1972, p. 1, ELI <http://data.europa.eu/eli/reg/1972/2842/oj>,
original text 31972R2842 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement with Iceland, its Annexes and Protocols and the Declarations of the
  Final Act are concluded, adopted and confirmed on behalf of the Community, their texts annexed.
* Art. 2: under Art. 37 of the Agreement, the President of the Council notifies that the
  procedures for entry into force are completed on the part of the Community.
* Art. 3: in the Joint Committee provided in Art. 30 of the Agreement, the Community is
  represented by the Commission, assisted by the Member States.
* Art. 4: entry into force on the third day following publication; binding and directly
  applicable.

Assumption: the Agreement itself (37 articles per CELLAR) is not modelled, only the four
articles of the Regulation.
-/

namespace EuLaw.Trade.IcelandAgreement1972

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Conclusion of the Agreement (Art. 1) -/

/-- Art. 1: the concluded texts. -/
inductive ConcludedText where
  /-- The Agreement itself. -/
  | agreement
  /-- Its Annexes and Protocols. -/
  | annexesAndProtocols
  /-- The Declarations of the Final Act. -/
  | finalActDeclarations
  deriving DecidableEq, Repr

/-- Art. 1: the three texts concluded. -/
def textsConcluded : List ConcludedText :=
  [.agreement, .annexesAndProtocols, .finalActDeclarations]

/-- Art. 1: three texts are concluded. -/
theorem texts_count : textsConcluded.length = 3 := rfl

/-- Art. 1: the Agreement is among them. -/
theorem agreement_concluded : ConcludedText.agreement ∈ textsConcluded := by decide

/-- Art. 1: the texts of the Agreement and of the Final Act are annexed. -/
def textsAnnexed : Bool := true

/-- Art. 1: they are annexed. -/
theorem texts_are_annexed : textsAnnexed = true := rfl

/-! ## Notification (Art. 2) -/

/-- Art. 2: the notification article of the Agreement. -/
def notificationArticle : Nat := 37

/-- Art. 2: the notification is made under Art. 37 of the Agreement. -/
theorem notification_under_art37 : notificationArticle = 37 := rfl

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 2: the date of entry into force is published. -/
def datePublished (published : Bool) : Bool := published

/-! ## Joint Committee (Art. 3) -/

/-- Art. 3: the Joint Committee is provided in Art. 30 of the Agreement. -/
def jointCommitteeArticle : Nat := 30

/-- Art. 3: the Committee is the one of Art. 30. -/
theorem committee_under_art30 : jointCommitteeArticle = 30 := rfl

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

end EuLaw.Trade.IcelandAgreement1972
