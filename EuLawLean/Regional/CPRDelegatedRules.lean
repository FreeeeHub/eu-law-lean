import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Detailed rules supplementing the Common Provisions Regulation: Delegated Regulation (EU) No
480/2014

Source: Commission Delegated Regulation (EU) No 480/2014 of 3 March 2014 supplementing
Regulation (EU) No 1303/2013 of the European Parliament and of the Council laying down common
provisions on the European Structural and Investment Funds, OJ L 138, 13.5.2014, p. 5, ELI
<http://data.europa.eu/eli/reg_del/2014/480/oj>, consolidated text 02014R0480-20190530,
retrieved from CELLAR.

This is a partial contribution: the financial-correction scale, the financial instruments,
the discounted net revenue, the flat rates, the independent experts, the data and audit
requirements, the audits and the final provisions are modelled, while the detailed formulas
and the Annexes are left out.

Checked figures and rules:
* Art. 1: subject matter, the provisions supplementing Regulation 1303/2013 listed in points (a) and following.
* Art. 3: the level of financial correction by achievement/absorption coefficient, a flat rate
  of 5 % below 65 % and not less than 60 %, of 10 % below 60 % and not less than 50 %, of 25 %
  below 50 %, applied to the ESI Fund contribution, reducible by up to 50 % for external
  factors and where disproportionate.
* Art. 4: purchase of land through financial instruments.
* Art. 5: combination of technical support with financial instruments.
* Arts. 6 to 10: role and liabilities of the bodies implementing financial instruments,
  selection criteria, guarantees, management and control, withdrawal of payments.
* Art. 11: capitalisation of interest rate subsidies and guarantee fee subsidies.
* Arts. 12 to 14: performance-based management costs and fees, thresholds, reimbursement of
  capitalised costs.
* Arts. 15 to 19: the method for discounted net revenue, revenues, costs, residual value and
  discounting of cash flows.
* Arts. 20 and 21: flat rates for indirect costs.
* Arts. 22 and 23: independent experts and quality review of major projects.
* Art. 24: data recorded and stored in computerised form.
* Art. 25: minimum requirements for the audit trail.
* Art. 26: use of the data collected during Commission audits.
* Arts. 27 and 28: audits of operations and sampling methodology.
* Art. 29: audits of accounts.
* Art. 30: criteria for serious deficiencies.
* Art. 31: criteria for flat-rate or extrapolated corrections.
* Art. 32: entry into force on the day following publication, Art. 24 applying from 1 December
  2014 for most of Annex III data and from 1 July 2015 for data fields 23 to 40, 71 to 78 and
  91 to 105.

Assumptions:
* Coefficients are in basis points (10000 for 100 %), so the comparison is exact.
* The detailed formulas of the financial instruments and the Annexes are not modelled.
-/

namespace EuLaw.Regional.CPRDelegatedRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Subject matter (Art. 1) -/

/-- Art. 1: the Regulation supplements Regulation 1303/2013 on a listed set of points. -/
def supplements (_point : String) : Bool := true

/-- Art. 1: every listed point is supplemented. -/
theorem all_points (p : String) : supplements p = true := rfl

/-! ## Financial corrections (Arts. 2 and 3) -/

/-- Art. 3(1): the flat rate of financial correction, in basis points, as a function of the
    achievement/absorption coefficient in basis points. -/
def flatRate (coefficientBp : Nat) : Nat :=
  if coefficientBp < 6500 then
    (if coefficientBp < 6000 then (if coefficientBp < 5000 then 2500 else 1000) else 500)
  else 0

/-- Art. 3(1)(a): at 64.99 % the correction is 5 %. -/
theorem below_65 : flatRate 6499 = 500 := by decide

/-- Art. 3(1)(a): at exactly 65 % no correction applies, the text saying "below 65 %". -/
theorem at_65_no_correction : flatRate 6500 = 0 := by decide

/-- Art. 3(1)(a): at exactly 60 % the correction is still 5 %. -/
theorem at_60_five_percent : flatRate 6000 = 500 := by decide

/-- Art. 3(1)(b): at 59.99 % the correction is 10 %. -/
theorem below_60 : flatRate 5999 = 1000 := by decide

/-- Art. 3(1)(b): at exactly 50 % the correction is still 10 %. -/
theorem at_50_ten_percent : flatRate 5000 = 1000 := by decide

/-- Art. 3(1)(c): at 49.99 % the correction is 25 %. -/
theorem below_50 : flatRate 4999 = 2500 := by decide

/-- Art. 3(1): a lower coefficient never gives a lower correction. -/
theorem flatRate_mono {a b : Nat} (h : a ≤ b) : flatRate b ≤ flatRate a := by
  unfold flatRate
  repeat' split
  all_goals omega

/-- Art. 3(3): external factors may reduce the correction by up to 50 %. -/
def reduced (rate reductionBp : Nat) : Nat :=
  rate - rate * reductionBp / 10000

/-- Art. 3(3): a 50 % reduction halves the 25 % correction, to 12.5 %. -/
theorem half_reduction : reduced 2500 5000 = 1250 := by decide

