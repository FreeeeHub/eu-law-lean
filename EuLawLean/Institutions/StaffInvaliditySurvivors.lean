import EuLawLean.Institutions.StaffRegulations

/-!
# Staff Regulations of Officials: invalidity allowance and survivors' pensions

Source: Staff Regulations of Officials of the European Union, laid down by Art. 1 of Regulation
(EEC, Euratom, ECSC) No 259/68 (ELI <http://data.europa.eu/eli/reg/1968/259(1)/oj>), in the
consolidated text 01962R0031-20260101 retrieved from CELLAR, the version used by
`EuLawLean/Institutions/StaffRegulations.lean`. The rules modelled here were last amended by
Regulation (EC, Euratom) No 723/2004 (M112) and Regulation (EU, Euratom) No 1023/2013 (M131); the
Conditions of Employment of Other Servants, printed after the Staff Regulations in the same
consolidated text, are not modelled.

This module imports `StaffRegulations` and reuses its retirement pension of Art. 77
(`retirementPension`, `accrualBp`, `capCents`), its cohorts (`Cohort`) and the age of automatic
retirement (`retirementAge`, which already reads "66" as "65" for officials in service before
1 January 2014 under Annex XIII Art. 23(1)).

## What is modelled

* Art. 78 with Annex VIII Arts. 13 to 15: entitlement to the invalidity allowance (Art. 13(1)),
  its amount (70 % of the last basic salary, floor of the minimum subsistence figure, 120 % of it
  for an accident in the course of duties, an occupational disease, a public-spirited act or
  risking one's life), the pension contribution on the allowance and its payment by the
  institution in the occupational case, the deduction of income from authorised gainful
  employment (Art. 13(2)), start and end of payment (Art. 14), reinstatement after two refusals
  (Art. 14), periodic medical examination (Art. 15), the end of the allowance at the age of
  automatic retirement (Art. 52 by analogy) and the retirement pension then based on the salary
  at the time of invalidity.
* Art. 79 with Annex VIII Arts. 17 to 20: the survivor's pension of 60 % of the pension of the
  deceased, by the status of the deceased (official in service, former official with an Art. 50
  allowance, retirement pensioner, deferred pension, invalidity allowance), its minima (the
  minimum subsistence figure and 35 % of the last basic salary, 42 % for a death in the
  circumstances of Art. 78, fifth paragraph) and its ceilings, and the conditions on the
  marriage: one year, its exceptions, marriage before leaving the service, five years for a
  marriage after leaving it (Art. 20).
* Art. 1d(1), second subparagraph, with Annex VII Art. 1(2)(c): a registered non-marital
  partnership is treated as marriage if its four conditions are met; cohabitation never is.
* Art. 80 with Annex VIII Arts. 21 and 22: the orphan's pension (eight tenths of the survivor's
  pension disregarding Art. 25, floor of the minimum subsistence figure, twice the dependent
  child allowance for each further child, equal division), half the pension when a spouse is
  entitled, the cap for persons treated as dependent children, adopted children, a single
  orphan's pension; apportionment between categories of persons entitled (Art. 22).
* Annex VIII Arts. 24 to 29: start and end of payment of the survivor's pension (Art. 24), the
  reduction for the difference in age (Art. 25), the capital on remarriage (Art. 26), the
  divorced spouse and the division between spouses by duration of the marriages (Arts. 27 to
  29).
* Annex VIII Arts. 30 to 33: provisional pensions when the whereabouts of the official are
  unknown for more than one year, and their conversion.
* Art. 81 with Annex VIII Arts. 34 and 35: family allowances of pensioners, the household
  allowance computed on the pension, the dependent child allowance doubled for a survivor's
  pension, the children dependent at the time of death or born less than 300 days after it.
* Art. 81a: the ceiling on survivors' benefits, points (a) to (f) of paragraph 1, and the
  apportionment of paragraph 3.
* Art. 76a, partly: the conditions for financial aid to a surviving spouse.

Arithmetic: amounts in euro cents, rates in basis points, divisions round down (the Staff
Regulations set no rounding rule). Durations of marriage are compared on dates; differences in
age and durations used by Art. 25 are whole months.

## Assumptions

* Pipeline. The survivor's pension is computed in this order, for every status: 60 % of the base,
  then the minimum, then the ceiling of the article concerned, then the reduction of Art. 25,
  then the overall ceiling of Art. 81a, which applies "notwithstanding any other provisions,
  notably those concerning the minimum amounts" and can therefore bring the total below the
  minima (`ceiling_overrides_minimum`).
* Art. 79 and Annex VIII Arts. 17 and 17a: the pension "irrespective of length of service or of
  age" is the Art. 77 pension (with its floor and its 70 % ceiling) on the service completed at
  the time of death, without the ten-year condition and without the reduction for early payment
  (`notionalPension`).
* Annex VIII Art. 17, second paragraph, "or from accident": any accident, not only one in the
  performance of duties; the words "contracted in the performance of his duties" are read as
  qualifying "physical disability or sickness" only. The input `dutyOrAccident` records the
  finding.
* Annex VIII Arts. 17a, 18 and 18a: the exception for children maintained by the surviving spouse
  waives only the one-year duration, not the condition that the couple married before the
  official left the service. Art. 20 then gives a pension for a marriage contracted after
  leaving the service if it lasted five years. Art. 19 requires only that the couple were married
  when the official became eligible for the allowance; `beforeLeaving` records that fact for
  Art. 19 and the marriage before leaving the service for Arts. 17a, 18 and 18a.
* A marriage has "lasted at least one year" (or five) at the death when the same date one year
  (or five) after the marriage is not after the date of death; for a marriage on 29 February the
  anniversary in a common year is 28 February (`Date.addMonths`).
* Art. 1d(1): the duration of a registered partnership counts from the date of the legal document
  of Annex VII Art. 1(2)(c)(i); a period of cohabitation before a marriage or a registration does
  not count (Case C-460/18 P, HK v Commission, where a widower married for almost a year after a
  long cohabitation had no survivor's pension). Whether the four conditions are met, in
  particular access to marriage in a Member State (point (iv)), is a finding of fact and of
  national law at the time of death, an input (Case T-379/18, WI v Commission).
* Annex VIII Art. 25: the rates are marginal, by band: a full year of difference counted from
  the tenth gives 1 %, from the twentieth 2 %, from the twenty-fifth 3 %, from the thirtieth 4 %
  and from the thirty-fifth 5 %; the reduction is capped at 100 %. The other reading, one rate for
  every year above ten taken from the band of the last year, gives more
  (`ageGapReadings_differ`). The difference in age less the duration of the marriage is taken in
  whole months and then in full years.
* Art. 80, third paragraph: "the conditions set out in the first paragraph are not satisfied"
  is read as the official leaving a spouse entitled to a survivor's pension; the dependent
  children then receive half the Art. 21 pension (floor included). This matches the facts in
  Joined Cases T-568/16 and T-599/16 (para. 18: survivor's pension to the widower and orphan's
  pensions to the three children of the marriage), but the text does not say how this half
  pension combines with the doubled dependent child allowance of Art. 81, second paragraph, paid
  to the surviving spouse for the same children; both are modelled separately. Whether a child is
  dependent
  is judged on the substantive conditions of Annex VII Art. 2 at the time of death, not on a
  prior decision of the administration (Case T-143/22, OP v Parliament).
* Annex VIII Art. 22: the "total pension, calculated as if for a surviving spouse having all these
  persons dependent on her" is an input; the model divides it in proportion to the separate
  pensions.
* Annex VIII Arts. 27 and 28: a divorced spouse's share is capped at the maintenance due at the
  death (updated under Art. 82, an input); the part of a share above that cap is not paid to the
  other persons entitled, since the text only lets the shares of persons who die or renounce
  accrue to the others. The marriage duration conditions of Arts. 17 to 20 are not applied to the
  divorced spouse. Entitlement to maintenance at the death is a question of national law, an
  input, including its retroactive revival by a court (Case F-6/14, Borghans v Commission).
* Art. 81a: the amounts compared (remuneration, pensions, allowances, family allowances, less tax
  and compulsory deductions) are net amounts given as inputs; the Union tax of Regulation
  No 260/68 is not recomputed. The ceiling covers orphans' pensions as well as the survivor's
  pension (Joined Cases T-568/16 and T-599/16, Spagnolli and Others v Commission, para. 297).
  The ceiling of point (b) applies after the date on which the official would have reached the
  age of automatic retirement. An official on an allowance under Art. 41 or 42c is still in an
  Art. 35 status, so points (a) and (e) can both describe him; point (e), the more specific, is
  applied.
* Annex VIII Art. 13(1) still reads "aged less than sixty-five years" while Art. 78 and Art. 52
  use 66 since 2014; the age condition is modelled as written.

## Not modelled

The general implementing provisions and the rules fixed by common accord (Art. 76a), the
findings of the Invalidity Committee, the deferment of guaranteed benefits after the
pre-recruitment medical examination (Annex VIII Art. 1(1), an input), the contribution rate of
Art. 83(2), the amounts of the family allowances of Art. 67 and Annex VII (inputs), the
education allowance of orphans (Annex VII Art. 3), the time limits of Annex VIII Art. 42, the
transitional rules of Annex XIII Arts. 24, 24a and 25 for pensions determined before 1 May 2004
or 1 January 2014, and the Conditions of Employment of Other Servants. Art. 79a does not appear
in the consolidated text used; Case C-397/02 Clinique La Ramée interpreted an earlier version.
-/

namespace EuLaw.Institutions.StaffInvaliditySurvivors

open EuLaw.Time EuLaw.Institutions.StaffRegulations

/-- A rate in basis points of an amount in cents, rounded down. -/
def ofBp (amount rate : Nat) : Nat := amount * rate / 10000

/-! ## Calendar months -/

/-- The first day of the `k`-th calendar month after the month of `d` (`k = 1`: the next month). -/
def firstOfMonthAfter (d : Date) (k : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) + k
  ⟨idx / 12, idx % 12 + 1, 1⟩

/-- The last day of the calendar month of `d`. -/
def endOfMonth (d : Date) : Date := ⟨d.year, d.month, daysInMonth d.year d.month⟩

/-! ## Art. 78 and Annex VIII Arts. 13 to 15: invalidity allowance -/

/-- Annex VIII Art. 13(1): entitlement to the invalidity allowance of Art. 78: an official aged
    less than sixty-five years, recognised by the Invalidity Committee as suffering from total
    permanent invalidity preventing him from performing the duties of a post in his career bracket
    (Art. 78: function group), who must end his service on those grounds, for so long as the
    incapacity persists. `guaranteed` is false where the appointing authority deferred guaranteed
    benefits under Annex VIII Art. 1(1) and the five years have not elapsed. -/
def invalidityEntitled (age : Nat) (recognised mustLeave persists guaranteed : Bool) : Bool :=
  age < 65 && recognised && mustLeave && persists && guaranteed

/-- Art. 78, third paragraph: the invalidity allowance is 70 % (7000 basis points) of the last
    basic salary, and not less than the minimum subsistence figure; fifth paragraph: not less than
    120 % of that figure where the invalidity arises from an accident in the course of or in
    connection with the performance of duties, an occupational disease, a public-spirited act or
    risking one's life to save another human being (`occupational`). -/
def invalidityAllowance (lastSalary minSub : Nat) (occupational : Bool) : Nat :=
  max (ofBp lastSalary 7000) (if occupational then ofBp minSub 12000 else minSub)

/-- Art. 78, third paragraph: the allowance is never below the minimum subsistence figure. -/
theorem invalidityAllowance_ge_minSub (l m : Nat) (o : Bool) :
    m ≤ invalidityAllowance l m o := by
  cases o <;> simp only [invalidityAllowance, ofBp, Bool.false_eq_true, ↓reduceIte] <;> omega

/-- Art. 78, fifth paragraph: in the occupational case the allowance is at least 120 % of the
    minimum subsistence figure. -/
theorem invalidityAllowance_occupational (l m : Nat) :
    ofBp m 12000 ≤ invalidityAllowance l m true := Nat.le_max_right _ _

/-- Arts. 77 and 78: the invalidity allowance is never lower than the retirement pension computed
    on the same salary, whatever the service, since the pension is capped at 70 % of the salary
    and the allowance is at least that. -/
theorem retirementPension_le_invalidityAllowance (s m r n : Nat) (o : Bool) :
    retirementPension s m r n ≤ invalidityAllowance s m o :=
  Nat.le_trans (pension_le_cap s m r n) (by
    simp only [capCents, maxPensionBp, invalidityAllowance, ofBp]
    exact Nat.le_max_left _ _)

/-- Art. 78, third paragraph: for an AST 1 step 1 official the floor exceeds 70 % of the salary:
    the allowance is the whole minimum subsistence figure, that is 100 % of the salary. -/
theorem invalidity_floor_above_seventy :
    ofBp minimumSubsistence 7000 < invalidityAllowance minimumSubsistence minimumSubsistence false
      ∧ invalidityAllowance minimumSubsistence minimumSubsistence false = minimumSubsistence := by
  decide

/-- Art. 78, fourth and fifth paragraphs: the official's pension contribution on the allowance,
    at the rate of Art. 83(2) (an input in basis points); in the occupational case the
    institution pays the contributions in full. -/
def invalidityContribution (allowance rateBp : Nat) (occupational : Bool) : Nat :=
  if occupational then 0 else ofBp allowance rateBp

/-- Annex VIII Art. 13(2): the allowance after deduction of the income from authorised gainful
    employment by which allowance plus income exceed the final total remuneration in active
    service (on the salary scale in force on the first day of the month of payment, an input). -/
def allowanceAfterIncome (allowance income finalRemuneration : Nat) : Nat :=
  allowance - (allowance + income - finalRemuneration)

/-- Annex VIII Art. 13(2): allowance plus income never exceed the final total remuneration,
    unless the income alone exceeds it, in which case nothing of the allowance is paid. -/
theorem allowanceAfterIncome_bound (a i f : Nat) :
    allowanceAfterIncome a i f + i ≤ max f i := by
  unfold allowanceAfterIncome; omega

/-- Annex VIII Art. 13(2): nothing is deducted while allowance plus income stay within the final
    total remuneration. -/
theorem allowanceAfterIncome_no_deduction (a i f : Nat) (h : a + i ≤ f) :
    allowanceAfterIncome a i f = a := by
  unfold allowanceAfterIncome; omega

/-- Annex VIII Art. 14, first paragraph: payment of the allowance starts on the first day of the
    calendar month following retirement under Art. 53. -/
def invalidityPaymentStart (retirement : Date) : Date := firstOfMonthAfter retirement 1

/-- Annex VIII Art. 14, third paragraph: on the death of the recipient the allowance ceases at the
    end of the calendar month of death. -/
def invalidityPaymentEnd (death : Date) : Date := endOfMonth death

/-- Annex VIII Art. 14, second paragraph: a former official who no longer satisfies the
    requirements and has declined two offers of reinstatement may be required to resign. -/
def mayBeRequiredToResign (offersDeclined : Nat) : Bool := 2 ≤ offersDeclined

/-- Annex VIII Art. 15: while the recipient is under the pensionable age the institution may have
    him medically examined periodically. -/
def mayBeExamined (age pensionableAge : Nat) : Bool := age < pensionableAge

/-- Art. 78, second paragraph, with Art. 52 by analogy and Annex XIII Art. 23(1): the allowance
    ends on the last day of the month of the 66th birthday (65th for officials in service before
    1 January 2014), when the recipient is retired. -/
def invalidityAllowanceEnd (birth : Date) (c : Cohort) : Date :=
  retirementDate birth (retirementAge c .none)

/-- Art. 78, second paragraph: the retirement pension that follows the allowance applies the
    general rules (Art. 77) to the salary of the grade and step held when the official became an
    invalid; the months of pensionable service are an input (Annex VIII Art. 3). -/
def pensionAfterInvalidity (salaryAtInvalidity minSub : Nat) (c : Cohort) (months : Nat) : Nat :=
  retirementPension salaryAtInvalidity minSub (accrualBp c) months

/-! ## Art. 1d: partners treated as spouses -/

/-- Annex VII Art. 1(2)(c), points (i) to (iv), to which the second subparagraph of Art. 1d(1)
    refers: each condition is a finding of fact or of national law, an input. -/
structure Partnership where
  /-- (i) A legal document recognised by a Member State or one of its competent authorities
      acknowledges the couple's status as non-marital partners. -/
  legalDocument : Bool
  /-- (ii) Neither partner is married or in another non-marital partnership. -/
  noOtherUnion : Bool
  /-- (iii) The partners are not related as parent, child, grandparent, grandchild, brother,
      sister, aunt, uncle, nephew, niece, son-in-law or daughter-in-law. -/
  notRelated : Bool
  /-- (iv) The couple has no access to legal marriage in a Member State: its members do not meet
      all the conditions of the legislation of any Member State permitting their marriage. -/
  noAccessToMarriage : Bool
  deriving DecidableEq, Repr

/-- Art. 1d(1), second subparagraph: all the conditions of Annex VII Art. 1(2)(c) are met. -/
def Partnership.qualifies (p : Partnership) : Bool :=
  p.legalDocument && p.noOtherUnion && p.notRelated && p.noAccessToMarriage

/-- The union between the deceased and the person claiming a survivor's pension. -/
inductive Union where
  /-- A civil marriage. -/
  | marriage
  /-- A registered non-marital partnership. -/
  | partnership (p : Partnership)
  /-- Cohabitation without a registered partnership (a de facto union). -/
  | cohabitation
  deriving DecidableEq, Repr

/-- Art. 1d(1), second subparagraph: the union counts as a marriage for the Staff Regulations.
    Cohabitation never does (Case C-460/18 P, HK v Commission, paras 77, 78 and 84). -/
def Union.asMarriage : Union → Bool
  | .marriage => true
  | .partnership p => p.qualifies
  | .cohabitation => false

/-! ## Art. 79 and Annex VIII Arts. 17 to 20: survivor's pension of the surviving spouse -/

/-- The status of the deceased, which selects the article of Annex VIII Chapter 4. -/
inductive Deceased where
  /-- An official in one of the administrative statuses of Art. 35 (Annex VIII Art. 17). -/
  | inService
  /-- A former official removed from his post or whose service was terminated, who died while
      receiving a monthly allowance under Art. 50 or Regulation 259/68, 2530/72 or 1543/73
      (Annex VIII Art. 17a). -/
  | art50Allowance
  /-- A former official receiving a retirement pension (Annex VIII Art. 18). -/
  | retirementPensioner
  /-- A former official who left before pensionable age and deferred his retirement pension
      (Annex VIII Art. 18a). -/
  | deferredPension
  /-- A former official receiving an invalidity allowance (Annex VIII Art. 19). -/
  | invalidity
  deriving DecidableEq, Repr

/-- The union with the surviving spouse or partner. -/
structure Marriage where
  /-- Marriage, registered partnership or cohabitation. -/
  union : Union
  /-- Date of the marriage, or of the legal document of the partnership. -/
  start : Date
  /-- The couple married before the official left the service (Arts. 17a, 18 and 18a), or were
      married when the official became eligible for the invalidity allowance (Art. 19). -/
  beforeLeaving : Bool
  /-- There are children whose maintenance by the surviving spouse waives the duration: children
      of the marriage or of a previous marriage of the official (Art. 17), or of a marriage
      contracted by the official before leaving the service (Arts. 17a, 18 and 18a). -/
  children : Bool
  deriving DecidableEq, Repr

/-- Annex VIII Arts. 17 to 20: the marriage has lasted at least `years` years at the death. -/
def lasted (start death : Date) (years : Nat) : Bool := start.addMonths (12 * years) ≤ death

/-- Annex VIII Arts. 17 to 20, with Art. 1d(1): the surviving spouse or partner is entitled to a
    survivor's pension. `dutyOrAccident`: the death resulted from physical disability or sickness
    contracted in the performance of duties, or from accident (Art. 17, second paragraph).
    * Art. 17: married for at least one year, unless there are children or `dutyOrAccident`.
    * Art. 17a: married before leaving the service and for at least one year, unless there are
      children or `dutyOrAccident`.
    * Arts. 18 and 18a: married before leaving the service and for at least one year, unless
      there are children.
    * Art. 19: married when the official became eligible for the allowance.
    * Art. 20, for Arts. 17a to 19: a marriage contracted after leaving the service that lasted
      at least five years. -/
def spouseEligible (s : Deceased) (m : Marriage) (death : Date) (dutyOrAccident : Bool) : Bool :=
  m.union.asMarriage &&
    match s with
    | .inService => lasted m.start death 1 || m.children || dutyOrAccident
    | .art50Allowance =>
      (m.beforeLeaving && (lasted m.start death 1 || m.children || dutyOrAccident)) ||
        lasted m.start death 5
    | .retirementPensioner | .deferredPension =>
      (m.beforeLeaving && (lasted m.start death 1 || m.children)) || lasted m.start death 5
    | .invalidity => m.beforeLeaving || lasted m.start death 5

/-- Art. 1d(1): cohabitation never gives a survivor's pension, whatever its length (Case
    C-460/18 P, HK v Commission, paras 84 and 85). -/
theorem cohabitation_excluded (s : Deceased) (m : Marriage) (d : Date) (b : Bool)
    (h : m.union = .cohabitation) : spouseEligible s m d b = false := by
  simp [spouseEligible, h, Union.asMarriage]

/-- Art. 1d(1) with Annex VII Art. 1(2)(c)(iv): a registered partner who had access to marriage
    in a Member State has no survivor's pension (Case T-379/18, WI v Commission, paras 33, 34
    and 47). -/
