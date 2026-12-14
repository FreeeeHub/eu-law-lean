import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Agreements with Romania: Regulation (EEC) No 3338/80

Source: Council Regulation (EEC) No 3338/80 of 16 December 1980 on the conclusion of the
Agreement on the establishment of the Joint Committee and the Agreement on trade in industrial
products between the European Economic Community and the Socialist Republic of Romania,
OJ L 352, 29.12.1980, p. 1, ELI <http://data.europa.eu/eli/reg/1980/3338/oj>, original text
31980R3338 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement establishing the Joint Committee and the Agreement on trade in
  industrial products with Romania are approved on behalf of the Community, their texts
  annexed.
* Art. 2: the President of the Council gives the notifications provided for in Art. 5 of the
  Joint Committee Agreement and Art. 13 of the trade Agreement; the dates of entry into force
  are published by the General Secretariat of the Council.
* Art. 3: in the Joint Committee, the Community is represented by the Commission, assisted by
  representatives of the Member States.
* Art. 4: entry into force on the third day following publication; binding and directly
  applicable.

Assumption: the two Agreements are not modelled, only the rules of the Regulation.
-/

namespace EuLaw.Trade.RomaniaAgreement1980

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Approval (Art. 1) -/

/-- Art. 1: the two approved Agreements. -/
inductive ApprovedAgreement where
  /-- The Agreement on the establishment of the Joint Committee. -/
  | jointCommittee
  /-- The Agreement on trade in industrial products. -/
  | tradeInIndustrialProducts
  deriving DecidableEq, Repr

/-- Art. 1: the two Agreements approved. -/
def approvedAgreements : List ApprovedAgreement :=
  [.jointCommittee, .tradeInIndustrialProducts]

/-- Art. 1: two Agreements are approved. -/
theorem approved_count : approvedAgreements.length = 2 := rfl

/-- Art. 1: the trade Agreement is among them. -/
theorem trade_approved : ApprovedAgreement.tradeInIndustrialProducts ∈ approvedAgreements := by
  decide

/-- Art. 1: the texts are annexed. -/
def textsAnnexed : Bool := true

/-! ## Notifications (Art. 2) -/

/-- Art. 2: the notification articles of the two Agreements. -/
def notificationArticles : List Nat := [5, 13]

/-- Art. 2: the Joint Committee Agreement provides for Art. 5. -/
theorem joint_committee_notification : 5 ∈ notificationArticles := by decide

/-- Art. 2: the trade Agreement provides for Art. 13. -/
theorem trade_notification : 13 ∈ notificationArticles := by decide

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 2: the dates of entry into force are published by the General Secretariat of the
    Council. -/
def datesPublished (published : Bool) : Bool := published

/-! ## Joint Committee (Art. 3) -/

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

end EuLaw.Trade.RomaniaAgreement1980
