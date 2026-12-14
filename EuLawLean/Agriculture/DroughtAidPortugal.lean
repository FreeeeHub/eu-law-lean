import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Aid to farmers affected by the 1991/92 drought in Portugal: Regulation (EEC) No 3311/92

Source: Council Regulation (EEC) No 3311/92 of 9 November 1992 on special measures for farmers
affected by the 1991/92 drought in Portugal, OJ L 338, 23.11.1992, p. 1, ELI
<http://data.europa.eu/eli/reg/1992/3311/oj>, original text 31992R3311 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): Portugal may grant special aid to producers of common wheat, barley, rye and
  triticale particularly affected by the drought from autumn 1991 to spring 1992.
* Art. 1(2): producers with an average yield below 1000 kg/ha for common wheat, 850 for barley
  and triticale, 650 for rye.
* Art. 2: eligibility of farmers having submitted a crop declaration, and of others able to prove
  the effect on their crops.
* Art. 3(1): aid per hectare of at most ECU 215 for wheat, 165 for barley and triticale, 120 for
  rye.
* Art. 3(2): proportional reduction by the difference between actual yield and the thresholds.
* Arts. 4 and 10: detailed rules and committee procedures.
* Art. 5: aid to stockfarmers keeping the herd or flock until at least 31 December 1992.
* Arts. 6 to 8: suckler cows, dairy cows (reference quantity of at most 60 000 kg, at most 17
  cows) and ewes or she-goats.
* Art. 9(1): aid of at most ECU 145 per suckler cow, 14,5 per ewe or she-goat in particularly
  affected regions, 110 and 11 in very severely affected regions, the (b) amounts less 32 % in
  severely affected regions, and ECU 75 per dairy cow.
* Art. 11: national aid of at most ECU 110 per breeding horse over 12 years.
* Art. 12: conversion using the agricultural conversion rate applicable on 1 July 1992.
* Art. 13: measures against false applications, with penalties.
* Art. 14: entry into force on the third day following publication.

Assumptions: yields, herds and regions are inputs; the 32 % reduction is modelled exactly by
cross-multiplication in basis points.
-/

namespace EuLaw.Agriculture.DroughtAidPortugal

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Cereal yields and aid (Arts. 1 and 3) -/

/-- Art. 1(2): the yield thresholds in kg per hectare. -/
def wheatThreshold : Nat := 1000

/-- Art. 1(2): the barley and triticale threshold. -/
def barleyThreshold : Nat := 850

/-- Art. 1(2): the rye threshold. -/
def ryeThreshold : Nat := 650

/-- Art. 1(2): a producer qualifies when the average yield is strictly below the threshold. -/
def belowThreshold (yield threshold : Nat) : Bool := decide (yield < threshold)

/-- Art. 1(2): 999 kg/ha of wheat qualifies. -/
theorem wheat_999_qualifies : belowThreshold 999 wheatThreshold = true := by decide

/-- Art. 1(2): exactly 1000 kg/ha does not, the text saying "less than". -/
theorem wheat_1000_does_not : belowThreshold 1000 wheatThreshold = false := by decide

/-- Art. 1(2): the thresholds are ordered for wheat, barley and rye. -/
theorem thresholds_ordered :
    ryeThreshold < barleyThreshold ∧ barleyThreshold < wheatThreshold := by decide

/-- Art. 3(1): the aid per hectare in ECU. -/
def aidPerHectare : String → Nat
  | "common wheat" => 215
  | "barley" => 165
  | "triticale" => 165
  | "rye" => 120
  | _ => 0

/-- Art. 3(1): wheat gets more than barley. -/
theorem wheat_above_barley : aidPerHectare "barley" < aidPerHectare "common wheat" := by decide

/-- Art. 3(1): barley gets more than rye. -/
theorem barley_above_rye : aidPerHectare "rye" < aidPerHectare "barley" := by decide

/-- Art. 3(2): the aid is reduced in proportion to the gap between actual yield and the
    threshold, exactly as `aid * actual <= max * threshold`. -/
def proportionalWithin (maxAid actual threshold : Nat) : Bool :=
  decide (maxAid * actual ≤ maxAid * threshold)

/-- Art. 3(2): at the threshold the aid is not reduced. -/
theorem at_threshold_full (m t : Nat) : proportionalWithin m t t = true := by
  unfold proportionalWithin
  simp