theorem access_to_marriage_excluded (s : Deceased) (m : Marriage) (d : Date) (b : Bool)
    (p : Partnership) (h : m.union = .partnership p) (hp : p.noAccessToMarriage = false) :
    spouseEligible s m d b = false := by
  simp [spouseEligible, h, Union.asMarriage, Partnership.qualifies, hp]

/-- Annex VIII Arts. 18 and 20: for a marriage contracted after the official left the service,
    the survivor of a retirement pensioner is entitled exactly when the marriage lasted five
    years (upheld in Joined Cases C-116/21 P to C-118/21 P, C-138/21 P and C-139/21 P,
    Commission and Council v VW and Others, paras 152 to 156). -/
theorem art18_after_leaving (m : Marriage) (d : Date) (b : Bool) (hu : m.union = .marriage)
    (hl : m.beforeLeaving = false) :
    spouseEligible .retirementPensioner m d b = lasted m.start d 5 := by
  simp [spouseEligible, hu, Union.asMarriage, hl]

/-- Annex VIII Art. 19 against Art. 18: a marriage of one day before the official became eligible
    for the invalidity allowance gives a survivor's pension, while the same marriage before
    retirement does not, Art. 19 having no minimum duration (as Case T-694/19, FI v Commission,
    para. 52, observes; that judgment then held Art. 20 unlawful, a holding not followed here, the
    Court of Justice having upheld Art. 20 in Case C-116/21 P for marriages after retirement). -/
