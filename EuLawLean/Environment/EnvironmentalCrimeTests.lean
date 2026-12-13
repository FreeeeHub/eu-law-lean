import EuLawLean.Environment.EnvironmentalCrime

/-!
# Tests for Directive (EU) 2024/1203 (Environmental Crime Directive)

Concrete cases for `EnvironmentalCrime.lean`: the timeline of Arts. 21, 23, 25, 28 and 29,
the offence points of Art. 3(2), unlawfulness under Art. 3(1), the imprisonment tiers of
Art. 5(2), the fine floors of Art. 7(3), the limitation periods of Art. 11 and jurisdiction
under Art. 12.
-/

namespace EuLaw.Environment.EnvironmentalCrimeTests

open EuLaw.Time EuLaw.Environment.EnvironmentalCrime

/-! ## Dates (Arts. 21, 23, 25, 28, 29) -/

#guard adoption == ⟨2024, 4, 11⟩
#guard publication == ⟨2024, 4, 30⟩
-- Art. 29: twentieth day following publication of 30 April 2024.
#guard entryIntoForce == ⟨2024, 5, 20⟩
-- Art. 28(1): transposition by 21 May 2026.
#guard transpositionDeadline == ⟨2026, 5, 21⟩
-- Arts. 21(1) and 23(1): strategy and implementing format by 21 May 2027.
#guard nationalStrategyDeadline == ⟨2027, 5, 21⟩
#guard implementingFormatDeadline == ⟨2027, 5, 21⟩
-- Art. 25(1) and (2): reports by 21 May 2028 and 21 May 2031.
#guard complianceReportDeadline == ⟨2028, 5, 21⟩
#guard impactEvaluationDeadline == ⟨2031, 5, 21⟩
-- The whole timeline in one decidable check.
#guard decide (publication < entryIntoForce ∧ entryIntoForce < transpositionDeadline ∧
  transpositionDeadline < nationalStrategyDeadline ∧ nationalStrategyDeadline ≤ implementingFormatDeadline ∧
  implementingFormatDeadline < complianceReportDeadline ∧ complianceReportDeadline < impactEvaluationDeadline)

/-! ## Art. 2(2)(a): legal persons -/

def company : LegalPerson :=
  { legalEntity := true, stateOrPublicBodyExercisingAuthority := false,
    publicInternationalOrganisation := false }

def ministry : LegalPerson :=
  { company with stateOrPublicBodyExercisingAuthority := true }

def unescoLike : LegalPerson :=
  { company with publicInternationalOrganisation := true }

#guard company.isLegalPerson
#guard !ministry.isLegalPerson
#guard !unescoLike.isLegalPerson

/-! ## Art. 3(1): unlawfulness -/

def fraudulentAuth : Authorisation :=
  { fraudulentlyOrCorruptlyObtained := true, manifestBreach := false }

def manifestBreachAuth : Authorisation :=
  { fraudulentlyOrCorruptlyObtained := false, manifestBreach := true }

def validAuth : Authorisation :=
  { fraudulentlyOrCorruptlyObtained := false, manifestBreach := false }

-- Breaching conduct is unlawful with no authorisation, and stays unlawful under a
-- fraudulently obtained or manifestly breaching authorisation (Art. 3(1) second subparagraph).
#guard unlawful true none
#guard unlawful true (some fraudulentAuth)
#guard unlawful true (some manifestBreachAuth)
-- A valid authorisation means the conduct does not breach the law.
#guard !unlawful true (some validAuth)
-- Non-breaching conduct is lawful with or without an authorisation.
#guard !unlawful false none
#guard !unlawful false (some fraudulentAuth)

/-! ## Art. 3(3): qualified offences -/

def ecosystemDamage : QualifiedDamage := { ecosystemOrHabitat := true, airSoilWater := false }
def waterDamage : QualifiedDamage := { ecosystemOrHabitat := false, airSoilWater := true }
def noQualifiedDamage : QualifiedDamage := { ecosystemOrHabitat := false, airSoilWater := false }

#guard isQualifiedOffence ecosystemDamage
#guard isQualifiedOffence waterDamage
#guard !isQualifiedOffence noQualifiedDamage

/-! ## Art. 3(4) and Art. 4(2): serious negligence and attempt -/

