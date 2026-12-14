import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Conclusion of the EEC-Cape Verde fisheries Agreement: Regulation (EEC) No 2321/90

Source: Council Regulation (EEC) No 2321/90 of 24 July 1990 on the conclusion of the Agreement
between the European Economic Community and the Republic of Cape Verde on fishing off Cape
Verde, OJ L 212, 9.8.1990, p. 1, ELI <http://data.europa.eu/eli/reg/1990/2321/oj>, original text
31990R2321 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the fisheries Agreement with the Republic of Cape Verde is approved on behalf of the
  Community, and its text is attached.
* Art. 2: to take into account the interests of the Canary Islands, the Agreement and, in so far
  as necessary, the common fisheries policy provisions on conservation and management also
  apply to vessels sailing under the Spanish flag and permanently recorded in the local
  registers (registros de base) of the Canary Islands, under Note 6 of Annex I of Regulation
  1135/88 as amended by Regulation 3902/89.
* Art. 3: the President of the Council gives the notification provided for in Art. 14 of the
  Agreement, and the date of entry into force is published by the General Secretariat of the
  Council.
* Art. 4: entry into force on the third day following publication; binding in its entirety and
  directly applicable in all Member States.

Assumptions:
* The Agreement and its Annex are not modelled, only the rules of the Regulation.
* The Canary Island conditions of Note 6 are summarised by three Boolean inputs.
* The day of publication does not count in the three-day period, as under Regulation 1182/71.
-/

namespace EuLaw.Trade.CapeVerdeFisheries

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Approval of the Agreement (Art. 1) -/

/-- Art. 1: the Agreement is approved on behalf of the Community. -/
def agreementApproved : Bool := true

/-- Art. 1: the text is attached. -/
def textAttached : Bool := true

/-- Art. 1: the text is attached. -/
theorem text_attached : textAttached = true := rfl

/-! ## Canary Islands vessels (Art. 2) -/

/-- Art. 2: a vessel is covered when it sails under the Spanish flag and is permanently
    recorded in a local register of the Canary Islands, subject to Note 6 of Annex I of
    Regulation 1135/88. -/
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

/-- Art. 2: the conservation provisions apply only in so far as necessary for application of
    the Agreement. -/
def conservationApplies (necessaryForApplication : Bool) : Bool :=
  necessaryForApplication

/-- Art. 2: no conservation provision applies beyond what application requires. -/
theorem conservation_only_when_necessary : conservationApplies false = false := rfl

/-! ## Notification (Art. 3) -/

/-- Art. 3: the notification article of the Agreement. -/
def notificationArticle : Nat := 14

/-- Art. 3: the notification is made under Art. 14 of the Agreement. -/
theorem notification_under_art14 : notificationArticle = 14 := rfl

/-- Art. 3: the notification is given by the President of the Council. -/
def mayNotify (isCouncilPresident : Bool) : Bool := isCouncilPresident

/-- Art. 3: a person other than the President of the Council does not notify. -/
theorem only_council_president_notifies : mayNotify false = false := rfl

/-- Art. 3: the date of entry into force is published by the General Secretariat of the
    Council. -/
def datePublished (published : Bool) : Bool := published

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

end EuLaw.Trade.CapeVerdeFisheries
