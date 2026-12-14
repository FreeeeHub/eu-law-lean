import EuLawLean.Institutions.StaffRegulations
import EuLawLean.Institutions.StaffInvaliditySurvivors

/-!
# Staff Regulations of Officials: family allowances, sickness and accident cover

Arts. 67, 68, 68a, 70 and 72 to 76 of the Staff Regulations, with Annex VII Section 1 (Arts. 1
to 3) and Annex IVa Arts. 3 and 4.

Source: the Staff Regulations of Officials of the European Union laid down by Art. 1 of
Regulation (EEC, Euratom, ECSC) No 259/68 (ELI <http://data.europa.eu/eli/reg/1968/259(1)/oj>),
in the consolidated version `01962R0031-20260101` retrieved from CELLAR (the same text as
`EuLawLean/Institutions/StaffRegulations.lean`, whose salary table this module reuses). The
amounts of Annex VII Arts. 1(1), 2(1), 3(1) and (2) are those of the 2025 annual update
(C/2025/6564, M163, with effect from 1 July 2025). Art. 65(1) lists them among the amounts
updated every year under Annex XI, so a later update changes the figures, not the rules. The
birth grant of Art. 74(1) (EUR 198.31, M97) is not in that list and has no update mechanism.

Arithmetic: amounts are natural numbers in euro cents, rates are in basis points
(10000 = 100 %), periods in months or calendar dates (`EuLawLean/Time/Calendar.lean`).
Percentages of amounts are rounded down to the cent unless stated otherwise.

## What is modelled

1. Art. 67(1): the three family allowances. Annex VII Art. 1: the household allowance
   (EUR 241.21 plus 2 % of basic salary), its four grounds (married official, official with
   dependent children, registered non-marital partner under the four conditions of
   Art. 1(2)(c), special decision), the spouse's income above the annual basic salary of AST 3
   step 2 weighted (Art. 1(3)), one allowance for two spouses in the service of the Union
   (Art. 1(4)) and payment to the persons having custody, divided by the number of children
   (Art. 1(5)).
2. Annex VII Art. 2: the dependent child allowance (EUR 527.06 per child), the definition of a
   dependent child (Art. 2(2)), the age limits of 18 and 26 (Art. 2(3)), persons treated as
   dependent children (Art. 2(4)), the child unable to earn a livelihood (Art. 2(5)), one
   allowance per child (Art. 2(6)), payment to the person having custody (Art. 2(7)); and the
   double allowance of Art. 67(3).
3. Annex VII Art. 3: the education allowance (actual costs up to EUR 357.62, twice that amount
   at 50 km, fee-charging school condition and its exceptions, the period of entitlement) and
   the flat EUR 128.76 below school age.
4. Arts. 67(2), 67(4) and 68: deduction of allowances of like nature paid from other sources,
   payment to another person with the weighting of the country of residence, continuation
   under Art. 41.
5. Art. 68a with Annex IVa Arts. 1, 3 and 4: part-time pay, with the components that are not
   reduced, and the half-time work before retirement (60 % or the service percentage plus
   10 %).
6. Art. 70: full remuneration, pension or invalidity allowance until the end of the third month
   after the month of death.
7. Art. 72: reimbursement rates of 80 %, 85 % and 100 % and the exclusion of 100 % for Art. 73
   cases, the insured persons (spouse not covered elsewhere, partner under the first three
   conditions), the official's share of the contribution (one third, at most 2 % of basic
   salary), continued cover after leaving the service (paras. 1a, 1b, 2, 2a, 2c) with the
   contribution bases and the AST 1 floor (para. 2b), special reimbursement (para. 3), and
   the deduction of reimbursements under another statutory scheme (para. 4).
8. Art. 73: cover from entry into the service, the contribution of at most 0.1 %, the death lump
   sum (five annual basic salaries, the order of beneficiaries, at least 25 % to the spouse),
   the total and partial permanent invalidity lump sums, and the medical expenses not covered
   by Art. 72.
9. Arts. 74 to 76: the birth and adoption grant, the transport of the body, and the conditions
   of gifts, loans and advances.

## Assumptions a reviewer should look at

* Art. 1d(1): a non-marital partnership meeting all four conditions of Annex VII
  Art. 1(2)(c) is treated as marriage, so the spouse rules (Annex VII Art. 1(3), (4),
  Arts. 72(1) and 75) apply to such a partner. Condition (iv), no access to legal marriage, is
  an input meaning practical and effective access (Civil Service Tribunal, F-86/09 W v
  Commission, 14 October 2010, paras. 44 and 45: a formal reading could make the right
  "theoretical and illusory"; the refusal of the household allowance was annulled). W was a
  member of the contract staff, to whom Annex VII applies through the CEOS; the judgment
  interpreted point (iv) as inserted by Regulation (EC, Euratom) No 723/2004 (M112), unchanged
  since.
* Art. 72(1), second subparagraph, requires only the first three conditions: a couple with
  access to marriage has sickness cover but no household allowance under point (c)
  (`partner_sickness_without_household`).
* Annex VII Art. 1(3): the threshold is twelve times the Art. 66 salary of AST 3 step 2,
  weighted by the coefficient of the country where the spouse works (an input).
* Annex VII Art. 1(4): with equal basic salaries the allowance goes to the first spouse given.
* Annex VII Art. 2(3): "between eighteen and twenty-six" covers ages 18 to 25. The age limits
  apply to every child within Art. 2(2), including a child in guardianship (T-283/17 SH did not
  decide that point); persons treated as dependent children under Art. 2(4) are not subject to
  them, and the doubling of Art. 67(3), which speaks of "the child concerned", is not applied to
  them.
* Annex VII Art. 2(2), third subparagraph: only a judicial decision based on the law of a
  Member State counts (General Court, T-283/17 SH v Commission, 12 December 2018: guardianship
  under the law of a third country does not, action dismissed; the subparagraph was inserted by
  Regulation No 723/2004, M112, and has not changed since).
* Arts. 67(2) and 68: an allowance of like nature (same purpose: F-83/10 Giannakouris v
  Commission, 5 June 2012, para. 29) is deducted from the corresponding allowance only, floored
  at zero, with no spill-over to the others (para. 34: a national study grant deducted from the
  education allowance). `perKind_ge_pooled` proves that a pooled deduction would never pay
  more. Art. 67(2) has read the same since Regulation (Euratom, ECSC, EEC) No 1473/72 (M23), so
  Giannakouris and T-312/02 Gussetti interpreted the present text.
* Art. 67(3): the three conditions are cumulative (General Court, T-671/24 GY v Commission,
  17 December 2025, para. 48, on the text of Regulation (EU, Euratom) No 1023/2013, M131, now in
  force).
* Annex IVa Art. 4, second paragraph: "the amount exceeding 50 % of the basic salary" is what
  was received above 50 % of the full-time basic salary over the period.
* Art. 70: the month of death is paid in full and three more monthly amounts follow.
* Art. 72(1): the total contribution rate is fixed by the joint rules (an input). For pensioners
  (paras. 2 to 2b) the official's share follows para. 1 with the contribution base in place of
  the basic salary; under paras. 1a and 2c the person bears half.
