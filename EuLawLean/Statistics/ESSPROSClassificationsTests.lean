import EuLawLean.Statistics.ESSPROSClassifications

/-!
# Tests for Commission Regulation (EC) No 10/2008 (ESSPROS classifications)

Synthetic schemes, amounts and people. Amounts are illustrative, in thousands of national
currency; ages are in months.
-/

namespace EuLaw.Statistics.ESSPROS.Classifications.Tests

open EuLaw.Time EuLaw.Statistics.ESSPROS EuLaw.Statistics.ESSPROS.Classifications

-- Art. 2: in force from the twentieth day after publication on 9 January 2008.
#guard !inForceOn ⟨2008, 1, 28⟩
#guard inForceOn ⟨2008, 1, 29⟩

/-! ## Schemes and groupings by criteria (Annex 1 point 1.1, Annexes 2 and 3 point 1.1) -/

/-- Annex 1 point 1.1: a statutory pension scheme for the majority of workers, set by law and
    financed by contributions. -/
private def statutory : SchemeFacts := ⟨true, true, true, .allOrMajorityOfWorkers, false⟩

/-- Annex 1 point 1.1: an occupational scheme run by employers and unions for one sector. -/
private def occupational : SchemeFacts := ⟨false, false, true, .specificSections, true⟩

/-- Annex 1 point 1.1: a tax-financed minimum income scheme for the whole population. -/
private def minimumIncome : SchemeFacts := ⟨true, true, false, .wholePopulation, false⟩

#guard statutory.classify ==
    ⟨.governmentControlled, .compulsory, .contributory, .general, .basic⟩
#guard occupational.classify ==
    ⟨.notGovernmentControlled, .nonCompulsory, .contributory, .special, .supplementary⟩
#guard minimumIncome.classify.scope == .universal
#guard minimumIncome.classify.entitlement == .nonContributory

-- Regulation 1322/2007, Annex I point 1.1: the codes fill a well-formed row of the scheme list.
#guard statutory.classify.codes == [1, 1, 1, 2, 1]
#guard (Transmission.SchemeEntry.mk 1 "Statutory pensions" none statutory.classify.codes).wellFormed

/-- Annex 3 point 1.1.1: expenditure by scheme, in thousands. -/
private def schemes : List (SchemeFacts × Nat) :=
  [(statutory, 9000), (occupational, 1500), (minimumIncome, 700)]

private def byGroup (g : CriteriaGroup) : Nat :=
  sumIf schemes (·.2) (fun s => g.contains s.1.classify)

-- Annex 3 point 1.1.1: contributory schemes, then compulsory basic schemes.
#guard byGroup { entitlement := some .contributory } == 10500
#guard byGroup { enforcement := some .compulsory, level := some .basic } == 9700
-- Annex 2 point 1.1: the breakdown by scope adds up to the total of 11200.
#guard (Criterion.scope.groups.map byGroup).sum == 11200
#guard (Criterion.level.groups.map byGroup) == [9700, 1500]

/-! ## Receipts and expenditure (Annex 2 points 1.2.1 to 1.2.3) -/

/-- Annex 2 point 1.2.1.1: receipts of the statutory scheme. Re-routed contributions count as
    transfers from other schemes, not as contributions. -/
private def receipts : ReceiptItem → Nat
  | .employers => 5000 | .protectedPersons => 3000 | .earmarkedTaxes => 600
  | .reroutedContributions => 400 | .propertyIncome => 50 | _ => 0

#guard receiptsOfType receipts .socialContributions == 8000
#guard receiptsOfType receipts .transfersFromOtherSchemes == 400
#guard receiptsOfType receipts .other == 50
#guard (ReceiptItem.all.map receipts).sum == 9050

/-- Regulation 458/2007, Annex I point 1.1.2: an aggregated return consistent with `receipts`,
    and one that puts the re-routed contributions among contributions. -/
private def statutoryReturn (contributions transfers : Nat) : SchemeReturn where
  scheme := ⟨true, 1, true, true⟩
  expenditure := fun _ => 0
  receipts
    | .socialContributions => contributions
    | .generalGovernmentContributions => 600
    | .transfersFromOtherSchemes => transfers
    | .other => 50
  topics := []
  revisions := []

#guard receiptsAgree (statutoryReturn 8000 400) receipts
#guard !receiptsAgree (statutoryReturn 8400 0) receipts

/-- Annex 2 point 1.2.1.2: employers' contributions come from corporations and from central
    government as an employer; the rest from households and general government. -/
private def cross : ReceiptItem → Sector → Nat
  | .employers, .corporations => 4200 | .employers, .centralGovernment => 800
  | .protectedPersons, .households => 3000 | .earmarkedTaxes, .centralGovernment => 600
  | .reroutedContributions, .socialSecurityFunds => 400
  | .propertyIncome, .corporations => 50 | _, _ => 0

