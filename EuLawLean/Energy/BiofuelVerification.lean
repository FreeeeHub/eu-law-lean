import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Verification of the sustainability and greenhouse gas criteria of biofuels: Implementing
Regulation (EU) 2022/996

Source: Commission Implementing Regulation (EU) 2022/996 of 14 June 2022 on rules to verify
sustainability and greenhouse gas emissions saving criteria and low indirect land-use change-risk
criteria for biofuels, bioliquids, biomass fuels, renewable liquid and gaseous fuels of
non-biological origin and recycled carbon fuels, OJ L 168, 27.6.2022, p. 1, ELI
<http://data.europa.eu/eli/reg_impl/2022/996/oj>, consolidated text 02022R0996-20250224,
retrieved from CELLAR.

This is a partial contribution covering the scheme governance, the audit and certification
requirements, the traceability and the mass balance, the GHG methodology references, the low
ILUC-risk requirements and the final provisions; the detailed audit requirements and the
Annexes are left out.

Checked figures and rules:
* Art. 1: implementing rules for the verification of the sustainability and GHG criteria.
* Art. 2: definitions, including the voluntary scheme.
* Art. 3: governance structure with legal and technical capacity, impartiality.
* Art. 4: a system to deal with non-conformities.
* Art. 5: internal monitoring, complaints procedure and documentation management.
* Art. 6: publication of information by voluntary schemes.
* Art. 10: an initial audit successfully passed before participation.
* Art. 11: certification bodies accredited to EN ISO/IEC 17065, applying from 1 January 2027.
* Art. 18: traceability and the Union database.
* Art. 19: mass balance rules, conserving sustainability and GHG characteristics.
* Art. 20: the GHG methodology of Art. 31 of Directive 2018/2001.
* Art. 21: specific rules for waste and residues applied only if the raw material qualifies.
* Art. 22: specific rules for recycled carbon fuels and renewable fuels of non-biological
  origin.
* Art. 23: specific rules for co-processing.
* Art. 26: production on unused, abandoned or severely degraded land.
* Art. 27: additional biomass from yield increase measures.
* Art. 28: entry into force on the third day following publication, application 18 months after
  it, Art. 11(1) applying from 1 January 2027.

Not covered: Arts. 7 to 9, 12 to 17, 24 and 25, and the Annexes.

Assumptions: quantities are inputs; the mass balance is modelled by conservation of quantities.
-/

namespace EuLaw.Energy.BiofuelVerification

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Schemes and governance (Arts. 1 to 6) -/

/-- Art. 3: a scheme is impartial. -/
def impartial (impartialityRequired : Bool) : Bool := impartialityRequired

/-- Art. 3: impartiality is required. -/
theorem impartiality_required : impartial true = true := rfl

/-- Art. 4: a non-conformity is addressed. -/
def nonConformityAddressed (systemInPlace : Bool) : Bool := systemInPlace

/-- Art. 4: without a system no non-conformity is addressed. -/
theorem no_system_no_address : nonConformityAddressed false = false := rfl

/-- Art. 5: a complaints procedure exists. -/
def complaintsProcedure (_exists : Bool) : Bool := true

/-- Art. 6: information is publicly and freely available. -/
def publicInfo (free : Bool) : Bool := free

/-- Art. 6: only free information is publicly available. -/
theorem not_free_not_public : publicInfo false = false := rfl

/-! ## Audits and certification bodies (Arts. 10 and 11) -/

/-- Art. 10: participation requires a successful initial audit. -/
def mayParticipate (initialAuditPassed : Bool) : Bool := initialAuditPassed

/-- Art. 10: without the initial audit no participation. -/
theorem no_participation_without_audit : mayParticipate false = false := rfl

/-- Art. 11: certification bodies are accredited to EN ISO/IEC 17065. -/
def accredited (standard : String) : Bool := standard == "EN ISO/IEC 17065"

