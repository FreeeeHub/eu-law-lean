import EuLawLean.Social.SocialSecurity
import EuLawLean.Social.PensionersSickness
import EuLawLean.Time.Reg1182_71

/-!
# Reimbursement of benefits in kind between institutions: Arts. 62 to 69 of Regulation (EC)
No 987/2009

Title IV, Chapter I of the implementing Regulation: how the institution that provided benefits
in kind on behalf of the competent institution (Arts. 35 and 41 of the basic Regulation) is
reimbursed, on the basis of actual expenditure or of fixed amounts, and the time limits,
interest and accounts that go with the claims.

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>,
Arts. 62 to 69 and Annex 3, in the consolidated text `02009R0987-20261101` retrieved from CELLAR
on 12 December 2026, compared with the previous consolidated text `02009R0987-20180101`.
"Basic Regulation" means Regulation (EC) No 883/2004 (consolidated texts `02004R0883-20261101`
and `02004R0883-20190731` for its Annex IV).

## Versions

Regulation (EU) 2026/2359 amended Art. 64(1) (age groups), Art. 65, Art. 66(2), Art. 67(3) and
(7) and Art. 68(2) of the implementing Regulation, and Annex IV of the basic Regulation. Art. 97
of the implementing Regulation, second paragraph, and Art. 91 of the basic Regulation give the
dates from which the new versions apply:

* Arts. 65, 66(2) and 68(2): from 1 November 2026 (Art. 97, point (1)(g), (h) and (i)); they
  apply on 12 December 2026;
* Art. 64: from 1 January 2027 (Art. 97, point (3)); on 12 December 2026 the three age groups
  of the earlier version still apply;
* Art. 67(3) and (7): from 2 November 2028 (Art. 97, point (2)(o)), the `reformDate` of
  `SocialSecurity`; on 12 December 2026 the earlier versions apply;
* Annex IV of the basic Regulation: from 1 November 2026 (Art. 91, point (1)(g)).

Each amended provision is modelled in both versions and the version is selected by a date.
Annex 3 of the implementing Regulation was not amended by Regulation (EU) 2026/2359 and reads
the same in both consolidated texts.

This module reuses `MemberState`, `Version`, `versionOn`, `reformDate` and `total` from
`EuLawLean/Social/SocialSecurity.lean`, and Annex IV of the basic Regulation by date (`annexIV`)
from `EuLawLean/Social/PensionersSickness.lean`.

## What is modelled

1. Art. 62: reimbursement of the actual amount shown in the accounts, the lump sum where the
   amount is not shown, and the cap at the rates applicable to the providing institution's own
   insured persons.
2. Art. 63 and Annex 3: the Member States reimbursed on the basis of fixed amounts and the
   cases (Art. 17, Art. 24(1), Arts. 25 and 26 of the basic Regulation) to which fixed amounts
   apply; every other case, and Art. 41, is reimbursed on actual expenditure.
3. Art. 64: the age groups of both versions, the annual average cost per person, the reduction
   of 20 % or 15 % (with Annex IV of the basic Regulation by date), the monthly fixed amount and
   the total fixed amount; the dates of Art. 64(5) and (7), both spent.
4. Art. 65: the notification deadline and what happens without a notification, before and after
   Regulation (EU) 2026/2359; under the new version an authorisation is never granted in two
   consecutive years.
5. Art. 66: each claim has its own time limits and a dispute on one does not hold up the others;
   reimbursement via the liaison bodies, with the offsetting of mutual claims of the new
   Art. 66(2).
6. Art. 67: the time limits for introducing claims (actual expenditure and fixed amounts), the
   inventories, the postponement until the competent institution is identified (both versions),
   lapse of late claims, payment, settlement of disputes and the Audit Board's opinion (six
   months, nine months from 2 November 2028).
7. Art. 68: from when and on what interest may be charged, the down payment of at least 90 %,
   the effect of declining it, and the reference rate (main refinancing rate, plus two
   percentage points from 1 November 2026).
8. Art. 69(1): the creditor and debtor positions that the liaison bodies notify.

Arithmetic: amounts are natural numbers in cents, rates and reductions in basis points
(2000 = 20 %). The monthly fixed amount `Yi * (1 - X) / 12` is rounded down to the cent before
it is multiplied by the number of months (the Regulation sets no rounding rule);
`roundedTotal_le_exact` and `exact_lt_roundedTotal` bound the difference with the exact product.

## Assumptions a reviewer should look at

* Time limits counted in months "following the month" or "of the end of the month" (Art. 67(1),
  (2), (5), (6), (7) and Art. 68(1)) end on the last day of the n-th month after that month
  (`endOfMonthAfter`): the 18 months of Art. 67(5) for a claim introduced in February 2027 end
  on 31 August 2028. Art. 3(2)(c) of Regulation 1182/71 applied literally, from the last day of
  the month as the event, would end them on 28 August 2028; `literalEnd` gives that reading and
  `literal_differs` shows the difference.
* Art. 3(4) of Regulation 1182/71 is applied to these time limits: one that ends on a Saturday,
  Sunday or public holiday ends on the next working day (`limit`). Regulation 1182/71 is a Council
  act on Council and Commission acts, so its application to Regulation 987/2009 is an
  assumption; the public holidays (those of the liaison body concerned) are a parameter, and
  `limit hol d` is never earlier than `d`. The fixed dates "by the end of the year" (Art. 65(1),
  Art. 67(2), second sentence) are not extended.
* Art. 64 in its new version "shall apply from 1 January 2027". Fixed amounts are established
  "for each calendar year" (Art. 63(2)), so the version is selected by the reference year:
  the new age groups apply to fixed amounts for 2027 and later (`art64WordingForYear`). The other
  reading, the date on which the amount is calculated, is `art64WordingOnDate`;
  `art64_readings_differ` shows that they differ for the fixed amounts of 2026 calculated in
  2028.
* Art. 64(3) and Annex IV: the reduction depends on whether the competent (debtor) Member State
  is listed in Annex IV, which changed on 1 November 2026. The reduction is determined for each
  calendar month of entitlement, with Annex IV as it stands on the first day of that month.