theorem art19_no_minimum_duration :
    spouseEligible .invalidity ⟨.marriage, ⟨2026, 1, 10⟩, true, false⟩ ⟨2026, 1, 11⟩ false
      = true ∧
    spouseEligible .retirementPensioner ⟨.marriage, ⟨2026, 1, 10⟩, true, false⟩ ⟨2026, 1, 11⟩
      false = false := by
  decide

/-- Art. 79, first paragraph: the survivor's pension is 60 % (6000 basis points) of the pension of
    the deceased. -/
def survivorRateBp : Nat := 6000

/-- Art. 79, second paragraph, and Annex VIII Arts. 17a to 19: the minimum of 35 % of the last
    basic salary. -/
def minimumRateBp : Nat := 3500

/-- Art. 79, third paragraph: the minimum of 42 % of the final basic salary for a death in the
    circumstances of Art. 78, fifth paragraph. -/
def occupationalMinimumRateBp : Nat := 4200

/-- Art. 79, first paragraph, and Annex VIII Arts. 17 and 17a: the retirement pension that would
    have been paid "irrespective of length of service or of age" at the time of death: the Art. 77
    pension on the final basic salary and the service completed, without the ten-year condition
    and without reduction for early payment. -/
def notionalPension (finalSalary minSub : Nat) (c : Cohort) (months : Nat) : Nat :=
  retirementPension finalSalary minSub (accrualBp c) months

