import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Financial support to transport infrastructure projects: Regulation (EEC) No 4059/86

Source: Council Regulation (EEC) No 4059/86 of 22 December 1986 on the granting of financial
support to transport infrastructure projects, OJ L 378, 31.12.1986, p. 24, ELI
<http://data.europa.eu/eli/reg/1986/4059/oj>, original text 31986R4059 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): within the appropriations available under the 1985 budget, support for transport
  infrastructure projects complying with the objectives and criteria of the Annex.
* Art. 1(2): the list of projects, in four groups (transit routes, works in major corridors,
  works for peripheral areas, other projects).
* Art. 2(1): support of at most 25 % of the total cost of a project or stage, increased to at
  most 50 % for preparatory studies.
* Art. 2(2): contributions from all Community budget sources at most 50 % of the total cost.
* Art. 2(3): an advance of at most 40 % of the Community contribution.
* Art. 2(4): the Commission implements the Regulation in agreement with the Member States.
* Art. 3(1): reduction or cancellation where a project is not carried out as planned, and
  repayment within 12 months of notification.
* Art. 3(2) and (3): on-the-spot checks with the Member State and Commission representatives,
  and their purposes.
* Art. 3(4): the Commission may suspend payment on irregularities.
* Art. 4: entry into force on the day of publication; binding and directly applicable.

Assumptions:
* The Annex objectives and criteria are described, not modelled.
* The 40 % advance is a share of the Community contribution, not of the cost, so it is not
  compared with the 25 % support cap, which is a share of the cost.
-/

namespace EuLaw.Transport.InfrastructureSupport1986

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Projects (Art. 1) -/

/-- Art. 1(2): the groups of projects listed. -/
inductive ProjectGroup where
  /-- Transit routes. -/
  | transitRoutes
  /-- Works in major corridors. -/
  | majorCorridors
  /-- Works for peripheral areas. -/
  | peripheralAreas
  /-- Other projects. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): the four groups. -/
def projectGroups : List ProjectGroup :=
  [.transitRoutes, .majorCorridors, .peripheralAreas, .other]

/-- Art. 1(2): four groups are listed. -/
theorem group_count : projectGroups.length = 4 := rfl

/-- Art. 1(1): support stays within the available appropriations. -/
def withinBudget (support available : Nat) : Bool := decide (support ≤ available)

/-- Art. 1(1): above the appropriations is impossible. -/
theorem above_budget (available support : Nat) (h : available < support) :
    withinBudget support available = false := by
  unfold withinBudget
  simp [Nat.not_le_of_lt h]

/-! ## Support caps (Art. 2) -/

/-- Art. 2(1): 25 % in basis points. -/
def standardSupportCapBp : Nat := 2500

/-- Art. 2(1): 50 % for preparatory studies. -/
def studySupportCapBp : Nat := 5000

/-- Art. 2(2): 50 % from all Community sources. -/
def totalCommunityCapBp : Nat := 5000

/-- Art. 2(3): 40 % advance on the Community contribution. -/
def advanceCapBp : Nat := 4000

/-- Art. 2: a support is within a cap when `support * 10000 <= cap * cost`, an exact
    comparison in basis points without division. -/
def within (cap share total : Nat) : Bool :=
  decide (share * 10000 ≤ cap * total)

/-- Art. 2(1): 25 % of a cost of 1000 is exactly at the standard cap. -/
theorem standard_exactly : within standardSupportCapBp 250 1000 = true := by decide

/-- Art. 2(1): 251 is above the standard cap. -/
theorem standard_above : within standardSupportCapBp 251 1000 = false := by decide

/-- Art. 2(1): a study may receive up to 50 %, refused at 25 % only for the standard cap. -/
theorem study_cap_higher :
    within studySupportCapBp 500 1000 = true ∧ within standardSupportCapBp 500 1000 = false := by
  decide

/-- Art. 2(1): the study cap exceeds the standard cap. -/
theorem study_above_standard : standardSupportCapBp < studySupportCapBp := by decide

/-- Art. 2(2): the total Community cap covers the study cap. -/
theorem study_within_total : studySupportCapBp ≤ totalCommunityCapBp := by decide

/-- Art. 2(2): the total Community cap covers the standard cap. -/
theorem standard_within_total : standardSupportCapBp ≤ totalCommunityCapBp := by decide

/-- Art. 2(3): the advance is a share of the contribution, so its 40 % cap is not comparable with the
    25 % cost cap. -/
theorem advance_above_standard_share : standardSupportCapBp < advanceCapBp := by decide

/-- Art. 2(4): the Commission acts in agreement with the Member States. -/
def commissionMayAct (agreement : Bool) : Bool := agreement

/-- Art. 2(4): without agreement the Commission does not act. -/
theorem no_act_without_agreement : commissionMayAct false = false := rfl

/-! ## Reduction, repayment and checks (Art. 3) -/

/-- Art. 3(1): support may be reduced or cancelled where the project is not carried out as
    planned. -/
def mayReduceOrCancel (asPlanned : Bool) : Bool := !asPlanned

/-- Art. 3(1): a project carried out as planned is not cancelled. -/
theorem no_cancellation_if_planned : mayReduceOrCancel true = false := rfl

/-- Art. 3(1): a project not carried out as planned may be cancelled. -/
theorem cancellation_if_not_planned : mayReduceOrCancel false = true := rfl

/-- Art. 3(1): wrongly paid sums are repaid within 12 months of notification. -/
def repaymentMonths : Nat := 12

/-- Art. 3(1): the end of that period, under Regulation 1182/71. -/
def repaymentDeadline (hol : List Date) (notification : Date) : Nat :=
  periodEnd hol notification (.months repaymentMonths)

/-- Art. 3(1): the repayment period is at least 12 months. -/
theorem repayment_ge (hol : List Date) (d : Date) :
    (d.addMonths 12).toDays ≤ repaymentDeadline hol d := by
  unfold repaymentDeadline repaymentMonths
  exact lastDay_le_periodEnd hol d (.months 12)

/-- Art. 3(2): on-the-spot checks are carried out by the Member State and Commission
    representatives. -/
def checkConducted (memberState commission : Bool) : Bool := memberState && commission

/-- Art. 3(2): a check with only one of the two parties is incomplete. -/
theorem incomplete_check (b : Bool) : checkConducted b false = false := by
  cases b <;> rfl

/-- Art. 3(3): the purposes of the checks. -/
def checkPurposes : List String :=
  ["conformity of administrative practices", "existence of supporting documents",
   "conditions of execution", "conformity of execution with the grant conditions"]

/-- Art. 3(3): four purposes are listed. -/
theorem check_purposes_count : checkPurposes.length = 4 := rfl

/-- Art. 3(4): payment may be suspended on irregularities. -/
def suspendPayment (irregularities : Bool) : Bool := irregularities

/-- Art. 3(4): with irregularities payment may be suspended. -/
theorem suspension_on_irregularities : suspendPayment true = true := rfl

/-! ## Entry into force (Art. 4) -/

/-- Art. 4: entry into force on the day of publication, under the Official Journal model. -/
def entryOn (publication : Date) : Date :=
  entryIntoForce publication (some .dayOfPublication)

/-- Art. 4: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 4: for the OJ of 31 December 1986, entry into force on 31 December 1986. -/
theorem entry_1986 : entryOn ⟨1986, 12, 31⟩ = ⟨1986, 12, 31⟩ := rfl

end EuLaw.Transport.InfrastructureSupport1986
