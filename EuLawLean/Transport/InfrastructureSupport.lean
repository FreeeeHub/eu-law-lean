import EuLawLean.Time.Calendar

/-!
# Limited support in the field of transport infrastructure: Regulation (EEC) No 3600/82

Source: Council Regulation (EEC) No 3600/82 of 30 December 1982 on the granting of limited
support in the field of transport infrastructure, OJ L 376, 31.12.1982, p. 10, ELI
<http://data.europa.eu/eli/reg/1982/3600/oj>, original text 31982R3600 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): within the appropriations of the 1982 budget, the Community grants financial
  support to three projects: the Domodossola marshalling and customs-clearance yard (Italy), the
  Klidi-Axios section of the Evzoni-Volos road (Greece), and the technical work on the fixed
  cross-Channel link for the appraisal by the banking institutions (United Kingdom and France).
* Art. 1(2): for the first two projects, support may not exceed 15 % of the cost.
* Art. 2(1): the Commission takes the necessary steps in agreement with the Member States
  involved.
* Art. 2(2): on conclusion of the supported work, the Commission submits a report to the
  Council.

Assumptions:
* Costs and support amounts are in whole currency units, and the 15 % cap is compared exactly
  by cross-multiplication in basis points.
* The support for the cross-Channel technical work is not subject to the 15 % cap, which covers
  only the first two projects.
-/

namespace EuLaw.Transport.InfrastructureSupport

open EuLaw.Time

/-! ## Supported projects (Art. 1) -/

/-- Art. 1(1): the supported projects. -/
inductive Project where
  /-- The Domodossola yard, Italy. -/
  | domodossola
  /-- The Klidi-Axios road section, Greece. -/
  | klidiAxios
  /-- The cross-Channel technical work, United Kingdom and France. -/
  | crossChannel
  deriving DecidableEq, Repr

/-- Art. 1(1): the three projects. -/
def projects : List Project := [.domodossola, .klidiAxios, .crossChannel]

/-- Art. 1(1): three projects are supported. -/
theorem project_count : projects.length = 3 := rfl

/-- Art. 1(1): support stays within the appropriations of the 1982 budget. -/
def withinBudget (support available : Nat) : Bool := decide (support ≤ available)

/-- Art. 1(1): support above the appropriations is not possible. -/
theorem above_budget (available support : Nat) (h : available < support) :
    withinBudget support available = false := by
  unfold withinBudget
  simp [Nat.not_le_of_lt h]

/-- Art. 1(1): support equal to the appropriations is possible. -/
theorem at_budget (available : Nat) : withinBudget available available = true := by
  unfold withinBudget
  simp

/-! ## The 15 % cap (Art. 1(2)) -/

/-- Art. 1(2): the cap, 15 % in basis points. -/
def supportCapBp : Nat := 1500

/-- Art. 1(2): support within the cap, compared exactly as
    `support / cost <= 15 / 100` without division. -/
def withinCap (support cost : Nat) : Bool :=
  decide (support * 10000 ≤ supportCapBp * cost)

/-- Art. 1(2): 15 % of a cost of 1000 is exactly at the cap. -/
theorem exactly_fifteen : withinCap 150 1000 = true := by decide

/-- Art. 1(2): 151 is above the cap. -/
theorem above_fifteen : withinCap 151 1000 = false := by decide

/-- Art. 1(2): the cap is monotone in the cost. -/
theorem cap_mono_cost {s c1 c2 : Nat} (h : c1 ≤ c2) (hs : withinCap s c1 = true) :
    withinCap s c2 = true := by
  unfold withinCap at *
  simp only [decide_eq_true_eq] at hs ⊢
  have h' : supportCapBp * c1 ≤ supportCapBp * c2 := Nat.mul_le_mul_left _ h
  exact Nat.le_trans hs h'

/-- Art. 1(2): the cap is monotone in the support, downwards. -/
theorem cap_mono_support {s1 s2 c : Nat} (h : s2 ≤ s1) (hs : withinCap s1 c = true) :
    withinCap s2 c = true := by
  unfold withinCap at *
  simp only [decide_eq_true_eq] at hs ⊢
  have h' : s2 * 10000 ≤ s1 * 10000 := Nat.mul_le_mul_right _ h
  exact Nat.le_trans h' hs

/-- Art. 1(2): the cap covers only the first two projects. -/
def capApplies : Project → Bool
  | .domodossola => true
  | .klidiAxios => true
  | .crossChannel => false

/-- Art. 1(2): the cross-Channel technical work is outside the cap. -/
theorem cross_channel_outside : capApplies .crossChannel = false := rfl

/-! ## Implementation and report (Art. 2) -/

/-- Art. 2(1): the Commission acts in agreement with the Member States involved. -/
def commissionMayAct (agreement : Bool) : Bool := agreement

/-- Art. 2(1): without agreement the Commission does not act. -/
theorem no_act_without_agreement : commissionMayAct false = false := rfl

/-- Art. 2(2): the report is due on conclusion of the work. -/
def reportDue (workConcluded : Bool) : Bool := workConcluded

/-- Art. 2(2): the report follows the work. -/
theorem report_after_work : reportDue true = true := rfl

end EuLaw.Transport.InfrastructureSupport
