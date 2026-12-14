import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Aid to farmers affected by the 1992/93 drought in Portugal: Regulation (EC) No 787/94

Source: Council Regulation (EC) No 787/94 of 29 March 1994 on special measures for farmers
affected by the 1992/93 drought in Portugal, OJ L 92, 9.4.1994, p. 1, ELI
<http://data.europa.eu/eli/reg/1994/787/oj>, original text 31994R0787 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): Portugal may grant special aid to producers of common wheat, barley, rye and
  triticale particularly affected by the 1992/93 drought, in the areas of Annex I.
* Art. 1(2): the same yield thresholds as in Regulation 3311/92, below 1000 kg/ha for wheat,
  850 for barley and triticale, 650 for rye, measured on the 1993 holdings.
* Art. 2: eligibility of farmers having submitted a crop declaration, and of others able to
  prove the effect.
* Art. 3(1): ECU 215/ha where no cereals could be produced on the declared areas, ECU 170/ha
  for other producers.
* Art. 3(2): those amounts are reduced by the compensatory payments under Regulation 1765/92.
* Art. 4 and Art. 10: committee procedures.
* Art. 5: aid to stockfarmers keeping the herd or flock until at least 31 December 1993,
  particularly and severely affected regions in Annexes II and III.
* Arts. 6 to 8: suckler cows, dairy cows (reference quantity of at most 120 000 kg, at most 17
  cows, aid per cow at most that of Regulation 3311/92) and ewes or she-goats.
* Art. 9(1): at most ECU 145 per suckler cow, 14,5 per ewe or she-goat and 75 per dairy cow in
  particularly affected regions, and ECU 60 per suckler cow and 6 per ewe or she-goat in
  severely affected regions.
* Art. 9(2): a proportional reduction where the animals were not present for the whole period
  1 January to 1 May 1993.
* Art. 11: national aid of at most ECU 110 per breeding horse.
* Art. 12: conversion rate applicable on 1 July 1993.
* Art. 13: measures against false applications, with penalties.
* Art. 14: entry into force on the third day following publication.

Assumptions: yields, herds and presence durations are inputs.
-/

namespace EuLaw.Agriculture.DroughtAidPortugal1993

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Cereals aid (Arts. 1 and 3) -/

/-- Art. 1(2): the yield thresholds in kg per hectare. -/
def wheatThreshold : Nat := 1000

/-- Art. 1(2): a producer is particularly affected when the yield is strictly below the
    threshold. -/
def belowThreshold (yield threshold : Nat) : Bool := decide (yield < threshold)

/-- Art. 1(2): 999 kg/ha of wheat is below the threshold. -/
theorem wheat_999 : belowThreshold 999 wheatThreshold = true := by decide

/-- Art. 1(2): exactly 1000 kg/ha is not. -/
theorem wheat_1000 : belowThreshold 1000 wheatThreshold = false := by decide

/-- Art. 3(1): aid where no cereals could be produced. -/
def noProductionAid : Nat := 215

/-- Art. 3(1): aid for other producers. -/
def otherAid : Nat := 170

/-- Art. 3(1): the no-production aid is higher. -/
theorem no_production_higher : otherAid < noProductionAid := by decide

/-- Art. 3(2): the aid is reduced by the compensatory payments, never below zero in natural
    numbers. -/
def afterDeduction (aid payment : Nat) : Nat :=
  aid - payment

/-- Art. 3(2): without a payment the aid is unchanged. -/
theorem no_payment (a : Nat) : afterDeduction a 0 = a := by
  unfold afterDeduction
  simp

/-- Art. 3(2): a payment equal to the aid leaves nothing. -/
theorem full_payment : afterDeduction 170 170 = 0 := rfl

/-- Art. 3(2): a higher payment never increases what remains. -/
theorem deduction_mono {a p1 p2 : Nat} (h : p1 ≤ p2) : afterDeduction a p2 ≤ afterDeduction a p1 := by
  unfold afterDeduction
  omega

/-! ## Livestock (Arts. 5 to 8) -/

/-- Art. 5: the herd is kept at least until 31 December 1993. -/
def keepingUntil : Date := ⟨1993, 12, 31⟩

/-- Arts. 6 and 7: the animal counts are taken at 1 September 1993. -/
def stockDate : Date := ⟨1993, 9, 1⟩

/-- Art. 5: the keeping date comes after the stock date. -/
theorem keeping_after_stock : stockDate.toDays < keepingUntil.toDays := by decide