/-- Art. 79 and Annex VIII Arts. 17 to 19: the survivor's pension, before the reduction of Art. 25
    and the ceiling of Art. 81a. `base` is the pension on which the 60 % is computed: the notional
    pension (Arts. 17 and 17a), the retirement pension received (Art. 18), the pension payable at
    pensionable age (Art. 18a) or the invalidity allowance received (Art. 19). `lastSalary` is the
    last basic salary of the official.
    * Art. 17 with Art. 79, second and third paragraphs: at least the minimum subsistence figure
      and 35 % of the last basic salary, or 42 % for a death in the circumstances of Art. 78,
      fifth paragraph (`art78Death`).
    * Art. 17a: at least the amount of Art. 79, second paragraph, and at most `art17aCap`, the
      first payment of the retirement pension the former official would have received after his
      allowance.
    * Arts. 18, 18a and 19: at least 35 % of the last basic salary and at most the pension or
      allowance itself. -/
def survivorPension (s : Deceased) (base lastSalary minSub art17aCap : Nat) (art78Death : Bool) :
    Nat :=
  let p := ofBp base survivorRateBp
  let floor35 := ofBp lastSalary minimumRateBp
  match s with
  | .inService =>
    max p (max minSub (if art78Death then ofBp lastSalary occupationalMinimumRateBp else floor35))
  | .art50Allowance => min (max p (max minSub floor35)) art17aCap
  | .retirementPensioner | .deferredPension | .invalidity => min (max p floor35) base

