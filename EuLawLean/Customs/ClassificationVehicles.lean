import EuLawLean.Time.Calendar

/-!
# Classification of goods in the Combined Nomenclature: Commission Regulation (EC) No 718/2009

Source: Commission Regulation (EC) No 718/2009 of 4 August 2009 concerning the classification
of certain goods in the Combined Nomenclature, OJ L 205, 7.8.2009, p. 7, ELI
<http://data.europa.eu/eli/reg/2009/718/oj>, original text 32009R0718 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the goods described in the Annex are classified under the CN codes of column 2.
* Art. 2: binding tariff information not in accordance with the Regulation may still be invoked
  for three months under Art. 12(6) of Regulation 2913/92.
* Art. 3: entry into force on the 20th day following publication (OJ, 7 August 2009, so
  27 August 2009).

The Annex classifies two electric vehicles under CN code 8703 10 18, both as motor vehicles
principally designed for the transport of persons, excluding heading 8713 because they are not
specially designed for disabled persons.

Assumptions:
- The Annex table is summarised by the two classifications.
- The age of a binding tariff information is an input in months.

Not modelled: the General Rules of interpretation themselves (in the GIR module).
-/

namespace EuLaw.Customs.ClassificationVehicles

open EuLaw.Time

/-- Art. 1: an entry of the Annex: the goods, the CN code and the reasoning. -/
structure Classification where
  goods : String
  cnCode : String
  reasonedByGIR : Bool
  deriving DecidableEq, Repr

/-- Annex: the two vehicles, both under CN code 8703 10 18. -/
def classifications : List Classification :=
  [⟨"Four-wheeled electric vehicle", "8703 10 18", true⟩,
   ⟨"Three-wheeled electric vehicle", "8703 10 18", true⟩]

/-- Art. 1: two classifications. -/
theorem classifications_length : classifications.length = 2 := rfl

/-- Annex: both vehicles fall under the same CN code. -/
theorem same_cn_code : classifications.all (fun c => c.cnCode == "8703 10 18") = true := by
  decide

/-- Annex: classification under heading 8713 is excluded for a non-disability vehicle. -/
def heading8713Eligible (designedForDisabled : Bool) : Bool :=
  designedForDisabled

/-- Annex: a vehicle not designed for disabled persons is not under heading 8713. -/
theorem not_8713 : heading8713Eligible false = false := rfl

/-- Art. 1: the CN code of a good, as classified. -/
def codeFor (goods : String) : Option String :=
  (classifications.find? (fun c => c.goods == goods)).map Classification.cnCode

/-- Art. 1: the four-wheeled vehicle is under 8703 10 18. -/
theorem code_four_wheels : codeFor "Four-wheeled electric vehicle" = some "8703 10 18" := by
  decide

/-- Art. 2: a binding tariff information contrary to the Regulation may still be invoked for
    three months. -/
def btiTransitionMonths : Nat := 3

/-- Art. 2: whether a prior contrary binding tariff information may be invoked, by its age in
    months and whether it is consistent with the Regulation. -/
def btiInvocable (priorBti : Bool) (monthsSince : Nat) (consistent : Bool) : Bool :=
  !priorBti || consistent || decide (monthsSince < btiTransitionMonths)

/-- Art. 2: a consistent information is always invocable. -/
theorem consistent_invocable (m : Nat) : btiInvocable true m true = true := by
  simp [btiInvocable]

/-- Art. 2: a contrary information is not invocable after three months. -/
theorem contrary_ends (monthsSince : Nat) (h : 3 ≤ monthsSince) :
    btiInvocable true monthsSince false = false := by
  have h' : ¬ monthsSince < btiTransitionMonths := by
    unfold btiTransitionMonths
    omega
  simp [btiInvocable, h']

/-- Art. 2: a contrary information is invocable within three months. -/
theorem contrary_within : btiInvocable true 2 false = true := by decide

/-- OJ publication on 7 August 2009. -/
def published : Date := ⟨2009, 8, 7⟩

/-- Art. 3: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 3: 27 August 2009. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2009, 8, 27⟩ := by decide

end EuLaw.Customs.ClassificationVehicles