* Art. 72(1a): the application is in time until the last day of the month following the month
  in which service terminates; cover runs until the same date six months after termination.
* Art. 72(2a): for survivors of a former official who left before pensionable age the base is,
  as the text says, "the former official's pension" before the Art. 9 reduction of Annex VIII.
  The floor of para. 2b applies to orphans' pensions as survivors' pensions.
* Art. 72(4): "the total which they would receive by way of reimbursement" is the Union
  reimbursement plus the other statutory one; the excess over the Union reimbursement (that is,
  the other reimbursement) is deducted, so the Union scheme pays the difference
  (`jsis_plus_other`). The French text reads the same. `otherReading_overpays` shows that
  comparing the other reimbursement alone with the Union one would pay more than the
  expenditure.
* Art. 73(2)(a): the spouse receives the share given by the law of succession (an input) or 25 %
  of the lump sum if more, rounded up to the cent; the rest goes to the children.
* Art. 73(3): the rules cover the expenditure only up to what Art. 72 left unpaid.
* Art. 74(2): "not less than seven months" is counted in completed months of pregnancy.
* Art. 75: "who lived as part of the official's household" qualifies only "any other dependent
  person", not the spouse or a dependent child.

## Not modelled

The joint sickness insurance rules (reimbursement ceilings, recognition of serious illnesses:
see F-76/15 FY v Council, 28 April 2016, which annulled the refusal of the settlement office
to extend that recognition, on Art. 72(1) in the version of Regulation (EEC, Euratom, ECSC)
No 2074/83, M56), the rules on accident cover (excluded risks, the invalidity scale,
the annuity that may replace the lump sums), the general implementing provisions on family
allowances (including the conditions of a special decision under Annex VII Art. 1(2)(d),
applied in T-146/24 CV v Commission, 4 June 2025, where the General Court held that maintenance
paid to a former spouse is not a family responsibility and dismissed the action; point (d)
dates from Regulation No 558/73, M25, relettered by Regulation No 723/2004), and the
amount of the special reimbursement of Art. 72(3): all inputs. Also not modelled: the currency
of payment of Art. 67(4), the acquisition of pension rights during part-time work (Annex IVa
Art. 3, second paragraph, which concerns Arts. 77 and 83), Annex IVa Arts. 1 and 2 except the
half-time minimum, the family allowances of pensioners (Art. 81) and survivors' pensions
(Annex VIII), the expatriation allowance (Art. 69) and the expenses of Art. 71.
-/

namespace EuLaw.Institutions.StaffSocialSecurity

open EuLaw.Time EuLaw.Institutions.StaffRegulations

/-- Month number of a date (year times twelve plus month), to compare months. -/
def monthIndex (d : Date) : Nat := d.year * 12 + d.month

/-- The last day of the month of a date. -/
def endOfMonth (d : Date) : Date := ⟨d.year, d.month, daysInMonth d.year d.month⟩

/-- A percentage in basis points of an amount, rounded down. -/
def pct (amount rateBp : Nat) : Nat := amount * rateBp / 10000

theorem pct_le (a r : Nat) (h : r ≤ 10000) : pct a r ≤ a := by
  unfold pct
  have : a * r ≤ a * 10000 := Nat.mul_le_mul_left a h
  exact Nat.div_le_of_le_mul (by omega)

theorem pct_mono {a b : Nat} (r : Nat) (h : a ≤ b) : pct a r ≤ pct b r :=
  Nat.div_le_div_right (Nat.mul_le_mul_right r h)

/-! ## Art. 67(1): the family allowances -/

/-- Art. 67(1): family allowances comprise (a) the household allowance, (b) dependent child
    allowances and (c) the education allowance. -/
inductive FamilyAllowance where
  | household
  | dependentChild
  | education
  deriving DecidableEq, Repr

/-! ## Annex VII Art. 1: household allowance -/

/-- Annex VII Art. 1(1): basic amount of the household allowance, EUR 241.21 (2025 update). -/
def householdBasicAmount : Nat := 24121

/-- Annex VII Art. 1(1): the household allowance adds 2 % of the official's basic salary. -/
def householdSalaryRateBp : Nat := 200

/-- Annex VII Art. 1(1): the household allowance for a basic salary. -/
def householdAllowanceAmount (basic : Nat) : Nat :=
  householdBasicAmount + pct basic householdSalaryRateBp

/-- A higher basic salary never gives a lower household allowance. -/
theorem householdAllowanceAmount_mono {a b : Nat} (h : a ≤ b) :
    householdAllowanceAmount a ≤ householdAllowanceAmount b := by
  unfold householdAllowanceAmount
  have := pct_mono householdSalaryRateBp h
  omega

/-- Annex VII Art. 1(2)(c): a registered stable non-marital partnership. -/
structure Partnership where
  /-- (i) a legal document recognised by a Member State or one of its competent authorities. -/
  legalDocument : Bool
  /-- (ii) neither partner is married or in another non-marital partnership. -/
  noOtherRelationship : Bool
  /-- (iii) the partners are not related in the ways listed. -/
  notRelated : Bool
  /-- (iv), negated: the couple has practical and effective access to legal marriage in a
      Member State (all the conditions of its legislation are met; F-86/09 W v Commission). -/
  accessToMarriage : Bool
  deriving DecidableEq, Repr

/-- Annex VII Art. 1(2)(c)(i) to (iii): the first three conditions, which Art. 72(1), second
    subparagraph, requires for sickness insurance. -/
def Partnership.firstThree (p : Partnership) : Bool :=
  p.legalDocument && p.noOtherRelationship && p.notRelated

/-- Annex VII Art. 1(2)(c): all four conditions; Art. 1d(1) then treats the partnership as
    marriage. -/
def Partnership.recognised (p : Partnership) : Bool := p.firstThree && !p.accessToMarriage

/-- The family situation of an official for the household allowance. -/
structure Household where
  married : Bool
  partnership : Option Partnership := none
  /-- Dependent children within the meaning of Annex VII Art. 2(2) and (3) (persons treated as
      dependent children under Art. 2(4) do not count for Art. 1(2)(b)). -/
  dependentChildren : Nat := 0
  /-- Annex VII Art. 1(2)(d): special reasoned decision of the appointing authority. -/
  specialDecision : Bool := false
  /-- Annex VII Art. 1(3): annual income of the gainfully employed spouse before tax, cents. -/
  spouseIncome : Nat := 0
  /-- Weighting of the country where the spouse works, in basis points (10000 = 100). -/
  spouseWeighting : Nat := 10000
  /-- Annex VII Art. 1(3): special decision granting the allowance despite that income. -/
  incomeSpecialDecision : Bool := false
  deriving DecidableEq, Repr

/-- Annex VII Art. 1(2)(c) with Art. 1d(1): the official has a recognised partner. -/
def Household.recognisedPartner (h : Household) : Bool :=
  match h.partnership with
  | some p => p.recognised
  | none => false

/-- A spouse, or a partner treated as a spouse under Art. 1d(1). -/
def Household.hasSpouse (h : Household) : Bool := h.married || h.recognisedPartner