/-- Art. 79, second and third paragraphs: the survivor of an official who died in service gets at
    least the minimum subsistence figure and 35 % of the last basic salary. -/
theorem inService_floor (b l m c : Nat) (a : Bool) :
    m ≤ survivorPension .inService b l m c a ∧
      ofBp l minimumRateBp ≤ survivorPension .inService b l m c a := by
  cases a <;>
    simp only [survivorPension, ofBp, survivorRateBp, minimumRateBp, occupationalMinimumRateBp,
      Bool.false_eq_true, ↓reduceIte] <;>
    omega

/-- Art. 79, third paragraph: at least 42 % of the salary for a death in the circumstances of
    Art. 78, fifth paragraph. -/
theorem inService_occupational_floor (b l m c : Nat) :
    ofBp l occupationalMinimumRateBp ≤ survivorPension .inService b l m c true := by
  simp only [survivorPension, ofBp, survivorRateBp, occupationalMinimumRateBp, ↓reduceIte]
  omega

/-- Annex VIII Arts. 18, 18a and 19: the survivor's pension never exceeds the pension or
    allowance of the deceased. -/
theorem survivorPension_le_base (s : Deceased)
    (hs : s = .retirementPensioner ∨ s = .deferredPension ∨ s = .invalidity)
    (b l m c : Nat) (a : Bool) : survivorPension s b l m c a ≤ b := by
  rcases hs with rfl | rfl | rfl <;> simp only [survivorPension] <;> exact Nat.min_le_right _ _

/-- Annex VIII Art. 17a: the survivor's pension never exceeds the first payment of the retirement
    pension. -/
theorem survivorPension_le_art17aCap (b l m c : Nat) (a : Bool) :
    survivorPension .art50Allowance b l m c a ≤ c := by
  simp only [survivorPension]; exact Nat.min_le_right _ _

/-- Annex VIII Art. 18: where 35 % of the last basic salary exceeds the retirement pension (short
    service, so the pension is small), the survivor receives the whole pension, not 60 % of it:
    with a pension of EUR 1 000 and a last basic salary of EUR 10 000 the survivor gets EUR 1 000.
-/
theorem survivor_gets_whole_pension :
    survivorPension .retirementPensioner 100000 1000000 0 0 false = 100000 := by decide

/-! ## Annex VIII Art. 25: difference in age -/

/-- Annex VIII Art. 25: the full years by which the difference in age, less the duration of the
    marriage, exceeds zero (both in whole months). -/
def gapYears (ageDifferenceMonths marriageMonths : Nat) : Nat :=
  (ageDifferenceMonths - marriageMonths) / 12

/-- Annex VIII Art. 25: the reduction in basis points for `n` full years of difference, by bands:
    1 % for each year from the tenth to the twentieth, 2 % from the twentieth to the
    twenty-fifth, 3 % to the thirtieth, 4 % to the thirty-fifth and 5 % beyond. -/
