import EuLawLean.Competition.AidEnabling

/-!
# State aid enabling regulations: tests

Dates of entry into force and of application are those of the Official Journal; the adoption
files, undertakings, projects and amounts are illustrative. Amounts in euros. Working-day periods
are computed without public holidays unless stated (Member States' holidays vary).
-/

namespace EuLaw.Competition.AidEnablingTests

open EuLaw.Time EuLaw.Competition.AidEnabling

/-! ## Entry into force and evaluation reports -/

-- 2015/1588, published 24 September 2015, in force on 14 October 2015.
#guard twentiethDay ⟨2015, 9, 24⟩ == ⟨2015, 10, 14⟩
-- 2022/2586, published 30 December 2022, in force on 19 January 2023.
#guard twentiethDay ⟨2022, 12, 30⟩ == ⟨2023, 1, 19⟩
-- Evaluation reports every five years: 2020, 2025, 2030 (2015/1588); 2028 (2022/2586).
#guard (List.range' 1 3).map (evaluationYear ⟨2015, 10, 14⟩) == [2020, 2025, 2030]
#guard evaluationYear ⟨2023, 1, 19⟩ 1 == 2028
-- Annual reports 2023 to 2025 present; a missing 2024 report breaks the yearly cycle.
#guard annualReportsOk [2023, 2024, 2025] 2023 2025
#guard !annualReportsOk [2023, 2025] 2023 2025

/-! ## Scope of the empowerments -/

#guard (HorizontalCategory.etcProjects).addedBy2018
#guard !(HorizontalCategory.broadband).addedBy2018
-- Rail freight coordination aid: within 2022/2586.
#guard (TransportMeasure.mk .coordination .rail false).withinPower
-- PSO compensation for regional passenger trains: covered by 1370/2007, outside.
#guard !(TransportMeasure.mk .publicService .rail true).withinPower
-- Freight PSO by inland waterway: within the power (2026/562 nevertheless excludes it).
#guard (TransportMeasure.mk .publicService .inlandWaterway false).withinPower
-- Aid to a road haulier: outside.
#guard !(TransportMeasure.mk .coordination .road false).withinPower
#guard deMinimisPower .horizontal && !deMinimisPower .transport

/-! ## Adoption procedure (illustrative files) -/

/-- A horizontal regulation: draft and first notification 2 June 2025, comments until
    2 July 2025, first meeting 2 September 2025, final notification 1 October 2025, final
    meeting 1 December 2025, adoption 10 December 2025. -/
def horizontalFile (urgent : Bool) (firstMeeting : Date) : Adoption :=
  { basis := .horizontal, draftPublished := ⟨2025, 6, 2⟩, commentDeadline := ⟨2025, 7, 2⟩,
    websitePublished := ⟨2025, 6, 2⟩, firstNotice := ⟨2025, 6, 2⟩, firstMeeting := firstMeeting,
    finalNotice := ⟨2025, 10, 1⟩, finalMeeting := ⟨2025, 12, 1⟩, adopted := ⟨2025, 12, 10⟩,
    urgentOrExtension := urgent }

#guard (horizontalFile false ⟨2025, 9, 2⟩).valid
-- A first meeting on 1 August 2025 is too early, urgency or not (Art. 8(2) 2015/1588).
#guard !(horizontalFile false ⟨2025, 8, 1⟩).valid
#guard !(horizontalFile true ⟨2025, 8, 1⟩).valid
-- The same file under 2022/2586 with urgency: the first meeting may be brought forward.
#guard ({ horizontalFile true ⟨2025, 8, 1⟩ with basis := .transport } : Adoption).valid
-- ... but the draft must be on the website on the day it is published (Art. 4).
#guard !({ horizontalFile true ⟨2025, 8, 1⟩ with
  basis := .transport, websitePublished := ⟨2025, 6, 9⟩ } : Adoption).valid
-- A comment period of three weeks is too short.
#guard !({ horizontalFile false ⟨2025, 9, 2⟩ with commentDeadline := ⟨2025, 6, 23⟩ } : Adoption).valid

/-! ## Regulations in force -/

