import EuLawLean.Economy.Assistance

/-!
# Union financial assistance: tests

Worked cases for `Assistance.lean` (Regulations 907/73, 332/2002, 407/2010, 2021/241 and
2025/535). Figures checked against the CELLAR texts; dates against the calendar.
-/

namespace EuLaw.Economy.AssistanceTests

open EuLaw.Time EuLaw.Economy.Assistance
open EuLaw.Institutions (MemberState)

/-! ## TARGET2 business days -/

-- Due Thursday 31 December 2026: 25 December is closed, so seven business days back is
-- Monday 21 December (Reg. 332/2002 Art. 7(5)).
#guard BoP.transferDay target2Holidays2026 ⟨2026, 12, 31⟩ == ⟨2026, 12, 21⟩
-- Fourteen business days (Reg. 407/2010 Art. 8(2)): 10 December 2026.
#guard EFSM.transferDay target2Holidays2026 ⟨2026, 12, 31⟩ == ⟨2026, 12, 10⟩
-- Twenty business days (Reg. 2021/241 Art. 15(5)): 2 December 2026.
#guard RRF.loanTransferDay target2Holidays2026 ⟨2026, 12, 31⟩ == ⟨2026, 12, 2⟩
-- Easter: due Friday 10 April 2026, Good Friday and Easter Monday closed: Monday 30 March.
#guard BoP.transferDay target2Holidays2026 ⟨2026, 4, 10⟩ == ⟨2026, 3, 30⟩

/-! ## Regulation 907/73 (EMCF) -/

#guard EMCF.exists_ ⟨1979, 3, 13⟩
#guard !EMCF.exists_ ⟨1994, 1, 1⟩
#guard !EMCF.exists_ ⟨1973, 4, 5⟩
#guard EMCF.votes true .centralBankGovernor && !EMCF.votes true .luxembourgAuthority
#guard EMCF.votes false .luxembourgAuthority && !EMCF.votes false .commission

-- All Member States devalue within three days, by 2 %, 3 % and 5 %: the unit of account follows
-- by the smallest change, 2 %.
#guard EMCF.automaticChange true
    [⟨.down, 20000, 100⟩, ⟨.down, 30000, 101⟩, ⟨.down, 50000, 103⟩] = some (.down, 20000)
-- A change announced on the fourth day is not simultaneous: no automatic change.
#guard EMCF.automaticChange true [⟨.down, 20000, 100⟩, ⟨.down, 30000, 104⟩] = none
-- Opposite directions: no automatic change.
#guard EMCF.automaticChange true [⟨.down, 20000, 100⟩, ⟨.up, 20000, 100⟩] = none

/-! ## Regulation 332/2002 (balance of payments) -/

#guard BoP.ceilingOn ⟨2002, 2, 23⟩ == 0
#guard BoP.ceilingOn ⟨2008, 11, 4⟩ == 12000000000
#guard BoP.ceilingOn ⟨2009, 3, 1⟩ == 25000000000
#guard BoP.ceilingOn ⟨2009, 5, 28⟩ == 50000000000

-- Non-euro Member States in 2026 may benefit; euro-area ones (now including Bulgaria) may not.
#guard BoP.eligible2026 .hungary && BoP.eligible2026 .denmark && BoP.eligible2026 .romania
#guard !BoP.eligible2026 .bulgaria && !BoP.eligible2026 .croatia && !BoP.eligible2026 .germany
#guard (EuLaw.Institutions.allStates.filter BoP.eligible2026).length == 6

-- Late 2008: a EUR 6.5 billion loan with EUR 7 billion outstanding fits only after the
-- 2009 raise.
#guard !BoP.mayGrant ⟨2008, 12, 1⟩ true true 7000000000 ⟨6500000000, 60, 5, true⟩
#guard BoP.mayGrant ⟨2009, 1, 15⟩ true true 7000000000 ⟨6500000000, 60, 5, true⟩
-- No MoU, no loan.
#guard !BoP.mayGrant ⟨2026, 12, 10⟩ true true 0 ⟨1000000000, 60, 5, false⟩

#guard BoP.initiativeValid .memberState false && !BoP.initiativeValid .commission false
#guard !BoP.mayCallExternal false true false && BoP.mayCallExternal false true true
#guard BoP.refinancingAllowed 84 72 5000000000 5000000000
#guard !BoP.refinancingAllowed 84 96 5000000000 4000000000

/-! ## Regulation 407/2010 (EFSM) -/