* Art. 64(4): the number of months per age group comes from the inventory of the institution of
  the place of residence and is an input, already split by age group (the Regulation does not
  say at which date in the month age is measured) and by category of person.
* Art. 65: the version is selected by the notification deadline of the year concerned: for
  2024 and later (deadline 31 December 2026 or later) the new version applies.
* Art. 67(3): when the competent institution is identified after the normal start of the
  period, the 12 months run from the date of identification (Art. 3(2)(c) of Regulation
  1182/71). The version of Art. 67(3) is selected by the date of identification, that of
  Art. 67(7) by the date on which the matter is referred to the Audit Board.
* Art. 68(1) and (3): when a down payment of at least 90 % was made in time, or offered in time
  and declined, interest runs only from the end of the 36-month period of Art. 67(6), on the part
  of the claim not covered by the down payment. Read literally, Art. 68(3) gives the same result
  when the offer is declined ("other than under the second sentence of paragraph 1"): the offered
  part bears no interest at all. Another reading would let interest run on the whole claim from
  the end of the 36 months after a declined offer.
* Art. 68(2): the version is selected by the first day of the month in which payment is due,
  the date the text uses for the reference rate. The main refinancing rate is an input.

## Not modelled

* Art. 35(3) and Art. 41(2) of the basic Regulation: other methods of reimbursement or waivers
  agreed between Member States (Annex 1 of the implementing Regulation); the model applies the
  default rules.
* Art. 62(2) and Art. 64(6): the bases of the lump sum and the methods for determining the
  elements of the fixed amounts are decided by the Administrative Commission; their results are
  inputs. Art. 64(2): the expenditure and the average number of persons are inputs, and the
  schemes of Art. 23 that they cover are not listed.
* Art. 68: how interest accrues (simple or compound, day count) is not set by the Regulation and
  is not computed; only its starting point, its base and its rate are. Interest runs only on
  "outstanding claims": payments made after the claim, other than the down payment, are not
  taken into account, so the base is the claim less an accepted down payment. Interest on claims
  rejected under Art. 67(5), second sentence, is not modelled.
* Art. 69(2): the checks of the Administrative Commission; the Audit Board's procedures and
  deadlines for notifications under Art. 69(1).
* Annex 3 lists the United Kingdom, which has no `MemberState` counterpart (its situation is
  governed by the Withdrawal Agreement and the Trade and Cooperation Agreement); the same holds
  for the United Kingdom entry added to Annex IV. The adaptations of Annexes 3 and IV for the
  EEA EFTA States and Switzerland are not in the consolidated text: Iceland, Liechtenstein,
  Norway and Switzerland are treated as not listed.
* Art. 70 (reimbursement of unemployment benefits, deleted by Regulation (EU) 2026/2359).
-/

namespace EuLaw.Social.Reimbursements

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Social.SocialSecurity

/-! ## Versions and dates -/

/-- The wording of a provision amended by Regulation (EU) 2026/2359 whose new version applies
    before 2 November 2028 (for those, `Version` and `versionOn` are used). -/
inductive Wording where
  /-- The wording before Regulation (EU) 2026/2359. -/
  | original
  /-- The wording as amended by Regulation (EU) 2026/2359. -/
  | amended
  deriving DecidableEq, Repr

/-- Art. 97, second paragraph, point (1), of the implementing Regulation (Arts. 65, 66(2) and
    68(2)) and Art. 91, third paragraph, point (1)(g), of the basic Regulation (Annex IV):
    1 November 2026. -/
def amendmentApplication : Date := ⟨2026, 11, 1⟩

/-- Art. 97, second paragraph, point (3): Art. 64 in its new version applies from
    1 January 2027. -/
def art64Application : Date := ⟨2027, 1, 1⟩

/-- The wording applicable on date `d` of a provision whose new version applies from
    `start`. -/
def wordingFrom (start d : Date) : Wording :=
  if start ≤ d then .amended else .original

/-! ## Sums -/

theorem total_append (a b : List Nat) : total (a ++ b) = total a + total b := by
  induction a with
  | nil => simp [total]
  | cons x l ih => simp [total, ih]; omega

theorem total_map_le {α : Type} (f g : α → Nat) (h : ∀ x, f x ≤ g x) (l : List α) :
    total (l.map f) ≤ total (l.map g) := by
  induction l with
  | nil => simp [total]
  | cons x l ih => simp only [List.map, total]; have := h x; omega

/-! ## Reimbursement on the basis of actual expenditure (Art. 62) -/

/-- One item of benefits in kind claimed on the basis of actual expenditure, in cents. -/
structure ActualItem where
  /-- Art. 62(1): the actual amount as shown in the accounts of the institution that provided
      the benefit; `none` where it is not shown (Art. 62(2)). -/
  shownInAccounts : Option Nat
  /-- Art. 62(2): the lump sum decided by the Administrative Commission, used where the actual
      amount is not shown in the accounts. -/
  lumpSum : Nat
  /-- Art. 62(3): the amount at the rates applicable to the benefits in kind provided to the
      insured persons of the providing institution. -/
  atOwnRates : Nat
  deriving DecidableEq, Repr

/-- Art. 62: the amount reimbursed for one item: the actual amount in the accounts (para. 1), or
    failing that the lump sum (para. 2), never at rates higher than those applicable to the
    providing institution's own insured persons (para. 3). Assumption: the cap of para. 3 applies
    to the lump sum as well. -/
def itemReimbursement (i : ActualItem) : Nat :=
  min (i.shownInAccounts.getD i.lumpSum) i.atOwnRates

/-- Art. 62: the amount reimbursed for a claim made of several items; "any or part of the
    actual amount" not shown in the accounts is the items whose amount is `none`. -/
def actualReimbursement (items : List ActualItem) : Nat :=
  total (items.map itemReimbursement)

/-- Art. 62(1) with Art. 35(1) of the basic Regulation: an amount shown in the accounts at the
    providing institution's own rates is reimbursed in full. -/
theorem actual_in_full (i : ActualItem) (a : Nat) (hs : i.shownInAccounts = some a)
    (hr : a ≤ i.atOwnRates) : itemReimbursement i = a := by
  simp [itemReimbursement, hs, Nat.min_eq_left hr]

