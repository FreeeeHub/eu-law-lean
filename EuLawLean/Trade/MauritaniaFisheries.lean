import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Fishing off Mauritania: Regulation (EEC) No 4143/87

Source: Council Regulation (EEC) No 4143/87 of 14 December 1987 concerning the conclusion of the
Agreement between the European Economic Community and the Islamic Republic of Mauritania on
fishing off the coast of Mauritania and adopting provisions for its application,
OJ L 388, 31.12.1987, p. 1, ELI <http://data.europa.eu/eli/reg/1987/4143/oj>, original text
31987R4143 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement on fishing off Mauritania is approved on behalf of the Community, and its
  text is annexed.
* Art. 2: to take into account the interests of the Canary Islands, the Agreement and, to the
  extent necessary, the common fisheries policy provisions on conservation and management also
  apply to vessels sailing under the Spanish flag and permanently recorded in the local
  registers (registros de base) of the Canary Islands, as defined in Note 6 of Annex I of
  Regulation 570/86.
* Art. 3: the President of the Council designates the persons empowered to sign the Agreement in
  order to bind the Community.
* Art. 4: entry into force on the third day following publication; binding in its entirety and
  directly applicable in all Member States.

Assumptions:
* The Agreement is not modelled, only the rules of the Regulation.
* The Canary Island conditions of Note 6 are summarised by three Boolean inputs.
-/

namespace EuLaw.Trade.MauritaniaFisheries

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Approval (Art. 1) -/

/-- Art. 1: the Agreement is approved on behalf of the Community. -/
def agreementApproved : Bool := true

/-- Art. 1: the text is annexed. -/
def textAnnexed : Bool := true

/-- Art. 1: the text is annexed. -/
theorem text_annexed : textAnnexed = true := rfl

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

/-- Art. 2: the conservation provisions apply only to the extent necessary. -/
def conservationApplies (necessaryForImplementation : Bool) : Bool :=
  necessaryForImplementation

/-- Art. 2: no conservation provision beyond what implementation requires. -/
theorem conservation_only_when_necessary : conservationApplies false = false := rfl

/-! ## Signature (Art. 3) -/

/-- Art. 3: only the persons designated by the President of the Council sign for the
    Community. -/
def maySign (designated : Bool) : Bool := designated

/-- Art. 3: without designation no one signs. -/
theorem no_signature_without_designation : maySign false = false := rfl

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

end EuLaw.Trade.MauritaniaFisheries