#guard EFSM.firstReportDeadline == ⟨2010, 11, 13⟩
#guard EFSM.reexaminationDue ⟨2011, 5, 31⟩ == ⟨2011, 11, 30⟩
#guard EFSM.release .creditLine false true == false && EFSM.release .loan false true

-- Ireland 2010 (before the 2015 amendment): no compensation arrangement needed.
#guard EFSM.mayDisburse ⟨2011, 1, 12⟩ true true true true false 100000000000 0
    ⟨.loan, 22500000000, true, true, true⟩
-- Greece bridge loan, July 2015: needs the Art. 3(2a) arrangement.
#guard !EFSM.mayDisburse ⟨2015, 8, 10⟩ true true true true false 100000000000 0
    ⟨.loan, 7160000000, true, true, true⟩
#guard EFSM.mayDisburse ⟨2015, 8, 10⟩ true true true true true 100000000000 0
    ⟨.loan, 7160000000, true, true, true⟩
-- A non-euro beneficiary needs no compensation arrangement.
#guard EFSM.compensationOk false false

/-! ## Regulation 2021/241 (RRF) -/

#guard RRF.phase ⟨2021, 2, 18⟩ == .notInForce
#guard RRF.phase ⟨2026, 8, 31⟩ == .implementation
#guard RRF.phase ⟨2026, 9, 1⟩ == .paymentsOnly
#guard RRF.phase ⟨2027, 1, 1⟩ == .closure

#guard RRF.measureEligible false ⟨2020, 2, 1⟩ && !RRF.measureEligible false ⟨2020, 1, 31⟩
#guard !RRF.measureEligible true ⟨2021, 6, 1⟩ && RRF.measureEligible true ⟨2022, 2, 1⟩

-- Annex IV rows.
#guard (RRF.annexIV .spain).total == 69528050
#guard (RRF.annexIV .italy).total == 68895833
#guard (RRF.annexIV .luxembourg).total == 93526
#guard (RRF.annexIVa .poland).2 == 2760000 && (RRF.annexIVa .malta).2 == 30000

-- Annex V ratings: all A; one B among others with more As; a C; a B on a key criterion.
#guard RRF.satisfactory ⟨[.A, .A, .A, .A], [.A, .A, .A, .A, .A, .A, .A]⟩
#guard RRF.satisfactory ⟨[.A, .A, .A, .A], [.A, .B, .A, .A, .A, .A, .A]⟩
#guard !RRF.satisfactory ⟨[.A, .A, .A, .A], [.A, .A, .C, .A, .A, .A, .A]⟩
#guard !RRF.satisfactory ⟨[.A, .B, .A, .A], [.A, .A, .A, .A, .A, .A, .A]⟩
-- Majority of Bs over As among the other criteria, no C: not satisfactory.
#guard !RRF.satisfactory ⟨[.A, .A, .A, .A], [.B, .B, .A, .B, .A, .B, .A]⟩
-- Equal numbers of Bs and As: no majority, satisfactory.
#guard RRF.satisfactory ⟨[.A, .A, .A, .A], [.B, .B, .A, .A]⟩

-- Art. 20(4): costs EUR 80 bn against a maximum of EUR 69.5 bn: the maximum.
#guard RRF.contribution true 80000000000 69528050000 == 69528050000
#guard RRF.contribution true 60000000000 69528050000 == 60000000000
#guard RRF.contribution false 80000000000 69528050000 == 0

-- Climate 35 % with a 2 % bonus from accompanying reforms: 37 %, compliant; with 33 %, never.
#guard RRF.climateOk 35 2 100
#guard !RRF.climateOk 33 10 100
#guard RRF.digitalOk 20 100 && !RRF.digitalOk 19 100
#guard RRF.dnshDerogationOk 30 100 && !RRF.dnshDerogationOk 31 100
#guard RRF.investEUOk 4 6 100 && !RRF.investEUOk 5 0 100
#guard RRF.preFinancingOk 13 100 && !RRF.preFinancingOk 14 100
#guard RRF.repowerPreFinancingOk [10, 10] 100 false
#guard !RRF.repowerPreFinancingOk [10, 5, 5] 100 false
#guard !RRF.repowerPreFinancingOk [1500000000] 10000000000 true

-- Loans: plan costs 30 bn, contribution 20 bn, GNI 100 bn: cap min(10 bn, 6.8 bn) = 6.8 bn;
-- exceptional circumstances: 10 bn.
#guard RRF.loanCap 30000000000 20000000000 0 100000000000 false == 6800000000
#guard RRF.loanCap 30000000000 20000000000 0 100000000000 true == 10000000000
#guard RRF.loanTimely ⟨2023, 8, 31⟩ ⟨2023, 12, 8⟩ && !RRF.loanTimely ⟨2023, 9, 1⟩ ⟨2023, 12, 8⟩