/-- Art. 62(3): the reimbursement never exceeds the cost at the providing institution's own
    rates. -/
theorem actual_le_own_rates (items : List ActualItem) :
    actualReimbursement items ≤ total (items.map (·.atOwnRates)) :=
  total_map_le _ _ (fun _ => Nat.min_le_right _ _) items

/-- Art. 62(1): the reimbursement never exceeds the amounts in the accounts, where they are
    all shown. -/
theorem actual_le_accounts (items : List ActualItem)
    (h : ∀ i ∈ items, i.shownInAccounts.isSome = true) :
    actualReimbursement items ≤ total (items.map (fun i => i.shownInAccounts.getD 0)) := by
  induction items with
  | nil => simp [actualReimbursement, total]
  | cons x l ih =>
    simp only [actualReimbursement, List.map, total] at *
    have hx := h x (by simp)
    have hl := ih (fun i hi => h i (by simp [hi]))
    cases hs : x.shownInAccounts with
    | none => simp [hs] at hx
    | some a =>
      have : itemReimbursement x ≤ a := by
        simp only [itemReimbursement, hs, Option.getD_some]; exact Nat.min_le_left _ _
      simp only [Option.getD_some]
      omega

/-! ## Member States and cases reimbursed on the basis of fixed amounts (Art. 63, Annex 3) -/

/-- Annex 3: Member States claiming the reimbursement of the cost of benefits in kind on the
    basis of fixed amounts (Art. 63(1)): Ireland, Spain, Cyprus, Portugal, Sweden. The Annex
    also lists the United Kingdom, which has no `MemberState` counterpart. Not amended by
    Regulation (EU) 2026/2359. -/
def annex3 : List MemberState := [.IE, .ES, .CY, .PT, .SE]

/-- Art. 63(1): the (creditor) Member State claims fixed amounts. -/
def claimsFixedAmounts (s : MemberState) : Bool := annex3.contains s

/-- The case in which benefits in kind were provided on behalf of the competent institution. -/
inductive BenefitCase where
  /-- Art. 63(2)(a): family members who do not reside in the same Member State as the insured
      person (Art. 17 of the basic Regulation). -/
  | familyMembersElsewhere
  /-- Art. 63(2)(b): pensioners and members of their family (Art. 24(1), Arts. 25 and 26 of
      the basic Regulation). -/
  | pensioners
  /-- Any other case under Chapter 1 of Title III of the basic Regulation, for example the
      insured person residing outside the competent Member State (Art. 17), stays (Art. 19) or
      scheduled treatment (Art. 20). -/
  | otherSickness
  /-- Benefits in kind for accidents at work and occupational diseases (Art. 41 of the basic
      Regulation). -/
  | accidentAtWork
  deriving DecidableEq, Repr

/-- The two bases of reimbursement (Art. 35(2) of the basic Regulation). -/
inductive Basis where
  | actualExpenditure
  | fixedAmounts
  deriving DecidableEq, Repr

/-- Arts. 62(1) and 63(2): fixed amounts for the cases of Art. 63(2)(a) and (b) where the
    creditor Member State is listed in Annex 3; actual expenditure otherwise, and always for
    accidents at work (Art. 41(1) of the basic Regulation: "on the basis of actual costs"). -/
def basis (creditor : MemberState) : BenefitCase → Basis
  | .familyMembersElsewhere | .pensioners =>
    if claimsFixedAmounts creditor then .fixedAmounts else .actualExpenditure
  | .otherSickness | .accidentAtWork => .actualExpenditure

/-- Art. 63(1): only Annex 3 Member States are reimbursed on fixed amounts. -/
theorem fixed_only_annex3 (s : MemberState) (c : BenefitCase) (h : basis s c = .fixedAmounts) :
    claimsFixedAmounts s = true := by
  cases c with
  | familyMembersElsewhere | pensioners => simp only [basis] at h; split at h <;> simp_all
  | otherSickness | accidentAtWork => simp [basis] at h

/-- Art. 41(1) of the basic Regulation: accidents at work are always reimbursed on actual
    costs, even to an Annex 3 Member State. -/
theorem accident_actual (s : MemberState) : basis s .accidentAtWork = .actualExpenditure := rfl

/-- Art. 63(2): an Annex 3 Member State is reimbursed on actual expenditure outside the cases of
    points (a) and (b). -/
theorem annex3_other_actual (s : MemberState) : basis s .otherSickness = .actualExpenditure :=
  rfl

/-! ## Fixed amounts (Art. 64) -/

/-- Art. 64(1): the age group (i) of a person of age `a`. Original wording: under 20, 20 to 64,
    65 and over (i = 1, 2, 3). Amended wording: under 65, 65 to 74, 75 to 84, 85 and over
    (i = 1, 2, 3, 4). -/
def ageGroup : Wording → Nat → Nat
  | .original, a => if a < 20 then 1 else if a < 65 then 2 else 3
  | .amended, a => if a < 65 then 1 else if a < 75 then 2 else if a < 85 then 3 else 4

/-- Art. 64(1): the number of age groups. -/
def groupCount : Wording → Nat
  | .original => 3
  | .amended => 4

/-- Art. 64(1): every age falls in one of the age groups. -/
theorem ageGroup_range (w : Wording) (a : Nat) :
    1 ≤ ageGroup w a ∧ ageGroup w a ≤ groupCount w := by
  cases w <;> simp only [ageGroup, groupCount] <;> split <;> (try split) <;> (try split) <;> omega

/-- Art. 64(1): the old group of persons aged 65 and over is split into the new groups 2 to 4. -/
theorem old_65_split (a : Nat) : ageGroup .original a = 3 ↔ 2 ≤ ageGroup .amended a := by
  simp only [ageGroup]
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Art. 64(1): the new first group (under 65) joins the two old groups under 65. -/
theorem new_first_group (a : Nat) : ageGroup .amended a = 1 ↔ ageGroup .original a ≤ 2 := by
  simp only [ageGroup]
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Art. 97, point (3), under the reading of this module: the wording of Art. 64 for the fixed
    amounts of calendar year `y`. -/
