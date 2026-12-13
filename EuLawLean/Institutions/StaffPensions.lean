import EuLawLean.Institutions.StaffRegulations
import EuLawLean.Social.SocialSecurity

/-!
# Staff Regulations of Officials: the pension scheme and the transfer of pension rights

Source: Regulation (EEC, Euratom, ECSC) No 259/68 of the Council of 29 February 1968, whose
Art. 1 lays down the Staff Regulations of Officials (ELI
<http://data.europa.eu/eli/reg/1968/259(1)/oj>), in the consolidated version 01962R0031-20260101
retrieved from CELLAR, the text used by `EuLawLean/Institutions/StaffRegulations.lean`. The
articles modelled here are Arts. 82, 83, 83a and 84 of Title V, Chapter 3, with Annex VIII
("Pension scheme") Chapter 1 (Art. 1), Chapter 2 (Arts. 2 to 12), Chapter 7 (Arts. 36 to 46) and
Chapter 8 (Arts. 48 to 51), and Annex XII (rules for implementing Art. 83a). Art. 84 refers to
Annex VIII for the detailed rules; its Chapters 3 to 6 are not modelled here. This module
completes Art. 77, whose amount (accrual rate, 70 % ceiling, 4 % floor) is modelled in
`StaffRegulations`; it reuses `accruedBp`, `capCents`, `floorCents`, `retirementPension`,
`reducedPension` and `minimumSubsistence` from there.

Figures in the consolidated text: the contribution of officials is 13.1 % of the basic salary
(Art. 83(2), as updated with effect from 1 July 2025 by C/2025/6569, M164); the rate of compound
interest of Annex VIII Arts. 4 and 8 is 2.2 % a year (as updated with effect from
1 January 2024 by C/2024/509, M156, under Annex XII Art. 12). Any later update (for example on
1 July 2026) is published in the C series and is not in the text used.

Officials are not covered by Regulation (EC) No 883/2004 for the risks of their own scheme.
Where the scheme meets a national scheme (transfer into the Union scheme, Annex VIII Art. 11(2),
and out of it, Art. 11(1) and Art. 12), the national amount is an input. So are the general
implementing provisions adopted by each institution (actuarial factors, standard deduction
rate, time limit for a transfer request): they are not in the Staff Regulations.

## What is modelled

1. Annex VIII Art. 1: guarantees in respect of invalidity or death deferred for five years for
   a pre-existing condition, and excluded for risks of military service.
2. Art. 77, first and third paragraphs: entitlement read with Art. 12 of Annex VIII, and the
   reference salary for years spent assisting an office-holder.
3. Annex VIII Art. 3: pensionable periods, the five-year limit for allowance periods and the
   conversion of the years of contract staff who become officials.
4. Annex VIII Art. 4: reinstatement, repayment of the severance grant with compound interest at
   2.2 %, the amount set aside out of a later transfer and the making-up of a shortfall.
5. Annex VIII Arts. 9 and 9a: timing of the pension on leaving (deferred or immediate) and the
   reduction applied to the notional figure above 70 %.
6. Annex VIII Art. 10 and Art. 82: payment from the first day of the following month, salary
   scale of that day, no correction coefficient, the annual update applied to pensions.
7. Annex VIII Art. 11(1): transfer out to a scheme that has an agreement with the Union.
8. Annex VIII Art. 11(2) and (3): transfer in, the time window, once only per Member State and
   fund, the deduction of the appreciation between application and transfer, the conversion of
   the capital into credited pensionable months, and the effect on the pension.
9. Annex VIII Art. 12: the choice of an official who leaves without a pension: severance grant
   of three times the contributions, transfer or payment to a private fund meeting four
   conditions, the derogation of Art. 12(2) and removal from post.
10. Art. 83 and Annex VIII Arts. 36 to 38: the contribution of officials, its refund.
11. Art. 83a and Annex XII: the contribution rate (one third of the service cost), its annual
    and five-yearly updates (0.25 point trigger, one point cap, no recovery), publication, the
    share paid by agencies, the 70 % stop on accrual and the moving averages.
12. Annex VIII Arts. 40, 42, 44 to 46: no concurrent salary, the one-year time limit for
    survivors' claims, reimbursement of contributions, place and currency of payment,
    deduction of sums due.
13. Annex VIII Arts. 49 and 50: transitional reduction for sums withdrawn and the option at 65.

Arithmetic: amounts in euro cents, periods in months, rates in basis points; divisions round
down (the Staff Regulations set no rounding rule).

## Assumptions

* Art. 77, first paragraph: "over pensionable age" is read as having reached it, so that an
  official retired automatically at the end of the month of his 66th birthday (Art. 52) with
  fewer than ten years' service is entitled to a pension; Art. 12 of Annex VIII applies only to
  officials "aged less than the pensionable age", and the strict reading of
  `StaffRegulations.pensionEntitled` leaves such an official under neither rule
  (`strict_reading_gap`).
* Art. 77: the ten years' service of the first paragraph are years of service in the
  institutions, not pensionable years credited under Annex VIII Art. 11(2): Art. 77 speaks of
  "service", Annex VIII Arts. 2 and 11(2) of "pensionable service". The floor of the fourth
  paragraph ("4 % of the minimum subsistence figure per year of service") is read the same way;
  the accrual of the second paragraph counts every pensionable month, credited months included
  (Annex VIII Art. 2). In Case C-100/22 P KY (judgment of 4 May 2023, paras 60 to 69) the Court
  held that the floor applies only subsidiarily, so that a transfer gives no certainty that the
  pension rises in proportion to the capital transferred (`transfer_may_not_raise_pension`).
* Annex VIII Art. 11(2): "before becoming eligible for payment of a retirement pension within
  the meaning of Article 77" is read, as the General Court did in Case T-51/24 CF (judgment of
  9 October 2024, paras 41 to 43), as before acquiring entitlement after ten years' service. The
  six months after that date allowed by the Commission's general implementing provisions are a
  simple time limit, not a limitation period, and give way to exceptional circumstances not
  attributable to the official (paras 38 to 43 and 72); their length is an input.
* Annex VIII Art. 11(2): where the national body supplies the value of the rights at the date of
  the application, the appreciation deducted is the difference between the capital transferred
  and that value; a standard rate of the general implementing provisions applies only where it
  cannot (Case C-132/18 P Commission v Tuerck, judgment of 15 May 2019, paras 18 to 21, 32 and 62
  to 63, appeal dismissed). The standard deduction is an input.
* Annex VIII Art. 11(2): the Staff Regulations only say that the credited years are determined
  by general implementing provisions on the basis of the capital, taking into account the basic
  salary, the age and the exchange rate on the date of application. This module assumes the
  structure "capital divided by the capital value of one month of pension rights", that value
  being the annual pension of one year (salary times accrual rate) times an actuarial factor
  for the age, an input; credited months are rounded down. `creditedMonths_anti_salary` holds
  only under that structure.
