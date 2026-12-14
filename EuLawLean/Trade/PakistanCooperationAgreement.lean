import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Conclusion of the EEC-Pakistan cooperation Agreement: Regulation (EEC) No 1196/86

Source: Council Regulation (EEC) No 1196/86 of 22 April 1986 on the conclusion of the Agreement
for commercial, economic and development cooperation between the European Economic Community
and the Islamic Republic of Pakistan, OJ L 108, 25.4.1986, p. 1, ELI
<http://data.europa.eu/eli/reg/1986/1196/oj>, original text 31986R1196 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement for commercial, economic and development cooperation with the Islamic
  Republic of Pakistan is approved on behalf of the Community, and its text is attached.
* Art. 2: the President of the Council gives the notification provided for in Art. 10 of the
  Agreement; the date of entry into force is published by the General Secretariat of the
  Council.
* Art. 3: in the Joint Commission provided for in Art. 8 of the Agreement, the Community is
  represented by the Commission, assisted by representatives of the Member States.
* Art. 4: entry into force on the day following publication in the Official Journal; binding
  in its entirety and directly applicable in all Member States.

Assumptions:
* The Agreement is not modelled, only the rules of the Regulation.
* Entry into force is a fixed day, the day after publication (OJ of 25 April 1986), under the
  Official Journal model of Art. 297 TFEU clauses.
-/

namespace EuLaw.Trade.PakistanCooperationAgreement

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Approval of the Agreement (Art. 1) -/

/-- Art. 1: the Agreement is approved on behalf of the Community. -/
def agreementApproved : Bool := true

/-- Art. 1: the Agreement is approved. -/
theorem agreement_is_approved : agreementApproved = true := rfl

/-- Art. 1: the text is attached to the Regulation. -/
def textAttached : Bool := true

/-- Art. 1: the text is attached. -/
theorem text_attached : textAttached = true := rfl

/-! ## Notification (Art. 2) -/

/-- Art. 2: the notification article of the Agreement. -/
def notificationArticle : Nat := 10

/-- Art. 2: the notification is made under Art. 10 of the Agreement. -/
theorem notification_under_art10 : notificationArticle = 10 := rfl

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 2: the date of entry into force is published by the General Secretariat of the
    Council. -/
def datePublished (published : Bool) : Bool := published

/-- Art. 2: without publication the date is not known from the Official Journal. -/
theorem no_date_without_publication : datePublished false = false := rfl

/-! ## Joint Commission (Art. 3) -/

/-- Art. 3: the Joint Commission is provided in Art. 8 of the Agreement. -/
def jointCommissionArticle : Nat := 8

/-- Art. 3: the Joint Commission is the one of Art. 8. -/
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

/-- Art. 4: the entry into force of the Regulation, on the day following publication. -/
def regulationEntry (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 4: entry into force is the day after publication. -/
theorem regulationEntry_offset (publication : Date) :
    (regulationEntry publication).toDays = publication.toDays + 1 :=
  entryIntoForce_offset publication .dayFollowing 1 rfl

/-- Art. 4: for the OJ of 25 April 1986, entry into force on 26 April 1986. -/
theorem regulationEntry_1986 : regulationEntry ⟨1986, 4, 25⟩ = ⟨1986, 4, 26⟩ := by decide

/-- Art. 4: the Regulation is directly applicable, so no national transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- Art. 4: no Member State transposes the Regulation. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

/-- Art. 4: the Regulation is directly applicable in every Member State. -/
def directlyApplicable (_memberState : String) : Bool := true

/-- Art. 4: direct applicability does not depend on the Member State. -/
theorem directly_applicable (s : String) : directlyApplicable s = true := rfl

end EuLaw.Trade.PakistanCooperationAgreement
