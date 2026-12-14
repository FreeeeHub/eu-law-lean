import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Conclusion of the EEC-Gambia fisheries Agreement: Regulation (EEC) No 1580/87

Source: Council Regulation (EEC) No 1580/87 of 2 June 1987 concerning the conclusion of the
Agreement between the European Economic Community and the Government of the Republic of the
Gambia on fishing off the Gambia and adopting provisions for its application,
OJ L 146, 6.6.1987, p. 1, ELI <http://data.europa.eu/eli/reg/1987/1580/oj>, original text
31987R1580 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the fisheries Agreement with the Government of the Republic of the Gambia is approved
  on behalf of the Community, and its text is annexed.
* Art. 2: to take into account the interests of the Canary Islands, the Agreement, and the
  common fisheries policy conservation and management provisions to the extent required, also
  apply to vessels sailing under the Spanish flag and permanently recorded in the local
  registers (registros de base) of the Canary Islands, under the conditions of Note 6 of
  Annex I of Regulation 570/86.
* Art. 3: the President of the Council gives the notification provided for in Art. 17 of the
  Agreement.
* Art. 4: entry into force on the third day following publication; binding in its entirety and
  directly applicable in all Member States.

Assumptions:
* The Agreement and its Annex are not modelled, only the rules of the Regulation.
* The Canary Island conditions of Note 6 are summarised by three Boolean inputs.
* The day of publication does not count in the three-day period, as under Regulation 1182/71.
-/

namespace EuLaw.Trade.GambiaFisheries

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Approval of the Agreement (Art. 1) -/

/-- Art. 1: the Agreement is approved on behalf of the Community. -/
def agreementApproved : Bool := true

/-- Art. 1: the text is annexed. -/
def textAnnexed : Bool := true

/-- Art. 1: the text is annexed. -/
theorem text_is_annexed : textAnnexed = true := rfl

/-! ## Canary Islands vessels (Art. 2) -/

/-- Art. 2: a vessel is covered when it sails under the Spanish flag and is permanently
    recorded in a local register of the Canary Islands, subject to Note 6 of Annex I of
    Regulation 570/86. -/
def canaryVesselCovered (spanishFlag permanentlyInLocalRegister note6Conditions : Bool) : Bool :=
  spanishFlag && permanentlyInLocalRegister && note6Conditions

/-- Art. 2: a Spanish vessel permanently registered in the Canaries, meeting Note 6, is
    covered. -/
theorem canary_vessel_covered : canaryVesselCovered true true true = true := rfl

/-- Art. 2: without permanent registration in the local register, the vessel is not covered. -/
theorem no_register_not_covered (s : Bool) (n : Bool) :
    canaryVesselCovered s false n = false := by
  cases s <;> cases n <;> rfl

/-- Art. 2: a non-Spanish vessel is not covered. -/
theorem non_spanish_not_covered (p : Bool) (n : Bool) :
    canaryVesselCovered false p n = false := by
  cases p <;> cases n <;> rfl

/-- Art. 2: without the Note 6 conditions the vessel is not covered. -/
theorem note6_required (s : Bool) (p : Bool) :
    canaryVesselCovered s p false = false := by
  cases s <;> cases p <;> rfl

/-- Art. 2: the conservation and management provisions apply only to the extent required for
    implementation of the Agreement. -/
def conservationApplies (requiredForImplementation : Bool) : Bool :=
  requiredForImplementation

/-- Art. 2: no conservation provision applies beyond what implementation requires. -/
theorem conservation_only_when_required : conservationApplies false = false := rfl

/-! ## Notification (Art. 3) -/

/-- Art. 3: the notification article of the Agreement. -/
def notificationArticle : Nat := 17

/-- Art. 3: the notification is made under Art. 17 of the Agreement. -/
theorem notification_under_art17 : notificationArticle = 17 := rfl

/-- Art. 3: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 3: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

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

end EuLaw.Trade.GambiaFisheries