/-- Annex VII Art. 1(2): the four grounds of the household allowance: (a) married official,
    (b) widowed, divorced, legally separated or unmarried official with dependent children,
    (c) registered partner, (d) special decision for an official who actually assumes family
    responsibilities. -/
def householdGround (h : Household) : Bool :=
  h.married || (!h.married && 0 < h.dependentChildren) || h.recognisedPartner ||
    h.specialDecision

/-- The Art. 66 basic monthly salary of AST 3, step 2. -/
def ast3Step2Salary : Nat := (basicSalary ⟨.AST, 3⟩ 2).getD 0

theorem ast3Step2Salary_eq : ast3Step2Salary = 500816 := by decide

/-- Annex VII Art. 1(3): the basic annual salary of an official in AST 3, step 2, weighted at the
    rate for the country where the spouse works. -/
def spouseIncomeThreshold (weightingBp : Nat) : Nat := pct (12 * ast3Step2Salary) weightingBp

/-- Annex VII Art. 1(3): the spouse's income bars the allowance, unless the couple has
    dependent children or the appointing authority decides otherwise. -/
def spouseIncomeBars (h : Household) : Bool :=
  h.hasSpouse && decide (spouseIncomeThreshold h.spouseWeighting < h.spouseIncome) &&
    h.dependentChildren == 0 && !h.incomeSpecialDecision

/-- Annex VII Art. 1(2) and (3): entitlement to the household allowance. -/
def householdEntitled (h : Household) : Bool := householdGround h && !spouseIncomeBars h

/-- Annex VII Art. 1(3), second sentence: with dependent children the spouse's income never
    removes the allowance. -/
theorem children_keep_household (h : Household) (hc : 0 < h.dependentChildren) :
    householdEntitled h = true := by
  have h1 : (h.dependentChildren == 0) = false := by
    cases hd : h.dependentChildren with
    | zero => omega
    | succ n => rfl
  have h2 : decide (0 < h.dependentChildren) = true := by simp [hc]
  cases hm : h.married <;> simp [householdEntitled, householdGround, spouseIncomeBars, h1, h2, hm]

/-- Annex VII Art. 1(4): when both spouses are in the service of the Union and both entitled,
    the allowance is paid only to the one whose basic salary is the higher (assumption: the first
    one if equal). The result says whether each spouse receives it. -/
def couplePayee (basicA basicB : Nat) : Bool × Bool :=
  if basicB ≤ basicA then (true, false) else (false, true)

/-- Annex VII Art. 1(4): exactly one of the two spouses receives the household allowance. -/
theorem couplePayee_exactly_one (a b : Nat) :
    ((couplePayee a b).1 != (couplePayee a b).2) = true := by
  unfold couplePayee
  split <;> rfl

/-- Annex VII Art. 1(4): the household allowance of the couple is computed on the higher basic
    salary. -/
def coupleHouseholdAllowance (basicA basicB : Nat) : Nat :=
  householdAllowanceAmount (max basicA basicB)

/-- Annex VII Art. 1(5), second subparagraph: the household allowance divided among the persons
    having custody of the children, by the number of children in the care of each. -/
def splitByChildren (amount : Nat) (children : List Nat) : List Nat :=
  children.map (fun k => amount * k / children.sum)

theorem sum_map_div_le (a n : Nat) :
    ∀ l : List Nat, (l.map (fun k => a * k / n)).sum ≤ a * l.sum / n
  | [] => by simp
  | k :: l => by
    have ih := sum_map_div_le a n l
    have := @Nat.div_add_div_le_add_div (a * k) (a * l.sum) n
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    omega

/-- Annex VII Art. 1(5): the shares paid to the persons having custody never exceed the
    allowance. -/
theorem splitByChildren_le (amount : Nat) (children : List Nat) :
    (splitByChildren amount children).sum ≤ amount := by
  unfold splitByChildren
  exact Nat.le_trans (sum_map_div_le amount children.sum children)
    (Nat.div_le_of_le_mul (Nat.le_of_eq (Nat.mul_comm _ _)))

/-- Annex VII Art. 1(5), third subparagraph: a person paid the allowance in the official's name
    who is also entitled in his or her own right receives the higher of the two only. -/
def custodianHousehold (own inOfficialsName : Nat) : Nat := max own inOfficialsName

/-! ## Annex VII Art. 2 and Art. 67(3): dependent child allowance -/

/-- Annex VII Art. 2(1): EUR 527.06 per month for each dependent child (2025 update). -/
def childAllowanceAmount : Nat := 52706

/-- Annex VII Art. 2(2): the link between the child and the official. -/
inductive ChildLink where
  /-- Legitimate, natural or adopted child of the official or of the spouse, or a child for
      whom an adoption procedure has started (first and second subparagraphs). -/
  | ownChild
  /-- A child whom the official has a responsibility to maintain under a judicial decision on
      the protection of minors (third subparagraph); `memberStateLaw` says whether the decision
      is based on the legislation of a Member State (T-283/17 SH v Commission). -/
  | guardianship (memberStateLaw : Bool)
  /-- Any other child. -/
  | other
  deriving DecidableEq, Repr

/-- A child of an official's household. -/
structure Child where
  link : ChildLink
  /-- Annex VII Art. 2(2): actually being maintained by the official. -/
  maintained : Bool := true
  age : Nat
  /-- Annex VII Art. 2(3)(b): receiving educational or vocational training. -/
  training : Bool := false
  /-- Annex VII Art. 2(3)(b): application with supporting evidence. -/
  applied : Bool := false
  /-- Annex VII Art. 2(5): prevented by serious illness or invalidity from earning a
      livelihood (the allowance continues irrespective of age). -/
  unableToEarn : Bool := false
  /-- Art. 67(3): disability or long-term illness established by medical documents. -/
  disability : Bool := false
  /-- Art. 67(3): which involves the official in heavy expenditure. -/
  heavyExpenditure : Bool := false
  /-- Art. 67(3): special reasoned decision of the appointing authority. -/
  doublingDecision : Bool := false
  deriving DecidableEq, Repr

/-- Annex VII Art. 2(2): the child is a dependent child. -/
def Child.isDependent (c : Child) : Bool :=
  match c.link with
  | .ownChild => c.maintained
  | .guardianship ms => ms
  | .other => false

/-- Annex VII Art. 2(3) and (5): automatically under 18, on application from 18 to 25 in
    training, and irrespective of age while unable to earn a livelihood. -/
def Child.ageCondition (c : Child) : Bool :=
  decide (c.age < 18) || (decide (c.age < 26) && c.training && c.applied) || c.unableToEarn

/-- Annex VII Art. 2(1) to (3) and (5): the dependent child allowance is due. -/
def Child.allowanceDue (c : Child) : Bool := c.isDependent && c.ageCondition

/-- Art. 67(3): the allowance is doubled; the conditions are cumulative (T-671/24 GY v
    Commission, para. 48). -/
def Child.doubled (c : Child) : Bool := c.disability && c.heavyExpenditure && c.doublingDecision