/-- Art. 7: dairy producers with a reference quantity of at most 120 000 kg. -/
def dairyReferenceMax : Nat := 120000

/-- Art. 7: whether a reference quantity is eligible. -/
def dairyEligible (kg : Nat) : Bool := decide (kg ≤ dairyReferenceMax)

/-- Art. 7: 120 000 kg is eligible. -/
theorem dairy_120000 : dairyEligible 120000 = true := by decide

/-- Art. 7: 120 001 kg is not. -/
theorem dairy_120001 : dairyEligible 120001 = false := by decide

/-- Art. 7: the 120 000 kg reference is twice the 60 000 kg of Regulation 3311/92. -/
theorem double_reference : dairyReferenceMax = 2 * 60000 := rfl

/-- Art. 7: at most 17 dairy cows per producer. -/
def dairyCowsMax : Nat := 17

/-- Art. 7: 18 cows are above the maximum. -/
theorem eighteen_above : dairyCowsMax < 18 := by decide

/-! ## Amounts and proportional reduction (Art. 9) -/

/-- Art. 9(1): the maximum per suckler cow, in tenths of ECU, in particularly affected
    regions. -/
def particularlyCow : Nat := 1450

/-- Art. 9(1): the maximum per suckler cow in severely affected regions. -/
def severelyCow : Nat := 600

/-- Art. 9(1): the severely affected amount is lower. -/
theorem severely_lower : severelyCow < particularlyCow := by decide

/-- Art. 9(1): the dairy cow amount, 75 ECU. -/
def dairyCowAid : Nat := 750

/-- Art. 9(2): the prorated amount, `max * present / period`, the presence in days. -/
def prorated (max present period : Nat) : Nat :=
  max * present / period

/-- Art. 9(2): without presence nothing is due. -/
theorem no_presence (m p : Nat) : prorated m 0 p = 0 := by
  unfold prorated
  simp

/-- Art. 9(2): a longer presence never gives less. -/
theorem prorated_mono {m p1 p2 period : Nat} (h : p1 ≤ p2) :
    prorated m p1 period ≤ prorated m p2 period := by
  unfold prorated
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 9(2): the presence period runs from 1 January to 1 May 1993. -/
def presenceStart : Date := ⟨1993, 1, 1⟩

/-- Art. 9(2): the end of the presence period. -/
def presenceEnd : Date := ⟨1993, 5, 1⟩

/-- Art. 9(2): the presence period is positive. -/
theorem presence_positive : presenceStart.toDays < presenceEnd.toDays := by decide

/-- Art. 9(2): the number of days of the presence period, in the Gregorian calendar of 1993. -/
def presenceDays : Nat := presenceEnd.toDays - presenceStart.toDays

/-- Art. 9(2): the presence period is 120 days (31 + 28 + 31 + 30). -/
theorem presence_days : presenceDays = 120 := by decide

/-- Art. 9(2): a presence for the whole period gives the full amount, `m * 120 / 120 = m`
    for `m` a multiple of 120 tenths... here proved for the concrete 1450. -/
theorem full_presence_cow : prorated 1450 presenceDays presenceDays = 1450 := by decide

/-- Art. 10: the committee procedure by kind of animal: Art. 27 of Regulation 805/68 for
    suckler cows, Art. 30 of Regulations 804/68 and 3013/89 for the others. -/
def committeeArticle : String → Nat
  | "suckler cows" => 27
  | _ => 30

/-- Art. 10: suckler cows follow Art. 27. -/
theorem suckler_art27 : committeeArticle "suckler cows" = 27 := rfl

/-- Art. 10: dairy cows follow Art. 30. -/
theorem dairy_art30 : committeeArticle "dairy cows" = 30 := rfl

/-! ## Other provisions (Arts. 11 to 14) -/

/-- Art. 11: the national horse aid, ECU 110. -/
def horseAid : Nat := 110

/-- Art. 12: the conversion rate applicable on 1 July 1993. -/
def conversionDate : Date := ⟨1993, 7, 1⟩

/-- Art. 12: the conversion date follows the presence period. -/
theorem conversion_after_presence : presenceEnd.toDays < conversionDate.toDays := by decide

/-- Art. 13: false information deliberately or by gross negligence is penalised. -/
def penalty (deliberateOrGrosslyNegligent : Bool) : Bool :=
  deliberateOrGrosslyNegligent

/-- Art. 14: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 14: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

end EuLaw.Agriculture.DroughtAidPortugal1993