def art64WordingForYear (y : Nat) : Wording := if 2027 ≤ y then .amended else .original

/-- The other reading: the wording applicable on the date `d` on which the amount is
    calculated. -/
def art64WordingOnDate (d : Date) : Wording := wordingFrom art64Application d

/-- The two readings differ for the fixed amounts of 2026 calculated in 2028 (the average costs
    for 2026 are notified by the end of 2028, Art. 65(1)). -/
theorem art64_readings_differ :
    art64WordingForYear 2026 ≠ art64WordingOnDate ⟨2028, 3, 1⟩ := by decide

/-- Art. 64(2): the annual average cost per person in an age group, in cents: the annual
    expenditure on benefits in kind for the persons of that group divided by their average
    number, rounded down. -/
def annualAverageCost (expenditure persons : Nat) : Nat := expenditure / persons

/-- Art. 64(3): the competent Member State is listed in Annex IV of the basic Regulation on date
    `d` (`PensionersSickness.annexIV`: 15 Member States until 31 October 2026; Regulation (EU)
    2026/2359 adds Estonia, Latvia, Lithuania, Malta, Portugal, Romania, Slovakia and Finland
    from 1 November 2026, and the United Kingdom, which has no `MemberState` counterpart). -/
def inAnnexIV (d : Date) (s : MemberState) : Bool := (PensionersSickness.annexIV d).contains s

/-- The category of persons covered by a fixed amount (Art. 63(2)). -/
inductive Category where
  /-- Art. 63(2)(a): family members not residing with the insured person. -/
  | familyMember
  /-- Art. 63(2)(b): pensioners and members of their family. -/
  | pensioner
  deriving DecidableEq, Repr

/-- Art. 64(3): the reduction X in basis points: 20 % in principle, 15 % for pensioners and
    members of their family where the competent Member State is not listed in Annex IV of the
    basic Regulation. -/
def reductionBp (c : Category) (competentInAnnexIV : Bool) : Nat :=
  if c = .pensioner && !competentInAnnexIV then 1500 else 2000

/-- Art. 64(1): the monthly fixed amount per person `Fi = Yi * 1/12 * (1 - X)`, in cents,
    rounded down, from the annual average cost `y` (in cents) and the reduction `x` (in basis
    points). -/
def monthlyFixed (y x : Nat) : Nat := y * (10000 - x) / 120000

/-- Art. 64(3): the reduction is 15 % or 20 %. -/
theorem reduction_values (c : Category) (b : Bool) :
    reductionBp c b = 1500 ∨ reductionBp c b = 2000 := by
  unfold reductionBp; split <;> simp

/-- Art. 64(3): the smaller reduction never gives a smaller monthly amount. -/
theorem fifteen_ge_twenty (y : Nat) : monthlyFixed y 2000 ≤ monthlyFixed y 1500 :=
  Nat.div_le_div_right (Nat.mul_le_mul_left y (by decide))

/-- Art. 64(1): a higher average cost never gives a lower monthly amount. -/
theorem monthlyFixed_mono {y y' : Nat} (h : y ≤ y') (x : Nat) :
    monthlyFixed y x ≤ monthlyFixed y' x :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 64(1): twelve monthly fixed amounts never exceed the annual average cost after the
    reduction, `Yi * (1 - X)`; with the reduction, they stay below the annual average cost
    itself. -/
theorem twelve_months_le (y x : Nat) :
    12 * monthlyFixed y x ≤ y * (10000 - x) / 10000 := by
  unfold monthlyFixed
  generalize y * (10000 - x) = a
  omega

theorem twelve_months_lt_cost (y x : Nat) (hy : 0 < y) (hx : 0 < x) :
    12 * monthlyFixed y x < y := by
  have h := twelve_months_le y x
  have : y * (10000 - x) / 10000 < y := by
    apply Nat.div_lt_of_lt_mul
    have : 10000 - x < 10000 := by omega
    have := Nat.mul_lt_mul_of_pos_left this hy
    rw [Nat.mul_comm 10000 y]; exact this
  omega

/-- Art. 64(4): one line of the inventory: the person-months completed in the creditor Member
    State in a calendar month of the reference year, for an age group and a category. -/
structure InventoryEntry where
  /-- The calendar month (1 to 12) of the reference year. -/
  month : Nat
  /-- The age group (i) of Art. 64(1). -/
  group : Nat
  category : Category
  /-- The number of persons eligible in that month, each counting one month. -/
  personMonths : Nat
  deriving DecidableEq, Repr

/-- The data for the total fixed amount owed by one debtor Member State to one creditor Member
    State for one calendar year. -/
structure FixedAmountCase where
  /-- The reference calendar year. -/
  year : Nat
  /-- The debtor (competent) Member State, whose listing in Annex IV fixes the reduction. -/
  debtor : MemberState
  /-- Art. 64(2): the annual average cost per person `Yi` of the creditor Member State, in
      cents, by age group. -/
  cost : Nat → Nat

/-- Art. 64(3): the reduction for one inventory line, with Annex IV as it stands on the first
    day of the month. -/
def entryReduction (fc : FixedAmountCase) (e : InventoryEntry) : Nat :=
  reductionBp e.category (inAnnexIV ⟨fc.year, e.month, 1⟩ fc.debtor)

/-- Art. 64(4): the monthly fixed amount multiplied by the number of months, for one line. -/
def entryAmount (fc : FixedAmountCase) (e : InventoryEntry) : Nat :=
  monthlyFixed (fc.cost e.group) (entryReduction fc e) * e.personMonths

/-- Art. 64(4): the total fixed amount for a calendar year: the sum over the inventory of the
    monthly fixed amounts multiplied by the number of months. -/
def totalFixed (fc : FixedAmountCase) (inventory : List InventoryEntry) : Nat :=
  total (inventory.map (entryAmount fc))

/-- The same product without rounding the monthly amount first. -/
def entryExact (fc : FixedAmountCase) (e : InventoryEntry) : Nat :=
  fc.cost e.group * (10000 - entryReduction fc e) * e.personMonths / 120000

