import EuLawLean.Time.Calendar

/-!
# Conclusion of the EEC-Switzerland Agreement: Regulation (EEC) No 2840/72

Source: Council Regulation (EEC) No 2840/72 of 19 December 1972 concluding an Agreement between
the European Economic Community and the Swiss Confederation and adopting provisions for its
implementation and the additional Agreement concerning the validity of that Agreement for the
Principality of Liechtenstein, OJ L 300, 31.12.1972, p. 190, ELI
<http://data.europa.eu/eli/reg/1972/2840/oj>, original text 31972R2840 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement with Switzerland, its Annexes and Protocols and the Declarations of the
  Final Act are concluded, and the additional Agreement concerning the Principality of
  Liechtenstein is adopted and confirmed on behalf of the Community; the texts are annexed.
* Art. 2: under Art. 36 of the Agreement, the President of the Council notifies the completion
  of the procedures for entry into force.
* Art. 3: in the Joint Committee provided for in Art. 29 of the Agreement, the Community is
  represented by the Commission, assisted by the Member States.
* Art. 4: entry into force on 20 December 1972, a fixed date, before the OJ publication of
  31 December 1972.

Assumption: the Agreement itself is not modelled, only the four articles of the Regulation.
-/

namespace EuLaw.Trade.SwissAgreement1972

open EuLaw.Time

/-! ## Conclusion of the Agreement (Art. 1) -/

/-- Art. 1: the concluded or adopted texts. -/
inductive ConcludedText where
  /-- The Agreement itself. -/
  | agreement
  /-- Its Annexes and Protocols. -/
  | annexesAndProtocols
  /-- The Declarations of the Final Act. -/
  | finalActDeclarations
  /-- The additional Agreement for Liechtenstein. -/
  | liechtensteinAgreement
  deriving DecidableEq, Repr

/-- Art. 1: the four texts. -/
def texts : List ConcludedText :=
  [.agreement, .annexesAndProtocols, .finalActDeclarations, .liechtensteinAgreement]

/-- Art. 1: four texts are concluded or adopted. -/
theorem texts_count : texts.length = 4 := rfl

/-- Art. 1: the Liechtenstein Agreement is among them. -/
theorem liechtenstein_included : ConcludedText.liechtensteinAgreement ∈ texts := by decide

/-! ## Notification (Art. 2) -/

/-- Art. 2: the notification article of the Agreement. -/
def notificationArticle : Nat := 36

/-- Art. 2: the notification is made under Art. 36 of the Agreement. -/
theorem notification_under_art36 : notificationArticle = 36 := rfl

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-! ## Joint Committee (Art. 3) -/

/-- Art. 3: the Joint Committee is provided for in Art. 29 of the Agreement. -/
def jointCommitteeArticle : Nat := 29

/-- Art. 3: the Committee is the one of Art. 29. -/
theorem committee_under_art29 : jointCommitteeArticle = 29 := rfl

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

/-! ## Entry into force on a fixed date (Art. 4) -/

/-- Art. 4: entry into force on 20 December 1972. -/
def inForceFrom : Date := ⟨1972, 12, 20⟩

/-- Art. 4: whether the Regulation is in force on a day. -/
def inForce (d : Date) : Bool := decide (inForceFrom.toDays ≤ d.toDays)

/-- Art. 4: not in force on 19 December 1972. -/
theorem not_before : inForce ⟨1972, 12, 19⟩ = false := by decide

/-- Art. 4: in force on 20 December 1972. -/
theorem from_date : inForce inForceFrom = true := by decide

/-- Art. 4: the OJ publication of 31 December 1972. -/
def publication : Date := ⟨1972, 12, 31⟩

/-- Art. 4: the Regulation entered into force eleven days before its publication in the
    Official Journal, as its fixed date provides. -/
theorem in_force_before_publication : inForceFrom.toDays < publication.toDays := by decide

end EuLaw.Trade.SwissAgreement1972