def ageGapReductionBp (n : Nat) : Nat :=
  100 * (min n 20 - 10) + 200 * (min n 25 - 20) + 300 * (min n 30 - 25) +
    400 * (min n 35 - 30) + 500 * (n - 35)

/-- Annex VIII Art. 25, other reading (not the one modelled): every year above ten at the rate of
    the band of the last year. -/
def flatAgeGapReductionBp (n : Nat) : Nat :=
  if n ≤ 10 then 0
  else (n - 10) * (if n ≤ 20 then 100 else if n ≤ 25 then 200 else if n ≤ 30 then 300
    else if n ≤ 35 then 400 else 500)

/-- Annex VIII Art. 25: the survivor's pension after the reduction, capped at 100 %. -/
def reduceForAgeGap (pension n : Nat) : Nat :=
  pension * (10000 - min (ageGapReductionBp n) 10000) / 10000

/-- Annex VIII Art. 25: no reduction while the difference does not exceed ten full years. -/
theorem no_reduction_up_to_ten (n : Nat) (h : n ≤ 10) : ageGapReductionBp n = 0 := by
  unfold ageGapReductionBp; omega

/-- Annex VIII Art. 25: the reduction grows with the difference in age. -/
theorem ageGapReduction_mono {a b : Nat} (h : a ≤ b) :
    ageGapReductionBp a ≤ ageGapReductionBp b := by
  unfold ageGapReductionBp; omega

/-- Annex VIII Art. 25: from 44 full years of difference the reduction reaches 100 %. -/
theorem full_reduction_from_44 (n : Nat) (h : 44 ≤ n) : 10000 ≤ ageGapReductionBp n := by
  unfold ageGapReductionBp; omega

/-- Annex VIII Art. 25: with 22 full years of difference the banded reading gives 14 % and the
    flat reading 24 %. -/
theorem ageGapReadings_differ :
    ageGapReductionBp 22 = 1400 ∧ flatAgeGapReductionBp 22 = 2400 := by decide

/-- Annex VIII Art. 25: the reduction never increases the pension. -/
theorem reduceForAgeGap_le (p n : Nat) : reduceForAgeGap p n ≤ p := by
  unfold reduceForAgeGap
  have : p * (10000 - min (ageGapReductionBp n) 10000) ≤ p * 10000 :=
    Nat.mul_le_mul_left p (Nat.sub_le _ _)
  have h2 : p * (10000 - min (ageGapReductionBp n) 10000) / 10000 ≤ p * 10000 / 10000 :=
    Nat.div_le_div_right this
  rwa [Nat.mul_div_cancel p (by decide : 0 < 10000)] at h2

/-! ## Apportionment (Annex VIII Arts. 22 and 28, Art. 81a(3)) -/

/-- Annex VIII Arts. 22 and 28 and Art. 81a(3): `total` divided in proportion to `weights`
    (separate pensions, durations of marriages or entitlements), each share rounded down. -/
def apportion (total : Nat) (weights : List Nat) : List Nat :=
  weights.map (fun w => total * w / weights.sum)

private theorem div_add_div_le' (a b c : Nat) : a / c + b / c ≤ (a + b) / c := by
  rcases Nat.eq_zero_or_pos c with h | h
  · subst h; simp
  · apply (Nat.le_div_iff_mul_le h).mpr
    rw [Nat.add_mul]
    have := Nat.div_mul_le_self a c
    have := Nat.div_mul_le_self b c
    omega

private theorem sum_map_div_le' (xs : List Nat) (k c : Nat) :
    (xs.map (fun x => k * x / c)).sum ≤ k * xs.sum / c := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have := div_add_div_le' (k * x) (k * xs.sum) c
    rw [Nat.mul_add]; omega

/-- The shares never add up to more than the total apportioned. -/
theorem apportion_sum_le (total : Nat) (ws : List Nat) : (apportion total ws).sum ≤ total := by
  have h1 := sum_map_div_le' ws total ws.sum
  have h2 : total * ws.sum / ws.sum ≤ total := by
    rcases Nat.eq_zero_or_pos ws.sum with h | h
    · simp [h]
    · exact Nat.le_of_eq (Nat.mul_div_cancel total h)
  exact Nat.le_trans h1 h2

/-- When the amount apportioned does not exceed the sum of the weights, no share exceeds its
    weight: the apportionment of Art. 81a(3) never pays anyone more than his entitlement. -/
theorem apportioned_le (total w s : Nat) (h : total ≤ s) : total * w / s ≤ w := by
  rcases Nat.eq_zero_or_pos s with h0 | h0
  · subst h0; simp
  · calc total * w / s ≤ s * w / s := Nat.div_le_div_right (Nat.mul_le_mul_right w h)
      _ = w := by rw [Nat.mul_comm]; exact Nat.mul_div_cancel w h0

/-! ## Art. 80 and Annex VIII Art. 21: orphan's pension -/

/-- Annex VIII Art. 21(1) and (2): the orphan's pension for `children` dependent children: for
    the first, eight tenths of the survivor's pension to which the surviving spouse would have
    been entitled, the reductions of Art. 25 disregarded (`spousePension`), and not less than the
    minimum subsistence figure; plus twice the dependent child allowance (`dca`) for each
    further dependent child. -/
def orphanPensionTotal (spousePension minSub dca children : Nat) : Nat :=
  if children = 0 then 0 else max (ofBp spousePension 8000) minSub + 2 * dca * (children - 1)

/-- Whether a spouse is entitled to a survivor's pension (Art. 80). -/
inductive SpouseSituation where
  /-- No spouse entitled to a survivor's pension (first paragraph). -/
  | none
  /-- A spouse entitled to a survivor's pension (third paragraph). -/
  | entitled
  /-- The spouse receiving a survivor's pension died or remarried (second paragraph). -/
  | ceased
  deriving DecidableEq, Repr

