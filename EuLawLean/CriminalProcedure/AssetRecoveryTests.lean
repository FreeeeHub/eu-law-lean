import EuLawLean.CriminalProcedure.AssetRecovery

/-!
# Tests for Directive (EU) 2024/1260 (Asset Recovery and Confiscation Directive)

Worked cases for `AssetRecovery.lean`. The cases are invented and typical of the Directive:
the key dates from publication on 2.5.2024 to the evaluation report on 24.11.2031, the ARO
response clocks of Art. 10 (8 hours, 72 hours, 168 hours, and their extensions), the
seven-working-day limit on ARO immediate action (Art. 11(3)), the four-year imprisonment
threshold of Arts. 14(3) and 16(4), bona fide third-party protection under Art. 13(2), and the
cap of two contact points of Art. 32(2).
-/

namespace EuLaw.CriminalProcedure.AssetRecoveryTests

open EuLaw.Time
open EuLaw.CriminalProcedure.AssetRecovery

/-! ## Key dates (Arts. 25, 28, 32 to 34 and 37) -/

-- Publication in OJ L, 2024/1260, 2.5.2024; Art. 37: in force on the twentieth day, 22.5.2024.
#guard publication == ⟨2024, 5, 2⟩
#guard entryIntoForce == ⟨2024, 5, 22⟩
example : entryIntoForce = ⟨2024, 5, 22⟩ := entryIntoForce_eq
-- Art. 33(1): transposition by 23.11.2026.
#guard transpositionDeadline == ⟨2026, 11, 23⟩
-- Art. 25(1) and Art. 32(3) and (4): strategy and contact points by 24.5.2027.
#guard strategyAndContactDeadline == ⟨2027, 5, 24⟩
-- Art. 34(1) and 34(2): implementation report 24.11.2028, evaluation report 24.11.2031.
#guard implementationReport == ⟨2028, 11, 24⟩
#guard evaluationReport == ⟨2031, 11, 24⟩
-- Art. 28: statistics by 31 December of the following year.
#guard statisticsDeadline 2025 == ⟨2025, 12, 31⟩
#guard statisticsDeadline 2032 == ⟨2032, 12, 31⟩
-- The whole chronology of Arts. 25, 28, 32 to 34 and 37.
example := dates_chronological
example : publication < entryIntoForce := by decide
example : entryIntoForce < transpositionDeadline := by decide
example : transpositionDeadline < strategyAndContactDeadline := by decide
example : strategyAndContactDeadline < implementationReport := by decide
example : implementationReport < evaluationReport := by decide

/-! ## Subject matter, scope and definitions (Arts. 1 to 3) -/

-- Art. 1: the four subject-matter measures.
#guard subjectMatter.length == 4
example (m : Measure) : m ∈ subjectMatter := subjectMatter_complete m
-- Art. 2(1)(a) to (p): the 16 listed instruments.
#guard listedInstruments.length == 16
example (i : ListedInstrument) : i ∈ listedInstruments := listedInstruments_complete i
-- Art. 2(2) and 2(3): criminal organisation and other Union acts extend the scope.
#guard extendedScope true false
#guard extendedScope false true
#guard !extendedScope false false
-- Art. 2(4): Chapter II applies from a maximum of one year.
#guard !chapterTwoApplies 0
#guard chapterTwoApplies 1
example := chapterTwo_boundary
-- Art. 3: the ten definitions.
#guard definitions.length == 10
example (d : Definition) : d ∈ definitions := definitions_complete d

/-! ## AROs, registers and requests (Arts. 5 to 9) -/

#guard minAroPerMemberState == 1
#guard minAmoPerMemberState == 1
example (t : AroTask) : t ∈ aroTasks := aroTasks_complete t
#guard aroTasks.length == 3
example (r : DirectRegister) : r ∈ directRegisters := directRegisters_complete r
#guard directRegisters.length == 6
example (s : SwiftInfo) : s ∈ swiftInfo := swiftInfo_complete s
#guard swiftInfo.length == 11
example (e : RequestElement) : e ∈ requestElements := requestElements_complete e
#guard requestElements.length == 8
-- Art. 9(6): refusal needs a ground; Art. 9(5): SIENA.
#guard !aroRefusalAllowed []
#guard aroRefusalAllowed [.nationalSecurityInterests]
#guard aroRefusalAllowed [.ongoingInvestigationOrSafety]
#guard aroRefusalAllowed [.disproportionateOrIrrelevant]
#guard sienaChannel

/-! ## ARO time limits (Arts. 9 and 10) -/