-- Art. 3(4) covers points (a) to (d), (f), (g), (i) to (q), (r)(ii), (s) and (t).
#guard seriousNegligenceCovered .a false
#guard seriousNegligenceCovered .d false
#guard seriousNegligenceCovered .f false
#guard seriousNegligenceCovered .g false
#guard seriousNegligenceCovered .p false
#guard seriousNegligenceCovered .q false
#guard seriousNegligenceCovered .s false
#guard seriousNegligenceCovered .t false
-- Point (r) only through its second limb, (r)(ii).
#guard seriousNegligenceCovered .r true
#guard !seriousNegligenceCovered .r false
-- Points (e) and (h) are never covered.
#guard !seriousNegligenceCovered .e true
#guard !seriousNegligenceCovered .h true

-- Art. 4(2): attempt is punishable for (a) to (d), (f), (g), (i) to (m), (o), (p), (r), (s), (t).
#guard attemptPunishable .a
#guard attemptPunishable .m
#guard attemptPunishable .o
#guard attemptPunishable .p
#guard attemptPunishable .r
#guard attemptPunishable .t
#guard !attemptPunishable .e
#guard !attemptPunishable .h
#guard !attemptPunishable .n
#guard !attemptPunishable .q

/-! ## Art. 5(2): imprisonment floors -/

-- Art. 5(2)(a): death on points (a) to (d), (f), (j), (k), (l), (r) gives the 10-year tier.
#guard imprisonmentFloor .a true noQualifiedDamage == 10
#guard imprisonmentFloor .r true noQualifiedDamage == 10
#guard imprisonmentFloor .f true noQualifiedDamage == 10
-- Without death those points fall to the 5-year tier of Art. 5(2)(d).
#guard imprisonmentFloor .a false noQualifiedDamage == 5
-- Art. 5(2)(d): points (a) to (l), (p), (s), (t) get at least 5 years.
#guard imprisonmentFloor .e false noQualifiedDamage == 5
#guard imprisonmentFloor .l false noQualifiedDamage == 5
#guard imprisonmentFloor .p false noQualifiedDamage == 5
#guard imprisonmentFloor .s false noQualifiedDamage == 5
#guard imprisonmentFloor .t false noQualifiedDamage == 5
-- Art. 5(2)(e): points (m), (n), (o), (q), (r) get at least 3 years.
#guard imprisonmentFloor .m false noQualifiedDamage == 3
#guard imprisonmentFloor .n false noQualifiedDamage == 3
#guard imprisonmentFloor .o false noQualifiedDamage == 3
#guard imprisonmentFloor .q false noQualifiedDamage == 3
#guard imprisonmentFloor .r false noQualifiedDamage == 3
-- Art. 5(2)(b): a qualified offence gets at least 8 years, and reaches 10 on the
-- Art. 5(2)(a) points when it causes death.
#guard imprisonmentFloor .m false ecosystemDamage == 8
#guard imprisonmentFloor .q false waterDamage == 8
#guard imprisonmentFloor .a true ecosystemDamage == 10
-- Art. 5(2)(c): serious negligence causing death on (a) to (d), (f), (j), (k), (l).
#guard negligenceDeathFloor .a true == 5
#guard negligenceDeathFloor .l true == 5
#guard negligenceDeathFloor .a false == 0
#guard negligenceDeathFloor .m true == 0
#guard negligenceDeathFloor .r true == 0

/-! ## Art. 6: liability of legal persons -/

def leadingPersonCase : LiabilityCase :=
  { forBenefit := true, leadingPerson := true, lackOfSupervision := false }
def supervisionCase : LiabilityCase :=
  { forBenefit := true, leadingPerson := false, lackOfSupervision := true }
def noBenefitCase : LiabilityCase :=
  { forBenefit := false, leadingPerson := true, lackOfSupervision := true }

#guard legalPersonLiable leadingPersonCase
#guard legalPersonLiable supervisionCase
#guard !legalPersonLiable noBenefitCase

/-! ## Art. 7(3): fines for legal persons -/

-- Art. 7(3)(a) tier: points (a) to (l), (p), (s), (t). Art. 7(3)(b) tier: (m), (n), (o), (q), (r).
#guard art7_3_a .a && art7_3_a .l && art7_3_a .p && art7_3_a .s && art7_3_a .t
#guard !art7_3_a .m && !art7_3_a .r
#guard art7_3_b .m && art7_3_b .n && art7_3_b .o && art7_3_b .q && art7_3_b .r
#guard !art7_3_b .a