#guard coveringOn ⟨2026, 12, 10⟩ == ["32014R0651", "32022R2472", "32022R2473", "32023R2831",
  "32023R2832", "32013R1408", "32014R0717", "32026R0562"]
-- After 31 December 2026 the GBER covers existing schemes until 30 June 2027 only.
#guard (coveringOn ⟨2027, 6, 30⟩).contains "32014R0651"
#guard !(coveringOn ⟨2027, 7, 1⟩).contains "32014R0651"
-- Before 30 March 2026 the land transport block exemption did not apply.
#guard !(coveringOn ⟨2026, 3, 29⟩).contains "32026R0562"

/-! ## SME and SMC definitions -/

-- 45 staff, EUR 12m turnover, EUR 9m balance sheet: small (balance sheet below EUR 10m).
#guard size 45 12000000 9000000 false == .small
-- 200 staff, EUR 60m turnover, EUR 40m balance sheet: medium.
#guard size 200 60000000 40000000 false == .medium
-- 200 staff, EUR 60m turnover, EUR 45m balance sheet: large (both financial ceilings exceeded).
#guard size 200 60000000 45000000 false == .large
-- A municipal company with 8 staff: not an SME (Annex I Art. 3(4)).
#guard size 8 500000 500000 true == .large
-- A rail freight operator with 600 staff and EUR 140m turnover: small mid-cap.
#guard isSmc 600 140000000 200000000 false
#guard !isSmc 800 140000000 100000000 false

/-! ## GBER thresholds and intensities -/

-- Regional aid of EUR 25m for a EUR 200m investment in a 30 % region: above EUR 24.75m.
#guard !withinThreshold (.regional 30) false false 200000000 25000000
#guard withinThreshold (.regional 30) false false 200000000 24750000
-- The same aid for a EUR 100m investment is not caught by Art. 4(1)(a).
#guard withinThreshold (.regional 30) false false 100000000 25000000
-- Experimental development, Eureka project with repayable advances: EUR 75m.
#guard gberThreshold true true .experimentalDevelopment == some 75000000
-- R&D intensities: small enterprise, industrial research, effective collaboration: 85 capped
-- at 80; medium enterprise, experimental development, 107(3)(c) region: 40; large, experimental
-- development: 25; feasibility study by a small enterprise: 70.
#guard rdIntensity .industrial .small .collaboration == 80
#guard rdIntensity .experimental .medium .assistedC == 40
#guard rdIntensity .experimental .large .none == 25
#guard rdIntensity .feasibility .small .none == 70
-- SME investment aid of EUR 180 000 for EUR 1m of costs: fine for a small, not a medium firm.
#guard withinIntensity 180000 1000000 (smeInvestmentIntensity .small)
#guard !withinIntensity 180000 1000000 (smeInvestmentIntensity .medium)
-- Large schemes and publication.
#guard gberLargeScheme 160000000 false && !gberLargeScheme 160000000 true
#guard gberSchemeCoverEnd ⟨2025, 3, 1⟩ true none == ⟨2025, 9, 1⟩
#guard gberSchemeCoverEnd ⟨2025, 3, 1⟩ false none == ⟨2027, 6, 30⟩
#guard gberMustPublish 120000 false false && !gberMustPublish 120000 true false
#guard gberMustPublish 12000 false true

/-! ## De minimis 2023/2831 -/

