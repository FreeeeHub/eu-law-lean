import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Support to transport infrastructure projects: Regulation (EEC) No 4070/87

Source: Council Regulation (EEC) No 4070/87 of 22 December 1987 on the grant of support to
transport infrastructure projects, OJ L 380, 31.12.1987, p. 33, ELI
<http://data.europa.eu/eli/reg/1987/4070/oj>, original text 31987R4070 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: within the remaining 1986 and the 1987 budget appropriations, support for the listed
  projects in four groups (studies preparatory to construction, major transit routes including
  transit through non-member States, links to the Iberian Peninsula, integration of peripheral
  regions).
* Art. 2(1): support of at most 25 % of the total cost of a project or stage, increased to at
  most 50 % for studies preparatory to construction work.
* Art. 2(2): contributions from all Community budget sources at most 50 % of the cost of the
  project or the assisted part.
* Art. 2(3): an advance of at most 40 % of the Community contribution.
* Art. 2(4): the Commission decides the amount in agreement with the Member States.
* Art. 3(1): reduction or cancellation where the project is not carried out as planned, and
  repayment within 12 months of notification.
* Art. 3(2) and (3): on-the-spot checks by the Member State and the Commission, and their
  purposes.
* Art. 4: entry into force on the day of publication; binding and directly applicable.

Assumptions:
* The Annex is not modelled.
* The 40 % advance is a share of the Community contribution, not of the cost, so it is not
  compared with the 25 % support cap.
-/

namespace EuLaw.Transport.InfrastructureSupport1987

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Projects (Art. 1) -/

/-- Art. 1: the four groups of supported projects. -/
inductive ProjectGroup where
  /-- Studies preparatory to construction work. -/
  | studies
  /-- Major transit routes. -/
  | transitRoutes
  /-- Links to the Iberian Peninsula. -/
  | iberianLinks
  /-- Integration of peripheral regions. -/
  | peripheralRegions
  deriving DecidableEq, Repr

/-- Art. 1: the four groups. -/
def projectGroups : List ProjectGroup :=
  [.studies, .transitRoutes, .iberianLinks, .peripheralRegions]

/-- Art. 1: four groups are listed. -/
theorem group_count : projectGroups.length = 4 := rfl

/-- Art. 1: support stays within the available appropriations. -/
def withinBudget (support available : Nat) : Bool := decide (support ≤ available)

/-- Art. 1: above the appropriations is impossible. -/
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

/-- Art. 2: an exact basis-point comparison `share / total <= cap / 100`. -/
def within (cap share total : Nat) : Bool :=
  decide (share * 10000 ≤ cap * total)

/-- Art. 2(1): 25 % is exactly at the standard cap. -/
theorem standard_exactly : within standardSupportCapBp 250 1000 = true := by decide

/-- Art. 2(1): 25.1 % is above it. -/
theorem standard_above : within standardSupportCapBp 251 1000 = false := by decide

/-- Art. 2(1): a study at 50 % is within the study cap but not the standard one. -/
theorem study_cap_higher :
    within studySupportCapBp 500 1000 = true ∧ within standardSupportCapBp 500 1000 = false := by
  decide

/-- Art. 2(1): the study cap is above the standard cap. -/
theorem study_above_standard : standardSupportCapBp < studySupportCapBp := by decide

/-- Art. 2(2): the total cap covers the study cap. -/
theorem study_within_total : studySupportCapBp ≤ totalCommunityCapBp := by decide

/-- Art. 2(2): the total cap covers the standard cap. -/
theorem standard_within_total : standardSupportCapBp ≤ totalCommunityCapBp := by decide

/-- Art. 2(3): the advance, a share of the contribution, exceeds the 25 % cost cap, which
    confirms that the two are on different bases. -/
theorem advance_above_standard_share : standardSupportCapBp < advanceCapBp := by decide

/-- Art. 2(4): the Commission decides in agreement with the Member States. -/
def commissionDecides (agreement : Bool) : Bool := agreement

/-- Art. 2(4): without agreement the Commission does not decide. -/
theorem no_decision_without_agreement : commissionDecides false = false := rfl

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

/-- Art. 3(2): checks are carried out by the Member State and the Commission. -/
def checkConducted (memberState commission : Bool) : Bool := memberState && commission

/-- Art. 3(2): a check with only one party is incomplete. -/
theorem incomplete_check (b : Bool) : checkConducted b false = false := by
  cases b <;> rfl

/-- Art. 3(3): the purposes of the checks. -/
def checkPurposes : List String :=
  ["conformity of administrative practices", "existence of supporting documents",
   "conditions of execution", "conformity of execution with the grant conditions"]

/-- Art. 3(3): four purposes are listed. -/
theorem check_purposes_count : checkPurposes.length = 4 := rfl

/-! ## Entry into force (Art. 4) -/

/-- Art. 4: entry into force on the day of publication, under the Official Journal model. -/
def entryOn (publication : Date) : Date :=
  entryIntoForce publication (some .dayOfPublication)

/-- Art. 4: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 4: for the OJ of 31 December 1987, entry into force on 31 December 1987. -/
theorem entry_1987 : entryOn ⟨1987, 12, 31⟩ = ⟨1987, 12, 31⟩ := rfl

end EuLaw.Transport.InfrastructureSupport1987
