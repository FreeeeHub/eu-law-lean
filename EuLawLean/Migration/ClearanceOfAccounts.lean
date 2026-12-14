import EuLawLean.Time.Calendar

/-!
# Clearance of accounts: Commission Implementing Regulation (EU) 2015/378

Source: Commission Implementing Regulation (EU) 2015/378 of 2 March 2015 laying down rules for
the application of Regulation (EU) No 514/2014 as regards the implementation of the annual
clearance of accounts procedure and the implementation of the conformity clearance, OJ L 64,
7.3.2015, p. 30, ELI <http://data.europa.eu/eli/reg_impl/2015/378/oj>, consolidated version
02015R0378-20170426, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: clearance of the amounts declared where there is no doubt on completeness, accuracy
  and veracity; further information may be requested, with a deadline and a possible new one;
  clearance may proceed on the available information; pre-financing is cleared against the
  accepted amount.
* Art. 2: conformity clearance; the Member State replies within two months, extendable by at
  most two months on reasoned request.
* Art. 3: the Commission may decide not to start or pursue a procedure where the expected
  correction would not exceed EUR 50 000 and 2 % of the non-compliant expenditure.
* Art. 3a: serious deficiency where a critical key requirement (2, 4, 5, 8, 11, 12 or 14) or at
  least two other key requirements fall in category 3 or 4.
* Art. 3b: flat-rate corrections of 100 %, 25 %, 10 % or 5 %, reducible to 2 %, and possibly
  raised to the next level on persistence.
* Art. 4: entry into force on the day following publication (OJ, 7 March 2015, so 8 March 2015).

Assumptions:
- The expected correction, the expenditure and the number of key requirements in a category
  are inputs.
- The choice of a flat rate is an input; the scale is modelled.

Not modelled: the detailed clearance procedure (Art. 1 paragraphs 4 and 5 beyond the deadline),
the bilateral meeting (Art. 2(2)(d)), and the content of the Annex tables beyond the key
requirements.
-/

namespace EuLaw.Migration.ClearanceOfAccounts

open EuLaw.Time

/-! ## Annual clearance (Art. 1) -/

/-- Art. 1(2): the Commission clears all declared amounts where there is no doubt. -/
def mayClear (doubt : Bool) : Bool :=
  !doubt

/-- Art. 1(2): with a doubt, the accounts are not cleared. -/
theorem no_clearance_with_doubt : mayClear true = false := rfl

/-- Art. 1(2): without a doubt, the accounts are cleared. -/
theorem clearance_without_doubt : mayClear false = true := rfl

/-! ## Conformity clearance (Art. 2) -/

/-- Art. 2(2): the reply period is two months. -/
def replyMonths : Nat := 2

/-- Art. 2(2): the extension is at most two months. -/
def extensionMonths : Nat := 2

/-- Art. 2(2): the maximum reply period is four months. -/
theorem max_reply_months : replyMonths + extensionMonths = 4 := rfl

/-- Art. 2(2): an extension needs a reasoned request. -/
def extensionGranted (reasonedRequest : Bool) : Bool :=
  reasonedRequest

/-- Art. 2(2): no extension without a reasoned request. -/
theorem no_extension_without_reason : extensionGranted false = false := rfl

/-! ## Decision not to pursue (Art. 3) -/

/-- Art. 3: no procedure where the correction would not exceed EUR 50 000 and 2 %. -/
def maySkipProcedure (correction : Nat) (sharePct : Nat) : Bool :=
  decide (correction ≤ 50000) && decide (sharePct ≤ 2)

/-- Art. 3: above EUR 50 000, no skipping. -/
theorem no_skip_above_amount (s : Nat) : maySkipProcedure 50001 s = false := rfl

/-- Art. 3: above 2 %, no skipping. -/
theorem no_skip_above_share (c : Nat) : maySkipProcedure c 3 = false := by
  simp [maySkipProcedure]

/-- Art. 3: at the thresholds, the procedure may be skipped. -/
theorem skip_at_thresholds : maySkipProcedure 50000 2 = true := by decide

/-! ## Serious deficiency (Art. 3a) -/

/-- Art. 3a(3): the critical key requirements. -/
def criticalKeys : List Nat := [2, 4, 5, 8, 11, 12, 14]

/-- Art. 3a(3): seven critical key requirements. -/
theorem criticalKeys_length : criticalKeys.length = 7 := rfl

/-- Art. 3a(3): a serious deficiency from a critical key requirement or at least two others in
    category 3 or 4. -/
def seriousDeficiency (criticalAffected : Bool) (otherKeysAffected : Nat) : Bool :=
  criticalAffected || decide (2 ≤ otherKeysAffected)

/-- Art. 3a(3): a critical key requirement makes a serious deficiency. -/
theorem serious_if_critical (n : Nat) : seriousDeficiency true n = true := by
  simp [seriousDeficiency]

/-- Art. 3a(3): two other key requirements make a serious deficiency. -/
theorem serious_if_two_others : seriousDeficiency false 2 = true := by decide

/-- Art. 3a(3): one other key requirement does not. -/
theorem not_serious_if_one : seriousDeficiency false 1 = false := by decide

/-! ## Flat-rate corrections (Art. 3b) -/

/-- Art. 3b(3): the flat-rate levels, as percentages. -/
inductive FlatRate where
  /-- (a): complete failure, 100 %. -/
  | completeFailure
  /-- (b): extremely serious failure, 25 %. -/
  | extremelySerious
  /-- (c): high proportion at risk, 10 %. -/
  | highProportion
  /-- (d): significant proportion at risk, 5 %. -/
  | significantProportion
  deriving DecidableEq, Repr

/-- Art. 3b(3): the percentage of each level. -/
def FlatRate.percent : FlatRate → Nat
  | .completeFailure => 100
  | .extremelySerious => 25
  | .highProportion => 10
  | .significantProportion => 5

/-- Art. 3b(3): the 5 % level may be reduced to 2 %. -/
def proportionalReduction : Nat := 2

/-- Art. 3b(3): the reduction is below 5 %. -/
theorem reduction_below_five : proportionalReduction < FlatRate.percent .significantProportion := by
  decide

/-- Art. 3b(4): on persistence, the rate may rise to the next level. -/
def nextLevel : FlatRate → FlatRate
  | .significantProportion => .highProportion
  | .highProportion => .extremelySerious
  | .extremelySerious => .completeFailure
  | .completeFailure => .completeFailure

/-- Art. 3b(4): the next level is never lower. -/
theorem next_level_higher (l : FlatRate) :
    l.percent ≤ (nextLevel l).percent := by
  cases l <;> decide

/-- Art. 3b(3): the levels are ordered 5, 10, 25, 100. -/
theorem levels_ordered :
    FlatRate.percent .significantProportion < FlatRate.percent .highProportion ∧
    FlatRate.percent .highProportion < FlatRate.percent .extremelySerious ∧
    FlatRate.percent .extremelySerious < FlatRate.percent .completeFailure := by
  decide

/-! ## Entry into force (Art. 4) -/

/-- OJ publication on 7 March 2015. -/
def published : Date := ⟨2015, 3, 7⟩

/-- Art. 4: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 4: 8 March 2015. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2015, 3, 8⟩ := by decide

end EuLaw.Migration.ClearanceOfAccounts