/-- Rounding the monthly amount down never gives more than the exact product. -/
theorem roundedTotal_le_exact (fc : FixedAmountCase) (e : InventoryEntry) :
    entryAmount fc e ≤ entryExact fc e := by
  unfold entryAmount entryExact monthlyFixed
  generalize fc.cost e.group * (10000 - entryReduction fc e) = a
  generalize e.personMonths = m
  apply (Nat.le_div_iff_mul_le (by decide)).mpr
  rw [Nat.mul_right_comm]
  exact Nat.mul_le_mul_right m (Nat.div_mul_le_self a 120000)

/-- Rounding the monthly amount down loses less than one cent per person-month. -/
theorem exact_lt_roundedTotal (fc : FixedAmountCase) (e : InventoryEntry)
    (hm : 0 < e.personMonths) : entryExact fc e < entryAmount fc e + e.personMonths := by
  unfold entryAmount entryExact monthlyFixed
  generalize fc.cost e.group * (10000 - entryReduction fc e) = a
  generalize e.personMonths = m at *
  apply (Nat.div_lt_iff_lt_mul (by decide)).mpr
  have h1 : a < (a / 120000 + 1) * 120000 := by omega
  have h2 := Nat.mul_lt_mul_of_pos_right h1 hm
  rw [Nat.add_mul, Nat.one_mul, Nat.add_mul, Nat.mul_right_comm (a / 120000) 120000 m] at h2
  rw [Nat.add_mul, Nat.mul_comm m 120000]
  exact h2

/-- Art. 64(4): more inventory lines never lower the total fixed amount. -/
theorem totalFixed_mono (fc : FixedAmountCase) (inv more : List InventoryEntry) :
    totalFixed fc inv ≤ totalFixed fc (inv ++ more) := by
  simp [totalFixed, total_append]