* Annex VIII Art. 3(d): the years acquired as contract staff are converted by the ratio of the
  last basic salary as contract staff to the first as official; the result is credited up to
  the actual service ("up to the number of years of actual service"), and the months above it
  give rise to the reimbursement of surplus contributions. The amount reimbursed is not
  modelled.
* Annex VIII Art. 4: compound interest is applied once per complete year (each year rounded down
  to the cent) and simple interest for the remaining months.
* Art. 83(2): officials contribute one third of the cost, so the employer's share is twice the
  contribution of officials (used for Art. 83a(2)).
* Art. 83a(5): the two weeks for publication run from the act updating the rate, which may be
  adopted after the 1 July from which the rate takes effect.
* Art. 83a(3) and (4): on the five-yearly assessment the rate is updated whatever the gap; in
  the other years only when the gap is at least 0.25 point. In both cases Annex XII Art. 2(1)
  limits the change to one percentage point.
* Annex VIII Art. 12(2): following Case T-432/18 Palo (judgment of 16 October 2019, paras 23
  to 31, action dismissed), the payments must have been made since taking up duties and must
  ensure sufficient pension rights at retirement age; whether they do is an input.

## Case law

* Case 137/80 Commission v Belgium (judgment of 20 October 1981), on the former Art. 11(2) (the
  transfer "at the time of establishment"): the Staff Regulations bind Member States where their
  cooperation is necessary, and a Member State must adopt the measures that allow the transfer
  (operative part); the transfer out of Art. 11(1) needs the agreement of the receiving body,
  the transfer in does not (para. 14).
* Case C-37/89 Weiser (judgment of 14 June 1990), on the version limited to employed persons:
  that limitation was invalid as regards self-employed persons (operative part). The present
  text covers "an activity in an employed or self-employed capacity".
* Case C-166/12 Časta (judgment of 5 December 2013), on the version of Regulation 723/2004: the
  Member State determines the capital value of the rights, by the actuarial equivalent or
  another method, provided that it actually represents the rights acquired (operative part).
  That capital is an input here.
* Case C-903/19 DQ (judgment of 4 February 2021), on the current Art. 11(1): the transfer out
  may be requested by an official returning to a national administration after non-active
  status or leave on personal grounds, as well as by one entering it for the first time.
* Cases C-132/18 P Tuerck, C-100/22 P KY and T-51/24 CF, on the current Art. 11(2), and
  T-432/18 Palo, on the current Art. 12(2), as stated under the assumptions.

## Not modelled

The formulas of Annex XII Arts. 5 to 8 (the plain text drops the equations), so the service
cost, the annuities and the actuarial equivalent of Annex VIII Art. 8 (mortality table of
Annex XII Art. 9) are inputs; the projected salary and the moving averages themselves (only
their length is modelled); Art. 83(1) (charge on the budget and joint guarantee of Member
States) and Art. 83(3) (apportionment with the former ECSC pension fund), which fix no figure;
Annex VIII Art. 41 (fresh calculation for error), Art. 43 (duty to inform) and Annex VIII
Arts. 48 and 51 (the temporary provident scheme of 1962); Annex VIII Chapters 3 to 6
(invalidity, survivors, provisional pensions, increases for children), Annex XIII and the
Conditions of Employment of Other Servants, including the extension of these rules to temporary
and contract staff.
-/

namespace EuLaw.Institutions.StaffPensions

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.StaffRegulations
open EuLaw.Social.SocialSecurity (MemberState)

/-! ## Annex VIII Art. 1: guarantees in respect of invalidity or death -/

/-- Annex VIII Art. 1(1): where the medical examination before taking up duties shows sickness or
    invalidity, the appointing authority may decide that the guarantees in respect of invalidity
    or death for risks arising from it apply only after five years from entry into the service.
    Art. 1(2): an official on leave for military service has no guarantee for invalidity or
    death arising directly from that service. -/
def guaranteeApplies (entry event : Date) (deferredByDecision fromPreexisting
    militaryLeaveRisk : Bool) : Bool :=
  !militaryLeaveRisk &&
    (!(deferredByDecision && fromPreexisting) || (entry.addMonths 60).toDays ≤ event.toDays)

/-- Annex VIII Art. 1(1): five years after entry the deferment no longer has any effect. -/
theorem guarantee_after_five_years (entry event : Date) (d p : Bool)
    (h : (entry.addMonths 60).toDays ≤ event.toDays) :
    guaranteeApplies entry event d p false = true := by
  simp [guaranteeApplies, h]

/-! ## Art. 77: entitlement read with Annex VIII Art. 12 -/

/-- Art. 77, first paragraph: entitlement to a retirement pension after ten years' service in
    the institutions, or irrespective of service once pensionable age is reached, if the
    official could not be reinstated after non-active status, or on retirement in the interests
    of the service. Pensionable age is read as reached at that age (see the assumptions). -/
def entitled (serviceMonths age pensionableAge : Nat) (notReinstated interestsOfService : Bool) :
    Bool :=
  120 ≤ serviceMonths || pensionableAge ≤ age || notReinstated || interestsOfService

/-- Annex VIII Art. 12(1): an official aged less than pensionable age, leaving otherwise than by
    death or invalidity, without entitlement to an immediate or deferred pension. -/
def art12Applies (serviceMonths age pensionableAge : Nat) (notReinstated interestsOfService
    deathOrInvalidity : Bool) : Bool :=
  age < pensionableAge && !deathOrInvalidity &&
    !entitled serviceMonths age pensionableAge notReinstated interestsOfService

/-- Art. 77 and Annex VIII Art. 12: every official leaving the service otherwise than by death
    or invalidity is entitled to a pension or falls under Art. 12. -/
theorem leaver_covered (n a p : Nat) (r i : Bool) :
    entitled n a p r i = true ∨ art12Applies n a p r i false = true := by
  unfold art12Applies entitled
  by_cases h1 : 120 ≤ n <;> by_cases h2 : p ≤ a <;> cases r <;> cases i <;> simp_all <;> omega

/-- Art. 77 and Annex VIII Art. 12: under the strict reading of "over pensionable age" in
    `StaffRegulations.pensionEntitled`, an official retired at 66 with five years' service would
    have neither a pension nor the benefits of Art. 12. -/
theorem strict_reading_gap :
    pensionEntitled 60 66 66 false false = false ∧ ¬ (66 < 66) ∧
    entitled 60 66 66 false false = true := by
  decide

