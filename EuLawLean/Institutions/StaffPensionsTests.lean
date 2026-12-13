import EuLawLean.Institutions.StaffPensions

/-!
# Tests: the pension scheme and transfers of pension rights of EU officials

Concrete cases checked at build time. Salaries are those of the Art. 66 table of 1 July 2025
(`StaffRegulations.adAstTable`), in euro cents. National capitals, actuarial factors, standard
deductions, grace periods of the general implementing provisions, agency revenues and updates
are illustrative inputs, not figures of any institution or national scheme, except where a
judgment is cited.
-/

namespace EuLaw.Institutions.StaffPensionsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.StaffRegulations
open EuLaw.Institutions.StaffPensions

/-! ## Annex VIII Art. 1: guarantees -/

-- Entry on 1 March 2020, guarantees deferred for a pre-existing condition: an invalidity arising
-- from it in May 2023 is not covered, one in March 2025 (five years after entry) is.
#guard !guaranteeApplies ⟨2020, 3, 1⟩ ⟨2023, 5, 10⟩ true true false
#guard guaranteeApplies ⟨2020, 3, 1⟩ ⟨2025, 3, 1⟩ true true false
-- A risk unrelated to the condition is covered at once.
#guard guaranteeApplies ⟨2020, 3, 1⟩ ⟨2023, 5, 10⟩ true false false
-- Art. 1(2): an accident of military service during leave for military service is not covered.
#guard !guaranteeApplies ⟨2010, 3, 1⟩ ⟨2023, 5, 10⟩ false false true

/-! ## Art. 77 and Annex VIII Art. 12: entitlement -/

-- Ten years' service: pension. Eight years at 50: Art. 12. Five years at 66: pension under the
-- reading of this module, neither rule under the strict reading of `pensionEntitled`.
#guard entitled 120 45 66 false false
#guard !entitled 96 50 66 false false && art12Applies 96 50 66 false false false
#guard entitled 60 66 66 false false && !art12Applies 60 66 66 false false false
#guard !pensionEntitled 60 66 66 false false
-- Retirement in the interests of the service gives a pension irrespective of service.
#guard entitled 36 55 66 false true

/-! ## Art. 77, third paragraph: assistant of an office-holder -/

-- Final salary AD 10 step 3 (12 386.92 euro), 25 years of which 5 assisting a Commissioner on an
-- AD 12 step 1 salary (14 603.92 euro): 4 459.29 + 1 314.35 = 5 773.64 euro, against
-- 5 574.11 euro on the final salary alone.
#guard assistantPension 1238692 1460392 180 300 60 == 577364
#guard assistantPension 1238692 1460392 180 300 0 == 557411
-- A lower salary while assisting changes nothing.
#guard assistantPension 1238692 1008277 180 300 60 == assistantPension 1238692 1238692 180 300 60

/-! ## Annex VIII Art. 3: pensionable periods -/

-- Seven years on an allowance under Art. 50: five count.
#guard allowanceMonthsCounted 84 == 60
-- Five years as contract staff on 5 000 euro, appointed AST 4 step 1 (5 437.91 euro): 55 months.
def agent1 : ContractStaffYears := ⟨60, 60, 500000, 543791⟩
#guard agent1.converted == 55 && agent1.credited == 55 && agent1.surplus == 0
-- Five years on 6 000 euro: converted to 66 months, credited 60, six months of surplus
-- contributions reimbursed.
def agent2 : ContractStaffYears := ⟨60, 60, 600000, 543791⟩
#guard agent2.converted == 66 && agent2.credited == 60 && agent2.surplus == 6
-- Six years acquired (a transfer in as contract staff) for five of actual service, on 5 000
-- euro: converted to 66 months, credited 60, 6 months of surplus.
def agent3 : ContractStaffYears := ⟨72, 60, 500000, 543791⟩
#guard agent3.converted == 66 && agent3.credited == 60 && agent3.surplus == 6

/-! ## Annex VIII Art. 4: reinstatement -/

