import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Fisheries off Seychelles: Regulation (EEC) No 1554/85

Source: Council Regulation (EEC) No 1554/85 of 4 June 1985 on the conclusion of the Agreement
between the European Economic Community and the Government of the Republic of Seychelles on
fishing off Seychelles, OJ L 149, 8.6.1985, p. 1, ELI
<http://data.europa.eu/eli/reg/1985/1554/oj>, original text 31985R1554 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement on fishing off Seychelles is approved on behalf of the Community, and
  its text is attached.
* Art. 2: the President of the Council gives the notification provided for in Art. 14 of the
  Agreement; the date of entry into force is published by the General Secretariat of the
  Council.
* Art. 3: entry into force on the third day following publication; binding in its entirety and
  directly applicable in all Member States.

Assumption: the Agreement is not modelled, only the rules of the Regulation.
-/

namespace EuLaw.Trade.SeychellesFisheries

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Approval (Art. 1) -/

/-- Art. 1: the Agreement is approved on behalf of the Community. -/
def agreementApproved : Bool := true

/-- Art. 1: the text is attached. -/
def textAttached : Bool := true

/-- Art. 1: the text is attached. -/
theorem text_attached : textAttached = true := rfl

/-! ## Notification (Art. 2) -/

/-- Art. 2: the notification article of the Agreement. -/
def notificationArticle : Nat := 14

/-- Art. 2: the notification is made under Art. 14 of the Agreement. -/
theorem notification_under_art14 : notificationArticle = 14 := rfl

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 2: the date of entry into force is published by the General Secretariat of the
    Council. -/
def datePublished (published : Bool) : Bool := published

/-! ## Entry into force (Art. 3) -/

/-- Art. 3: the third day following publication. -/
def entryIntoForceDays : Nat := 3

/-- Art. 3: the day of entry into force, under Regulation 1182/71. -/
def entryIntoForce (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days entryIntoForceDays)

/-- Art. 3: entry into force is at least three days after publication. -/
theorem entryIntoForce_ge (hol : List Date) (publication : Date) :
    publication.toDays + 3 ≤ entryIntoForce hol publication := by
  unfold entryIntoForce entryIntoForceDays
  exact days_le_periodEnd hol publication 3

/-- Art. 3: entry into force comes after publication. -/
theorem entry_after_publication (hol : List Date) (publication : Date) :
    publication.toDays < entryIntoForce hol publication := by
  have := entryIntoForce_ge hol publication
  omega

/-- Art. 3: the Regulation is directly applicable, so no national transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- Art. 3: no Member State transposes the Regulation. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Trade.SeychellesFisheries