/-- Art. 77 and Annex VIII Art. 12: the two rules are exclusive. -/
theorem art12_not_entitled (n a p : Nat) (r i d : Bool) (h : art12Applies n a p r i d = true) :
    entitled n a p r i = false := by
  simp only [art12Applies, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h.2

/-! ## Art. 77, third paragraph: officials assisting an office-holder -/

/-- Art. 77, second and third paragraphs: the pension of an official who spent `assistMonths`
    of his `months` of pensionable service assisting a person holding an office provided for in
    the Treaties, an elected President of an institution or organ or an elected Chairman of a
    political group: the years spent in that capacity are reckoned on the final basic salary
    received during that time if it exceeds the final basic salary of the second paragraph. The
    70 % ceiling is applied to the higher of the two salaries, as Annex VIII Art. 5 ("the second
    or third paragraph, as the case may be") suggests. Floor and early reduction are left out. -/
def assistantPension (finalSalary assistSalary rate months assistMonths : Nat) : Nat :=
  min (finalSalary * (rate * (months - assistMonths)) / 120000 +
      max finalSalary assistSalary * (rate * min assistMonths months) / 120000)
    (capCents (max finalSalary assistSalary))

/-- Art. 77, third paragraph: the special reference applies only where the salary received while
    assisting exceeds the final basic salary; otherwise the years count on the final salary. -/
theorem assistantPension_lower (s a r m k : Nat) (h : a ≤ s) :
    assistantPension s a r m k =
      min (s * (r * (m - k)) / 120000 + s * (r * min k m) / 120000) (capCents s) := by
  simp [assistantPension, Nat.max_eq_left h]

/-- Art. 77, second paragraph: the pension of an assistant never exceeds 70 % of the higher
    reference salary. -/
theorem assistantPension_le_cap (s a r m k : Nat) :
    assistantPension s a r m k ≤ capCents (max s a) := Nat.min_le_right _ _

/-! ## Annex VIII Art. 3: pensionable periods -/

/-- Annex VIII Art. 3(b): periods of entitlement to the allowance under Arts. 41, 42c and 50 of
    the Staff Regulations count up to five years (60 months). -/
def allowanceMonthsCounted (months : Nat) : Nat := min months 60

/-- Annex VIII Art. 3(d): years acquired as a member of the contract staff who becomes an
    official. -/
structure ContractStaffYears where
  /-- Pensionable months acquired as contract staff. -/
  pensionableMonths : Nat
  /-- Months of actual service as contract staff. -/
  actualMonths : Nat
  /-- Last basic salary as contract staff, in cents. -/
  lastSalary : Nat
  /-- First basic salary as official, in cents. -/
  firstSalary : Nat
  deriving DecidableEq, Repr

/-- Annex VIII Art. 3(d): the months acquired as contract staff converted by the ratio of the last
    basic salary as contract staff to the first basic salary as official. -/
def ContractStaffYears.converted (c : ContractStaffYears) : Nat :=
  if c.firstSalary = 0 then 0
  else c.pensionableMonths * c.lastSalary / c.firstSalary

/-- Annex VIII Art. 3(d): the pensionable months credited as official, never more than the
    actual service (see the assumptions). -/
def ContractStaffYears.credited (c : ContractStaffYears) : Nat := min c.converted c.actualMonths

/-- Annex VIII Art. 3(d): the months above the actual service, for which surplus contributions
    are reimbursed on the basis of the last basic salary as contract staff. -/
def ContractStaffYears.surplus (c : ContractStaffYears) : Nat := c.converted - c.actualMonths

/-- Annex VIII Art. 3(d): credited and surplus months together are the converted months. -/
theorem credited_add_surplus (c : ContractStaffYears) : c.credited + c.surplus = c.converted := by
  simp only [ContractStaffYears.credited, ContractStaffYears.surplus]
  omega

/-- Annex VIII Art. 3(d): a contract agent whose acquired months do not exceed his actual
    service and whose last salary does not exceed his first salary as official has no surplus. -/
theorem no_surplus_if_salary_rises (c : ContractStaffYears) (h : c.lastSalary ≤ c.firstSalary)
    (ha : c.pensionableMonths ≤ c.actualMonths) : c.surplus = 0 := by
  unfold ContractStaffYears.surplus ContractStaffYears.converted
  split
  · simp
  · rename_i h0
    have h1 : c.pensionableMonths * c.lastSalary / c.firstSalary ≤
        c.pensionableMonths * c.firstSalary / c.firstSalary :=
      Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
    rw [Nat.mul_div_cancel _ (Nat.pos_of_ne_zero h0)] at h1
    omega

/-! ## Annex VIII Arts. 4 and 8 and Annex XII Art. 12: compound interest -/

/-- Annex VIII Arts. 4 and 8 and Annex XII Art. 12: the rate of compound interest, 2.2 % a year
    from 1 January 2024 (C/2024/509), revised on the five-yearly actuarial assessments. -/
def compoundRateBp : Nat := 220

/-- Helper for Annex VIII Art. 4: `amount` with compound interest at `rateBp` for `years`
    complete years, rounded down to the cent each year. -/
def compound (rateBp : Nat) : Nat → Nat → Nat
  | amount, 0 => amount
  | amount, n + 1 => compound rateBp (amount * (10000 + rateBp) / 10000) n

/-- Annex VIII Art. 4: compound interest for `months`, by complete years, then simple interest
    for the remaining months (see the assumptions). -/
def withInterest (rateBp amount months : Nat) : Nat :=
  let a := compound rateBp amount (months / 12)
  a + a * rateBp * (months % 12) / 120000

/-- Annex VIII Art. 4: compound interest never reduces an amount. -/
theorem compound_ge (r : Nat) : ∀ a n, a ≤ compound r a n
  | a, 0 => Nat.le_refl a
  | a, n + 1 => by
    have h : a ≤ a * (10000 + r) / 10000 := by
      have : a * 10000 / 10000 ≤ a * (10000 + r) / 10000 :=
        Nat.div_le_div_right (Nat.mul_le_mul_left a (Nat.le_add_right 10000 r))
      rwa [Nat.mul_div_cancel a (by decide : 0 < 10000)] at this
    exact Nat.le_trans h (compound_ge r _ n)

/-- Annex VIII Art. 4: interest never reduces the amount to repay. -/
theorem withInterest_ge (r a m : Nat) : a ≤ withInterest r a m :=
  Nat.le_trans (compound_ge r a (m / 12)) (Nat.le_add_right _ _)

/-! ## Annex VIII Art. 4: reinstatement -/

/-- Annex VIII Art. 4(1)(a): to have his earlier service counted, a reinstated official repays
    the severance grant received under Art. 12 and any amount paid under Art. 42 or 112 of the
    Conditions of Employment of Other Servants, plus compound interest at 2.2 % a year. -/
def reinstatementRepayment (grant ceosAmount months : Nat) : Nat :=
  withInterest compoundRateBp (grant + ceosAmount) months

/-- Annex VIII Art. 4(1)(b): out of a later transfer under Art. 11(2), the amount equal to the
    actuarial equivalent transferred out under Art. 11(1) or 12(1)(b), with interest
    (`owed`), is set aside before the credited years are calculated; the rest is converted.
    Third subparagraph: a shortfall may be made up by the official on request. -/
structure Reinstatement where
  setAside : Nat
  forCrediting : Nat
  shortfall : Nat
  deriving DecidableEq, Repr

/-- Annex VIII Art. 4(1)(b): split of the amount transferred in. -/
def splitTransfer (transferredIn owed : Nat) : Reinstatement :=
  { setAside := min transferredIn owed, forCrediting := transferredIn - owed,
    shortfall := owed - transferredIn }

/-- Annex VIII Art. 4(1)(b): nothing is lost or created by the split. -/
theorem splitTransfer_sum (t o : Nat) :
    (splitTransfer t o).setAside + (splitTransfer t o).forCrediting = t := by
  simp only [splitTransfer]
  omega

/-- Annex VIII Art. 4(1)(b): no credited years until the earlier period is restored in full. -/
theorem shortfall_no_credit (t o : Nat) (h : 0 < (splitTransfer t o).shortfall) :
    (splitTransfer t o).forCrediting = 0 := by
  simp only [splitTransfer] at *
  omega

/-! ## Annex VIII Arts. 9 and 9a: leaving before pensionable age -/

/-- Annex VIII Art. 9: how the retirement pension of an official leaving the service is paid. -/
inductive Timing where
  /-- Art. 9(a): deferred to the first day of the month after pensionable age. -/
  | deferred
  /-- Art. 9(b): paid immediately with the reduction, from the age of 58. -/
  | immediateReduced
  /-- At or after pensionable age: paid from the next month without reduction (Art. 10). -/
  | immediate
  deriving DecidableEq, Repr

/-- Annex VIII Art. 9: the timings open to an entitled official leaving at `age`. -/
def timings (age pensionableAge : Nat) : List Timing :=
  if pensionableAge ≤ age then [.immediate]
  else if 58 ≤ age then [.deferred, .immediateReduced]
  else [.deferred]

/-- Annex VIII Art. 9(b): before 58 the pension can only be deferred. -/
theorem timings_before_58 (a p : Nat) (h : a < 58) (hp : a < p) : timings a p = [.deferred] := by
  have h1 : ¬ p ≤ a := by omega
  have h2 : ¬ 58 ≤ a := by omega
  simp [timings, h1, h2]

/-- Annex VIII Art. 9a: an official whose rights exceed 70 % has the reduction applied to the
    notional pension for all his pensionable service, then capped at 70 % of the final basic
    salary; otherwise the reduction of Art. 9 applies to the pension of Art. 77. -/
def earlyPension (finalSalary minSub rate months monthsBefore : Nat) : Nat :=
  if maxPensionBp < rate * months / 12 then
    min (reducedPension (finalSalary * (rate * months / 12) / 10000) monthsBefore)
      (capCents finalSalary)
  else reducedPension (retirementPension finalSalary minSub rate months) monthsBefore

/-- Annex VIII Art. 9(b): the reduction for early payment keeps the order between pensions. -/
theorem reducedPension_mono (n : Nat) {p q : Nat} (h : p ≤ q) :
    reducedPension p n ≤ reducedPension q n :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Annex VIII Art. 9a: the notional figure never gives less than reducing the capped pension
    (as `StaffRegulations.reducedPension` applied to `retirementPension` does). -/
theorem earlyPension_ge (s m r n k : Nat) :
    reducedPension (retirementPension s m r n) k ≤ earlyPension s m r n k := by
  unfold earlyPension
  split
  · rename_i h
    have hacc : accruedBp r n = maxPensionBp := by
      unfold accruedBp; exact Nat.min_eq_right (Nat.le_of_lt h)
    have hpen : retirementPension s m r n = capCents s := by
      unfold retirementPension capCents
      rw [hacc]
      omega
    rw [hpen]
    have h1 : capCents s ≤ s * (r * n / 12) / 10000 :=
      Nat.div_le_div_right (Nat.mul_le_mul_left s (Nat.le_of_lt h))
    have h2 := reducedPension_mono k h1
    have h3 := reducedPension_le (capCents s) k
    omega
  · exact Nat.le_refl _

/-! ## Annex VIII Art. 10 and Art. 82: payment and salary scale -/

/-- Annex VIII Art. 10: the pension is payable from the first day of the calendar month following
    that in which the official becomes eligible; remuneration continues until then. -/
def paymentStart (eligible : Date) : Date := (Date.mk eligible.year eligible.month 1).addMonths 1

/-- Art. 82(1): the first day of the month in which entitlement commences, the date of the salary
    scale used. -/
def scaleDate (start : Date) : Date := ⟨start.year, start.month, 1⟩

/-- Annex VIII Art. 10 and Art. 82(1): the salary scale is the one in force on the very day the
    pension starts, so an update of 1 July applies to an official eligible in June. -/
theorem scaleDate_paymentStart (d : Date) : scaleDate (paymentStart d) = paymentStart d := by
  simp only [scaleDate, paymentStart, Date.addMonths]
  have hm : 1 ≤ (d.year * 12 + (d.month - 1) + 1) % 12 + 1 := by omega
  have hm2 : (d.year * 12 + (d.month - 1) + 1) % 12 + 1 ≤ 12 := by
    have := Nat.mod_lt (d.year * 12 + (d.month - 1) + 1) (by decide : 0 < 12); omega
  have := daysInMonth_pos ((d.year * 12 + (d.month - 1) + 1) / 12) _ hm hm2
  rw [Nat.min_eq_left this]

/-- Art. 82(1): the salary scale in force on `d`: the last entry of the list (in date order) that
    took effect on or before `d`. -/
def scaleOn {α : Type} (scales : List (Date × α)) (d : Date) : Option α :=
  scales.foldl (fun acc s => if s.1 ≤ d then some s.2 else acc) none

/-- Art. 82(1), second subparagraph: no correction coefficient applies to pensions, and Art. 83(2)
    leaves out the weightings in the contribution; the pension paid is the amount calculated,
    whatever the place of residence (Art. 45 governs currency and bank only). -/
def pensionPaid (amount : Nat) (_correctionCoefficientBp : Nat) : Nat := amount

/-- Art. 82(2) and Art. 65(1): an annual update of remuneration, upward or downward, in basis
    points. -/
inductive Update where
  | increase (bp : Nat)
  | decrease (bp : Nat)
  deriving DecidableEq, Repr

/-- Art. 82(2): the update of remuneration under Art. 65(1) applies in the same way to pensions;
    Art. 82(3) extends it to invalidity allowances. -/
def applyUpdate (amount : Nat) : Update → Nat
  | .increase bp => amount * (10000 + bp) / 10000
  | .decrease bp => amount * (10000 - min bp 10000) / 10000

/-- Art. 82(2): the same update keeps the order between amounts (a pension never overtakes the
    salary it was below). -/
theorem applyUpdate_mono {a b : Nat} (h : a ≤ b) (u : Update) :
    applyUpdate a u ≤ applyUpdate b u := by
  cases u <;> exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-! ## Annex VIII Art. 11(1): transfer out -/

/-- Annex VIII Art. 11(1): what an official does on leaving the service. -/
inductive NextActivity where
  /-- Enters a government administration or a national or international organisation;
      `agreement` if it has concluded an agreement with the Union. -/
  | administration (agreement : Bool)
  /-- An employed or self-employed activity, acquiring rights under a scheme whose
      administrative bodies have (`agreement`) or have not concluded an agreement. -/
  | activity (selfEmployed agreement : Bool)
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Annex VIII Art. 11(1): the right to have the actuarial equivalent of the pension rights,
    updated to the date of the actual transfer, transferred to the pension fund of the new
    employer or scheme. Unlike Art. 11(2), it requires an agreement with the receiving body
    (Case 137/80 Commission v Belgium, para. 14). Case C-903/19 DQ: the official may be entering
    the national administration for the first time or returning to it after non-active status
    or leave on personal grounds; `returning` makes no difference. -/
def transferOutRight (next : NextActivity) (_returning : Bool) : Bool :=
  match next with
  | .administration a => a
  | .activity _ a => a
  | .other => false

/-- Annex VIII Art. 11(1): without an agreement with the Union there is no transfer out. -/
theorem transferOut_needs_agreement (s r : Bool) :
    transferOutRight (.administration false) r = false ∧
    transferOutRight (.activity s false) r = false := by
  cases s <;> cases r <;> decide

/-! ## Annex VIII Art. 11(2) and (3): transfer in -/

/-- Annex VIII Art. 11(2): a pension fund, of a Member State or of an international organisation
    (`state = none`). -/
structure Fund where
  state : Option MemberState
  fund : Nat
  deriving DecidableEq, Repr

/-- Annex VIII Art. 11(2): the earlier activity. Since Regulation (EEC, Euratom, ECSC)
    No 571/92 (M83) the self-employed are covered, after Case C-37/89 Weiser held the limitation
    to employed persons invalid. -/
inductive PriorActivity where
  | governmentAdministration | organisation | employed | selfEmployed
  deriving DecidableEq, Repr

/-- Annex VIII Art. 11(2): every earlier activity listed gives the right. -/
def priorActivityQualifies : PriorActivity → Bool := fun _ => true

/-- Annex VIII Art. 11(2), first subparagraph: a request lodged after establishment (or, under
    Art. 11(3), after reinstatement following a secondment under the second indent of
    Art. 37(1)(b) or leave on personal grounds under Art. 40) and before entitlement to a
    retirement pension within the meaning of Art. 77 (ten years' service, `entitledOn`). -/
def inStatutoryWindow (establishedOrReinstated entitledOn lodged : Date) : Bool :=
  establishedOrReinstated ≤ lodged && lodged < entitledOn

/-- Annex VIII Art. 11(2) with the general implementing provisions (an input): a request within
    `graceMonths` after entitlement is admissible, and a late one where exceptional
    circumstances not attributable to the official explain the delay (Case T-51/24 CF). -/
def requestAdmissible (establishedOrReinstated entitledOn lodged : Date) (graceMonths : Nat)
    (exceptional : Bool) : Bool :=
  establishedOrReinstated ≤ lodged &&
    (lodged.toDays < (entitledOn.addMonths graceMonths).toDays || exceptional)

/-- Annex VIII Art. 11(2): the grace period of the general implementing provisions only widens
    the statutory window. -/
theorem statutory_admissible (e n l : Date) (g : Nat) (x : Bool)
    (h : inStatutoryWindow e n l = true) (hg : n.toDays ≤ (n.addMonths g).toDays) :
    requestAdmissible e n l g x = true := by
  simp only [inStatutoryWindow, Bool.and_eq_true, decide_eq_true_eq] at h
  have h2 : l.toDays < n.toDays := h.2
  have h1 : e.toDays ≤ l.toDays := h.1
  simp only [requestAdmissible, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq]
  exact ⟨h1, Or.inl (by omega)⟩

/-- Annex VIII Art. 11(2), third subparagraph: the arrangement is used once only for each Member
    State and pension fund concerned. -/
def onceOnly (previous : List Fund) (f : Fund) : Bool := !previous.contains f

/-- Annex VIII Art. 11(2): the capital paid to the Union. `transferred` is the capital value
    updated to the date of the actual transfer, in euro cents converted at the exchange rate of
    the date of application; `valueAtApplication` the value of the same rights on the date of the
    application, if the national body supplies it; `standardDeduction` the deduction computed by
    the standard rate of the general implementing provisions otherwise. -/
structure TransferIn where
  transferred : Nat
  valueAtApplication : Option Nat
  standardDeduction : Nat
  deriving DecidableEq, Repr

/-- Annex VIII Art. 11(2), second subparagraph: the capital on which the credited years are
    calculated, after deducting the appreciation between the application and the transfer. -/
def TransferIn.credited (t : TransferIn) : Nat :=
  match t.valueAtApplication with
  | some v => min v t.transferred
  | none => t.transferred - t.standardDeduction

/-- Annex VIII Art. 11(2): the appreciation deducted. -/
def TransferIn.deduction (t : TransferIn) : Nat := t.transferred - t.credited

/-- Annex VIII Art. 11(2): the deduction never exceeds the capital transferred. -/
theorem credited_le (t : TransferIn) : t.credited ≤ t.transferred := by
  unfold TransferIn.credited
  split <;> omega

/-- Annex VIII Art. 11(2) and Case C-132/18 P Tuerck: when the national body supplies the value
    on the date of application, the deduction is the actual appreciation, whatever the standard
    rate would give. -/
theorem tuerck (v x d : Nat) (h : v ≤ x) :
    (TransferIn.mk x (some v) d).deduction = x - v := by
  simp [TransferIn.deduction, TransferIn.credited, Nat.min_eq_left h]

/-- Annex VIII Art. 11(2), second subparagraph: the conversion of an amount in national currency
    (minor units) at the exchange rate on the date of application (euro cents per million minor
    units). -/
def toEuroCents (amount ratePerMillion : Nat) : Nat := amount * ratePerMillion / 1000000

/-- Annex VIII Art. 11(2), second subparagraph: the capital value of one year of pension rights
    for an official whose basic salary on the date of application is `basicSalary` (cents) and
    whose accrual rate is `rate`, with `annuityFactor` the actuarial value, in thousandths, of an
    annual pension of one at his age on that date (an input of the general implementing
    provisions). -/
def yearCost (basicSalary rate annuityFactor : Nat) : Nat :=
  basicSalary * 12 * rate * annuityFactor / 10000000

/-- Annex VIII Art. 11(2), second subparagraph: the pensionable months credited for the capital,
    rounded down. -/
def creditedMonths (capital basicSalary rate annuityFactor : Nat) : Nat :=
  if yearCost basicSalary rate annuityFactor = 0 then 0
  else capital * 12 / yearCost basicSalary rate annuityFactor

/-- Annex VIII Art. 11(2): more capital never buys fewer months. -/
theorem creditedMonths_mono_capital {c c' : Nat} (h : c ≤ c') (s r f : Nat) :
    creditedMonths c s r f ≤ creditedMonths c' s r f := by
  unfold creditedMonths
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right 12 h)

/-- Annex VIII Art. 11(2): for the same capital, a higher basic salary on the date of application
    never gives more credited months (each month is worth more pension). -/
theorem creditedMonths_anti_salary (c r f : Nat) {s s' : Nat} (h : s ≤ s')
    (h0 : yearCost s r f ≠ 0) : creditedMonths c s' r f ≤ creditedMonths c s r f := by
  have hy : yearCost s r f ≤ yearCost s' r f := by
    unfold yearCost
    apply Nat.div_le_div_right
    exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h))
  have h0' : yearCost s' r f ≠ 0 := by omega
  simp only [creditedMonths, h0, h0', ite_false]
  exact Nat.div_le_div_left hy (Nat.pos_of_ne_zero h0)

/-- Art. 77 and Annex VIII Arts. 2 and 11(2): the retirement pension with `credited` months
    credited for a transfer: the accrual counts every pensionable month, the floor and the ten
    years only the service in the institutions (see the assumptions). -/
def pensionWithCredit (finalSalary minSub rate serviceMonths credited : Nat) : Nat :=
  min (max (finalSalary * accruedBp rate (serviceMonths + credited) / 10000)
      (floorCents minSub serviceMonths))
    (capCents finalSalary)

/-- Without a transfer the pension is that of Art. 77. -/
theorem pensionWithCredit_zero (s m r n : Nat) :
    pensionWithCredit s m r n 0 = retirementPension s m r n := rfl

/-- Annex VIII Arts. 2 and 11(2): credited months never lower the pension. -/
theorem pensionWithCredit_mono (s m r n : Nat) {a b : Nat} (h : a ≤ b) :
    pensionWithCredit s m r n a ≤ pensionWithCredit s m r n b := by
  have h1 : s * accruedBp r (n + a) / 10000 ≤ s * accruedBp r (n + b) / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left s (accruedBp_mono r (Nat.add_le_add_left h n)))
  unfold pensionWithCredit
  generalize s * accruedBp r (n + a) / 10000 = x at *
  generalize s * accruedBp r (n + b) / 10000 = y at *
  omega