-- Art. 10(1): 8 hours (urgent, direct), 72 hours (urgent, not direct), 168 hours (non-urgent).
#guard aroResponseHours true true == 8
#guard aroResponseHours true false == 72
#guard aroResponseHours false true == 168
#guard aroResponseHours false false == 168
-- Art. 10(1): strict ordering 8 < 72 < 168.
example := aroClocks_ordered
example : aroResponseHours true true < aroResponseHours true false := by decide
example : aroResponseHours true false < aroResponseHours false false := by decide
example (d : Bool) : aroResponseHours true d < aroResponseHours false d :=
  aro_urgency_shortens d
example := aro_direct_shortens_urgent_only
-- Art. 10(2): extensions: 80, 144 and 336 hours.
#guard aroExtendedHours true true == 80
#guard aroExtendedHours true false == 144
#guard aroExtendedHours false true == 336
#guard aroExtendedHours false false == 336
example := aro_extended_ordered
example (u d : Bool) : aroResponseHours u d ≤ aroExtendedHours u d := aro_delay_extends u d
-- Art. 10(3): the clock runs from receipt.
#guard aroResponseInTime true true 8
#guard !aroResponseInTime true true 9
#guard aroResponseInTime false false 168
#guard !aroResponseInTime false false 169

/-! ## Freezing and confiscation (Arts. 11 to 18) -/

-- Art. 11(3): ARO immediate action valid for at most seven working days.
#guard aroImmediateActionValid 0
#guard aroImmediateActionValid 7
#guard !aroImmediateActionValid 8
example := aro_immediate_action_boundary
-- Art. 11(4): competent authority and reasons.
#guard freezingOrderCompliant true true
#guard !freezingOrderCompliant false true
#guard !freezingOrderCompliant true false
-- Art. 12(1): final conviction required.
#guard standardConfiscationAvailable true
#guard !standardConfiscationAvailable false

-- Art. 13: third-party confiscation.
def bonaFideBuyer : ThirdPartyAcquisition :=
  { transferredBySuspectedOrAccused := true, knewOrOughtToHaveKnownAvoidance := false,
    freeOfChargeOrDisproportionate := false, closelyRelatedStillControlled := false,
    bonaFide := true }
def knowingTransferee : ThirdPartyAcquisition :=
  { transferredBySuspectedOrAccused := true, knewOrOughtToHaveKnownAvoidance := true,
    freeOfChargeOrDisproportionate := true, closelyRelatedStillControlled := false,
    bonaFide := false }
-- Art. 13(2): a bona fide third party is protected, even one who ought to have known.
#guard !thirdPartyConfiscationAllowed bonaFideBuyer
example : thirdPartyConfiscationAllowed bonaFideBuyer = false :=
  bona_fide_third_party_protected bonaFideBuyer rfl
-- Art. 13(1): good faith without knowledge blocks confiscation.
example : thirdPartyConfiscationAllowed bonaFideBuyer = false :=
  good_faith_without_knowledge_blocks bonaFideBuyer rfl
-- Art. 13(1): a knowing, non-bona fide transferee can be confiscated from.
#guard thirdPartyConfiscationAllowed knowingTransferee
example : thirdPartyConfiscationAllowed knowingTransferee = true :=
  knowing_non_bona_fide_confiscation knowingTransferee rfl rfl rfl

-- Arts. 14(3) and 16(4): the four-year threshold.
#guard !offenceMeetsThreshold 0
#guard !offenceMeetsThreshold 3
#guard offenceMeetsThreshold 4
#guard offenceMeetsThreshold 10
example := threshold_boundary
example : offenceMeetsThreshold 4 = true := by decide
example {a b : Nat} (h : a ≤ b) (hq : offenceMeetsThreshold a = true) :
    offenceMeetsThreshold b = true := threshold_mono h hq
-- Art. 14: extended confiscation needs economic benefit, court satisfaction and the threshold.
#guard !extendedConfiscationAvailable 0 1 4
#guard !extendedConfiscationAvailable 1 0 4
#guard !extendedConfiscationAvailable 1 1 3
#guard extendedConfiscationAvailable 1 1 4

-- Art. 15: non-conviction-based confiscation.
#guard limitationPeriodBelow15 14
#guard !limitationPeriodBelow15 15
example := limitation_boundary
#guard ncbConfiscationAvailable .illness 20 true
#guard ncbConfiscationAvailable .absconding 20 true
#guard ncbConfiscationAvailable .death 20 true
#guard ncbConfiscationAvailable .limitationPeriodExpired 14 true
#guard !ncbConfiscationAvailable .limitationPeriodExpired 15 true
#guard !ncbConfiscationAvailable .illness 20 false
example := ncb_limitation_ground_needs_below_15 true