#guard byOrigin cross .corporations == 4250
#guard (Sector.all.map (byOrigin cross)).sum == 9050

/-- Annex 2 point 1.2.2: expenditure leaves of a scheme. -/
private def spending : ExpenditureItem → Nat
  | .benefit .oldAge false .periodicCash => 7000
  | .benefit .oldAge true .periodicCash => 400
  | .benefit .survivors false .lumpSum => 100
  | .benefit .sicknessOrHealthCare false .inKind => 900
  | .administration => 300 | .reroutedContributions => 200 | .otherResidentTransfers => 50
  | _ => 0

#guard Heading.total.amount spending (fun _ => true) == 8950

/-- Regulation 458/2007, Annex I point 1.1.1: the aggregated cells of `spending`, with transfers
    as one cell of 250. -/
private def spendingReturn (transfers : Nat) : SchemeReturn :=
  { statutoryReturn 8000 400 with
    expenditure := fun e => match e with
      | .transfersToOtherSchemes => transfers
      | .administration => 300
      | .other => 0
      | .benefit r t f => spending (.benefit r t f) }

#guard expenditureAgrees (spendingReturn 250) spending
#guard !expenditureAgrees (spendingReturn 200) spending
#guard (Heading.byMeansTest false).amount spending (fun _ => true) == 8000
#guard (Heading.cash false).amount spending (fun _ => true) == 7100
#guard Heading.transfers.amount spending (fun _ => true) == 250
-- Annex 2 point 1.2.3: old-age benefits only; administration costs are not split by function.
#guard Heading.benefits.amount spending (· == .oldAge) == 7400
#guard Heading.total.amount spending (· == .oldAge) == 7950

/-! ## Classifying benefits (Annex 1 points 1.3.1 and 1.3.2) -/

/-- Annex 1 point 1.3: a monthly old-age pension without means test. -/
private def pension : BenefitFacts :=
  ⟨.payment true false, false, some .oldAge, false, false, some .oldAge⟩

#guard pension.classify == some (.benefit .oldAge false .periodicCash)
-- Annex 1 point 1.3.1: paid by an unemployment insurance fund, it is still old-age.
#guard ({ pension with institutional := some .unemployment } : BenefitFacts).classify ==
    some (.benefit .oldAge false .periodicCash)
-- Annex 1 point 1.3.2.2: reimbursed care home costs for a pensioner are in kind.
#guard ({ pension with delivery := .payment false true } : BenefitFacts).classify ==
    some (.benefit .oldAge false .inKind)
-- Annex 1 point 1.3.1.1: rehabilitation after a work accident is health care.
#guard ({ pension with
            delivery := .goodsOrServices
            healthCare := true
            purpose := some .disability } : BenefitFacts).classify ==
    some (.benefit .sicknessOrHealthCare false .inKind)
-- Annex 1 point 1.3.1.1: health care cannot be a cash benefit.
#guard ({ pension with healthCare := true } : BenefitFacts).classify == none
-- Annex 1 point 1.3.1.1: outside health care, sickness benefits are in cash only.
#guard ({ pension with
            purpose := some .sicknessOrHealthCare
            delivery := .goodsOrServices } : BenefitFacts).classify == none
#guard ({ pension with
            purpose := some .sicknessOrHealthCare
            delivery := .payment true false } : BenefitFacts).classify ==
    some (.benefit .sicknessOrHealthCare false .periodicCash)
-- Annex 1 points 1.3.1.8 and 1.3.2.3: means-tested shelter for homeless people, no other function.
#guard ({ pension with
            delivery := .goodsOrServices
            purpose := none
            combatsSocialExclusion := true
            incomeOrWealthCondition := true } : BenefitFacts).classify ==
    some (.benefit .socialExclusionNEC true .inKind)
-- Annex 1 point 1.3.1.8: housing allowance goes to housing even if it also combats exclusion.
#guard ({ pension with purpose := some .housing, combatsSocialExclusion := true } :
    BenefitFacts).classify == some (.benefit .housing false .periodicCash)
#guard ({ pension with purpose := none } : BenefitFacts).classify == none

/-! ## Pension categories (Annex 1 points 2.1 and 2.2) -/

/-- Annex 1 point 2.2: a legal age of 64 years overrides the scheme's age of 62. -/
private def age : Nat := referenceAge (some (64 * 12)) (62 * 12)

#guard age == 768
#guard referenceAge none (62 * 12) == 744

/-- Annex 1 point 2.1.3(i): retired at 65, now 70, contributory pension. -/
private def retiree : PensionFacts :=
  ⟨true, 70 * 12, true, 65 * 12, true, false, false, false, false, false, false, false, false⟩