/-- Art. 77, fourth paragraph, and Case C-100/22 P KY: where the floor binds, a transfer can
    leave the pension unchanged. AST 1 step 1 official with 15 years' service and 5 years
    credited: 20 years at 1.80 % of 3 754.39 euro is 1 351.58 euro, below the floor of
    15 x 4 % of the minimum subsistence figure, 2 252.63 euro. -/
theorem transfer_may_not_raise_pension :
    pensionWithCredit minimumSubsistence minimumSubsistence 180 180 60 =
      pensionWithCredit minimumSubsistence minimumSubsistence 180 180 0 := by
  decide

/-! ## Annex VIII Art. 12: leaving the service without a pension -/

/-- Annex VIII Art. 12(1)(b): a private insurance company or pension fund that may receive the
    actuarial equivalent. -/
structure PrivateFund where
  /-- (i) The capital will not be repaid. -/
  capitalNotRepaid : Bool
  /-- (ii) Age from which a monthly income is paid. -/
  incomeFromAge : Nat
  /-- (iii) Reversion or survivors' pensions. -/
  reversion : Bool
  /-- (iv) Onward transfer only to a fund fulfilling (i) to (iii). -/
  onwardTransferRestricted : Bool
  deriving DecidableEq, Repr

/-- Annex VIII Art. 12(1)(b)(i) to (iv): the four guarantees; the income starts at 60 at the
    earliest and 66 at the latest. -/
