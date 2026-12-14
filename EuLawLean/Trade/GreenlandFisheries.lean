import EuLawLean.Time.Calendar

/-!
# Fisheries Agreement with Greenland: Regulation (EEC) No 223/85

Source: Council Regulation (EEC) No 223/85 of 29 January 1985 on the conclusion of the Agreement
on fisheries between the European Economic Community, on the one hand, and the Government of
Denmark and the local Government of Greenland, on the other, OJ L 29, 1.2.1985, p. 8, ELI
<http://data.europa.eu/eli/reg/1985/223/oj>, original text 31985R0223 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement on fisheries with the Government of Denmark and the local Government of
  Greenland is approved on behalf of the Community, and its text is attached.
* Art. 2: the implementation protocols provided for in Art. 2 of the Agreement are approved by
  the procedure of Art. 43 of the Treaty.
* Art. 3: the President of the Council gives the notification provided for in Art. 13 of the
  Agreement.
* Art. 4: the Regulation enters into force on the date of the entry into force of the Treaty
  amending, with regard to Greenland, the Treaties establishing the European Communities.

Assumption: the Agreement is not modelled; the date of entry into force of the Greenland Treaty
is an input, since the Regulation fixes the Regulation's own entry into force by reference to it.
-/

namespace EuLaw.Trade.GreenlandFisheries

open EuLaw.Time

/-! ## Approval of the Agreement and protocols (Arts. 1 and 2) -/

/-- Art. 1: the Agreement is approved on behalf of the Community. -/
def agreementApproved : Bool := true

/-- Art. 1: the text is attached. -/
def textAttached : Bool := true

/-- Art. 1: the text is attached. -/
theorem text_attached : textAttached = true := rfl

/-- Art. 2: the implementation protocols are approved by the procedure of Art. 43 of the Treaty. -/
def protocolsApproved (art43Procedure : Bool) : Bool := art43Procedure

/-- Art. 2: without the Art. 43 procedure the protocols are not approved. -/
theorem no_protocol_without_procedure : protocolsApproved false = false := rfl

/-- Art. 2: the Treaty provision used is Art. 43. -/
def treatyArticle : Nat := 43

/-- Art. 2: the procedure is that of Art. 43. -/
theorem treaty_art43 : treatyArticle = 43 := rfl

/-! ## Notification (Art. 3) -/

/-- Art. 3: the notification article of the Agreement. -/
def notificationArticle : Nat := 13

/-- Art. 3: the notification is made under Art. 13 of the Agreement. -/
theorem notification_under_art13 : notificationArticle = 13 := rfl

/-- Art. 3: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 3: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-! ## Entry into force tied to the Greenland Treaty (Art. 4) -/

/-- Art. 4: the Regulation enters into force on the date of entry into force of the Treaty
    amending the Treaties with regard to Greenland. -/
def inForceFrom (greenlandTreatyEntry : Date) : Date :=
  greenlandTreatyEntry

/-- Art. 4: the Regulation's entry into force is the Treaty's date. -/
theorem same_date (d : Date) : inForceFrom d = d := rfl

/-- Art. 4: before the Treaty, the Regulation is not in force. -/
def inForce (treatyInForce : Bool) : Bool := treatyInForce

/-- Art. 4: without the Treaty the Regulation is not in force. -/
theorem not_in_force_without_treaty : inForce false = false := rfl

/-- Art. 4: the Regulation is in force once the Treaty is. -/
theorem in_force_with_treaty : inForce true = true := rfl

end EuLaw.Trade.GreenlandFisheries
