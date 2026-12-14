import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Specific measure in the field of transport infrastructure: Regulation (EEC) No 3620/84

Source: Council Regulation (EEC) No 3620/84 of 19 December 1984 on a specific measure in the
field of transport infrastructure, OJ L 333, 21.12.1984, p. 58, ELI
<http://data.europa.eu/eli/reg/1984/3620/oj>, original text 31984R3620 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: within the 1983 budget, support for four named projects (Mulhouse-Nord, Wexford
  by-pass, Axios-Gallikos, Potaschbierg).
* Art. 2(1): within the 1984 budget, support for projects guaranteeing socio-economic benefit
  and meeting one of two criteria (elimination of notorious bottlenecks, improvement of major
  links between Member States).
* Art. 2(2): the list of projects in three groups (urgent measures, Greek memorandum, other
  priority measures).
* Art. 3: support of at most 25 % of the total cost, and all Community sources at most 50 %.
* Art. 4(1): the Commission implements in agreement with the Member States.
* Art. 4(2): for the Community border infrastructure projects, drafts within 30 days of entry
  into force, Commission consultation of the Committee and decision within 75 days, notification
  of the Council, referral by a Member State within 30 days, Council decision by qualified
  majority within 45 days, and publication.
* Art. 4(3): report to the Council on conclusion of the work.
* Art. 5: reduction or cancellation, repayment within 12 months of notification, and checks.
* Art. 6: entry into force on the day of publication; binding and directly applicable.

Assumptions:
* Projects are represented by their groups, the amounts being inputs.
* The procedural periods are computed under Regulation 1182/71.

Note: unlike the later support regulations, Art. 3 sets no 50 % study cap and no advance.
-/

namespace EuLaw.Transport.InfrastructureSupport1984

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Projects (Arts. 1 and 2) -/

/-- Art. 1: the four projects supported under the 1983 budget. -/
def projects1983 : List String := ["Mulhouse-Nord", "Wexford by-pass", "Axios-Gallikos", "Potaschbierg"]

/-- Art. 1: four projects are supported under the 1983 budget. -/
theorem projects1983_count : projects1983.length = 4 := rfl

/-- Art. 2(2): the groups of projects under the 1984 budget. -/
inductive ProjectGroup where
  /-- Urgent measures. -/
  | urgent
  /-- Greek memorandum. -/
  | greekMemorandum
  /-- Other priority measures. -/
  | otherPriority
  deriving DecidableEq, Repr

/-- Art. 2(2): the three groups. -/
def projectGroups : List ProjectGroup := [.urgent, .greekMemorandum, .otherPriority]

/-- Art. 2(2): three groups are listed. -/
theorem group_count : projectGroups.length = 3 := rfl

/-- Art. 2(1): a project qualifies under one of the two criteria. -/
def qualifies (bottleneck majorLink : Bool) : Bool :=
  bottleneck || majorLink

/-- Art. 2(1): the bottleneck criterion alone suffices. -/
theorem bottleneck_qualifies : qualifies true false = true := rfl

/-- Art. 2(1): the major-link criterion alone suffices. -/
theorem major_link_qualifies : qualifies false true = true := rfl

/-- Art. 2(1): without either criterion the project does not qualify. -/
theorem not_qualifying : qualifies false false = false := rfl

/-! ## Support caps (Art. 3) -/

/-- Art. 3: 25 % in basis points. -/
def supportCapBp : Nat := 2500

/-- Art. 3: 50 % from all Community sources. -/
def totalCommunityCapBp : Nat := 5000

/-- Art. 3: exact basis-point comparison `share / total <= cap / 100`. -/
def within (cap share total : Nat) : Bool :=
  decide (share * 10000 ≤ cap * total)

/-- Art. 3: 25 % is exactly at the cap. -/
theorem exactly_cap : within supportCapBp 250 1000 = true := by decide

/-- Art. 3: 25.1 % is above it. -/
theorem above_cap : within supportCapBp 251 1000 = false := by decide

/-- Art. 3: the total cap is twice the support cap. -/
theorem total_is_twice : totalCommunityCapBp = 2 * supportCapBp := rfl