/-- Art. 80, first to third paragraphs: the full Art. 21 pension where no spouse is entitled or
    the spouse in receipt died or remarried, half of it where a spouse is entitled. -/
def orphanPension (sit : SpouseSituation) (total : Nat) : Nat :=
  match sit with
  | .entitled => total / 2
  | _ => total

/-- Annex VIII Art. 21(3): the pension is divided equally among the orphans entitled. -/
def orphanShare (pension orphans : Nat) : Nat := pension / orphans

/-- Art. 80, fourth paragraph: for a person treated as a dependent child under Annex VII
    Art. 2(4), the orphan's pension may not exceed twice the dependent child allowance. -/
def treatedAsChildCap (dca share : Nat) : Nat := min share (2 * dca)

/-- Art. 80, first and fifth paragraphs, with Annex VIII Art. 34, second paragraph: a child is
    entitled if dependent within the meaning of Annex VII Art. 2 at the time of death, or born
    less than 300 days after it, unless the deceased is a natural parent replaced by an adoptive
    parent. The rule does not depend on the status of the deceased: Art. 80, sixth paragraph,
    extends it to former officials on an Art. 50 allowance or with a deferred pension. -/
def orphanEntitled (death : Date) (dependentAtDeath : Bool) (birth : Date)
    (replacedByAdoption : Bool) : Bool :=
  (dependentAtDeath || (death < birth && birth.toDays < death.toDays + 300)) && !replacedByAdoption

/-- Art. 80, seventh paragraph: one orphan's pension only from the Union, the highest. -/
def bestOrphanPension (pensions : List Nat) : Nat := pensions.foldl max 0

/-- Annex VIII Art. 21(1): where no spouse is entitled, the orphans together get at least the
    minimum subsistence figure. -/
theorem orphanPension_floor (s m d n : Nat) (h : 0 < n) :
    m ≤ orphanPension .none (orphanPensionTotal s m d n) := by
  simp only [orphanPension, orphanPensionTotal, Nat.pos_iff_ne_zero.mp h, ↓reduceIte]
  exact Nat.le_add_right_of_le (Nat.le_max_right _ _)

/-- Art. 80, third paragraph: the orphans' pension never exceeds the full Art. 21 pension. -/
theorem orphanPension_le (sit : SpouseSituation) (t : Nat) : orphanPension sit t ≤ t := by
  cases sit <;> simp [orphanPension, Nat.div_le_self]

/-- Annex VIII Art. 21(3): the equal shares never add up to more than the pension. -/
theorem orphanShares_le (p n : Nat) : n * orphanShare p n ≤ p := Nat.mul_div_le p n

/-! ## Annex VIII Arts. 24, 26 to 29: payment, remarriage and divorced spouses -/

/-- Annex VIII Art. 24, first paragraph: the survivor's pension is paid from the first day of the
    month following the death, or from the first day of the fourth month following it where the
    payment of Art. 70 (full remuneration until the end of the third month) is made. -/
def survivorPaymentStart (death : Date) (art70Paid : Bool) : Date :=
  firstOfMonthAfter death (if art70Paid then 4 else 1)

/-- Annex VIII Art. 24, second paragraph: the survivor's or orphan's pension ceases at the end of
    the month in which the recipient dies or ceases to satisfy the requirements (for an orphan,
    ceases to be a dependent child). -/
def survivorPaymentEnd (event : Date) : Date := endOfMonth event

/-- Annex VIII Art. 26: on remarriage the survivor's pension ceases and the surviving spouse
    receives a capital sum of twice the annual amount (24 monthly payments), unless the orphans
    then become entitled under Art. 80, second paragraph. -/
def remarriageCapital (monthlyPension : Nat) (orphansEntitled : Bool) : Nat :=
  if orphansEntitled then 0 else 24 * monthlyPension

/-- Annex VIII Art. 27, first and third paragraphs: a divorced spouse is entitled if, on the death
    of the former spouse, he or she is entitled on his or her own account to maintenance by court
    order or registered settlement, and did not remarry before that death. -/
def divorcedEntitled (maintenanceAtDeath remarriedBeforeDeath : Bool) : Bool :=
  maintenanceAtDeath && !remarriedBeforeDeath

/-- Annex VIII Art. 27, second paragraph: the divorced spouse's pension may not exceed the
    maintenance paid at the death, updated under Art. 82 (an input). -/
def divorcedPension (share maintenance : Nat) : Nat := min share maintenance

/-- Annex VIII Art. 28, second paragraph, and Art. 29: shares after one of the persons entitled
    died, renounced or lost entitlement (`active` false): the pension is divided again among the
    others in proportion to the durations of the marriages, unless orphans are entitled under
    Art. 80, second paragraph, in which case the other shares stay as they were. -/
def sharesAfterLapse (pension : Nat) (durations : List Nat) (active : List Bool)
    (orphansEntitled : Bool) : List Nat :=
  if orphansEntitled then
    List.zipWith (fun s a => if a then s else 0) (apportion pension durations) active
  else apportion pension (List.zipWith (fun d a => if a then d else 0) durations active)

/-! ## Annex VIII Arts. 30 to 33: provisional pensions -/

/-- Annex VIII Arts. 30 to 32: the spouse and dependants may provisionally receive the survivor's
    pension when the whereabouts of the official, former official or survivor's pension recipient
    have been unknown for more than one year since `lastNews`. -/
def provisionalPensionAvailable (lastNews day : Date) : Bool := lastNews.addMonths 12 < day

/-- Annex VIII Art. 33: the provisional pension becomes definitive when the death is duly
    confirmed or the person is legally declared missing, presumed dead. -/
def provisionalBecomesDefinitive (deathConfirmed declaredMissing : Bool) : Bool :=
  deathConfirmed || declaredMissing

/-! ## Art. 81 and Annex VIII Arts. 34 and 35: family allowances of pensioners -/

/-- The kind of benefit received (Art. 81). -/
inductive PensionKind where
  | retirement
  | invalidity
  | survivor
  deriving DecidableEq, Repr