/-- Annex VII Art. 2(1) and Art. 67(3): the monthly allowance for a child. -/
def Child.allowance (c : Child) : Nat :=
  if c.allowanceDue then (if c.doubled then 2 else 1) * childAllowanceAmount else 0

/-- Annex VII Art. 2(3): from age 26 only a child unable to earn a livelihood keeps the
    allowance. -/
theorem no_allowance_from_26 (c : Child) (ha : 26 ≤ c.age) (hu : c.unableToEarn = false) :
    c.allowanceDue = false := by
  have h1 : decide (c.age < 18) = false := by simp; omega
  have h2 : decide (c.age < 26) = false := by simp; omega
  simp [Child.allowanceDue, Child.ageCondition, h1, h2, hu]

/-- Art. 67(3): the allowance is at most doubled, and doubled only with all three conditions. -/
theorem allowance_le_double (c : Child) : c.allowance ≤ 2 * childAllowanceAmount := by
  unfold Child.allowance
  split
  · split <;> decide
  · decide

theorem not_doubled_without_heavy_expenditure (c : Child) (h : c.heavyExpenditure = false) :
    c.allowance ≤ childAllowanceAmount := by
  have hd : c.doubled = false := by simp [Child.doubled, h]
  unfold Child.allowance
  simp [hd]
  split <;> decide

/-- Annex VII Art. 2(4): a person whom the official has a legal responsibility to maintain may
    exceptionally be treated as a dependent child. -/
structure AssimilatedPerson where
  legalResponsibility : Bool
  heavyExpenditure : Bool
  /-- Special reasoned decision of the appointing authority, based on supporting documents. -/
  specialDecision : Bool
  deriving DecidableEq, Repr

/-- Annex VII Art. 2(4): the person is treated as a dependent child. -/
def AssimilatedPerson.treated (p : AssimilatedPerson) : Bool :=
  p.legalResponsibility && p.heavyExpenditure && p.specialDecision

/-- Annex VII Art. 2(1) and (4): the allowance for a person treated as a dependent child, with no
    age limit (Art. 2(3) speaks of children) and without the doubling of Art. 67(3) (assumption:
    it speaks of "the child concerned"). -/
def AssimilatedPerson.allowance (p : AssimilatedPerson) : Nat :=
  if p.treated then childAllowanceAmount else 0

/-- Annex VII Art. 2(6): not more than one allowance for any one child, even where both parents
    are in the service of the Union. The list gives the children claimed by both parents (by an
    identifier); each is paid once. -/
def childAllowancesPaid (claims : List Nat) : Nat := claims.eraseDups.length * childAllowanceAmount

/-! ## Annex VII Art. 3: education allowance -/

/-- Annex VII Art. 3(1): maximum monthly education allowance, EUR 357.62 (2025 update). -/
def educationMax : Nat := 35762

/-- Annex VII Art. 3(2): flat monthly allowance below school age, EUR 128.76 (2025 update). -/
def preschoolAllowance : Nat := 12876

/-- Kind of establishment attended full time. -/
inductive Establishment where
  | primary
  | secondary
  | higherEducation
  deriving DecidableEq, Repr