-- Art. 10(5): commitments EUR 1 bn, GDP EUR 200 bn: cap 250 million (25 % < 0.25 % of GDP).
#guard RRF.suspensionCap .insufficientCAP true 1000000000 200000000000 = some 250000000
#guard RRF.suspensionCap .excessiveDeficit false 1000000000 200000000000 = none
#guard RRF.proposalMandatory .excessiveDeficit false
#guard !RRF.proposalMandatory .excessiveDeficit true && !RRF.proposalMandatory .insufficientCAP false
#guard RRF.suspensionEffective ⟨2024, 10, 3⟩ == ⟨2025, 1, 1⟩

-- Art. 24: deadlines.
#guard RRF.assessmentDeadline ⟨2026, 9, 30⟩ == ⟨2026, 11, 30⟩
#guard RRF.reductionDate ⟨2026, 3, 31⟩ == ⟨2026, 9, 30⟩
#guard RRF.terminationDate ⟨2021, 7, 13⟩ == ⟨2023, 1, 13⟩
#guard RRF.reducedInstalment 1000 1 4 == 750
#guard RRF.payable ⟨2026, 8, 31⟩ ⟨2026, 12, 18⟩ true
#guard !RRF.payable ⟨2026, 9, 1⟩ ⟨2026, 12, 18⟩ true
#guard RRF.planWindow 2021 == (⟨2020, 10, 15⟩, ⟨2021, 4, 30⟩)

/-! ## Regulation 2025/535 (Moldova) -/

#guard Moldova.technicalOk 5200000 && !Moldova.technicalOk 5200001
#guard Moldova.nipShareOk 250 1000 && !Moldova.nipShareOk 249 1000
#guard Moldova.climateOk 37 100 && !Moldova.climateOk 36 100
#guard Moldova.preFinancingCap 150000000 == 312300000
#guard Moldova.loanMaturityOk ⟨2025, 6, 26⟩ ⟨2065, 6, 26⟩
#guard !Moldova.loanMaturityOk ⟨2025, 6, 26⟩ ⟨2065, 6, 27⟩
#guard Moldova.provisioningReviews == [⟨2028, 3, 22⟩, ⟨2031, 3, 22⟩]

#guard Moldova.participantEligible .candidateCountry false false
#guard !Moldova.participantEligible .other false false
#guard Moldova.participantEligible .other true false
#guard !Moldova.participantEligible (.reciprocal false) false false

#guard Moldova.releaseAllowed true true true true
#guard !Moldova.releaseAllowed true true true false
#guard Moldova.releasedAmount 100000000 60 == 60000000
#guard Moldova.releasedAmount 100000000 140 == 100000000

-- Negative assessment within the first year of implementation: 24 months; later: 12 months.
#guard Moldova.reductionDate ⟨2025, 8, 1⟩ ⟨2026, 3, 1⟩ == ⟨2028, 3, 1⟩
#guard Moldova.reductionDate ⟨2025, 8, 1⟩ ⟨2026, 9, 1⟩ == ⟨2027, 9, 1⟩

#guard Moldova.conditionCounts ⟨2028, 12, 31⟩ && !Moldova.conditionCounts ⟨2029, 1, 1⟩
#guard Moldova.stepDeadline false == ⟨2027, 12, 31⟩ && Moldova.stepDeadline true == ⟨2028, 12, 31⟩
#guard Moldova.mustPublish 50001 && !Moldova.mustPublish 50000
#guard !Moldova.mayAdoptImplementing .noOpinion
#guard Moldova.loanDecisionTimely ⟨2029, 6, 30⟩ && !Moldova.loanDecisionTimely ⟨2029, 7, 1⟩

-- EFSM Arts. 6 to 9.
#guard !EFSM.borrowingLawful false { dedicatedAccount := true, onlyForAssistance := true }
#guard !EFSM.refinancingAllowed true true false
#guard EFSM.amountDue 1000 50 3 == 1053
#guard !({ ecbArrangements := true, ncbSpecialAccount := false, auditsAllowed := true } : EFSM.Administration).ok
#guard EFSM.transferOnTime target2Holidays2026 ⟨2026, 12, 31⟩ ⟨2026, 12, 10⟩
#guard !EFSM.transferOnTime target2Holidays2026 ⟨2026, 12, 31⟩ ⟨2026, 12, 11⟩
#guard EFSM.reportDeadline 1 == ⟨2011, 5, 13⟩

end EuLaw.Economy.AssistanceTests
