import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Amendment of the EEC-Guinea Bissau fisheries Agreement: Regulation (EEC) No 707/83

Source: Council Regulation (EEC) No 707/83 of 28 March 1983 on the conclusion of the Agreement
between the European Economic Community and the Government of the Republic of Guinea Bissau on
fishing off the coast of Guinea Bissau, OJ L 84, 30.3.1983, p. 1, ELI
<http://data.europa.eu/eli/reg/1983/707/oj>, original text 31983R0707 (never consolidated),
retrieved from CELLAR.

The Regulation approves the Agreement amending the 1980 fisheries Agreement, with a Protocol
and Annex replacing the earlier ones.

Checked figures and rules:
* Art. 1: the amending Agreement is approved on behalf of the Community, and its text is
  attached to the Regulation.
* Art. 2: the President of the Council gives the notification provided for in Art. 2 of the
  Agreement.
* Art. 3: entry into force on the third day following publication in the Official Journal;
  binding in its entirety and directly applicable in all Member States.
* Protocol Art. 1: the Protocol covers three years from its entry into force in 1983; the
  limits are 7500 GRT of bottom trawlers (annual average not exceeding 3500 GRT), 25 freezer
  tuna vessels (900 GRT on average) and 25 wet pole-and-line tuna vessels (130 GRT on average).
* Protocol Art. 2: compensation of 4275000 ECU for the whole period, 1425000 ECU per year.
* Protocol Art. 4: the compensation is mobilised in three equal annual instalments.

* Protocol Arts. 4 to 7 (CELLAR's article list numbers them Arts. 4 to 7): the instalments and
  the account, the scientific contribution of at most 250 000 ECU, suspension on non-payment and
  entry into force on mutual notification.
-/

namespace EuLaw.Trade.GuineaBissauAmendment

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## The Regulation (Arts. 1 to 3) -/

/-- Art. 1: the amending Agreement is approved. -/
def agreementApproved : Bool := true

/-- Art. 1: the Agreement is approved. -/
theorem agreement_is_approved : agreementApproved = true := rfl

/-- Art. 1: the text is attached to the Regulation. -/
def textAttached : Bool := true

/-- Art. 1: the text is attached. -/
theorem text_attached : textAttached = true := rfl

/-- Art. 2: the notification article of the Agreement. -/
def notificationArticle : Nat := 2

/-- Art. 2: the notification is made under Art. 2 of the Agreement. -/
theorem notification_under_art2 : notificationArticle = 2 := rfl

/-- Art. 2: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 2: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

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

/-- Art. 3: the Regulation is directly applicable in every Member State. -/
def directlyApplicable (_memberState : String) : Bool := true

/-- Art. 3: direct applicability does not depend on the Member State. -/
theorem directly_applicable (s : String) : directlyApplicable s = true := rfl

/-! ## Figures of the annexed Protocol -/

/-- Protocol Art. 1: the Protocol covers three years. -/
def protocolYears : Nat := 3

/-- Protocol Art. 1: the fishing limits, in GRT and numbers of vessels. -/
structure VesselLimits where
  /-- Bottom trawlers, in GRT. -/
  bottomTrawlerGRT : Nat
  /-- Freezer tuna vessels. -/
  freezerTunaVessels : Nat
  /-- Average GRT of a freezer tuna vessel. -/
  freezerTunaGRTEach : Nat
  /-- Wet pole-and-line tuna vessels. -/
  poleAndLineVessels : Nat
  /-- Average GRT of a pole-and-line tuna vessel. -/
  poleAndLineGRTEach : Nat
  deriving DecidableEq, Repr

/-- Protocol Art. 1: the limits as adopted. -/
def protocolLimits : VesselLimits :=
  ⟨7500, 25, 900, 25, 130⟩

/-- Protocol Art. 1: the annual average tonnage of bottom trawlers. -/
def bottomTrawlerAverage : Nat := 3500

/-- Protocol Art. 1: the annual average stays within the total limit. -/
theorem average_within_limit : bottomTrawlerAverage ≤ protocolLimits.bottomTrawlerGRT := by
  decide

/-- Protocol Art. 1: the total tonnage of the tuna vessels. -/
def tunaGRT (v : VesselLimits) : Nat :=
  v.freezerTunaVessels * v.freezerTunaGRTEach + v.poleAndLineVessels * v.poleAndLineGRTEach

/-- Protocol Art. 1: the tuna tonnage is 25750 GRT. -/
theorem tuna_grt : tunaGRT protocolLimits = 25750 := by decide

/-- Protocol Art. 2: the compensation per year, in ECU. -/
def yearlyCompensation : Nat := 1425000

/-- Protocol Art. 2: the total compensation, in ECU. -/
def totalCompensation : Nat := 4275000

/-- Protocol Art. 2: the total is three yearly amounts. -/
theorem total_eq_yearly : yearlyCompensation * protocolYears = totalCompensation := by
  decide

/-- Protocol Art. 4: the number of annual instalments. -/
def instalments : Nat := 3

/-- Protocol Art. 4: the amount of each instalment. -/
def instalmentAmount : Nat := totalCompensation / instalments

/-- Protocol Art. 4: the instalments cover the total compensation. -/
theorem instalments_cover_total : instalmentAmount * instalments = totalCompensation := by
  decide

/-- Protocol Art. 4: each instalment equals a yearly compensation. -/
theorem instalment_eq_yearly : instalmentAmount = yearlyCompensation := by decide

/-! ## The annexed Protocol, Arts. 4 to 7 (CELLAR's Arts. 4 to 7) -/

/-- Protocol Art. 4(1): three equal annual instalments. -/
def instalment : Nat := totalCompensation / 3

/-- Protocol Art. 4(1) with Art. 2(1): each instalment is the yearly amount of 1 425 000 ECU,
    and three instalments make the whole compensation exactly. -/
theorem instalments_exact : instalment = 1425000 ∧ 3 * instalment = totalCompensation := by decide

/-- Protocol Art. 4(2): payment into an account with a financial institution chosen by the
    Government of Guinea Bissau. -/
def paymentValid (accountChosenByGuineaBissau : Bool) : Bool := accountChosenByGuineaBissau

/-- Protocol Art. 5: the Community contributes at most 250 000 ECU to a scientific programme. -/
def scientificCap : Nat := 250000

def scientificContributionValid (amount : Nat) : Bool := decide (amount ≤ scientificCap)

theorem scientific_cap_exact :
    scientificContributionValid 250000 = true ∧ scientificContributionValid 250001 = false := by
  decide

/-- Protocol Art. 6: if the Community fails to make the payments, the fisheries Agreement is
    suspended. -/
def agreementSuspended (paymentsMade : Bool) : Bool := !paymentsMade

theorem suspended_on_default : agreementSuspended false = true := rfl

/-- Protocol Art. 7 (and Art. 2 of the amending Agreement): entry into force on the date the
    Parties notify each other of the completion of their procedures, that is the later of the two
    notifications. -/
def protocolInForce (communityNotified guineaBissauNotified : Option Date) : Option Date :=
  match communityNotified, guineaBissauNotified with
  | some a, some b => some (if a ≤ b then b else a)
  | _, _ => none

/-- Protocol Art. 7: one notification alone does not bring the Protocol into force. -/
theorem one_notification_not_enough (d : Date) : protocolInForce (some d) none = none := rfl

end EuLaw.Trade.GuineaBissauAmendment