/-- Art. 11: that standard is accepted. -/
theorem standard_accepted : accredited "EN ISO/IEC 17065" = true := rfl

/-- Art. 11: another standard is not. -/
theorem other_standard_refused : accredited "ISO 9001" = false := rfl

/-- Art. 28: Art. 11(1) applies from 1 January 2027. -/
def accreditationDate : Date := ⟨2027, 1, 1⟩

/-- Art. 11(1): the date is in the future of the entry into force of 2022. -/
theorem accreditation_after_2022 : (⟨2022, 6, 27⟩ : Date).toDays < accreditationDate.toDays := by
  decide

/-! ## Traceability and mass balance (Arts. 18 and 19) -/

/-- Art. 18: characteristics are recorded in the Union database. -/
def recordedInDatabase (_characteristic : String) : Bool := true

/-- Art. 19: a mass balance conserves quantities, the output never exceeding the input. -/
def massBalanceOk (input output : Nat) : Bool := decide (output ≤ input)

/-- Art. 19: no sustainability characteristic is created out of nothing. -/
theorem no_creation (i : Nat) : massBalanceOk i (i + 1) = false := by
  unfold massBalanceOk
  simp

/-- Art. 19: an output equal to the input is balanced. -/
theorem balanced (i : Nat) : massBalanceOk i i = true := by
  unfold massBalanceOk
  simp

/-- Art. 19: mixing is allowed in the same container or facility, modelled by the conservation
    rule only. -/
def inMixtureThereforeBalanced (input output : Nat) : Bool := massBalanceOk input output

/-! ## GHG methodology (Arts. 20 to 23) -/

/-- Art. 20: the GHG emissions are calculated under Art. 31 of Directive 2018/2001. -/
def ghgMethodology : String := "Article 31 of Directive (EU) 2018/2001"

/-- Art. 20: the methodology is the one of Art. 31. -/
theorem methodology_art31 : ghgMethodology = "Article 31 of Directive (EU) 2018/2001" := rfl

/-- Art. 21: waste and residue rules apply only if the raw material qualifies. -/
def wasteRulesApply (qualifies : Bool) : Bool := qualifies

/-- Art. 21: otherwise they do not. -/
theorem waste_rules_conditional : wasteRulesApply false = false := rfl

/-- Art. 22: recycled carbon fuels and RFNBO follow their own methodology. -/
def rcfRfnbo (_rule : String) : Bool := true

/-- Art. 23: co-processing follows delegated act methodologies. -/
def coProcessing (_methodology : String) : Bool := true

/-! ## Low ILUC-risk (Arts. 26 and 27) -/

/-- Art. 26: unused land is uncultivated for a number of years, as in Delegated Regulation
    2019/807. -/
def unusedYears : Nat := 5

/-- Art. 26: five years suffice. -/
def unused (years : Nat) : Bool := decide (unusedYears ≤ years)

/-- Art. 26: five years are unused land. -/
theorem five_unused : unused 5 = true := by decide

/-- Art. 26: four are not. -/
theorem four_not_unused : unused 4 = false := by decide

/-- Art. 27: additional biomass is the additional amount in a clearly defined area. -/
def additionalBiomass (base additional : Nat) : Nat := additional - base

/-- Art. 27: no addition gives no additional biomass. -/
theorem no_additional (b : Nat) : additionalBiomass b b = 0 := by
  unfold additionalBiomass
  simp

/-- Art. 27: more production gives additional biomass. -/
theorem some_additional : additionalBiomass 100 130 = 30 := rfl

/-! ## Entry into force (Art. 28) -/

/-- Art. 28: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 28: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

/-- Art. 28: application 18 months after entry into force. -/
def applicationMonths : Nat := 18

/-- Art. 28: the first application day, in months after the entry into force date. -/
theorem application_after_entry : 0 < applicationMonths := by decide

end EuLaw.Energy.BiofuelVerification