def PrivateFund.qualifies (f : PrivateFund) : Bool :=
  f.capitalNotRepaid && 60 ≤ f.incomeFromAge && f.incomeFromAge ≤ 66 && f.reversion &&
    f.onwardTransferRestricted

/-- Annex VIII Art. 12: an official leaving the service. -/
structure Leaver where
  serviceMonths : Nat
  age : Nat
  pensionableAge : Nat
  notReinstated : Bool
  interestsOfService : Bool
  deathOrInvalidity : Bool
  /-- Used the transfer in of Art. 11(2). -/
  usedTransferIn : Bool
  /-- Pension contributions withheld from the basic salary, in cents. -/
  contributions : Nat
  /-- Amounts paid under Arts. 42 and 112 of the Conditions of Employment of Other Servants. -/
  ceosPayments : Nat
  /-- Actuarial equivalent of the pension rights (Art. 8, an input). -/
  actuarialValue : Nat
  /-- Art. 12(2): since taking up duties, paid into a national scheme, private insurance or fund
      to establish or maintain pension rights (Case T-432/18 Palo: payments ensuring sufficient
      rights at retirement age). -/
  paidElsewhere : Bool
  /-- Art. 12(3): on removal from post, the amount fixed by the decision under Art. 9(1)(h) of
      Annex IX. -/
  removalAmount : Option Nat
  deriving DecidableEq, Repr