-- 5 % and 3 % shares rounded down.
#guard percentOf 799999999 5 == 39999999
#guard percentOf 800000000 5 == 40000000
#guard percentOf 900000000 5 == 45000000
#guard percentOf 800000000 3 == 24000000
#guard percentOf 1000000000 3 == 30000000

-- Turnover basis vs fixed-amount basis (Art. 7(3)): Member States choose which basis applies.
-- Both tiers cross over at exactly EUR 800 000 000 turnover.
#guard fineFloorHigher .turnover 799999999 == 39999999
#guard fineFloorHigher .turnover 800000000 == 40000000
#guard fineFloorHigher .turnover 900000000 == 45000000
#guard fineFloorHigher .fixedAmount 100000000 == 40000000
#guard fineFloorHigher .fixedAmount 1000000000 == 40000000
#guard fineFloorLower .turnover 799999999 == 23999999
#guard fineFloorLower .turnover 800000000 == 24000000
#guard fineFloorLower .turnover 1000000000 == 30000000
#guard fineFloorLower .fixedAmount 100000000 == 24000000
-- Dispatch through `fineFloor` by offence point and chosen basis.
#guard fineFloor .a .turnover 1000000000 == 50000000
#guard fineFloor .a .fixedAmount 1000000000 == 40000000
#guard fineFloor .m .turnover 1000000000 == 30000000
#guard fineFloor .m .fixedAmount 1000000000 == 24000000
-- The higher tier always dominates the lower tier under each basis (theorem of the main module).
example : ∀ (b : FineBasis) (t : Nat), fineFloorLower b t ≤ fineFloorHigher b t :=
  higherFine_ge_lowerFine
example : ∀ t : Nat, 40000000 ≤ percentOf t 5 ↔ 800000000 ≤ t := higherFine_crossover
example : ∀ t : Nat, 24000000 ≤ percentOf t 3 ↔ 800000000 ≤ t := lowerFine_crossover
example := basis_choice_strictly_below_max

/-! ## Art. 8 and Art. 9: circumstances -/

-- Art. 8 point (a) does not apply to qualified offences (Art. 8 last paragraph).
#guard !aggravatingApplies .ecosystemDamage true
#guard aggravatingApplies .ecosystemDamage false
#guard aggravatingApplies .criminalOrganisation true
#guard aggravatingApplies .protectedSite true

/-! ## Art. 11: limitation periods -/

-- Art. 11(2): 10-year offences get 10 years; the 8-year qualified tier and the 5-year tier
-- get 5 years; the 3-year tier gets 3 years.
#guard prosecutionLimitation 10 == 10
#guard prosecutionLimitation 8 == 5
#guard prosecutionLimitation 5 == 5
#guard prosecutionLimitation 3 == 3
-- Art. 11(3): enforcement from the final conviction.
#guard enforcementLimitation 6 0 == 10
#guard enforcementLimitation 0 10 == 10
#guard enforcementLimitation 2 0 == 5
#guard enforcementLimitation 0 5 == 5
#guard enforcementLimitation 1 0 == 3
#guard enforcementLimitation 0 3 == 3
-- Art. 11(4): derogation in [5, 10) only if interruptible or suspendible.
#guard derogationLimitation 5 true
#guard derogationLimitation 7 true
#guard !derogationLimitation 4 true
#guard !derogationLimitation 10 true
#guard !derogationLimitation 7 false

/-! ## Art. 12: jurisdiction -/

#guard extendedJurisdictionRequiresCommissionNotification
#guard noDenunciationCondition

/-! ## Arts. 21 and 22: strategy review and statistics periods -/

-- Art. 21(2): review at most five years after adoption of the strategy.
#guard strategyReviewDue ⟨2027, 5, 21⟩ == ⟨2032, 5, 21⟩
#guard strategyReviewMaxYears == 5
#guard statisticsTransmissionPeriodYears == 1
#guard consolidatedReviewPeriodYears == 3
#guard commissionReportPeriodYears == 3

/-! ## Arts. 23 to 30 -/

#guard noOpinionBlocksImplementingAct
#guard directive2008_99Replaced
#guard directive2009_123Replaced
#guard addressedToMemberStates

end EuLaw.Environment.EnvironmentalCrimeTests
