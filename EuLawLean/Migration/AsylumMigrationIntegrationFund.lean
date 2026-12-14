import EuLawLean.Time.Calendar

/-!
# Asylum, Migration and Integration Fund: Regulation (EU) No 516/2014

Source: Regulation (EU) No 516/2014 of the European Parliament and of the Council of 16 April
2014 establishing the Asylum, Migration and Integration Fund, amending Council Decision
2008/381/EC and repealing Decisions No 573/2007/EC and No 575/2007/EC of the European Parliament
and of the Council and Council Decision 2007/435/EC, OJ L 150, 20.5.2014, p. 168, ELI
<http://data.europa.eu/eli/reg/2014/516/oj>, consolidated version 02014R0516-20220412,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Fund for 1 January 2014 to 31 December 2020.
* Art. 3(2): four specific objectives (asylum, legal migration and integration, return,
  solidarity).
* Art. 14(1): EUR 3 137 million; Art. 14(6)(a): EUR 2 752 million for national programmes;
  Art. 14(6)(b): EUR 385 million for Union actions, emergency assistance, the European
  Migration Network and technical assistance, of which at least 30 % for Union actions and the
  European Migration Network.
* Art. 28: review by 30 June 2020.
* Art. 29: Regulation 514/2014 applies.
* Art. 30: repeal of the three 2007 Decisions from 1 January 2014.
* Art. 32: entry into force on the day following publication (OJ, 20 May 2014, so 21 May 2014),
  application from 1 January 2014.

Assumptions:
* Amounts are in millions of euros.
* The share spent on Union actions and the European Migration Network is an input.

Not modelled: the eligible actions of Arts. 5 to 13, the allocation formulas of Arts. 15 to 18,
national programmes (Art. 19), Union actions (Art. 20), emergency assistance (Art. 21), the
European Migration Network (Art. 22), technical assistance (Art. 23), coordination (Art. 24),
the lump sums (Art. 25), delegation and committee (Arts. 26, 27) and the transitional provisions
(Art. 31).
-/

namespace EuLaw.Migration.AsylumMigrationIntegrationFund

open EuLaw.Time

/-! ## Period and objectives (Arts. 1 and 3) -/

/-- Art. 1: the period runs from 1 January 2014 to 31 December 2020. -/
def programmeStart : Date := ⟨2014, 1, 1⟩

/-- Art. 1: the end of the period. -/
def programmeEnd : Date := ⟨2020, 12, 31⟩

/-- Art. 1: the period is not empty. -/
theorem programme_ordered : programmeStart < programmeEnd := by decide

/-- Art. 3(2): the specific objectives. -/
inductive SpecificObjective where
  /-- (a): the Common European Asylum System. -/
  | asylum
  /-- (b): legal migration and integration. -/
  | legalMigration
  /-- (c): fair and effective return. -/
  | return
  /-- (d): solidarity and responsibility-sharing. -/
  | solidarity
  deriving DecidableEq, Repr

/-- Art. 3(2): the four specific objectives. -/
def specificObjectives : List SpecificObjective :=
  [.asylum, .legalMigration, .return, .solidarity]

/-- Art. 3(2): four specific objectives. -/
theorem specificObjectives_length : specificObjectives.length = 4 := rfl

/-- Art. 3(1): the general objective respects the Charter of Fundamental Rights. -/
def charterRespected (respected : Bool) : Bool :=
  respected

/-- Art. 3(1): the actions respect the Charter. -/
theorem charter_required : charterRespected false = false := rfl

/-! ## Resources (Art. 14) -/

/-- Art. 14(1): the global resources, in millions of euros. -/
def totalResources : Nat := 3137

/-- Art. 14(6)(a): national programmes. -/
def nationalProgrammesAmount : Nat := 2752

/-- Art. 14(6)(b): Union actions, emergency assistance, EMN and technical assistance. -/
def otherActionsAmount : Nat := 385

/-- Art. 14(6): the two amounts exhaust the total. -/
theorem resources_add_up : nationalProgrammesAmount + otherActionsAmount = totalResources := by
  decide

/-- Art. 14(6)(b): at least 30 % of the EUR 385 million for Union actions and the European
    Migration Network. -/
def unionActionsShareOk (amount : Nat) : Bool :=
  decide (otherActionsAmount * 30 ≤ amount * 100)

/-- Art. 14(6)(b): EUR 116 million is within the 30 % floor (115.5 rounded up). -/
theorem min_share_ok : unionActionsShareOk 116 = true := by decide

/-- Art. 14(6)(b): EUR 115 million is below the 30 % floor. -/
theorem below_share : unionActionsShareOk 115 = false := by decide

/-- Art. 14(6)(b): any amount up to EUR 115 million is below the floor. -/
theorem below_share_all (amount : Nat) (h : amount ≤ 115) : unionActionsShareOk amount = false := by
  unfold unionActionsShareOk otherActionsAmount
  have : ¬ 385 * 30 ≤ amount * 100 := by omega
  simp [this]

/-! ## Review, repeal and dates (Arts. 28 to 32) -/

/-- Art. 28: review by 30 June 2020. -/
def reviewDate : Date := ⟨2020, 6, 30⟩

/-- Art. 28: the review comes before the end of the period. -/
theorem review_before_end : reviewDate < programmeEnd := by decide

/-- Art. 29: Regulation 514/2014 applies. -/
def horizontalRegulationApplies : Bool := true

/-- Art. 29: the horizontal rules apply. -/
theorem horizontal_applies : horizontalRegulationApplies = true := rfl

/-- Art. 30: the three 2007 Decisions apply only before their repeal. -/
def oldDecisionsApply (repealed : Bool) : Bool :=
  !repealed

/-- Art. 30: after 1 January 2014 the old Decisions do not apply. -/
theorem old_decisions_repealed : oldDecisionsApply true = false := rfl

/-- OJ publication on 20 May 2014. -/
def published : Date := ⟨2014, 5, 20⟩

/-- Art. 32: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 32: 21 May 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 5, 21⟩ := by decide

/-- Art. 32: the Fund applies from 1 January 2014, before the entry into force. -/
theorem applies_retroactively : programmeStart < entryIntoForce := by decide

end EuLaw.Migration.AsylumMigrationIntegrationFund