/-- Annex VIII Arts. 9 and 12: what an official leaving the service receives. -/
inductive Outcome where
  /-- Art. 77 with Art. 9: an immediate or deferred retirement pension. -/
  | pension
  /-- Death or invalidity: Chapters 3 and 4 of Annex VIII, not modelled here. -/
  | otherChapter
  /-- Art. 12(1)(a) or 12(2): a severance grant of this amount. -/
  | severanceGrant (amount : Nat)
  /-- Art. 12(1)(b): transfer under Art. 11(1), or payment to a qualifying private fund, of this
      actuarial equivalent. -/
  | transfer (amount : Nat)
  deriving DecidableEq, Repr

/-- Annex VIII Art. 12(1) to (3). -/
def outcome (l : Leaver) : Outcome :=
  if l.deathOrInvalidity then .otherChapter
  else if entitled l.serviceMonths l.age l.pensionableAge l.notReinstated l.interestsOfService
  then .pension
  else if l.serviceMonths < 12 && !l.usedTransferIn then
    .severanceGrant (l.removalAmount.getD (3 * l.contributions - l.ceosPayments))
  else if l.paidElsewhere then
    .severanceGrant (l.removalAmount.getD (l.actuarialValue - l.ceosPayments))
  else .transfer (l.removalAmount.getD l.actuarialValue)