-- A EUR 1m loan over 5 years, 60 % collateral: gross grant equivalent EUR 200 000.
#guard loanGge 1000000 5 60 == some 200000
-- The full EUR 1.5m over 5 years uses the whole EUR 300 000 ceiling.
#guard loanGge 1500000 5 60 == some 300000
-- EUR 1m over 8 years exceeds the 10-year amount: reference rate method needed.
#guard loanGge 1000000 8 60 == none
-- Collateral of 40 %: outside the safe harbour.
#guard loanGge 500000 5 40 == none
-- A guarantee of EUR 1.5m on a EUR 2m loan (75 %), 5 years: EUR 200 000.
#guard guaranteeGge 1500000 2000000 5 == some 200000
-- A 90 % guarantee is outside.
#guard guaranteeGge 1800000 2000000 5 == none
-- Financial intermediary with 300 loans of EUR 100 000 (EUR 30m): transparent.
#guard intermediaryOk (List.replicate 300 100000)
#guard !intermediaryOk (100001 :: List.replicate 299 100000)
-- EUR 280 000 general and EUR 30 000 agricultural de minimis: above the joint ceiling.
#guard !jointCeilingOk 280000 30000 0
#guard jointCeilingOk 250000 50000 0
-- Register: grant on Monday 7 December 2026, 20 working days (no holidays): 4 January 2027.
#guard Date.ofDays (registerDeadline [] ⟨2026, 12, 7⟩) == ⟨2027, 1, 4⟩
#guard recordsUntil ⟨2026, 12, 7⟩ == ⟨2036, 12, 7⟩
#guard quarterReportDeadline ⟨2026, 12, 31⟩ == ⟨2027, 1, 10⟩
#guard aggregatedDataDue 2026 == some ⟨2027, 6, 30⟩ && aggregatedDataDue 2025 == none
#guard !DmSector.agriPrimary.inScope && DmSector.other.inScope

/-! ## Land transport block exemption 2026/562 -/

/-- Chapter I conditions met. -/
def clean : LtGeneral := ⟨false, false, false, false, false, true, true⟩

-- Ad hoc aid of EUR 12m for a trimodal inland port terminal: above the EUR 10m threshold.
#guard !(LtAid.mk .terminal true 12000000 clean true).exempted
-- The same amount under a scheme: within EUR 30m.
#guard (LtAid.mk .terminal false 12000000 clean true).exempted
-- Ad hoc aid for a private siding: never exempted.
#guard !(LtAid.mk .privateSiding true 1000000 clean true).exempted
-- A beneficiary subject to an outstanding recovery order (Deggendorf).
#guard !(LtAid.mk .facility false 1000000 { clean with recoveryOrder := true } true).exempted
-- No application before work started: no incentive effect.
#guard !(LtAid.mk .modernisation false 1000000 { clean with incentive := false } true).exempted

-- Facility on the TEN-T: EUR 8m aid, EUR 20m costs (40 %), funding gap EUR 6m: the gap binds.
#guard !facilityAidOk 8000000 20000000 6000000 true
#guard facilityAidOk 8000000 20000000 9000000 true
-- EUR 4.5m on EUR 9m costs off the TEN-T: 50 %, no gap needed.
#guard facilityAidOk 4500000 9000000 0 false
#guard !facilityAidOk 4600000 9000000 0 false
-- Private siding: EUR 2m on EUR 4m.
#guard sidingAidOk 2000000 4000000 0
#guard smallUpgrade 900000 10000000 5 && !smallUpgrade 900000 10000000 4
#guard adHocDemandOk 500000 200000 250000 && !adHocDemandOk 400000 200000 250000

-- External costs: 2 cents per tonne-km saved on 50 million tonne-km: EUR 1m eligible; EUR 600 000
-- aid is the maximum.
#guard externalCostsEligible 2 50000000 == 1000000
#guard externalCostsOk 600000 2 50000000 && !externalCostsOk 600001 2 50000000

-- New connection: losses EUR 1m in each year; aid 800 000, 700 000, 600 000, 500 000, 400 000.
#guard connectionAidOk [(1, 800000, 1000000), (2, 700000, 1000000), (3, 600000, 1000000),
  (4, 500000, 1000000), (5, 400000, 1000000)]
#guard !connectionAidOk [(1, 800000, 1000000), (2, 800000, 1000000)]
#guard !connectionAidOk [(6, 1, 1000000)]
-- Terminals last connected on 1 January 2024: a service starting 1 June 2026 is not new; one
-- starting 1 January 2027 is.
#guard !newConnection (some ⟨2024, 1, 1⟩) ⟨2026, 6, 1⟩
#guard newConnection (some ⟨2024, 1, 1⟩) ⟨2027, 1, 1⟩