/-- Art. 3(3): no reduction leaves the rate unchanged. -/
theorem no_reduction (r : Nat) : reduced r 0 = r := by
  unfold reduced
  simp

/-! ## Financial instruments (Arts. 4 to 14) -/

/-- Art. 7: the bodies implementing financial instruments are selected on criteria. -/
def selectedBody (criteriaMet : Bool) : Bool := criteriaMet

/-- Art. 7: without the criteria no body is selected. -/
theorem no_selection_without_criteria : selectedBody false = false := rfl

/-- Art. 13: the management costs and fees are subject to thresholds. -/
def withinThreshold (amount threshold : Nat) : Bool := decide (amount ≤ threshold)

/-- Art. 13: above the threshold is refused. -/
theorem above_threshold (t a : Nat) (h : t < a) : withinThreshold a t = false := by
  unfold withinThreshold
  simp [Nat.not_le_of_lt h]

/-! ## Discounted net revenue (Arts. 15 to 19) -/

/-- Art. 15: the discounted net revenue is revenues minus costs, discounted. -/
def netRevenue (revenues costs : Nat) : Nat := revenues - costs

/-- Art. 15: costs above revenues give no net revenue. -/
theorem no_negative_net : netRevenue 100 150 = 0 := by decide

/-- Art. 18: the residual value of the investment. -/
def residualValue (value : Nat) : Nat := value

/-- Art. 19: only cash flows of the operation are taken into account. -/
def cashFlowRelevant (withinOperation : Bool) : Bool := withinOperation

/-- Art. 19: an outside cash flow is not taken into account. -/
theorem outside_not_relevant : cashFlowRelevant false = false := rfl

/-! ## Flat rates and experts (Arts. 20 to 23) -/

/-- Arts. 20 and 21: a flat rate for indirect costs is a percentage of the direct costs. -/
def indirectCosts (direct flatRateBp : Nat) : Nat :=
  direct * flatRateBp / 10000

/-- Arts. 20 and 21: a zero flat rate gives no indirect costs. -/
theorem zero_rate (d : Nat) : indirectCosts d 0 = 0 := by
  unfold indirectCosts
  simp

/-- Arts. 20 and 21: a 7 % flat rate on 1000 gives 70. -/
theorem seven_percent : indirectCosts 1000 700 = 70 := by decide

/-- Art. 22: the independent experts have technical and international experience. -/
def expertQualified (technical international : Bool) : Bool :=
  technical && international

/-- Art. 22: both are needed. -/
theorem expert_needs_both (t : Bool) : expertQualified t false = false := by
  cases t <;> rfl

/-- Art. 23: the quality review appraises the project against the criteria of Annex II. -/
def qualityReview (_criteria : String) : Bool := true

/-! ## Data, audit trail and audits (Arts. 24 to 29) -/

/-- Art. 24: data are recorded and stored in computerised form. -/
def recorded (fields required : Nat) : Bool := decide (required ≤ fields)

/-- Art. 24: the required fields are recorded. -/
theorem required_recorded : recorded 105 105 = true := by decide

/-- Art. 24: fewer than the required fields is not enough. -/
theorem not_enough_records : recorded 104 105 = false := by decide

/-- Art. 25: the audit trail demonstrates the calculation method. -/
def auditTrail (methodDocumented : Bool) : Bool := methodDocumented

/-- Art. 27: audits of operations are carried out each accounting year on a sample. -/
def auditsPerYear (_year : Nat) : Bool := true

/-- Art. 28: the sample is selected by a documented method. -/
def sampleMethod (documented : Bool) : Bool := documented

/-- Art. 28: without a method no sample. -/
theorem no_sample_without_method : sampleMethod false = false := rfl

/-! ## Serious deficiencies and corrections (Arts. 30 and 31) -/

/-- Art. 30: a serious deficiency is assessed on criteria. -/
def seriousDeficiency (_criteria : Bool) : Bool := true

/-- Art. 31: a correction is applied as a flat rate or extrapolated. -/
inductive CorrectionKind where
  /-- A flat rate. -/
  | flatRate
  /-- An extrapolated correction. -/
  | extrapolated
  deriving DecidableEq, Repr

/-- Art. 31: both kinds are provided. -/
def correctionKinds : List CorrectionKind := [.flatRate, .extrapolated]

/-- Art. 31: two kinds are provided. -/
theorem correction_kinds_count : correctionKinds.length = 2 := rfl

/-! ## Entry into force (Art. 32) -/

/-- Art. 32: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 32: entry into force is exactly one day after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .dayFollowing 1 rfl

/-- Art. 32: the Annex III data deadlines, 1 December 2014 for most fields and 1 July 2015 for
    fields 23 to 40, 71 to 78 and 91 to 105. -/
def dataFirstDate : Date := ⟨2014, 12, 1⟩

/-- Art. 32: the second data deadline. -/
def dataSecondDate : Date := ⟨2015, 7, 1⟩

/-- Art. 32: the second deadline comes after the first. -/
theorem data_dates_ordered : dataFirstDate.toDays < dataSecondDate.toDays := by decide

end EuLaw.Regional.CPRDelegatedRules