/-- Art. 3: the total cap covers the support cap. -/
theorem support_within_total : supportCapBp ≤ totalCommunityCapBp := by decide

/-! ## Implementation procedure (Art. 4) -/

/-- Art. 4(1): the Commission acts in agreement with the Member States. -/
def commissionActs (agreement : Bool) : Bool := agreement

/-- Art. 4(1): without agreement the Commission does not act. -/
theorem no_act_without_agreement : commissionActs false = false := rfl

/-- Art. 4(2): the Member States send drafts within 30 days of entry into force. -/
def draftDays : Nat := 30

/-- Art. 4(2): the Commission decides within 75 days. -/
def commissionDays : Nat := 75

/-- Art. 4(2): a Member State may refer to the Council within 30 days. -/
def referralDays : Nat := 30

/-- Art. 4(2): the Council decides within 45 days. -/
def councilDays : Nat := 45

/-- Art. 4(2): the Commission period exceeds the Council one. -/
theorem commission_longer : councilDays < commissionDays := by decide

/-- Art. 4(2): the referral period is 30 days. -/
theorem referral_short : referralDays < councilDays := by decide

/-- Art. 4(2): the end of the Commission period, under Regulation 1182/71. -/
def commissionDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.days commissionDays)

/-- Art. 4(2): the Commission period lasts at least 75 days. -/
theorem commissionDeadline_ge (hol : List Date) (d : Date) :
    d.toDays + 75 ≤ commissionDeadline hol d := by
  unfold commissionDeadline commissionDays
  exact days_le_periodEnd hol d 75

/-- Art. 4(2): the end of the Council period, under Regulation 1182/71. -/
def councilDeadline (hol : List Date) (referral : Date) : Nat :=
  periodEnd hol referral (.days councilDays)

/-- Art. 4(2): the Council period lasts at least 45 days. -/
theorem councilDeadline_ge (hol : List Date) (d : Date) :
    d.toDays + 45 ≤ councilDeadline hol d := by
  unfold councilDeadline councilDays
  exact days_le_periodEnd hol d 45

/-- Art. 4(2): without a referral, the Commission decision becomes final. -/
def commissionFinal (referred : Bool) : Bool := !referred

/-- Art. 4(2): with a referral the Commission decision is not final. -/
theorem not_final_if_referred : commissionFinal true = false := rfl

/-- Art. 4(2): the decision is published. -/
def decisionPublished (_published : Bool) : Bool := true

/-! ## Reduction, repayment and checks (Art. 5) -/

/-- Art. 5(1): support may be reduced or cancelled where the project is not carried out as
    planned. -/
def mayReduceOrCancel (asPlanned : Bool) : Bool := !asPlanned

/-- Art. 5(1): a project carried out as planned is not cancelled. -/
theorem no_cancellation_if_planned : mayReduceOrCancel true = false := rfl

/-- Art. 5(1): wrongly paid sums are repaid within 12 months of notification. -/
def repaymentMonths : Nat := 12

/-- Art. 5(1): the end of that period, under Regulation 1182/71. -/
def repaymentDeadline (hol : List Date) (notification : Date) : Nat :=
  periodEnd hol notification (.months repaymentMonths)

/-- Art. 5(1): the repayment period is at least 12 months. -/
theorem repayment_ge (hol : List Date) (d : Date) :
    (d.addMonths 12).toDays ≤ repaymentDeadline hol d := by
  unfold repaymentDeadline repaymentMonths
  exact lastDay_le_periodEnd hol d (.months 12)

/-- Art. 5(2): on-the-spot checks by the Member State and the Commission. -/
def checkConducted (memberState commission : Bool) : Bool := memberState && commission

/-- Art. 5(2): a check with only one party is incomplete. -/
theorem incomplete_check (b : Bool) : checkConducted b false = false := by
  cases b <;> rfl

/-! ## Entry into force (Art. 6) -/

/-- Art. 6: entry into force on the day of publication, under the Official Journal model. -/
def entryOn (publication : Date) : Date :=
  entryIntoForce publication (some .dayOfPublication)

/-- Art. 6: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

end EuLaw.Transport.InfrastructureSupport1984