-- A severance grant of 10 000 euro repaid three years and six months later at 2.2 %:
-- 10 674.62 after three compounded years, plus 117.42 for six months.
#guard reinstatementRepayment 1000000 0 42 == 1079204
-- 30 000 euro transferred in, 20 000 owed for the earlier transfer out: 20 000 set aside,
-- 10 000 converted into credited years.
#guard splitTransfer 3000000 2000000 == ⟨2000000, 1000000, 0⟩
-- Only 15 000 transferred: nothing credited, 5 000 to make up on request.
#guard splitTransfer 1500000 2000000 == ⟨1500000, 0, 500000⟩

/-! ## Annex VIII Arts. 9 and 9a: leaving before pensionable age -/

#guard timings 55 66 == [.deferred]
#guard timings 60 66 == [.deferred, .immediateReduced]
#guard timings 66 66 == [.immediate]
-- AD 9 step 1 (10 082.77 euro), 40 years at 1.80 % (72 %), leaving three years before
-- pensionable age (10.5 % reduction): Art. 9a gives 6 497.33 euro, reducing the capped pension
-- would give 6 316.84 euro.
#guard earlyPension 1008277 minimumSubsistence 180 480 36 == 649733
#guard reducedPension (retirementPension 1008277 minimumSubsistence 180 480) 36 == 631684
-- With 30 years (54 %) Art. 9a does not apply: both give 4 872.99 euro.
#guard earlyPension 1008277 minimumSubsistence 180 360 36 == 487299
#guard reducedPension (retirementPension 1008277 minimumSubsistence 180 360) 36 == 487299

/-! ## Annex VIII Art. 10 and Art. 82: payment and salary scale -/

-- Retired at the end of June 2025: pension from 1 July 2025, on the scale of 1 July 2025.
#guard paymentStart ⟨2025, 6, 30⟩ == ⟨2025, 7, 1⟩
#guard paymentStart ⟨2025, 12, 31⟩ == ⟨2026, 1, 1⟩
def scales : List (Date × Nat) := [(⟨2024, 7, 1⟩, 2024), (⟨2025, 7, 1⟩, 2025)]
#guard scaleOn scales (paymentStart ⟨2025, 6, 30⟩) == some 2025
-- Retired at the end of May 2025: pension from 1 June, on the scale of 1 July 2024.
#guard scaleOn scales (paymentStart ⟨2025, 5, 31⟩) == some 2024
-- An illustrative update of 4.4 % raises a pension of 4 500 euro to 4 698 euro.
#guard applyUpdate 450000 (.increase 440) == 469800
-- No correction coefficient: a pensioner living where the coefficient is 120 % gets the same.
#guard pensionPaid 450000 12000 == 450000

/-! ## Annex VIII Art. 11(1): transfer out -/

-- Joining an administration that has concluded an agreement with the Union, for the first time
-- or on returning after leave on personal grounds (Case C-903/19 DQ): transfer out.
#guard transferOutRight (.administration true) false
#guard transferOutRight (.administration true) true
-- A self-employed activity under a scheme without agreement: no transfer out.
#guard !transferOutRight (.activity true false) false

/-! ## Annex VIII Art. 11(2): transfer in -/

