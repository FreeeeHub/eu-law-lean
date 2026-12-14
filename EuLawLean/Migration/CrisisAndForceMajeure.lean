import EuLawLean.Time.Calendar

/-!
# Crisis and force majeure in migration and asylum: Regulation (EU) 2024/1359

Source: Regulation (EU) 2024/1359 of the European Parliament and of the Council of 14 May 2024
addressing situations of crisis and force majeure in the field of migration and asylum and
amending Regulation (EU) 2021/1147, OJ L, 2024/1359, 22.5.2024, ELI
<http://data.europa.eu/eli/reg/2024/1359/oj>, consolidated version 02024R1359-20240522,
retrieved from CELLAR.

The Regulation allows the Council, on a Commission proposal, to authorise by implementing
decision temporary derogations from the asylum and migration management rules and solidarity
measures in a situation of crisis or force majeure.

Checked figures and rules:
* Art. 5(1): the Council implementing decision applies for three months, extendable once by
  three months if the situation persists.
* Art. 5(2): a new decision may amend or extend the derogations or the Solidarity Response Plan
  for at most three months, extendable once by three months.
* Art. 5(3): the measures apply no longer than necessary and never more than the decision
  period, with a maximum total of 12 months.
* Art. 15: in a crisis, the Member State applying a derogation under Arts. 10 to 13 informs the
  persons concerned, in a language they understand, of the measures, the registration points
  and the duration.
* Art. 20: entry into force on the twentieth day following publication (OJ, 22 May 2024, so
  11 June 2024); application from 12 June 2026.

Assumptions:
* The lengths of the periods are inputs in months.
* The information elements are Boolean inputs.

Not modelled: the definitions and the assessment of a crisis or force majeure (Arts. 1 to 4),
monitoring (Art. 6), the Solidarity Coordinator (Art. 7), solidarity measures (Art. 8),
responsibility offsets (Art. 9), the derogations on registration, border procedure, take charge
requests and take back (Arts. 10 to 13), the expedited procedure (Art. 14), crisis preparedness
(Art. 16), cooperation and assessment (Art. 17), financial support (Art. 18) and the amendment of
Regulation 2021/1147 (Art. 19).
-/

namespace EuLaw.Migration.CrisisAndForceMajeure

open EuLaw.Time

/-! ## Duration (Art. 5) -/

/-- Art. 5(3): the maximum total duration of the measures, in months. -/
def maxDurationMonths : Nat := 12

/-- Art. 5(1) and (2): the longest chain, four periods of three months. -/
theorem max_chain : 3 + 3 + 3 + 3 = maxDurationMonths := rfl

/-- Art. 5: one period lasts at most three months. -/
def periodWithinLimit (months : Nat) : Bool :=
  decide (months ≤ 3)

/-- Art. 5: three months are within the limit. -/
theorem period_three : periodWithinLimit 3 = true := by decide

/-- Art. 5: four months are not. -/
theorem period_four_not : periodWithinLimit 4 = false := by decide

/-- Art. 5(3): a duration within the maximum. -/
def durationWithinLimit (months : Nat) : Bool :=
  decide (months ≤ maxDurationMonths)

/-- Art. 5(3): twelve months are the maximum. -/
theorem twelve_months : durationWithinLimit 12 = true := by decide

/-- Art. 5(3): thirteen months exceed it. -/
theorem thirteen_months : durationWithinLimit 13 = false := by decide

/-- Art. 5(3): any additional month beyond the maximum exceeds it. -/
theorem beyond_max (m : Nat) (h : 1 ≤ m) : maxDurationMonths + m > 12 := by
  unfold maxDurationMonths
  omega

/-! ## Information of the persons concerned (Art. 15) -/

/-- Art. 15: the information elements due to the persons concerned. -/
structure Information where
  /-- In a language they understand or are reasonably supposed to understand. -/
  languageUnderstood : Bool
  /-- The measures applied. -/
  measures : Bool
  /-- The location of the registration points, including the border crossing points. -/
  registrationPoints : Bool
  /-- The duration of the measures. -/
  duration : Bool
  deriving DecidableEq, Repr

/-- Art. 15: all four elements are given. -/
def infoGiven (i : Information) : Bool :=
  i.languageUnderstood && i.measures && i.registrationPoints && i.duration

/-- Art. 15: no valid information in an unintelligible language. -/
theorem no_info_if_unintelligible (m r d : Bool) :
    infoGiven ⟨false, m, r, d⟩ = false := rfl

/-- Art. 15: no valid information without the duration. -/
theorem no_info_without_duration (l m r : Bool) :
    infoGiven ⟨l, m, r, false⟩ = false := by
  cases l <;> cases m <;> cases r <;> rfl

/-! ## Entry into force (Art. 20) -/

/-- OJ publication on 22 May 2024. -/
def published : Date := ⟨2024, 5, 22⟩

/-- Art. 20: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 20: 11 June 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 6, 11⟩ := by decide

/-- Art. 20: application from 12 June 2026. -/
def applicationDate : Date := ⟨2026, 6, 12⟩

/-- Art. 20: the Regulation applies long after its entry into force. -/
theorem entry_before_application : entryIntoForce < applicationDate := by decide

end EuLaw.Migration.CrisisAndForceMajeure