/-- Art. 64(1) and (4): higher average costs never lower the total fixed amount. -/
theorem totalFixed_mono_cost (fc : FixedAmountCase) (c' : Nat → Nat)
    (h : ∀ i, fc.cost i ≤ c' i) (inv : List InventoryEntry) :
    totalFixed fc inv ≤ totalFixed { fc with cost := c' } inv := by
  apply total_map_le
  intro e
  exact Nat.mul_le_mul_right _ (monthlyFixed_mono (h e.group) _)

/-- Art. 64(5): the date by which the Administrative Commission had to report (spent). -/
def reportDeadline : Date := ⟨2015, 5, 1⟩

/-- Art. 64(7): until 1 May 2015 Member States could keep the method of Arts. 94 and 95 of
    Regulation (EEC) No 574/72, with the reduction of para. 3 (spent). "Until" is read as
    including 1 May 2015. -/
def oldMethodAllowed (d : Date) : Bool := d ≤ reportDeadline

/-! ## Notification of average costs (Art. 65) -/

/-- Art. 65(1): the average costs for year `y` are notified to the Audit Board at the latest by
    the end of the second year following it. -/
def notificationDeadline (y : Nat) : Date := ⟨y + 2, 12, 31⟩

/-- Art. 97, point (1)(g): the wording of Art. 65 for the costs of year `y`, selected by the
    notification deadline (assumption). -/
def art65Wording (y : Nat) : Wording := wordingFrom amendmentApplication (notificationDeadline y)

/-- The facts about the notification of the average costs of one Member State for one year. -/
structure NotificationFacts where
  notifiedInTime : Bool
  /-- New Art. 65(3): authorisation requested by the same deadline, with reasons. -/
  requestedInTime : Bool
  /-- New Art. 65(3): the Administrative Commission approved, having considered the opinion of
      the Audit Board. -/
  approved : Bool
  /-- New Art. 65(4): an authorisation was granted for the previous year. -/
  authorisedPreviousYear : Bool
  deriving DecidableEq, Repr

/-- The average costs used for the fixed amounts of a year. -/
inductive CostsUsed where
  /-- The costs notified for that year (Art. 65(1) and (2)). -/
  | notified
  /-- Old Art. 65(1), second sentence: the cost last determined by the Administrative
      Commission for a previous year. -/
  | lastDetermined
  /-- New Art. 65(3): the costs published for the preceding year, republished. -/
  | precedingYear
  /-- New Art. 65: no costs for the year (no notification and no authorisation); the period of
      Art. 67(2) does not start until costs are published. -/
  | unavailable
  deriving DecidableEq, Repr

/-- Art. 65 in both wordings. -/
def costsUsed : Wording → NotificationFacts → CostsUsed
  | .original, f => if f.notifiedInTime then .notified else .lastDetermined
  | .amended, f =>
    if f.notifiedInTime then .notified
    else if f.requestedInTime && f.approved && !f.authorisedPreviousYear then .precedingYear
    else .unavailable

/-- Old Art. 65(1): costs were always available, the last determined ones by default. -/
theorem original_always_costs (f : NotificationFacts) :
    costsUsed .original f ≠ .unavailable := by
  simp only [costsUsed]; split <;> simp

/-- New Art. 65(3): without a notification or an approved request, there are no costs, where the
    old wording would have taken the last determined ones. -/
theorem amended_may_lack_costs :
    costsUsed .amended ⟨false, false, false, false⟩ = .unavailable ∧
      costsUsed .original ⟨false, false, false, false⟩ = .lastDetermined := by decide

/-- New Art. 65(4): an authorisation following an authorisation for the previous year is never
    granted. -/
theorem no_authorisation_after_authorisation (f : NotificationFacts)
    (h : f.authorisedPreviousYear = true) : costsUsed .amended f ≠ .precedingYear := by
  unfold costsUsed; split <;> (try split) <;> simp_all

/-- New Art. 65(3) and (4) over successive years (numbered from 0): authorisation is granted
    where requested and approved, unless it was granted for the year before. -/
def authorised (requested approved : Nat → Bool) : Nat → Bool
  | 0 => requested 0 && approved 0
  | n + 1 => requested (n + 1) && approved (n + 1) && !authorised requested approved n

/-- New Art. 65(4): authorisation is never granted in two consecutive years. -/
theorem never_two_consecutive (r a : Nat → Bool) (n : Nat) :
    ¬ (authorised r a n = true ∧ authorised r a (n + 1) = true) := by
  intro ⟨h1, h2⟩
  simp [authorised, h1] at h2

/-! ## Time limits (Art. 67, Art. 68(1)) -/

/-- The index of the month of a date: `year * 12 + (month - 1)`. -/
def monthIndex (d : Date) : Nat := d.year * 12 + (d.month - 1)

/-- The last day of the month of index `i`. -/
def monthEnd (i : Nat) : Date := ⟨i / 12, i % 12 + 1, daysInMonth (i / 12) (i % 12 + 1)⟩

/-- The last day of the `n`-th month after the month of `d`: the end of a period of `n` months
    "following the month" of `d`, or "of the end of the month" of `d`. -/
def endOfMonthAfter (d : Date) (n : Nat) : Date := monthEnd (monthIndex d + n)

/-- Art. 3(4) of Regulation 1182/71 (assumption): the day on which a time limit ending on date
    `d` actually ends, given the public holidays `hol`. -/
def limit (hol : List Date) (d : Date) : Nat := nextWorkingDay hol d.toDays

/-- The alternative reading: Art. 3(2)(c) of Regulation 1182/71 applied literally to a period
    of `n` months running from the last day of the month of `d`. -/
def literalEnd (d : Date) (n : Nat) : Date := (monthEnd (monthIndex d)).addMonths n

theorem monthEnd_valid {i : Nat} (h : 12 ≤ i) : (monthEnd i).Valid := by
  have := daysInMonth_pos (i / 12) (i % 12 + 1) (by omega) (by omega)
  simp only [monthEnd, Date.Valid]
  omega

/-- Later months end later. -/
theorem monthEnd_mono {i j : Nat} (hi : 12 ≤ i) (h : i ≤ j) : monthEnd i ≤ monthEnd j := by
  apply Date.toDays_le_of_key_le (monthEnd_valid hi) (monthEnd_valid (by omega))
  have h1 := daysInMonth_le (i / 12) (i % 12 + 1)
  have h2 := daysInMonth_pos (j / 12) (j % 12 + 1) (by omega) (by omega)
  simp only [monthEnd, Date.key]
  rcases Nat.lt_or_ge i j with hlt | hge
  · omega
  · have e : i = j := by omega
    subst e
    omega

/-- A longer period ends later. -/
theorem endOfMonthAfter_mono {d : Date} (hd : 1 ≤ d.year) {m n : Nat} (h : m ≤ n) :
    endOfMonthAfter d m ≤ endOfMonthAfter d n :=
  monthEnd_mono (by unfold monthIndex; omega) (by omega)

/-- Art. 3(4) of Regulation 1182/71 only ever extends a time limit, and keeps the order of
    time limits. -/
theorem limit_ge (hol : List Date) (d : Date) : d.toDays ≤ limit hol d :=
  le_nextWorkingDay hol _

theorem limit_mono (hol : List Date) {a b : Date} (h : a ≤ b) : limit hol a ≤ limit hol b :=
  nextWorkingDay_mono hol h

/-- The last day of the calendar half-year containing `d`: 30 June or 31 December. -/
def halfYearEnd (d : Date) : Date := if d.month ≤ 6 then ⟨d.year, 6, 30⟩ else ⟨d.year, 12, 31⟩

/-- Art. 67(3): the cases in which the period of Art. 67(1) and (2) does not start before the
    competent institution has been identified. -/
inductive PostponementCase where
  /-- Art. 6(5), second subparagraph: benefits in kind granted provisionally pending a
      difference of views on the competent institution (both wordings). -/
  | provisionalBenefits
  /-- Art. 73(2): benefits in kind provided by an institution that was not competent, after a
      retroactive change of the applicable legislation or in other cases (new wording). -/
  | notCompetent
  deriving DecidableEq, Repr

/-- Art. 67(3): whether the start of the period is postponed. The old wording covers only
    Art. 6(5), second subparagraph; the new one, from 2 November 2028, also Art. 73(2). -/
def postponed : Version → PostponementCase → Bool
  | _, .provisionalBenefits => true
  | .current, .notCompetent => false
  | .reformed, .notCompetent => true

/-- A claim's identification of the competent institution, for Art. 67(3). -/
structure Identification where
  case : PostponementCase
  /-- The date on which the competent institution was identified. -/
  date : Date
  deriving DecidableEq, Repr

/-- Art. 67(1) to (3): the last day for introducing a claim whose period normally starts on
    `start` (the end of the half-year, or the publication of the average costs), counting the 12
    months following that month; where Art. 67(3) postpones the start to a later identification,
    12 months from the identification. The version of Art. 67(3) is that applicable on the date
    of identification. -/
def introductionEnd (start : Date) (ident : Option Identification) : Date :=
  match ident with
  | some i =>
    if postponed (versionOn i.date) i.case && (endOfMonthAfter start 0) < i.date then
      i.date.addMonths 12
    else endOfMonthAfter start 12
  | none => endOfMonthAfter start 12

/-- Art. 67(1): claims based on actual expenditure are introduced to the liaison body of the
    debtor Member State within 12 months of the end of the calendar half-year in which they were
    recorded in the creditor institution's accounts. -/
def actualClaimEnd (recorded : Date) (ident : Option Identification) : Date :=
  introductionEnd (halfYearEnd recorded) ident

/-- Art. 67(2), first sentence: claims of fixed amounts are introduced within the 12 months
    following the month in which the average costs for the year were published in the Official
    Journal. -/
def fixedClaimEnd (published : Date) (ident : Option Identification) : Date :=
  introductionEnd published ident

/-- Art. 67(2), second sentence: the inventories of Art. 64(4) are presented by the end of the
    year following the reference year. -/
def inventoryDeadline (y : Nat) : Date := ⟨y + 1, 12, 31⟩

/-- Art. 67(4): a claim introduced after the time limit is not considered. -/
def considered (hol : List Date) (introduced deadline : Date) : Bool :=
  introduced.toDays ≤ limit hol deadline

/-- Art. 67(5): the claim is paid within 18 months of the end of the month in which it was
    introduced. -/
def paymentEnd (introduced : Date) : Date := endOfMonthAfter introduced 18

/-- Art. 67(5), second sentence: the obligation to pay does not apply to a claim rejected for a
    relevant reason within that period. -/
def mustPay (hol : List Date) (introduced : Date) (rejectedOn : Option Date) : Bool :=
  match rejectedOn with
  | some r => limit hol (paymentEnd introduced) < r.toDays
  | none => true

/-- Art. 67(6): disputes are settled at the latest within 36 months following the month in which
    the claim was introduced. -/
def disputeEnd (introduced : Date) : Date := endOfMonthAfter introduced 36

/-- Art. 67(7): the months within which the Audit Board gives its opinion: six, nine from
    2 November 2028. -/
def opinionMonths : Version → Nat
  | .current => 6
  | .reformed => 9

/-- Art. 67(7): the last day for the Audit Board's opinion on a dispute referred on `referred`
    (version applicable on that date). -/
def opinionEnd (referred : Date) : Date :=
  endOfMonthAfter referred (opinionMonths (versionOn referred))

/-- Art. 68(1): the down payment is made within six months of the end of the month in which the
    claim was introduced. -/
def downPaymentEnd (introduced : Date) : Date := endOfMonthAfter introduced 6

/-- Arts. 67(5), 67(6) and 68(1): the down payment is due before payment, payment before the
    settlement of disputes. -/
theorem deadlines_in_order {d : Date} (hd : 1 ≤ d.year) :
    downPaymentEnd d ≤ paymentEnd d ∧ paymentEnd d ≤ disputeEnd d :=
  ⟨endOfMonthAfter_mono hd (by decide), endOfMonthAfter_mono hd (by decide)⟩

/-- Art. 67(7): the new period for the Audit Board's opinion is longer. -/
theorem opinion_longer {d : Date} (hd : 1 ≤ d.year) :
    endOfMonthAfter d (opinionMonths .current) ≤ endOfMonthAfter d (opinionMonths .reformed) :=
  endOfMonthAfter_mono hd (by decide)

/-- The literal reading of Regulation 1182/71 differs: 18 months of the end of February 2027
    end on 28 August 2028 under it, on 31 August 2028 here. -/
theorem literal_differs :
    literalEnd ⟨2027, 2, 10⟩ 18 = ⟨2028, 8, 28⟩ ∧ paymentEnd ⟨2027, 2, 10⟩ = ⟨2028, 8, 31⟩ := by
  decide

/-! ## Offsetting and independence of claims (Art. 66) -/

/-- A claim between two institutions, for Arts. 66 and 69. -/
inductive ClaimStatus where
  | pending
  | settled
  /-- Rejected or disputed by the debtor institution. -/
  | contested
  deriving DecidableEq, Repr

/-- Art. 66(1), third sentence: the amount to be paid on a list of claims; a contested claim is
    left out and does not affect the others. -/
def amountDue (claims : List (Nat × ClaimStatus)) : Nat :=
  total (claims.map fun c => if c.2 = .contested then 0 else c.1)

/-- Art. 66(1): a dispute on one claim does not hinder the reimbursement of the others. -/
theorem dispute_does_not_hinder (claims : List (Nat × ClaimStatus)) (a : Nat) :
    amountDue (claims ++ [(a, .contested)]) = amountDue claims := by
  simp [amountDue, total_append, total]

/-- Art. 66(2): the transfers between the liaison bodies of Member States A and B, where A owes
    `ab` and B owes `ba`. New wording: mutual claims may be offset, leaving only the net
    balance. Old wording: no offsetting is provided for. -/
def transfers (w : Wording) (offset : Bool) (ab ba : Nat) : Nat × Nat :=
  match w, offset with
  | .amended, true => (ab - ba, ba - ab)
  | _, _ => (ab, ba)

/-- Art. 66(2): offsetting leaves the net position of each side unchanged. -/
theorem offset_keeps_net (w : Wording) (o : Bool) (ab ba : Nat) :
    (transfers w o ab ba).1 + ba = (transfers w o ab ba).2 + ab := by
  cases w <;> cases o <;> simp [transfers] <;> omega

/-- Art. 66(2): after offsetting, money moves in one direction only, and never more than
    without offsetting. -/
theorem offset_one_way (ab ba : Nat) :
    ((transfers .amended true ab ba).1 = 0 ∨ (transfers .amended true ab ba).2 = 0) ∧
      (transfers .amended true ab ba).1 ≤ ab ∧ (transfers .amended true ab ba).2 ≤ ba := by
  simp only [transfers]; omega

/-! ## Interest and down payments (Art. 68) -/

/-- A down payment offered by the debtor institution (Art. 68(1) and (3)). -/
structure DownPayment where
  /-- Amount in cents. -/
  amount : Nat
  /-- The date on which the down payment was made or offered. -/
  offered : Date
  /-- Art. 68(3): whether the liaison body accepted it. -/
  accepted : Bool
  deriving DecidableEq, Repr

/-- A claim introduced under Art. 67(1) or (2). -/
structure Claim where
  /-- Amount in cents. -/
  amount : Nat
  /-- The date of introduction to the liaison body of the debtor Member State. -/
  introduced : Date
  downPayment : Option DownPayment
  deriving DecidableEq, Repr

/-- Art. 68(1): a down payment of at least 90 % of the total claim, made within six months of
    the end of the month in which the claim was introduced. -/
def qualifies (hol : List Date) (c : Claim) (dp : DownPayment) : Bool :=
  90 * c.amount ≤ 100 * dp.amount && dp.offered.toDays ≤ limit hol (downPaymentEnd c.introduced)

/-- Interest that the creditor institution may charge: on `base` cents, for the days after
    `afterDay`. -/
structure Interest where
  afterDay : Nat
  base : Nat
  deriving DecidableEq, Repr

/-- Art. 68(1) and (3): from when and on what interest may be charged. Without a qualifying down
    payment, on the outstanding claim (less an accepted down payment) from the end of the 18
    months of Art. 67(5). With a qualifying down payment, accepted or declined, only on the part
    not covered by it, from the end of the 36 months of Art. 67(6). -/
def interest (hol : List Date) (c : Claim) : Interest :=
  match c.downPayment with
  | some dp =>
    if qualifies hol c dp then
      { afterDay := limit hol (disputeEnd c.introduced), base := c.amount - dp.amount }
    else
      { afterDay := limit hol (paymentEnd c.introduced),
        base := if dp.accepted then c.amount - dp.amount else c.amount }
  | none => { afterDay := limit hol (paymentEnd c.introduced), base := c.amount }

/-- Art. 68(1): interest never runs before the end of the 18-month period. -/
theorem interest_not_before_payment (hol : List Date) (c : Claim) (hy : 1 ≤ c.introduced.year) :
    limit hol (paymentEnd c.introduced) ≤ (interest hol c).afterDay := by
  unfold interest
  have := limit_mono hol (deadlines_in_order (d := c.introduced) hy).2
  split
  · split <;> simp_all
  · simp

/-- Art. 68(1), second sentence: with a qualifying down payment, interest runs only from the end
    of the 36-month period, and on at most a tenth of the claim. -/
theorem qualifying_interest (hol : List Date) (c : Claim) (dp : DownPayment)
    (h : c.downPayment = some dp) (hq : qualifies hol c dp = true) :
    (interest hol c).afterDay = limit hol (disputeEnd c.introduced) ∧
      10 * (interest hol c).base ≤ c.amount := by
  have hq' := hq
  simp only [qualifies, Bool.and_eq_true, decide_eq_true_eq] at hq'
  simp only [interest, h, hq, ite_true]
  exact ⟨trivial, by omega⟩

/-- Art. 68(3): declining a qualifying down payment does not let the creditor institution charge
    more interest, or earlier, than accepting it. -/
theorem declining_changes_nothing (hol : List Date) (c : Claim) (dp : DownPayment)
    (hq : qualifies hol c dp = true) :
    interest hol { c with downPayment := some { dp with accepted := false } } =
      interest hol { c with downPayment := some { dp with accepted := true } } := by
  unfold interest qualifies at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hq
  simp [hq]

/-- Art. 68(2): the date of the reference rate, the first day of the month in which payment is
    due. -/
def referenceDay (due : Date) : Date := ⟨due.year, due.month, 1⟩

/-- Art. 68(2): the interest rate in basis points, from the main refinancing rate of the
    European Central Bank `mro` (an input, by date): that rate in the old wording, that rate plus
    two percentage points in the new wording, applicable from 1 November 2026 (selected by the
    reference day). -/
def interestRateBp (mro : Date → Nat) (due : Date) : Nat :=
  match wordingFrom amendmentApplication (referenceDay due) with
  | .original => mro (referenceDay due)
  | .amended => mro (referenceDay due) + 200

/-- Art. 68(2): from 1 November 2026 the rate is the reference rate plus exactly two percentage
    points. -/
theorem rate_plus_two (mro : Date → Nat) (due : Date)
    (h : amendmentApplication ≤ referenceDay due) :
    interestRateBp mro due = mro (referenceDay due) + 200 := by
  simp [interestRateBp, wordingFrom, h]

/-- Art. 68(2): the rate never falls below the reference rate. -/
theorem rate_ge_reference (mro : Date → Nat) (due : Date) :
    mro (referenceDay due) ≤ interestRateBp mro due := by
  unfold interestRateBp; split <;> omega

/-! ## Statement of annual accounts (Art. 69) -/

/-- Art. 69(1): a claim of the year, between a creditor and a debtor Member State. -/
structure StatementClaim where
  creditor : MemberState
  debtor : MemberState
  amount : Nat
  status : ClaimStatus
  deriving DecidableEq, Repr

/-- Art. 69(1): the amounts introduced (or received), settled and contested. -/
structure Position where
  introduced : Nat
  settled : Nat
  contested : Nat
  deriving DecidableEq, Repr

/-- The sum of the claims of a list that satisfy `p`. -/
def sumWhere (p : StatementClaim → Bool) (cs : List StatementClaim) : Nat :=
  total (cs.map fun c => if p c then c.amount else 0)

/-- Art. 69(1): the position of `s` among the claims `side` selects (as creditor or as
    debtor). -/
def position (side : StatementClaim → MemberState) (s : MemberState)
    (cs : List StatementClaim) : Position :=
  { introduced := sumWhere (fun c => side c = s) cs,
    settled := sumWhere (fun c => side c = s && c.status = .settled) cs,
    contested := sumWhere (fun c => side c = s && c.status = .contested) cs }

/-- Art. 69(1): creditor position (claims introduced, settled or contested). -/
def creditorPosition (s : MemberState) (cs : List StatementClaim) : Position :=
  position (·.creditor) s cs

/-- Art. 69(1): debtor position (claims received, settled or contested). -/
def debtorPosition (s : MemberState) (cs : List StatementClaim) : Position :=
  position (·.debtor) s cs

theorem claim_parts_le (side : StatementClaim → MemberState) (s : MemberState)
    (c : StatementClaim) :
    (if (decide (side c = s) && decide (c.status = ClaimStatus.settled)) = true then c.amount
      else 0) +
      (if (decide (side c = s) && decide (c.status = ClaimStatus.contested)) = true then c.amount
        else 0) ≤
      (if decide (side c = s) = true then c.amount else 0) := by
  rcases c with ⟨cr, db, amt, st⟩
  by_cases hc : side ⟨cr, db, amt, st⟩ = s <;> cases st <;> simp_all

/-- Art. 69(1): the amounts settled and contested never exceed the amount introduced. -/
theorem settled_contested_le (side : StatementClaim → MemberState) (s : MemberState)
    (cs : List StatementClaim) :
    (position side s cs).settled + (position side s cs).contested ≤
      (position side s cs).introduced := by
  simp only [position, sumWhere]
  induction cs with
  | nil => simp [total]
  | cons c l ih =>
    simp only [List.map, total]
    have := claim_parts_le side s c
    omega

end EuLaw.Social.Reimbursements