-- Established on 1 January 2015, ten years' service reached on 1 September 2024.
#guard inStatutoryWindow ⟨2015, 1, 1⟩ ⟨2024, 9, 1⟩ ⟨2024, 8, 1⟩
-- A request in January 2025 is outside the statutory window but within an illustrative grace
-- period of six months; one in April 2025 is late unless exceptional circumstances explain it.
#guard !inStatutoryWindow ⟨2015, 1, 1⟩ ⟨2024, 9, 1⟩ ⟨2025, 1, 15⟩
#guard requestAdmissible ⟨2015, 1, 1⟩ ⟨2024, 9, 1⟩ ⟨2025, 1, 15⟩ 6 false
#guard !requestAdmissible ⟨2015, 1, 1⟩ ⟨2024, 9, 1⟩ ⟨2025, 4, 1⟩ 6 false
#guard requestAdmissible ⟨2015, 1, 1⟩ ⟨2024, 9, 1⟩ ⟨2025, 4, 1⟩ 6 true
-- Before establishment the request is not admissible.
#guard !requestAdmissible ⟨2015, 1, 1⟩ ⟨2024, 9, 1⟩ ⟨2014, 6, 1⟩ 6 false
-- Once only per Member State and fund: a second German fund is possible, not the same one.
#guard !onceOnly [⟨some .DE, 1⟩] ⟨some .DE, 1⟩
#guard onceOnly [⟨some .DE, 1⟩] ⟨some .DE, 2⟩
#guard onceOnly [⟨some .DE, 1⟩] ⟨none, 1⟩
#guard priorActivityQualifies .selfEmployed
-- Case C-132/18 P Tuerck: 146 714.33 euro transferred, rights worth 141 652.07 on the date of
-- the request (figures of the judgment). The deduction is the actual appreciation, 5 062.26;
-- the standard rate would have deducted 20 666.28 and left 126 048.05.
def tuerckCase : TransferIn := ⟨14671433, some 14165207, 2066628⟩
#guard tuerckCase.credited == 14165207 && tuerckCase.deduction == 506226
#guard (TransferIn.mk 14671433 none 2066628).credited == 12604805
-- 1 000 000 units of a national currency at 0.40 euro: 400 000 cents.
#guard toEuroCents 1000000 400000 == 400000
-- Conversion of 141 652.07 euro with an illustrative actuarial factor of 16: 55 months for an
-- AD 8 step 1 official (8 911.48 euro), 44 months for an AD 9 step 3 official (10 947.98 euro).
#guard creditedMonths 14165207 891148 180 16000 == 55
#guard creditedMonths 14165207 1094798 180 16000 == 44
-- AD 9 step 3, 20 years' service: 3 941.27 euro; with the 44 months credited: 4 663.83 euro.
#guard pensionWithCredit 1094798 minimumSubsistence 180 240 0 == 394127
#guard pensionWithCredit 1094798 minimumSubsistence 180 240 44 == 466383
-- Credited months do not count for the ten years: 8 years of service and 5 credited is still
-- no entitlement under Art. 77.
#guard !entitled 96 50 66 false false
-- Case C-100/22 P KY in figures: AST 1 step 1, 15 years' service, 5 credited: the floor binds
-- and the transfer leaves the pension at 2 252.63 euro.
#guard pensionWithCredit minimumSubsistence minimumSubsistence 180 180 60 == 225263

/-! ## Annex VIII Art. 12: leaving without a pension -/

-- AST 4 step 1 (5 437.91 euro, contribution 712.36 a month), leaving after eight months at 30.
def shortLeaver : Leaver :=
  { serviceMonths := 8, age := 30, pensionableAge := 66, notReinstated := false,
    interestsOfService := false, deathOrInvalidity := false, usedTransferIn := false,
    contributions := 8 * monthlyContribution 543791 contributionRateBp, ceosPayments := 0,
    actuarialValue := 0, paidElsewhere := false, removalAmount := none }
#guard monthlyContribution 543791 contributionRateBp == 71236
#guard outcome shortLeaver == .severanceGrant 1709664
-- The same official, having transferred rights in: the actuarial equivalent leaves with him.
#guard outcome { shortLeaver with usedTransferIn := true, actuarialValue := 2500000 } ==
  .transfer 2500000
-- Five years, paying into a private pension scheme since taking up duties (Art. 12(2)):
-- severance grant equal to the actuarial value, less 2 000 euro paid under the CEOS.
def privateSaver : Leaver :=
  { shortLeaver with
    serviceMonths := 60, actuarialValue := 6000000, paidElsewhere := true,
    ceosPayments := 200000 }
#guard outcome privateSaver == .severanceGrant 5800000
-- Five years, no other scheme: transfer or private fund.
#guard outcome { shortLeaver with serviceMonths := 60, actuarialValue := 6000000 } ==
  .transfer 6000000
-- Ten years: pension. Invalidity: other chapters of Annex VIII.
#guard outcome { shortLeaver with serviceMonths := 120 } == .pension
#guard outcome { shortLeaver with deathOrInvalidity := true } == .otherChapter
-- Removal from post: the amount fixed by the disciplinary decision.
def removed : Leaver :=
  { shortLeaver with
    serviceMonths := 60, actuarialValue := 6000000, removalAmount := some 3000000 }
#guard outcome removed == .transfer 3000000
-- Art. 12(1)(b): a fund paying from 62 qualifies; from 67, or repaying the capital, it does not.
def fund62 : PrivateFund := ⟨true, 62, true, true⟩
#guard fund62.qualifies
#guard !({ fund62 with incomeFromAge := 67 }).qualifies
#guard !({ fund62 with capitalNotRepaid := false }).qualifies