-- Vehicle guarantees: a rail undertaking licensed 1 May 2010, aid on 1 June 2026: new entrant.
#guard newEntrant ⟨2010, 5, 1⟩ ⟨2026, 6, 1⟩ false
#guard !newEntrant ⟨2005, 5, 1⟩ ⟨2026, 6, 1⟩ false
#guard !newEntrant ⟨2010, 5, 1⟩ ⟨2026, 6, 1⟩ true
/-- EUR 10m locomotive, EUR 8m loan, 80 % guaranteed for 12 years at 60 basis points. -/
def loco : VehicleGuarantee := ⟨true, true, 8000000, 10000000, 6400000, 12, 60, true⟩
#guard loco.ok
#guard !({ loco with years := 16 } : VehicleGuarantee).ok
#guard !({ loco with feeBp := 40 } : VehicleGuarantee).ok
#guard ({ loco with feeBp := 40, highRating := false } : VehicleGuarantee).ok
#guard !({ loco with guaranteed := 6500000 } : VehicleGuarantee).ok

-- Interoperability: DAC retrofit at 90 %, GSM-R stand-alone at 50 % until end 2031.
#guard withinIntensity 900000 1000000 (interopIntensity .ertmsOrDac)
#guard !withinIntensity 600000 1000000 (interopIntensity .gsmR)
#guard interopCostEligible .gsmR ⟨2031, 12, 31⟩
#guard finalisedInTime ⟨2028, 6, 30⟩ (some ⟨2029, 6, 30⟩)
#guard !finalisedInTime ⟨2028, 7, 1⟩ (some ⟨2029, 6, 30⟩)
#guard withinIntensity 40000 100000 (iluIntensity false) && !withinIntensity 40000 100000 (iluIntensity true)

-- Cumulation: EUR 400 000 under Art. 17 (30 %) plus EUR 100 000 de minimis on EUR 1.5m costs.
#guard ltCumulationOk [400000, 50000] 1500000 30
#guard !ltCumulationOk [400000, 100000] 1500000 30

-- Evaluation: EUR 200m a year for five years.
#guard ltNeedsEvaluation 200000000 1000000000 60
#guard !ltNeedsEvaluation 100000000 300000000 60
#guard !ltNeedsEvaluation 200000000 600000000 36
#guard ltSchemeCovered ⟨2026, 6, 1⟩ true none ⟨2026, 12, 1⟩
#guard ltSchemeCovered ⟨2026, 6, 1⟩ true (some ⟨2030, 12, 31⟩) ⟨2028, 1, 1⟩
#guard !ltSchemeCovered ⟨2026, 6, 1⟩ false none ⟨2035, 7, 1⟩
#guard finalReportInTime ⟨2030, 3, 31⟩ ⟨2030, 12, 31⟩ && !finalReportInTime ⟨2030, 4, 1⟩ ⟨2030, 12, 31⟩
-- Publication of an award of EUR 250 000 granted 15 May 2026: by 15 November 2026.
#guard ltMustPublish 250000 && ltPublicationDeadline ⟨2026, 5, 15⟩ none == ⟨2026, 11, 15⟩
#guard ltRecordsUntil ⟨2026, 5, 15⟩ == ⟨2036, 5, 15⟩
-- Summary of a scheme entering into force on Wednesday 1 July 2026: 20 working days, 29 July.
#guard Date.ofDays (summaryDeadline [] ⟨2026, 7, 1⟩) == ⟨2026, 7, 29⟩
#guard evaluationPlanDeadline [] ⟨2026, 7, 1⟩ == summaryDeadline [] ⟨2026, 7, 1⟩

-- 2015/1588 Art. 3: summaries, records and reports for 2024 and 2025.
#guard ({ summariesForwarded := true, recordsCompiled := true, commissionRequested := false, requestedInformationSupplied := false, reportedYears := [2024, 2025] } : TransparencyRecord).compliant 2024 2025
#guard !({ summariesForwarded := true, recordsCompiled := true, commissionRequested := false, requestedInformationSupplied := false, reportedYears := [2024] } : TransparencyRecord).compliant 2024 2025
-- Art. 7: chaired by the Commission, all Member States represented.
#guard ({ members := ["AT", "BE"], chairFromCommission := true } : AdvisoryCommittee).wellComposed ["AT", "BE"]
-- Art. 9.
#guard referenceTo "31998R0994" == "32015R1588" && referenceTo "32013R1407" == "32013R1407"

end EuLaw.Competition.AidEnablingTests
