import EuLawLean.Time.Calendar

/-!
# Orphan medicinal products: Commission Regulation (EC) No 847/2000

Source: Commission Regulation (EC) No 847/2000 of 27 April 2000 laying down the provisions for
implementation of the criteria for designation of a medicinal product as an orphan medicinal
product and definitions of the concepts 'similar medicinal product' and 'clinical superiority',
OJ L 103, 28.4.2000, p. 5, ELI <http://data.europa.eu/eli/reg/2000/847/oj>, consolidated
version 02000R0847-20180619 (as amended by Regulation 2018/781), retrieved from CELLAR.

Checked figures and rules:
* Art. 2(1): prevalence of not more than five in 10 000 persons in the Community, with
  documentary requirements.
* Art. 2(2): the return-on-investment route, with development, production and revenue data.
* Art. 2(3): in both routes, no satisfactory method of diagnosis, prevention or treatment, or
  significant benefit.
* Art. 2(4): designation before the marketing authorisation application, or for a new
  indication with a separate authorisation; several sponsors for the same product and disease.
* Art. 3(2): significant benefit is a clinically relevant advantage or a major contribution to
  patient care.
* Art. 3(3)(b): a similar medicinal product has a similar active substance and the same
  therapeutic indication.
* Art. 3(3)(c): a similar active substance is identical, or has the same principal molecular
  structural features and acts by the same mechanism; for advanced therapy medicinal products,
  biological and functional characteristics are used.
* Art. 3(3)(d): clinically superior means greater efficacy, greater safety in a substantial
  part of the population, or in exceptional cases a major contribution to diagnosis or patient
  care.
* Art. 4: entry into force on the day following adoption and application from that day.

Assumptions:
- Prevalence is modelled as an exact count over a population.
- The structural and functional comparisons are Boolean inputs.

Not modelled: the documentary requirements of Art. 2(1) and (2) and the detailed similarity
rules for chemical, biological, advanced therapy and radiopharmaceutical products beyond their
decision structure.
-/

namespace EuLaw.Health.OrphanMedicinalProducts

open EuLaw.Time

/-! ## Prevalence (Art. 2(1)) -/

/-- Art. 2(1): not more than 5 in 10 000, as an exact count over a population. -/
def meetsPrevalence (affected population : Nat) : Bool :=
  decide (affected * 10000 ≤ 5 * population)

/-- Art. 2(1): exactly 5 in 10 000 (50 in 100 000) meets the criterion. -/
theorem exactly_five : meetsPrevalence 50 100000 = true := by decide

/-- Art. 2(1): 5.1 in 10 000 (51 in 100 000) does not. -/
theorem above_five : meetsPrevalence 51 100000 = false := by decide

/-- Art. 2(1): the same ratio in a larger population, 500 in 1 000 000. -/
theorem scaled : meetsPrevalence 500 1000000 = true := by decide

/-- Art. 2(1): the threshold is monotone, more affected persons never help. -/
theorem prevalence_mono {a b p : Nat} (h : a ≤ b) : meetsPrevalence b p = true → meetsPrevalence a p = true := by
  unfold meetsPrevalence
  intro hb
  have hb' : b * 10000 ≤ 5 * p := of_decide_eq_true hb
  have : a * 10000 ≤ 5 * p := Nat.le_trans (Nat.mul_le_mul_right 10000 h) hb'
  simp [this]

/-! ## Designation (Arts. 2 and 3) -/

/-- Art. 2(3): no satisfactory method, or significant benefit. -/
def designationCondition (noSatisfactoryMethod significantBenefit : Bool) : Bool :=
  noSatisfactoryMethod || significantBenefit

/-- Art. 2(3): without either, no designation. -/
theorem no_condition_no_designation : designationCondition false false = false := rfl

/-- Art. 3(2): significant benefit is a clinically relevant advantage or a major contribution
    to patient care. -/
def significantBenefit (clinicalAdvantage majorContribution : Bool) : Bool :=
  clinicalAdvantage || majorContribution

/-- Art. 3(2): a major contribution alone is a significant benefit. -/
theorem major_contribution_benefit : significantBenefit false true = true := rfl

/-- Art. 2(4)(a): an application is possible before the marketing authorisation or for a new
    indication of an authorised product. -/
def mayApply (beforeMarketingAuthorisation newIndication : Bool) : Bool :=
  beforeMarketingAuthorisation || newIndication

/-- Art. 2(4)(a): no application after authorisation without a new indication. -/
theorem no_late_application : mayApply false false = false := rfl

/-- Art. 3(3)(b): a similar medicinal product has a similar active substance for the same
    indication. -/
def similarMedicinalProduct (similarActiveSubstance sameIndication : Bool) : Bool :=
  similarActiveSubstance && sameIndication

/-- Art. 3(3)(b): another indication makes a product non-similar. -/
theorem different_indication_not_similar (s : Bool) :
    similarMedicinalProduct s false = false := by
  cases s <;> rfl

/-- Art. 3(3)(c): a similar active substance is identical, or shares the principal features
    and the mechanism. -/
def similarActiveSubstance (identical samePrincipalFeatures sameMechanism : Bool) : Bool :=
  identical || (samePrincipalFeatures && sameMechanism)

/-- Art. 3(3)(c): an identical substance is similar. -/
theorem identical_is_similar (f m : Bool) : similarActiveSubstance true f m = true := by
  simp [similarActiveSubstance]

/-- Art. 3(3)(c): a different mechanism makes a non-identical substance non-similar. -/
theorem different_mechanism_not_similar (f : Bool) :
    similarActiveSubstance false f false = false := by
  simp [similarActiveSubstance]

/-- Art. 3(3)(d): clinical superiority is greater efficacy, greater safety, or an exceptional
    major contribution. -/
def clinicallySuperior (greaterEfficacy greaterSafety majorContribution exceptional : Bool) :
    Bool :=
  greaterEfficacy || greaterSafety || (exceptional && majorContribution)

/-- Art. 3(3)(d): a major contribution counts only in exceptional cases. -/
theorem major_contribution_exceptional :
    clinicallySuperior false false true false = false := rfl

/-- Art. 3(3)(d): a major contribution in an exceptional case counts. -/
theorem major_contribution_in_exceptional :
    clinicallySuperior false false true true = true := rfl

/-- Art. 3(3)(d): greater efficacy always counts. -/
theorem efficacy_superior (s m e : Bool) : clinicallySuperior true s m e = true := by
  simp [clinicallySuperior]

end EuLaw.Health.OrphanMedicinalProducts