/-- The schooling of a dependent child within the meaning of Annex VII Art. 2(2). -/
structure Schooling where
  age : Nat
  /-- Regular full-time attendance, if any. -/
  attends : Option Establishment
  /-- The primary or secondary school charges fees. -/
  feeCharging : Bool := false
  /-- Actual monthly education costs other than school transport, cents. -/
  fees : Nat := 0
  /-- Actual monthly cost of school transport, cents. -/
  transport : Nat := 0
  /-- Annex VII Art. 3(1), third subparagraph: one of its three indents applies (50 km from a
      European school or a school in the official's language, or the higher education case). -/
  distance : Bool := false
  /-- The child has finished its education (no longer attends, and is not before school). -/
  leftSchool : Bool := false
  deriving DecidableEq, Repr

/-- Annex VII Art. 3(1): the ceiling, twice the maximum in the cases of the third
    subparagraph. -/
def educationCeiling (distance : Bool) : Nat := if distance then 2 * educationMax else educationMax

/-- Annex VII Art. 3(1) and (2): the monthly education allowance. Below five years or not yet
    in regular full-time attendance at school, the flat amount of Art. 3(2); nothing once the
    child has left school; otherwise the actual costs up to the ceiling, where the fees of a
    primary or secondary school count only if it charges fees, except in the cases of the third
    subparagraph, and school transport always counts. Nothing from age 26 (Art. 3(1), second
    subparagraph; the age in years stands for the month, which `educationPeriod` gives
    exactly). -/
def educationAllowance (s : Schooling) : Nat :=
  match s.attends with
  | none => if s.leftSchool then 0 else preschoolAllowance
  | some e =>
    if s.age < 5 then preschoolAllowance
    else if 26 ≤ s.age then 0
    else
      let fees := if e = .higherEducation || s.feeCharging || s.distance then s.fees else 0
      min (fees + s.transport) (educationCeiling s.distance)

/-- Annex VII Art. 3(1): the allowance never exceeds twice the maximum. -/
theorem educationAllowance_le (s : Schooling) : educationAllowance s ≤ 2 * educationMax := by
  unfold educationAllowance educationCeiling
  split
  · split <;> decide
  · split
    · decide
    · split
      · omega
      · exact Nat.le_trans (Nat.min_le_right _ _) (by split <;> omega)

/-- Annex VII Art. 3(1): at school age the allowance never exceeds the actual costs. -/
theorem educationAllowance_le_costs (s : Schooling) (e : Establishment)
    (ha : s.attends = some e) (h5 : 5 ≤ s.age) :
    educationAllowance s ≤ s.fees + s.transport := by
  unfold educationAllowance
  simp only [ha, show ¬ s.age < 5 by omega, ↓reduceIte]
  split
  · omega
  · exact Nat.le_trans (Nat.min_le_left _ _) (by split <;> omega)

/-- Annex VII Art. 3(1), second subparagraph: the allowance is due from the first day of the
    month in which the child begins primary school until the end of the month in which the child
    finishes education or reaches 26, whichever is earlier. -/
def educationPeriod (beginsPrimary finishes birth month : Date) : Bool :=
  monthIndex beginsPrimary ≤ monthIndex month &&
    monthIndex month ≤ min (monthIndex finishes) (monthIndex birth + 26 * 12)

/-! ## Arts. 67(2), 67(4) and 68: other sources, payment to another person, continuation -/

/-- The monthly family allowances under Annex VII Arts. 1 to 3. -/
structure FamilyAllowances where
  household : Nat
  dependentChild : Nat
  education : Nat
  deriving DecidableEq, Repr

/-- The allowance of a kind. -/
def FamilyAllowances.get (a : FamilyAllowances) : FamilyAllowance → Nat
  | .household => a.household
  | .dependentChild => a.dependentChild
  | .education => a.education

/-- An allowance paid from another source, with the Union allowance of like nature (same
    purpose, F-83/10 Giannakouris, para. 29). -/
structure OtherAllowance where
  kind : FamilyAllowance
  amount : Nat
  deriving DecidableEq, Repr

/-- The allowances of like nature paid from other sources for a kind. -/
def otherOfKind (k : FamilyAllowance) : List OtherAllowance → Nat
  | [] => 0
  | o :: l => (if o.kind = k then o.amount else 0) + otherOfKind k l

/-- All the allowances paid from other sources. -/
def otherTotal : List OtherAllowance → Nat
  | [] => 0
  | o :: l => o.amount + otherTotal l

theorem otherTotal_split (l : List OtherAllowance) :
    otherTotal l = otherOfKind .household l + otherOfKind .dependentChild l +
      otherOfKind .education l := by
  induction l with
  | nil => rfl
  | cons o l ih =>
    cases h : o.kind <;> simp [otherTotal, otherOfKind, h, ih] <;> omega

/-- Arts. 67(2) and 68, second paragraph: the allowance of a kind after deduction of the
    allowances of like nature paid from other sources (assumption: per kind, floored at zero).
    The official must declare them: in T-312/02 Gussetti v Commission (1 April 2004) Belgian
    orphan's family allowances were deducted from the dependent child allowance and the
    recovery of the sums overpaid was upheld. -/
def netAllowance (a : FamilyAllowances) (others : List OtherAllowance) (k : FamilyAllowance) :
    Nat :=
  a.get k - otherOfKind k others

/-- The family allowances paid after the deductions. -/
def netTotal (a : FamilyAllowances) (others : List OtherAllowance) : Nat :=
  netAllowance a others .household + netAllowance a others .dependentChild +
    netAllowance a others .education

/-- Art. 67(2): the deduction never increases an allowance. -/
theorem netAllowance_le (a : FamilyAllowances) (o : List OtherAllowance) (k : FamilyAllowance) :
    netAllowance a o k ≤ a.get k := Nat.sub_le _ _

/-- Art. 67(2): an allowance of another kind does not reduce this one. -/
theorem netAllowance_other_kind (a : FamilyAllowances) (o : OtherAllowance)
    (l : List OtherAllowance) (k : FamilyAllowance) (h : o.kind ≠ k) :
    netAllowance a (o :: l) k = netAllowance a l k := by
  simp [netAllowance, otherOfKind, h]

/-- Arts. 67(2) and 68: deducting per kind never pays less than deducting all the other
    allowances from the total. -/
theorem perKind_ge_pooled (a : FamilyAllowances) (l : List OtherAllowance) :
    a.household + a.dependentChild + a.education - otherTotal l ≤ netTotal a l := by
  rw [otherTotal_split]
  simp only [netTotal, netAllowance, FamilyAllowances.get]
  omega

/-- Art. 67(4): family allowances paid to a person other than the official (Annex VII
    Arts. 1(5), 2(7) and 3(1)) carry the weighting of the country of residence inside the Union,
    or 100 outside it (`none`); the conversion into the currency of that country is not
    modelled. -/
def paidToOtherPerson (amount : Nat) (weightingBp : Option Nat) : Nat :=
  pct amount (weightingBp.getD 10000)

/-- The situation of an official for Art. 68. -/
inductive ServiceSituation where
  | activeEmployment
  /-- Entitled to the allowance of Art. 41 (non-active status). -/
  | art41Allowance
  /-- Entitled to the allowance of Art. 34 or 42 of the former ECSC Staff Regulations. -/
  | formerEcscAllowance
  | other
  deriving DecidableEq, Repr

/-- Art. 68, first paragraph: the family allowances continue to be payable in active
    employment and under Art. 41 or Arts. 34 and 42 of the former ECSC Staff Regulations. Other
    situations (pensioners, Art. 81) are outside this module. -/
def familyAllowancesContinue : ServiceSituation → Bool
  | .activeEmployment | .art41Allowance | .formerEcscAllowance => true
  | .other => false

/-! ## Art. 68a and Annex IVa: part-time work -/

/-- The monthly remuneration of an official working full time, by component. -/
structure Pay where
  basic : Nat
  /-- The basic amount of the household allowance (Annex VII Art. 1(1)), 0 if not entitled. -/
  householdBasic : Nat := 0
  /-- The 2 % part of the household allowance. -/
  householdSalaryPart : Nat := 0
  dependentChild : Nat := 0
  education : Nat := 0
  /-- Other elements of remuneration, for example the expatriation allowance. -/
  otherElements : Nat := 0
  deriving DecidableEq, Repr

/-- Full-time remuneration. -/
def Pay.full (p : Pay) : Nat :=
  p.basic + p.householdBasic + p.householdSalaryPart + p.dependentChild + p.education +
    p.otherElements

/-- Annex IVa Art. 1, first paragraph: part-time work may not be less than half the normal
    working time. -/
def partTimeAllowed (timeBp : Nat) : Bool := 5000 ≤ timeBp && timeBp ≤ 10000

/-- Art. 68a and Annex IVa Art. 3, first paragraph: the percentage of remuneration corresponding
    to the time worked, not applied to the dependent child allowance, the basic amount of the
    household allowance or the education allowance. -/
def partTimePay (p : Pay) (timeBp : Nat) : Nat :=
  pct (p.basic + p.householdSalaryPart + p.otherElements) timeBp + p.householdBasic +
    p.dependentChild + p.education

/-- Annex IVa Art. 3: part-time pay never exceeds full-time pay. -/
theorem partTimePay_le_full (p : Pay) (t : Nat) (h : t ≤ 10000) : partTimePay p t ≤ p.full := by
  have := pct_le (p.basic + p.householdSalaryPart + p.otherElements) t h
  simp only [partTimePay, Pay.full]
  omega

/-- Annex IVa Art. 3: the child, education and basic household amounts are kept in full. -/
theorem partTimePay_keeps_family (p : Pay) (t : Nat) :
    p.householdBasic + p.dependentChild + p.education ≤ partTimePay p t := by
  simp only [partTimePay]
  omega

/-- Annex IVa Art. 4(a) and (b): half-time work under Art. 55a(2)(g) is paid the higher of 60 %
    of the full-time basic salary and the percentage of years of service within the meaning of
    Annex VIII (an input, in basis points) plus 10 %. -/
def halfTimeBasic (fullBasic serviceBp : Nat) : Nat := pct fullBasic (max 6000 (serviceBp + 1000))

theorem halfTimeBasic_ge_60 (b s : Nat) : pct b 6000 ≤ halfTimeBasic b s :=
  Nat.div_le_div_right (Nat.mul_le_mul_left b (Nat.le_max_left _ _))

/-- Annex IVa Art. 4, second paragraph: on ceasing half-time work without retiring, the official
    repays what exceeded 50 % of the full-time basic salary over the period. -/
def halfTimeRepayment (received fullBasicOverPeriod : Nat) (retires : Bool) : Nat :=
  if retires then 0 else received - fullBasicOverPeriod / 2

/-! ## Art. 70: death of an official or of a pensioner -/

/-- Art. 70: the surviving spouse or dependent children receive the deceased's full
    remuneration (or pension or invalidity allowance) until the end of the third month after
    the month of death. -/
def remunerationEnd (death : Date) : Date := endOfMonth (death.addMonths 3)

/-- Art. 70: the period ends three months after the month of death. -/
theorem remunerationEnd_month (d : Date) (h : 1 ≤ d.month) :
    monthIndex (remunerationEnd d) = monthIndex d + 3 := by
  simp only [monthIndex, remunerationEnd, endOfMonth, Date.addMonths]
  omega

/-- Art. 70 (assumption: the month of death is paid in full): the amount paid from the month of
    death on, if there is a surviving spouse or a dependent child. -/
def art70Amount (monthly : Nat) (spouseOrDependentChild : Bool) : Nat :=
  if spouseOrDependentChild then 4 * monthly else 0

/-! ## Art. 72: sickness insurance -/

/-- A medical expense. -/
structure Expense where
  /-- Art. 72(1): consultations and visits, surgical operations, hospitalisation,
      pharmaceutical products, radiology, analyses, laboratory tests and prostheses on medical
      prescription except dental prostheses. -/
  listedService : Bool := false
  /-- Art. 72(1): tuberculosis, poliomyelitis, cancer, mental illness and other illnesses
      recognised as of comparable seriousness, early detection screening, confinement. -/
  fullRateCase : Bool := false
  /-- The occupational disease or accident has given rise to the application of Art. 73. -/
  art73 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 72(1): 80 %, increased to 85 % for the listed services and to 100 % for the serious
    illnesses, screening and confinement, but never 100 % in an Art. 73 case. -/
def reimbursementRateBp (e : Expense) : Nat :=
  if e.fullRateCase && !e.art73 then 10000 else if e.listedService then 8500 else 8000

/-- Art. 72(1): the reimbursement of the expenditure recognised under the joint rules. -/
def reimbursement (e : Expense) (recognised : Nat) : Nat := pct recognised (reimbursementRateBp e)

theorem reimbursementRate_bounds (e : Expense) :
    8000 ≤ reimbursementRateBp e ∧ reimbursementRateBp e ≤ 10000 := by
  unfold reimbursementRateBp
  split
  · omega
  · split <;> omega

/-- Art. 72(1), last sentence: no reimbursement at 100 % in an Art. 73 case. -/
theorem art73_no_full_rate (e : Expense) (h : e.art73 = true) : reimbursementRateBp e ≤ 8500 := by
  unfold reimbursementRateBp
  simp [h]
  split <;> omega

theorem reimbursement_le (e : Expense) (r : Nat) : reimbursement e r ≤ r :=
  pct_le r _ (reimbursementRate_bounds e).2

/-- A member of the official's family for Art. 72(1). -/
inductive Member where
  | official
  /-- `coveredElsewhere`: eligible for benefits of the same nature and of the same level by
      virtue of any other legal provision or regulations. -/
  | spouse (coveredElsewhere : Bool)
  /-- An unmarried partner (Art. 72(1), second subparagraph). -/
  | partner (p : Partnership) (coveredElsewhere : Bool)
  /-- A child or other dependant within the meaning of Annex VII Art. 2, including a person
      treated as a dependent child. -/
  | dependant
  | other
  deriving DecidableEq, Repr

/-- Art. 72(1): the insured persons. The partner is treated as the spouse where the first three
    conditions of Annex VII Art. 1(2)(c) are met. -/
def insured : Member → Bool
  | .official => true
  | .spouse e => !e
  | .partner p e => p.firstThree && !e
  | .dependant => true
  | .other => false

/-- Art. 72(1), second subparagraph, against Annex VII Art. 1(2)(c)(iv): a registered couple with
    access to legal marriage has sickness cover but no household allowance under point (c). -/
theorem partner_sickness_without_household :
    let p : Partnership := ⟨true, true, true, true⟩
    insured (.partner p false) = true ∧
      householdEntitled { married := false, partnership := some p } = false := by
  decide

/-- Art. 72(1), fourth subparagraph: the official bears one third of the contribution, at most
    2 % of the basic salary. The total contribution (rate fixed by the joint rules, in basis
    points) is an input. Under Annex IVa Art. 3 the base of a part-time official is the full-time
    basic salary. -/
def officialShare (rateBp basic : Nat) : Nat := min (pct basic rateBp / 3) (pct basic 200)

theorem officialShare_le_two_percent (r b : Nat) : officialShare r b ≤ pct b 200 :=
  Nat.min_le_right _ _

theorem officialShare_le_third (r b : Nat) : officialShare r b ≤ pct b r / 3 :=
  Nat.min_le_left _ _

/-- Art. 72(1a) and (2c): the person bears half the contribution calculated on the last basic
    salary. -/
def halfShare (rateBp base : Nat) : Nat := pct base rateBp / 2

/-- Art. 72(1a), first subparagraph: the application is made not later than one month following
    that in which service terminates (assumption: by the last day of the following month). -/
def applicationDeadline (termination : Date) : Date := endOfMonth (termination.addMonths 1)

/-- A former official applying under Art. 72(1a). -/
structure Leaver where
  termination : Date
  application : Date
  gainful : Bool
  /-- Art. 72(1a), second subparagraph: serious or protracted illness contracted before leaving,
      notified within the six months, medical examination, decision of the appointing authority
      after consulting the medical officer. -/
  seriousIllness : Bool := false
  deriving DecidableEq, Repr

/-- Art. 72(1a): cover on a day after termination, for at most six months, if the person is not
    in gainful employment and applied in time; neither limit applies in the case of serious
    illness. -/
def leaverCovered (l : Leaver) (day : Date) : Bool :=
  !l.gainful && decide (l.termination.toDays ≤ day.toDays) &&
    (l.seriousIllness ||
      (decide (l.application.toDays ≤ (applicationDeadline l.termination).toDays) &&
        decide (day.toDays ≤ (l.termination.addMonths 6).toDays)))

/-- Art. 72(1a): without the serious-illness decision, no cover beyond six months. -/
theorem leaver_six_months (l : Leaver) (day : Date) (h : l.seriousIllness = false)
    (hc : leaverCovered l day = true) : day.toDays ≤ (l.termination.addMonths 6).toDays := by
  simp [leaverCovered, h] at hc
  omega

/-- Art. 72(1b): the ex-spouse, or the child who ceases to be a dependant, not in gainful
    employment, remains insured for one year from the decree absolute or the loss of status,
    without contribution. -/
def exDependantCovered (start day : Date) (gainful : Bool) : Bool :=
  !gainful && decide (start.toDays ≤ day.toDays) &&
    decide (day.toDays < (start.addMonths 12).toDays)

/-- Persons covered after service under Art. 72(2), (2a) and (2c). -/
inductive Former where
  /-- Para. 2: remained in the service until pensionable age. -/
  | retiredAtPensionableAge
  /-- Para. 2: in receipt of an invalidity allowance. -/
  | invalidityAllowance
  /-- Para. 2, second subparagraph: survivor of an official in active employment, of one who
      remained until pensionable age, or of a recipient of an invalidity allowance. -/
  | survivorOfServing
  /-- Para. 2a(i): former official entitled to a retirement pension who left before
      pensionable age. -/
  | retiredEarly
  /-- Para. 2a(ii): survivor of such a former official. -/
  | survivorOfEarlyLeaver
  /-- Para. 2a, third subparagraph: orphan of such a former official. -/
  | orphanOfEarlyLeaver
  /-- Para. 2c: dismissed under Art. 51 and not entitled to a retirement pension. -/
  | dismissedArt51
  deriving DecidableEq, Repr

/-- Art. 72(2), (2a) and (2c): cover after service. Paras. 2a and 2c require that the person is
    not in gainful employment; an orphan of para. 2a must apply. -/
def formerCovered (f : Former) (gainful applied : Bool) : Bool :=
  match f with
  | .retiredAtPensionableAge | .invalidityAllowance | .survivorOfServing => true
  | .retiredEarly | .survivorOfEarlyLeaver | .dismissedArt51 => !gainful
  | .orphanOfEarlyLeaver => !gainful && applied

/-- The amounts from which the contribution after service is calculated. -/
structure FormerAmounts where
  /-- The pension, invalidity allowance, survivor's or orphan's pension paid. -/
  pension : Nat
  /-- Para. 2a: the former official's pension before the reduction of Annex VIII Art. 9. -/
  pensionBeforeReduction : Nat := 0
  /-- Para. 2c: the last basic salary. -/
  lastBasicSalary : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 72(2), (2a) and (2c): the amount by reference to which the contribution is
    calculated. -/
def rawBase : Former → FormerAmounts → Nat
  | .retiredAtPensionableAge, a => a.pension
  | .invalidityAllowance, a => a.pension
  | .survivorOfServing, a => a.pension
  | .retiredEarly, a => a.pensionBeforeReduction
  | .survivorOfEarlyLeaver, a => a.pensionBeforeReduction
  | .orphanOfEarlyLeaver, a => a.pension
  | .dismissedArt51, a => a.lastBasicSalary

/-- Art. 72(2b): the floor applies to persons entitled to a retirement or a survivor's pension
    (assumption: orphans' pensions included), not to the invalidity allowance nor under
    para. 2c. -/
def floorApplies : Former → Bool
  | .invalidityAllowance | .dismissedArt51 => false
  | _ => true

/-- Art. 72(2b): the contribution base, at least the basic salary of AST 1 step 1. -/
def contributionBase (f : Former) (a : FormerAmounts) : Nat :=
  if floorApplies f then max (rawBase f a) minimumSubsistence else rawBase f a

/-- Art. 72(2b): the contribution of a pensioner is never calculated on less than AST 1
    step 1. -/
theorem contributionBase_floor (f : Former) (a : FormerAmounts) (h : floorApplies f = true) :
    minimumSubsistence ≤ contributionBase f a := by
  simp only [contributionBase, h, ↓reduceIte]
  exact Nat.le_max_right _ _

/-- Art. 72(2b) does not cover the invalidity allowance: a low allowance is the base itself. -/
theorem invalidity_no_floor :
    contributionBase .invalidityAllowance { pension := 300000 } < minimumSubsistence := by
  decide

/-- Art. 72(1), (2) to (2c): the share borne by the person after service (assumption: one third
    capped at 2 % of the base, as in para. 1, except under para. 2c, half). -/
def formerShare (f : Former) (rateBp : Nat) (a : FormerAmounts) : Nat :=
  if f = .dismissedArt51 then halfShare rateBp (contributionBase f a)
  else officialShare rateBp (contributionBase f a)

/-- Art. 72(3): special reimbursement is allowed where the expenditure not reimbursed over any
    twelve months exceeds half the basic monthly salary or pension; its amount follows the
    joint rules. -/
def specialReimbursementDue (unreimbursed12 monthly : Nat) : Bool := monthly < 2 * unreimbursed12

/-- Art. 72(4): the reimbursement of the Union scheme after deduction of the reimbursements
    paid or claimable under another statutory sickness scheme. A private supplementary
    insurance covering the part not reimbursable by the Union scheme is not deducted, so it is
    not an argument. -/
def jsisAfterOther (r1 otherStatutory : Nat) : Nat := r1 - otherStatutory

/-- Art. 72(4): the two schemes together pay the higher of the two reimbursements, so the
    person never receives less than the Union reimbursement alone. -/
theorem jsis_plus_other (r1 o : Nat) : jsisAfterOther r1 o + o = max r1 o := by
  unfold jsisAfterOther
  omega

theorem jsisAfterOther_le (r1 o : Nat) : jsisAfterOther r1 o ≤ r1 := Nat.sub_le _ _

/-- The other reading of Art. 72(4): compare the other reimbursement alone with the Union one
    and deduct only the excess. -/
def otherReading (r1 o : Nat) : Nat := if r1 < o then r1 - (o - r1) else r1

/-- Under the other reading, a person reimbursed 50 % by a national scheme and 80 % by the Union
    scheme would receive 130 % of an expenditure of 100 euros. -/
theorem otherReading_overpays :
    10000 < otherReading 8000 5000 + 5000 ∧ jsisAfterOther 8000 5000 + 5000 ≤ 10000 := by
  decide

/-! ## Art. 73: occupational disease and accident -/

/-- Art. 73(1): the official is insured from the date of entry into the service. -/
def accidentCovered (entry day : Date) : Bool := decide (entry.toDays ≤ day.toDays)

/-- Art. 73(1): the official contributes to the cost of non-occupational risks up to 0.1 % of
    the basic salary; the amount set by the rules is an input. -/
def accidentShare (rulesAmount basic : Nat) : Nat := min rulesAmount (pct basic 10)

theorem accidentShare_le (r b : Nat) : accidentShare r b ≤ pct b 10 := Nat.min_le_right _ _

/-- Art. 73(2)(a) and (b): the annual basic salary is calculated by reference to the salary
    received during the twelve months before the accident (the list of monthly amounts). -/
def annualBasic (twelveMonths : List Nat) : Nat := twelveMonths.sum

/-- Art. 73(2)(a): the death lump sum, five times the annual basic salary. -/
def deathLumpSum (annual : Nat) : Nat := 5 * annual

/-- Art. 73(2)(b): total permanent invalidity, eight times the annual basic salary. -/
def totalInvalidityLumpSum (annual : Nat) : Nat := 8 * annual

/-- Art. 73(2)(c): partial permanent invalidity, a proportion of the lump sum of (b) given by
    the scale of the rules (an input in basis points, at most 100 %). -/
def partialInvalidityLumpSum (annual rateBp : Nat) : Nat :=
  pct (totalInvalidityLumpSum annual) (min rateBp 10000)

theorem partial_le_total (a r : Nat) : partialInvalidityLumpSum a r ≤ totalInvalidityLumpSum a :=
  pct_le _ _ (Nat.min_le_right _ _)

/-- Art. 73(2)(a): the persons to whom the death lump sum is paid, in order. -/
inductive DeathBeneficiaries where
  | spouseAndChildren
  | otherDescendants
  | ascendants
  | institution
  deriving DecidableEq, Repr

/-- Art. 73(2)(a): the first category that has a member receives the lump sum. -/
def deathBeneficiaries (spouseOrChildren otherDescendants ascendants : Bool) :
    DeathBeneficiaries :=
  if spouseOrChildren then .spouseAndChildren
  else if otherDescendants then .otherDescendants
  else if ascendants then .ascendants
  else .institution

/-- Art. 73(2)(a): the institution receives the lump sum only where there are no relatives of
    the three categories. -/
theorem institution_last (s d a : Bool) (h : deathBeneficiaries s d a = .institution) :
    s = false ∧ d = false ∧ a = false := by
  cases s <;> cases d <;> cases a <;> simp_all [deathBeneficiaries]

/-- Art. 73(2)(a), first indent: the spouse's share, the share under the law of succession (an
    input) but not less than 25 % of the lump sum, rounded up to the cent. -/
def spouseShare (lump successionShare : Nat) : Nat :=
  min lump (max successionShare ((lump + 3) / 4))

theorem spouseShare_quarter (lump s : Nat) : lump ≤ 4 * spouseShare lump s := by
  unfold spouseShare
  omega

theorem spouseShare_le (lump s : Nat) : spouseShare lump s ≤ lump := Nat.min_le_left _ _

/-- Art. 73(3): the rules reimburse the expenses due to the accident or disease only where the
    Art. 72 payment does not fully cover them; `rulesCover` is what the rules allow. -/
def accidentExpenseCover (expenditure art72 rulesCover : Nat) : Nat :=
  min rulesCover (expenditure - art72)

/-- Art. 73(3): Arts. 72 and 73 together never pay more than the expenditure. -/
theorem art72_art73_le (e p r : Nat) (h : p ≤ e) : p + accidentExpenseCover e p r ≤ e := by
  unfold accidentExpenseCover
  omega

/-- Art. 73(3): where the rules cover the remainder, the expenditure is paid in full. -/
theorem art72_art73_full (e p r : Nat) (h : p ≤ e) (hr : e - p ≤ r) :
    p + accidentExpenseCover e p r = e := by
  unfold accidentExpenseCover
  omega

/-! ## Arts. 74 to 76: birth grant, transport of the body, aid -/

/-- Art. 74(1): the birth grant, EUR 198.31 (not in the list of Art. 65(1)). -/
def birthGrant : Nat := 19831

/-- The events giving rise to the grant. -/
inductive BirthEvent where
  /-- Art. 74(1): birth of a child to an official (paid to the person who has actual care). -/
  | birth
  /-- Art. 74(1), second subparagraph: adoption of a child of `ageYears`, a dependant within
      the meaning of Annex VII Art. 2(2) or not. -/
  | adoption (ageYears : Nat) (dependant : Bool)
  /-- Art. 74(2): termination of pregnancy after `completedMonths`. -/
  | terminationOfPregnancy (completedMonths : Nat)
  deriving DecidableEq, Repr

/-- Art. 74(1) and (2): the event gives rise to the grant. -/
def grantEvent : BirthEvent → Bool
  | .birth => true
  | .adoption a d => decide (a < 5) && d
  | .terminationOfPregnancy m => decide (7 ≤ m)

/-- Art. 74(3): the grant for one child, after deduction of grants of the same nature from
    other sources, paid once even where both parents are officials (`officialParents`). -/
def birthGrantPaid (e : BirthEvent) (officialParents otherGrants : Nat) : Nat :=
  if grantEvent e && decide (0 < officialParents) then birthGrant - otherGrants else 0

theorem birthGrantPaid_le (e : BirthEvent) (n o : Nat) : birthGrantPaid e n o ≤ birthGrant := by
  unfold birthGrantPaid
  split <;> omega

/-- Art. 74(3): however many parents are officials, one grant is paid, as for one parent. -/
theorem birthGrant_once (e : BirthEvent) (n o : Nat) (h : 1 ≤ n) :
    birthGrantPaid e n o = birthGrantPaid e 1 o := by
  have hn : decide (0 < n) = true := by simp; omega
  simp [birthGrantPaid, hn]

/-- The deceased for Art. 75. -/
inductive Deceased where
  | official
  /-- The spouse (or a partner treated as a spouse, Art. 1d(1)). -/
  | spouse
  | dependentChild
  /-- Any other dependent person within the meaning of Annex VII Art. 2. -/
  | otherDependant (livedInHousehold : Bool)
  deriving DecidableEq, Repr

/-- The journey whose cost the institution bears. -/
inductive BodyRoute where
  | employmentToOrigin
  | placeOfDeathToOrigin
  deriving DecidableEq, Repr

/-- Art. 75: the transport of the body reimbursed, from the place of employment to the
    official's place of origin, or from the place of death where the official dies on mission;
    other dependants only if they lived as part of the official's household. -/
def bodyTransport (d : Deceased) (onMission : Bool) : Option BodyRoute :=
  match d with
  | .official => some (if onMission then .placeOfDeathToOrigin else .employmentToOrigin)
  | .spouse | .dependentChild => some .employmentToOrigin
  | .otherDependant h => if h then some .employmentToOrigin else none

/-- Art. 75, second paragraph: the journey from the place of death is borne only for an official
    who dies on mission. -/
theorem placeOfDeath_only_mission (d : Deceased) (m : Bool)
    (h : bodyTransport d m = some .placeOfDeathToOrigin) : d = .official ∧ m = true := by
  cases d <;> cases m <;> simp_all [bodyTransport] <;> split at h <;> simp_all

/-- The persons who may receive aid under Art. 76. -/
inductive AidRecipient where
  | official
  | formerOfficial
  /-- Where an official has died, those entitled under him. -/
  | entitledUnderDeceased
  | other
  deriving DecidableEq, Repr

/-- The causes of Art. 76. -/
inductive Hardship where
  | seriousOrProtractedIllness
  | disability
  | familyCircumstances
  deriving DecidableEq, Repr

/-- Art. 76: the forms of aid. -/
inductive AidForm where
  | gift
  | loan
  | advance
  deriving DecidableEq, Repr

/-- Art. 76: gifts, loans or advances may be made to a person in a particularly difficult
    position as a result of one of the causes; the decision is discretionary (an input). -/
def aidPossible (r : AidRecipient) (cause : Option Hardship) (particularlyDifficult : Bool) :
    Bool :=
  r != .other && cause.isSome && particularlyDifficult

/-- The same four conditions of Annex VII Art. 1(2)(c) as `StaffInvaliditySurvivors.Partnership`,
    where condition (iv) is stated positively (no access to marriage). -/
def Partnership.toSurvivors (p : Partnership) : StaffInvaliditySurvivors.Partnership :=
  ⟨p.legalDocument, p.noOtherRelationship, p.notRelated, !p.accessToMarriage⟩

/-- A partnership recognised for the family allowances is exactly one that qualifies for the
    survivor's pension: both modules read Art. 1d(1) and Annex VII Art. 1(2)(c) alike. -/
theorem recognised_iff_qualifies (p : Partnership) :
    p.recognised = p.toSurvivors.qualifies := by
  cases p with
  | mk a b c d => cases a <;> cases b <;> cases c <;> cases d <;> rfl

end EuLaw.Institutions.StaffSocialSecurity
