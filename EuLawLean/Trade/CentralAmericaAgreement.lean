import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Conclusion of the EEC-Central America Cooperation Agreement: Regulation (EEC) No 2009/86

Source: Council Regulation (EEC) No 2009/86 of 24 June 1986 concerning the conclusion of the
Cooperation Agreement between the European Economic Community, of the one part, and the
countries parties to the General Treaty on Central American Economic Integration (Costa Rica,
El Salvador, Guatemala, Honduras and Nicaragua) and Panama, of the other part,
OJ L 172, 30.6.1986, p. 1, ELI <http://data.europa.eu/eli/reg/1986/2009/oj>, original text
31986R2009 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Cooperation Agreement with the five member countries of the General Treaty on
  Central American Economic Integration and Panama is approved on behalf of the Community, and
  its text is attached.
* Art. 2: the President of the Council gives the notification provided for in Art. 11 of the
  Agreement; the date of entry into force is published by the General Secretariat of the
  Council.
* Art. 3: within the Joint Cooperation Committee provided for in Art. 7 of the Agreement, the
  Community is represented by the Commission, assisted by representatives of the Member States.
* Art. 4: entry into force on the third day following publication in the Official Journal;
  binding in its entirety and directly applicable in all Member States.

Assumptions:
* The Agreement is not modelled, only the rules of the Regulation.
* The six partner countries are a list of names; their number is proved.
* The day of publication does not count in the three-day period, as under Regulation 1182/71.
-/

namespace EuLaw.Trade.CentralAmericaAgreement

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Approval of the Agreement (Art. 1) -/

/-- Art. 1: the partner countries. -/
def partnerCountries : List String :=
  ["Costa Rica", "El Salvador", "Guatemala", "Honduras", "Nicaragua", "Panama"]

/-- Art. 1: six partner countries, five of them parties to the General Treaty and Panama. -/
theorem partner_count : partnerCountries.length = 6 := rfl

/-- Art. 1: Panama is among the partners. -/
theorem panama_partner : "Panama" ∈ partnerCountries := by decide

/-- Art. 1: the Agreement is approved on behalf of the Community. -/
def agreementApproved : Bool := true

/-- Art. 1: the text is attached to the Regulation. -/
def textAttached : Bool := true

/-- Art. 1: the text is attached. -/
theorem text_attached : textAttached = true := rfl

/-! ## Notification (Art. 2) -/

/-- Art. 2: the notification article of the Agreement. -/
def notificationArticle : Nat := 11

/-- Art. 2: the notification is made under Art. 11 of the Agreement. -/
theorem notification_under_art11 : notificationArticle = 11 := rfl

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 2: the date of entry into force is published by the General Secretariat of the
    Council. -/
def datePublished (published : Bool) : Bool := published

/-- Art. 2: without publication the date is not known from the Official Journal. -/
theorem no_date_without_publication : datePublished false = false := rfl

/-! ## Joint Cooperation Committee (Art. 3) -/

/-- Art. 3: the Joint Cooperation Committee is provided in Art. 7 of the Agreement. -/
def jointCommitteeArticle : Nat := 7

/-- Art. 3: the Joint Cooperation Committee is the one of Art. 7. -/
theorem committee_under_art7 : jointCommitteeArticle = 7 := rfl

/-- Art. 3: the representation of the Community in the Joint Cooperation Committee. -/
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

end EuLaw.Trade.CentralAmericaAgreement