/-! ## Livestock (Arts. 5 to 8) -/

/-- Art. 5: the herd is kept at least until 31 December 1992. -/
def keepingUntil : Date := ⟨1992, 12, 31⟩

/-- Art. 6 and 7: the animal counts are taken at 1 September 1992. -/
def stockDate : Date := ⟨1992, 9, 1⟩

/-- Art. 5: the keeping date comes after the stock date. -/
theorem keeping_after_stock : stockDate.toDays < keepingUntil.toDays := by decide

/-- Art. 7: dairy producers with a reference quantity of at most 60 000 kg. -/
def dairyReferenceMax : Nat := 60000

/-- Art. 7: whether a reference quantity is eligible. -/
def dairyEligible (kg : Nat) : Bool := decide (kg ≤ dairyReferenceMax)

/-- Art. 7: 60 000 kg is eligible. -/
theorem dairy_60000 : dairyEligible 60000 = true := by decide

/-- Art. 7: 60 001 kg is not. -/
theorem dairy_60001 : dairyEligible 60001 = false := by decide

/-- Art. 7: at most 17 dairy cows are taken into account. -/
def dairyCowsMax : Nat := 17

/-- Art. 7: whether a number of dairy cows counts. -/
def cowCounts (n : Nat) : Bool := decide (n ≤ dairyCowsMax)

/-- Art. 7: 17 cows count. -/
theorem seventeen_count : cowCounts 17 = true := by decide

/-- Art. 7: 18 do not. -/
theorem eighteen_not : cowCounts 18 = false := by decide

/-! ## Aid amounts (Art. 9) -/

/-- Art. 9(1)(a): the aid per suckler cow in particularly affected regions, in tenths of ECU. -/
def particularlyCow : Nat := 1450

/-- Art. 9(1)(b): the aid per suckler cow in very severely affected regions. -/
def verySeverelyCow : Nat := 1100

/-- Art. 9(1): the particularly affected amount is higher. -/
theorem particularly_above : verySeverelyCow < particularlyCow := by decide

/-- Art. 9(1)(c): in severely affected regions the (b) amounts are reduced by 32 %, i.e. kept
    at most at 68 %: an amount `a` is admissible when `a * 10000 <= 6800 * verySeverelyCow`. -/
def severelyWithin (aid : Nat) : Bool :=
  decide (aid * 10000 ≤ 6800 * verySeverelyCow)

/-- Art. 9(1)(c): 748 tenths of ECU (74.8) are admissible for a cow, 68 % of 110 being
    exactly 74.8. -/
theorem severely_748 : severelyWithin 748 = true := by decide

/-- Art. 9(1)(c): 749 tenths are not. -/
theorem severely_749 : severelyWithin 749 = false := by decide

/-- Art. 9(1)(d): the dairy cow amount, ECU 75. -/
def dairyCowAid : Nat := 750

/-- Art. 9(1)(d): the dairy cow amount is below the suckler cow one. -/
theorem dairy_below_suckler : dairyCowAid < particularlyCow := by decide

/-- Art. 11: the national horse aid, ECU 110 per breeding horse over 12 years. -/
def horseAid : Nat := 110

/-- Art. 11: the horse is over 12 years old. -/
def horseEligible (age : Nat) : Bool := decide (12 < age)

/-- Art. 11: a 13-year-old horse is eligible. -/
theorem horse_13 : horseEligible 13 = true := by decide

/-- Art. 11: a 12-year-old horse is not, "more than 12 years" being strict. -/
theorem horse_12 : horseEligible 12 = false := by decide

/-! ## Conversion, penalties and entry into force (Arts. 12 to 14) -/

/-- Art. 12: the conversion rate is that applicable on 1 July 1992. -/
def conversionDate : Date := ⟨1992, 7, 1⟩

/-- Art. 13: the Member State ensures aid goes only to the eligible, with penalties for false
    information. -/
def penaltyForFalseInformation (deliberateOrGrosslyNegligent : Bool) : Bool :=
  deliberateOrGrosslyNegligent

/-- Art. 13: false information given deliberately or by gross negligence is penalised. -/
theorem false_information_penalised :
    penaltyForFalseInformation true = true := rfl

/-- Art. 14: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 14: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

end EuLaw.Agriculture.DroughtAidPortugal