/-! ## Art. 83 and Annex VIII Art. 38: contributions -/

#guard employerContribution 71236 == 142472
#guard contributionRefund true 71236 == 71236 && contributionRefund false 71236 == 0

/-! ## Art. 83a and Annex XII: contribution rate -/

-- An illustrative service cost of 39.3 % of salaries requires 13.1 %.
#guard requiredRateBp 393 1000 == 1310
#guard fiveYearly 2004 && fiveYearly 2024 && fiveYearly 2029 && !fiveYearly 2026
-- 2026 (annual update): a gap of 0.20 point changes nothing, 0.30 point is applied, 1.90 points
-- is capped at one point.
#guard newRate 2026 1310 1330 == 1310
#guard newRate 2026 1310 1340 == 1340
#guard newRate 2026 1310 1500 == 1410
-- 2029 (five-yearly assessment): any gap is applied, within one point.
#guard newRate 2029 1310 1320 == 1320
#guard newRate 2029 1310 1100 == 1210
-- An update taking effect on 1 July 2025 and adopted (illustratively) on Thursday 27 November
-- 2025 must be published by Thursday 11 December 2025.
#guard rateEffective 2025 == ⟨2025, 7, 1⟩
#guard Date.ofDays (publicationDeadline [] ⟨2025, 11, 27⟩) == ⟨2025, 12, 11⟩
-- An agency without subsidy pays all employer contributions; one with 30 % own revenue pays
-- 30 % from 2016, nothing before.
#guard agencyShare ⟨2025, 1, 1⟩ 100000 100 100 false == 100000
#guard agencyShare ⟨2025, 1, 1⟩ 100000 30 100 true == 30000
#guard agencyShare ⟨2015, 6, 1⟩ 100000 30 100 true == 0
-- Annex XII Art. 6(1): at 70 % no further rights; at 69 % a full year.
#guard rightsEarnedBp 7000 180 == 0 && rightsEarnedBp 6900 180 == 180
#guard movingAverageYears 2014 == some 16 && movingAverageYears 2017 == some 22
#guard movingAverageYears 2020 == some 28 && movingAverageYears 2021 == some 30
#guard movingAverageYears 2013 == none

/-! ## Annex VIII Arts. 40 to 46: calculation and payment -/

#guard pensionPayable false false false
#guard !pensionPayable false false true
-- Death on 10 March 2025: a claim on 10 March 2026 (a Tuesday) is in time, one on 20 March 2026
-- only for force majeure.
#guard survivorClaimInTime [] ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ false
#guard !survivorClaimInTime [] ⟨2025, 3, 10⟩ ⟨2026, 3, 20⟩ false
#guard survivorClaimInTime [] ⟨2025, 3, 10⟩ ⟨2026, 3, 20⟩ true
-- Pension reduced by 25 % for two years: a quarter of 8 000 euro of contributions reimbursed.
#guard contributionReimbursement 800000 2500 == 200000
-- A pensioner in Belgium: euro into a bank in the Union only. One in Canada: euro into a
-- Canadian bank, and Canadian dollars only by way of exception.
#guard paymentAllowed true true false true false
#guard !paymentAllowed true false true true false
#guard paymentAllowed false false true true false
#guard !paymentAllowed false false true false false
#guard paymentAllowed false false true false true
-- A debt of 1 000 euro deducted in instalments of 300 euro from a pension of 2 500 euro.
#guard deductionInstalment 100000 250000 30000 == 30000
#guard deductionInstalment 10000 250000 30000 == 10000

/-! ## Annex VIII Chapter 8 -/

-- A quarter of the provident account withdrawn: rights reduced by a quarter, unless repayment
-- was asked for in time.
#guard art49Rights 1000 250 1000 false == 750
#guard art49Rights 1000 250 1000 true == 1000
-- Eight years at 2 % on AD 9 step 1: 16 % of 10 082.77 euro, 1 613.24 euro, although the ten
-- years of Art. 77 are not reached.
#guard art50Pension 1008277 200 96 == 161324

end EuLaw.Institutions.StaffPensionsTests