#guard retiree.candidates age == [.oldAge]
-- Annex 1 point 2.1.4: retired at 62 with no particular reason.
#guard ({ retiree with ageAtRetirement := 62 * 12 } : PensionFacts).candidates age ==
    [.anticipatedOldAge]
-- Annex 1 points 2.1.4 and 2.1.7: retired at 60 after a plant closure; the definitions overlap.
#guard ({ retiree with ageAtRetirement := 60 * 12, dueToUnemploymentOrRestructuring := true } :
    PensionFacts).candidates age == [.anticipatedOldAge, .labourMarket]
-- Annex 1 point 2.1.1: aged 50, incapacity above the legal minimum.
#guard ({ retiree with ageNow := 50 * 12, retired := false, disabilityAboveMinimum := true } :
    PensionFacts).candidates age == [.disability]
-- Annex 1 point 2.1.1: the same person at 65 no longer fits the disability definition.
#guard ({ retiree with ageNow := 65 * 12, retired := false, disabilityAboveMinimum := true } :
    PensionFacts).candidates age == []
-- Annex 1 point 2.1.6: a widow who also has her own old-age pension fits both definitions.
#guard ({ retiree with derivedFromDeceased := true } : PensionFacts).candidates age ==
    [.oldAge, .survivors]
-- Annex 1 point 2.1.5: aged 62, half-time work, half of the full pension.
#guard ({ retiree with
            ageNow := 62 * 12
            retired := false
            portionOfFullPension := true
            reducedHoursOrIncomeBelowCeiling := true } : PensionFacts).candidates age ==
    [.partialPension]
-- Annex 1 point 2.1.3(ii): a temporary allowance for elderly persons is not an old-age pension.
#guard ({ retiree with retired := false, elderlySupport := true, limitedDuration := true } :
    PensionFacts).candidates age == []
-- Annex 1 point 2.1: a lump sum fits no category.
#guard ({ retiree with periodic := false } : PensionFacts).candidates age == []

/-- Regulation 458/2007, Annex II: a record of the retiree's pension. -/
private def record : Payment := ⟨1, 10, some .oldAge, .periodicCash, false, ⟨2010, 1, 1⟩, none⟩

#guard conforms record retiree age
#guard pensionCell .labourMarket false == .benefit .unemployment false .periodicCash
#guard !conforms { record with pension := some .anticipatedOldAge } retiree age
#guard !conforms { record with form := .lumpSum } retiree age

/-! ## Pension table and dissemination (Annex 2 point 2, Annex 3) -/

/-- Annex 1 point 2.1: person 1 has a means-tested and a non means-tested old-age pension. -/
private def payments : List Payment :=
  [record, { record with scheme := 20, meansTested := true },
   { record with person := 2, pension := some .survivors }]

#guard pensionReport 2024 payments (fun _ => 0) (.category .oldAge) .allSchemes == 1
#guard pensionReport 2024 payments (fun _ => 0) (.meansTest .oldAge false) .allSchemes +
    pensionReport 2024 payments (fun _ => 0) (.meansTest .oldAge true) .allSchemes == 2
#guard pensionReport 2024 payments (fun _ => 0) .survivors .allSchemes ==
    pensionReport 2024 payments (fun _ => 0) (.category .survivors) .allSchemes

/-- Annex 2 point 2.2: retirement ages for scheme 10 by gender; scheme 20 lacks one gender. -/
private def supplementary : Supplementary :=
  ⟨fun sc g => if sc == 10 || g == 1 then some 768 else none,
   fun _ => some "31 December, stock"⟩

#guard supplementary.complete [10] [1, 2]
#guard !supplementary.complete [10, 20] [1, 2]

-- Annex 3 points 1.1.2 and 2.2: a single scheme needs explicit assent.
#guard (CorePublication.byScheme .single false).permitted true
#guard !(CorePublication.byScheme .single true).permitted false
#guard (CorePublication.byScheme .group true).permitted false
#guard !(CorePublication.byScheme .group false).permitted false
#guard (CorePublication.byCriteria { level := some .supplementary }).permitted false
#guard literalRepublication false .single false
-- Annex 3 point 1.2: qualitative information needs adequate support.
#guard !qualitativePermitted .detailedBenefit false
-- Annex 3 point 2.1: the old-age function aggregate conforms; old-age plus labour market does not.
#guard (PensionPublication.aggregate
    (aggregateConforms [.partialPension, .oldAge, .anticipatedOldAge])).permitted
#guard !(PensionPublication.aggregate (aggregateConforms [.oldAge, .labourMarket])).permitted

end EuLaw.Statistics.ESSPROS.Classifications.Tests