-- Art. 16: unexplained wealth.
example (w : WealthIndicator) : w ∈ wealthIndicators := wealthIndicators_complete w
def fullWealthCase : UnexplainedWealthCase :=
  { withinCriminalOrganisation := true, substantialEconomicBenefit := true,
    courtSatisfiedDerivedFromCrime := true, maxImprisonmentYears := 4,
    previouslyFrozen := true }
def lowSentenceWealthCase : UnexplainedWealthCase :=
  { withinCriminalOrganisation := true, substantialEconomicBenefit := true,
    courtSatisfiedDerivedFromCrime := true, maxImprisonmentYears := 3,
    previouslyFrozen := true }
#guard unexplainedWealthConfiscationAvailable fullWealthCase
#guard !unexplainedWealthConfiscationAvailable lowSentenceWealthCase
example : unexplainedWealthConfiscationAvailable fullWealthCase = true := by decide
example : unexplainedWealthConfiscationAvailable lowSentenceWealthCase = false :=
  unexplained_wealth_blocked_below_4_years lowSentenceWealthCase rfl
example (c : UnexplainedWealthCase) (h : unexplainedWealthConfiscationAvailable c = true) :
    c.withinCriminalOrganisation = true ∧ c.substantialEconomicBenefit = true ∧
    c.courtSatisfiedDerivedFromCrime = true ∧
    offenceMeetsThreshold c.maxImprisonmentYears = true :=
  unexplained_wealth_needs_all_conditions c h

-- Art. 18: victim compensation.
#guard victimCompensationProtected true false
#guard victimCompensationProtected false true
#guard !victimCompensationProtected false false

/-! ## Management (Arts. 19 to 22) -/

example (s : SaleGround) : s ∈ saleGrounds := saleGrounds_complete s
#guard saleGrounds.length == 3
example (t : AmoTask) : t ∈ amoTasks := amoTasks_complete t
#guard interlocutorySaleCompliant true true true
#guard !interlocutorySaleCompliant true true false

/-! ## Safeguards (Arts. 23 and 24) -/

#guard communicationCompliant true true false
#guard rightOfAccessToLawyer
#guard challengeRightsAvailable true true true true
#guard !challengeRightsAvailable true true false true

/-! ## Strategy, registers and statistics (Arts. 25 to 28) -/

-- Art. 25(1): updates at intervals of no longer than five years.
#guard strategyUpdateIntervalValid 5
#guard !strategyUpdateIntervalValid 6
example := strategy_update_boundary
-- Art. 25(3): communication within three months of adoption.
#guard strategyCommunicationDeadline ⟨2027, 5, 24⟩ == ⟨2027, 8, 24⟩
example : strategyCommunicationDeadline ⟨2027, 5, 24⟩ = ⟨2027, 8, 24⟩ :=
  strategy_communication_deadline_eq
example (e : StrategyElement) : e ∈ strategyElements := strategyElements_complete e
#guard strategyElements.length == 7
example (r : RegisterEntry) : r ∈ registerEntries := registerEntries_complete r
#guard registerEntries.length == 4
example (s : StatItem) : s ∈ statItems := statItems_complete s
#guard statItems.length == 11

/-! ## Cooperation and final provisions (Arts. 29 to 38) -/

#guard cooperationNetworkEstablished
#guard unionBodyCooperation true true true
#guard !unionBodyCooperation true false true
#guard thirdCountryCooperation true true
#guard !thirdCountryCooperation true false
-- Art. 32(2): at most two ARO and two AMO contact points.
#guard aroContactPointCap == 2
#guard amoContactPointCap == 2
#guard withinContactPointCap aroContactPointCap 0
#guard withinContactPointCap aroContactPointCap 2
#guard !withinContactPointCap aroContactPointCap 3
#guard withinContactPointCap amoContactPointCap 2
#guard !withinContactPointCap amoContactPointCap 3
example := contact_point_cap_boundary
example {cap a b : Nat} (h : a ≤ b) (hw : withinContactPointCap cap b = true) :
    withinContactPointCap cap a = true := contact_point_cap_mono h hw
-- Art. 35 and Art. 36: relation with Directive (EU) 2019/1153 and the replaced instruments.
#guard withoutPrejudiceTo2019_1153
example (r : ReplacedInstrument) : r ∈ replacedInstruments := replacedInstruments_complete r
#guard replacedInstruments.length == 5
-- Art. 38: addressed to the Member States.
#guard addressedToMemberStates

end EuLaw.CriminalProcedure.AssetRecoveryTests