/-- Annex VIII Art. 12: an official with ten years' service never receives a severance grant or a
    transfer instead of his pension. -/
theorem ten_years_pension (l : Leaver) (h : 120 ≤ l.serviceMonths) (hd : l.deathOrInvalidity =
    false) : outcome l = .pension := by
  simp [outcome, entitled, h, hd]

/-- Annex VIII Art. 12(1)(a): with less than a year's service and no transfer in, the grant is
    three times the contributions withheld, less the amounts paid under the CEOS. -/
theorem short_service_grant (l : Leaver) (hd : l.deathOrInvalidity = false)
    (hn : l.serviceMonths < 12) (ha : l.age < l.pensionableAge) (hr : l.notReinstated = false)
    (hi : l.interestsOfService = false) (hu : l.usedTransferIn = false)
    (hx : l.removalAmount = none) :
    outcome l = .severanceGrant (3 * l.contributions - l.ceosPayments) := by
  have h1 : ¬ 120 ≤ l.serviceMonths := by omega
  have h2 : ¬ l.pensionableAge ≤ l.age := by omega
  simp [outcome, entitled, hd, h1, h2, hr, hi, hn, hu, hx]

/-- Annex VIII Art. 12(1)(a): an official who used the transfer in of Art. 11(2) never receives
    the grant of three times the contributions; the transferred rights leave with him. -/
theorem transfer_in_excludes_short_grant (l : Leaver) (hd : l.deathOrInvalidity = false)
    (hn : l.serviceMonths < 120) (ha : l.age < l.pensionableAge) (hr : l.notReinstated = false)
    (hi : l.interestsOfService = false) (hu : l.usedTransferIn = true)
    (hp : l.paidElsewhere = false) (hx : l.removalAmount = none) :
    outcome l = .transfer l.actuarialValue := by
  have h1 : ¬ 120 ≤ l.serviceMonths := by omega
  have h2 : ¬ l.pensionableAge ≤ l.age := by omega
  simp [outcome, entitled, hd, h1, h2, hr, hi, hu, hp, hx]

/-! ## Art. 83 and Annex VIII Arts. 36 to 38: contributions -/

/-- Art. 83(2): the contribution of officials, 13.1 % of the basic salary, from 1 July 2025
    (C/2025/6569). -/
def contributionRateBp : Nat := 1310

/-- Art. 83(2) and Annex VIII Art. 36: the monthly contribution deducted from the basic salary
    (or the invalidity allowance), weightings (Art. 64) not taken into account. Annex VIII
    Art. 37: a seconded official, or one on an allowance or leave on personal grounds still
    acquiring rights, pays on the salary of his grade and step. -/
def monthlyContribution (basicSalary rateBp : Nat) : Nat := basicSalary * rateBp / 10000

/-- Art. 83(2): officials bear one third of the cost, the employer the other two thirds. -/
def employerContribution (officialsContribution : Nat) : Nat := 2 * officialsContribution

/-- Annex VIII Art. 38: contributions properly deducted are not refunded; contributions wrongly
    deducted are reimbursed on request, without interest. -/
def contributionRefund (wronglyDeducted : Bool) (amount : Nat) : Nat :=
  if wronglyDeducted then amount else 0

/-- Annex VIII Art. 12(1)(a) and Art. 83(2): the grant for less than a year's service is below
    40 % of the basic salaries earned (three times 13.1 %). -/
theorem short_grant_bound (salaries : Nat) :
    3 * monthlyContribution salaries contributionRateBp ≤ salaries * 3930 / 10000 := by
  unfold monthlyContribution contributionRateBp
  have := Nat.mul_div_le (salaries * 1310) 10000
  have h2 := Nat.div_mul_le_self (salaries * 1310) 10000
  omega

/-! ## Art. 83a and Annex XII: actuarial balance -/

/-- Annex XII Art. 5(2): the contribution rate required, one third of the ratio between the
    service cost of the year and the total annual basic salaries of the active members on
    31 December of the previous year, in basis points (rounded down). -/
def requiredRateBp (serviceCost totalSalaries : Nat) : Nat :=
  if totalSalaries = 0 then 0 else serviceCost * 10000 / (3 * totalSalaries)

/-- Annex XII Art. 1(1) and Art. 83a(3): the five-yearly actuarial assessment, every five years
    starting in 2004. -/
def fiveYearly (year : Nat) : Bool := 2004 ≤ year && (year - 2004) % 5 == 0

/-- Art. 83a(3) and (4): an update is due on a five-yearly assessment, or when the gap between
    the rate applied and the rate required is at least 0.25 point. -/
def updateDue (year current required : Nat) : Bool :=
  fiveYearly year || 25 ≤ current - required || 25 ≤ required - current

/-- Art. 83a(3) and (4) and Annex XII Art. 2(1): the new rate, taking effect on 1 July, never
    more than one percentage point from the rate of the previous year. Annex XII Art. 2(2): the
    difference not applied is never recovered (the next update starts again from the rate in
    force and the rate then required). -/
def newRate (year current required : Nat) : Nat :=
  if updateDue year current required then
    if current ≤ required then min required (current + 100) else max required (current - 100)
  else current

/-- Annex XII Art. 2(1): an update moves the rate by at most one point. -/
theorem newRate_step (y c r : Nat) : newRate y c r ≤ c + 100 ∧ c ≤ newRate y c r + 100 := by
  unfold newRate
  split
  · split <;> omega
  · omega

/-- Art. 83a(3), (4): the new rate lies between the rate in force and the rate required. -/
theorem newRate_between (y c r : Nat) :
    (min c r ≤ newRate y c r) ∧ (newRate y c r ≤ max c r) := by
  unfold newRate
  split
  · split <;> omega
  · omega

/-- Art. 83a(4): outside the five-yearly assessment, a gap below 0.25 point changes nothing. -/
theorem newRate_small_gap (y c r : Nat) (hy : fiveYearly y = false) (h1 : c - r < 25)
    (h2 : r - c < 25) : newRate y c r = c := by
  have h1' : ¬ 25 ≤ c - r := by omega
  have h2' : ¬ 25 ≤ r - c := by omega
  simp [newRate, updateDue, hy, h1', h2']