/-- Art. 81, first paragraph: the household allowance of a pensioner is computed on the pension:
    the basic amount of Annex VII Art. 1(1) (an input) plus 2 % of the pension or allowance.
    Whether the household allowance is due is decided under Annex VII Art. 1(2) and (3), an
    input. -/
def pensionerHouseholdAllowance (basicAmount pension : Nat) : Nat :=
  basicAmount + ofBp pension 200

/-- Art. 81, second paragraph, and Annex VIII Art. 34, first paragraph: the dependent child
    allowance (Art. 67(1)(b), an input) is doubled for the recipient of a survivor's pension,
    provisional or definitive. Annex VIII Art. 35: no expatriation allowance is added. -/
def pensionerChildAllowance (k : PensionKind) (dca : Nat) : Nat :=
  match k with
  | .survivor => 2 * dca
  | _ => dca

/-- Art. 81, first paragraph, and Annex VIII Art. 34, second paragraph: the recipient of a
    survivor's pension receives family allowances only for children dependent on the deceased at
    the time of death or born less than 300 days after it. -/
def survivorAllowanceChild (death : Date) (dependentAtDeath : Bool) (birth : Date) : Bool :=
  dependentAtDeath || (death < birth && birth.toDays < death.toDays + 300)

/-! ## Art. 81a: ceiling on survivors' benefits -/

/-- Art. 81a(1): the net amounts (less tax and compulsory deductions, family allowances included,
    weightings disregarded under Art. 81a(2)) that set the ceiling; all inputs. -/
structure CeilingAmounts where
  /-- (a) The remuneration the official would have received in the same grade and step. -/
  remuneration : Nat
  /-- (b) The retirement pension he would have had after reaching the age of 66, on the same
      grade and step. -/
  pensionAtAge : Nat
  /-- (c) The pension or invalidity allowance the former official would have received. -/
  pension : Nat
  /-- (d) The retirement pension at pensionable age of a former official with a deferred
      pension. -/
  deferredPension : Nat
  /-- (e) The allowance under Art. 41, 42c or 50 (or the Regulations listed) he would have
      received. -/
  allowance : Nat
  /-- (f) The retirement pension after the end of that allowance. -/
  pensionAfterAllowance : Nat
  deriving DecidableEq, Repr

/-- Art. 81a(1)(b) and Annex XIII Art. 23(1): the age after which the ceiling of point (b)
    applies: 66, or 65 for officials in service before 1 January 2014. -/
def ceilingAge (c : Cohort) : Nat := retirementAge c .none

/-- Art. 81a(1)(b): the day is after the date on which the deceased would have reached `age`. -/
def pastAge (birth day : Date) (age : Nat) : Bool := birth.addMonths (12 * age) < day

/-- Art. 81a(1): the ceiling by the status of the deceased. `onAllowance`: the official was
    entitled, on the day of death, to an allowance under Art. 41, 42c or 50 or one of the
    Regulations listed (point (e)); `after`: the day is after the date on which the official would
    have reached the age of point (b), or would have ceased to be entitled to the allowance
    (point (f)). -/
def ceiling (s : Deceased) (onAllowance after : Bool) (a : CeilingAmounts) : Nat :=
  match s with
  | .inService =>
    if onAllowance then (if after then a.pensionAfterAllowance else a.allowance)
    else if after then a.pensionAtAge else a.remuneration
  | .art50Allowance => if after then a.pensionAfterAllowance else a.allowance
  | .retirementPensioner | .invalidity => a.pension
  | .deferredPension => a.deferredPension

/-- Art. 81a(1) and (3): the net amounts of the persons entitled (survivor's and orphans'
    pensions with family allowances) stay as they are within the ceiling; above it, the ceiling is
    apportioned in proportion to the entitlements. -/
def applyCeiling (cap : Nat) (amounts : List Nat) : List Nat :=
  if amounts.sum ≤ cap then amounts else apportion cap amounts

/-- Art. 81a(1): after the ceiling the total never exceeds it. -/
theorem applyCeiling_le (c : Nat) (l : List Nat) : (applyCeiling c l).sum ≤ c := by
  unfold applyCeiling
  split
  · assumption
  · exact apportion_sum_le c l

/-- Art. 81a(1): the ceiling never raises the total. -/
theorem applyCeiling_le_sum (c : Nat) (l : List Nat) : (applyCeiling c l).sum ≤ l.sum := by
  unfold applyCeiling
  split
  · exact Nat.le_refl _
  · exact Nat.le_trans (apportion_sum_le c l) (by omega)

/-- Art. 81a(1), "notwithstanding ... the minimum amounts": a survivor entitled to the minimum
    of Art. 79 receives less when the ceiling is lower. Illustrative case: last basic salary
    EUR 10 000, notional pension EUR 1 000, so the survivor's pension is the minimum subsistence
    figure, EUR 3 754.39; with orphans' pensions of EUR 4 000 and a ceiling of EUR 6 000, the
    survivor receives EUR 2 904.97. -/
theorem ceiling_overrides_minimum :
    survivorPension .inService 100000 1000000 minimumSubsistence 0 false = 375439 ∧
    applyCeiling 600000 [375439, 400000] = [290497, 309502] := by decide

/-! ## Art. 76a: financial aid to a surviving spouse -/

/-- Art. 76a (partly): a surviving spouse with a serious or protracted illness or a disability may
    receive financial aid increasing the pension, for the duration of the illness or disability,
    after an examination of his or her social and medical circumstances (`examined`). Only these
    conditions are modelled; the grant is discretionary and the amount, duration and rules are
    fixed by common accord between the institutions. -/
def financialAidPossible (survivingSpouse illnessOrDisability examined : Bool) : Bool :=
  survivingSpouse && illnessOrDisability && examined

end EuLaw.Institutions.StaffInvaliditySurvivors
