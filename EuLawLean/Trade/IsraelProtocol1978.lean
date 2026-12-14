import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Additional Protocol to the EEC-Israel Agreement and Financial Protocol: Regulation (EEC) No
2217/78

Source: Council Regulation (EEC) No 2217/78 of 26 September 1978 concerning the conclusion of the
Additional Protocol to the Agreement between the European Economic Community and the State of
Israel, and of the Protocol relating to financial cooperation, OJ L 270, 27.9.1978, p. 1, ELI
<http://data.europa.eu/eli/reg/1978/2217/oj>, original text 31978R2217 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Additional Protocol and the Protocol relating to financial cooperation are
  approved on behalf of the Community, and their texts are annexed.
* Art. 2: the President of the Council gives the notification provided for in Art. 16 of the
  Additional Protocol and Art. 13 of the Financial Protocol; the dates of entry into force are
  published by the General Secretariat of the Council.
* Art. 3: entry into force on the day following publication in the Official Journal; binding in
  its entirety and directly applicable in all Member States.

Assumption: the protocols are not modelled; entry into force is the day after publication
(OJ of 27 September 1978), so 28 September 1978. The article list of CELLAR also numbers the
annexed protocols, which are outside the model.
-/

namespace EuLaw.Trade.IsraelProtocol1978

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Approval of the protocols (Art. 1) -/

/-- Art. 1: the two approved instruments. -/
inductive Instrument where
  /-- The Additional Protocol. -/
  | additionalProtocol
  /-- The Protocol relating to financial cooperation. -/
  | financialProtocol
  deriving DecidableEq, Repr

/-- Art. 1: the two instruments approved. -/
def instruments : List Instrument := [.additionalProtocol, .financialProtocol]

/-- Art. 1: two instruments are approved. -/
theorem instruments_count : instruments.length = 2 := rfl

/-- Art. 1: the Financial Protocol is among them. -/
theorem financial_approved : Instrument.financialProtocol ∈ instruments := by decide

/-- Art. 1: the texts are annexed. -/
def textsAnnexed : Bool := true

/-- Art. 1: the texts are annexed. -/
theorem texts_are_annexed : textsAnnexed = true := rfl

/-! ## Notification (Art. 2) -/

/-- Art. 2: the notification articles of the two protocols. -/
def notificationArticles : List Nat := [16, 13]

/-- Art. 2: two notifications are made. -/
theorem notifications_count : notificationArticles.length = 2 := rfl

/-- Art. 2: the Additional Protocol provides for Art. 16. -/
theorem additional_protocol_notification : 16 ∈ notificationArticles := by decide

/-- Art. 2: the Financial Protocol provides for Art. 13. -/
theorem financial_protocol_notification : 13 ∈ notificationArticles := by decide

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 2: the dates of entry into force are published by the General Secretariat of the
    Council. -/
def datesPublished (published : Bool) : Bool := published

/-! ## Entry into force (Art. 3) -/

/-- Art. 3: entry into force on the day following publication, under the Official Journal
    model. -/
def regulationEntry (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 3: entry into force is exactly one day after publication. -/
theorem regulationEntry_offset (publication : Date) :
    (regulationEntry publication).toDays = publication.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .dayFollowing 1 rfl

/-- Art. 3: for the OJ of 27 September 1978, entry into force on 28 September 1978. -/
theorem regulationEntry_1978 : regulationEntry ⟨1978, 9, 27⟩ = ⟨1978, 9, 28⟩ := by decide

/-- Art. 3: the Regulation is directly applicable, so no national transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- Art. 3: no Member State transposes the Regulation. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Trade.IsraelProtocol1978