/-- Annex XII Art. 2(1): the date from which an update of the rate takes effect. -/
def rateEffective (year : Nat) : Date := ⟨year, 7, 1⟩

/-- Art. 83a(5) and Annex XII Art. 12: the Commission publishes the updated rate within two weeks
    after the update (Regulation 1182/71). The update is read as the act fixing the new rate, not
    the date from which it takes effect: the update of the contribution rate with effect from
    1 July 2025 was published on 11 December 2025 (C/2025/6569). -/
def publicationDeadline (hol : List Date) (updateAdopted : Date) : Nat :=
  periodEnd hol updateAdopted (.weeks 2)

/-- Art. 83a(2): the employer's contributions paid by an agency: all of them for an agency
    without a subsidy from the general budget; from 1 January 2016, for an agency partly
    financed from it, the part equal to its revenue without the subsidy over its total revenue. -/
def agencyShare (d : Date) (employer ownRevenue totalRevenue : Nat) (subsidised : Bool) : Nat :=
  if !subsidised then employer
  else if d < ⟨2016, 1, 1⟩ || totalRevenue = 0 then 0
  else employer * min ownRevenue totalRevenue / totalRevenue

/-- Art. 83a(2): an agency never pays more than the employer's contributions. -/
theorem agencyShare_le (d : Date) (e o t : Nat) (s : Bool) : agencyShare d e o t s ≤ e := by
  unfold agencyShare
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.zero_le _
    · rename_i h
      have ht : 0 < t := by
        simp only [Bool.or_eq_true, decide_eq_true_eq, not_or] at h; omega
      have : e * min o t / t ≤ e * t / t :=
        Nat.div_le_div_right (Nat.mul_le_mul_left e (Nat.min_le_right o t))
      rwa [Nat.mul_div_cancel e ht] at this

/-- Annex XII Art. 6(1), second subparagraph: an official whose cumulated rights (transfers
    included) reach 70 % on 31 December of the previous year acquires no right in the year. -/
def rightsEarnedBp (cumulatedBp rate : Nat) : Nat := if maxPensionBp ≤ cumulatedBp then 0 else rate

/-- Annex XII Arts. 4(6), 10(2), 11(2) and 11a: the length in years of the moving averages of the
    interest rate and of the salary scales: 16 years in 2014, two more each year to 28 in 2020,
    30 years from 2021. Earlier lengths are not in the text (`none`). -/
def movingAverageYears (year : Nat) : Option Nat :=
  if year < 2014 then none
  else if year ≤ 2020 then some (16 + 2 * (year - 2014))
  else some 30

/-- Annex XII Art. 11a: the phase-in never exceeds 30 years. -/
theorem movingAverageYears_le (y n : Nat) (h : movingAverageYears y = some n) : n ≤ 30 := by
  unfold movingAverageYears at h
  by_cases h1 : y < 2014
  · simp [h1] at h
  · by_cases h2 : y ≤ 2020
    · simp only [h1, h2, ite_false, ite_true, Option.some.injEq] at h
      omega
    · simp only [h1, h2, ite_false, Option.some.injEq] at h
      omega

/-! ## Annex VIII Arts. 40 to 46: calculation and payment -/

/-- Annex VIII Art. 40, second paragraph: a retirement pension is not paid together with a salary
    from the budget or an agency, an allowance under Art. 41 or 50, or remuneration from a post
    in an institution or agency. -/
def pensionPayable (salary allowance41or50 remunerationFromPost : Bool) : Bool :=
  !(salary || allowance41or50 || remunerationFromPost)

/-- Annex VIII Art. 42: those entitled under a deceased official or pensioner lose their
    entitlement unless they apply within one year of the death, save force majeure duly
    established (period under Regulation 1182/71). -/
def survivorClaimInTime (hol : List Date) (death applied : Date) (forceMajeure : Bool) : Bool :=
  applied.toDays ≤ periodEnd hol death (.years 1) || forceMajeure

/-- Annex VIII Art. 44: an official temporarily deprived of pension rights under Art. 9 of
    Annex IX is reimbursed the contributions in proportion to the reduction. -/
def contributionReimbursement (contributions reductionBp : Nat) : Nat :=
  contributions * min reductionBp 10000 / 10000

/-- Annex VIII Art. 44: the reimbursement never exceeds the contributions paid. -/
theorem contributionReimbursement_le (c r : Nat) : contributionReimbursement c r ≤ c := by
  unfold contributionReimbursement
  have : c * min r 10000 / 10000 ≤ c * 10000 / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left c (Nat.min_le_right r 10000))
  rwa [Nat.mul_div_cancel c (by decide : 0 < 10000)] at this

/-- Annex VIII Art. 45 and Art. 82(1): how a pension may be paid. Benefits are paid monthly in
    arrears. A pensioner residing in the Union is paid in euro into a bank in the Union; one
    residing outside it in euro into a bank in the Union or in the country of residence, or by
    way of exception in foreign currency in the country of residence. -/
def paymentAllowed (residesInEU bankInEU bankInResidenceCountry euro exceptional : Bool) : Bool :=
  if residesInEU then euro && bankInEU
  else (euro && (bankInEU || bankInResidenceCountry)) ||
    (!euro && exceptional && bankInResidenceCountry)

/-- Annex VIII Art. 45: a pensioner residing in the Union is always paid in euro. -/
theorem eu_resident_euro (b c x : Bool) (h : paymentAllowed true b c false x = true) : False := by
  simp [paymentAllowed] at h

/-- Annex VIII Art. 46: one instalment of the deduction of sums due to the Union from a benefit:
    never more than the debt left nor than the benefit of the month. -/
def deductionInstalment (debtLeft benefit instalment : Nat) : Nat :=
  min (min instalment debtLeft) benefit

/-! ## Annex VIII Chapter 8: transitional provisions -/

/-- Annex VIII Art. 49: rights for the period of membership of the temporary provident scheme are
    reduced in proportion to the sums withdrawn to maintain rights in the country of origin,
    unless the official asked within three months to repay them with compound interest at 3.5 %.
-/
def art49Rights (rights withdrawn credit : Nat) (repaymentAsked : Bool) : Nat :=
  if repaymentAsked || credit = 0 then rights
  else rights - rights * min withdrawn credit / credit

/-- Annex VIII Art. 50: an official under the transitional provisions leaving at 65 without ten
    years' service chooses between the grant of Art. 12 and a pension proportionately reduced
    under the second paragraph of Art. 77 (accrual only, without the floor of the fourth). -/
def art50Pension (finalSalary rate months : Nat) : Nat :=
  finalSalary * accruedBp rate months / 10000

end EuLaw.Institutions.StaffPensions
