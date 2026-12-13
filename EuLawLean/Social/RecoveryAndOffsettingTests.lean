import EuLawLean.Social.RecoveryAndOffsetting

/-!
# Tests: offsetting under Regulation (EC) No 987/2009 (Arts. 71 to 74, Art. 94a(2))

Concrete cases checked at build time. Amounts are illustrative amounts in euros, not actual
national figures. Unless stated otherwise no public holiday is assumed (`[]`), so only
weekends move the end of a time limit (Regulation 1182/71, Art. 3(4)).
-/

namespace EuLaw.Social.RecoveryAndOffsettingTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.RecoveryAndOffsetting

/-! ## Art. 71 and Art. 74 -/

-- An institution claims 1200 unduly paid; the other institution can offset 800 from what it
-- pays to the person. 800 is offset, 400 is left for recovery under Arts. 75 to 85.
#guard offsetPart 1200 800 == 800
#guard recoveryPart 1200 800 == 400
-- Recovery costs of 50 can arise only for that remainder (Art. 74: none for offsetting).
#guard costsPayable 1200 800 50 == 50
-- A claim of 500 is offset entirely: no recovery, no costs.
#guard recoveryPart 500 800 == 0
#guard costsPayable 500 800 50 == 0

/-! ## Which provision governs -/

-- A German institution paid sickness benefits provisionally during a difference of views on
-- the applicable legislation (Art. 6): Art. 73 in both versions.
#guard route .current { provisional := true } == .settlement
#guard route .reformed { provisional := true } == .settlement
-- A Belgian institution paid family benefits although, as later found, it was not competent,
-- without any provisional application under Art. 6: Art. 72(1) under the old text, Art. 73
-- from 2 November 2028.
#guard route .current { notCompetent := true } == .general
#guard route .reformed { notCompetent := true } == .settlement
-- An Italian old-age pension overpaid at the award: Art. 72(2).
#guard route .current { pensionAward := true } == .pensionArrears
-- A pension overpaid by a non-competent institution from 2 November 2028: Art. 73 first.
#guard route .reformed { pensionAward := true, notCompetent := true } == .settlement
-- Social welfare assistance: Art. 72(3), whatever else is true.
#guard route .reformed { socialAssistance := true, notCompetent := true } == .socialAssistance

/-! ## Art. 72(1) and (3) -/

-- Undue amount 3000; the deducting institution owes 1000 of arrears and its legislation lets
-- it deduct 1500 in total from ongoing payments: 2500 is deducted and transferred.
#guard offsetAmount 3000 { arrears := 1000, ongoingDeductible := 1500 } == 2500
-- With arrears of 4000 the whole 3000 is deducted.
#guard offsetAmount 3000 { arrears := 4000, ongoingDeductible := 0 } == 3000
-- The legislation of the institution that paid unduly does not allow the request.
#guard art72_1Deduction false 3000 { arrears := 4000, ongoingDeductible := 0 } == 0
-- Art. 72(3): 600 of social assistance, the body being entitled to reclaim and the person
-- entitled to a Spanish pension during the same period.
#guard art72_3Deduction true true 600 { arrears := 0, ongoingDeductible := 2000 } == 600
-- No entitlement under the legislation of another Member State during that period.
#guard art72_3Deduction true false 600 { arrears := 0, ongoingDeductible := 2000 } == 0

/-! ## Art. 72(2) -/

-- The Austrian institution informs the French institution on Wednesday 10 March 2027 of
-- arrears of 2000; France overpaid 1500. The time limit ends on Monday 10 May 2027.
def pension (c : Option Date) : PensionArrearsCase :=
  { undue := 1500, arrears := 2000, informed := ⟨2027, 3, 10⟩, communicated := c }
#guard Date.ofDays ((pension none).deadline []) == ⟨2027, 5, 10⟩
-- Communication received on 10 May: 1500 transferred, 500 paid to the person.
#guard (pension (some ⟨2027, 5, 10⟩)).transferred [] == 1500
#guard (pension (some ⟨2027, 5, 10⟩)).paidToPerson [] == 500
-- Received on 11 May: the arrears of 2000 go to the person.
#guard (pension (some ⟨2027, 5, 11⟩)).transferred [] == 0
#guard (pension (some ⟨2027, 5, 11⟩)).paidToPerson [] == 2000
-- Informed on Monday 8 March 2027: two months end on Saturday 8 May, so the time limit runs
-- to Monday 10 May.
#guard Date.ofDays ({ pension none with informed := ⟨2027, 3, 8⟩ }.deadline []) == ⟨2027, 5, 10⟩

/-! ## Art. 73 and Art. 94a(2) -/

-- A settlement started on 15 September 2028 stays under the old Art. 73; one started on
-- 15 January 2029 is under the new one.
#guard settlementVersion ⟨2028, 9, 15⟩ == .current
#guard settlementVersion ⟨2029, 1, 15⟩ == .reformed
-- The competent institution is identified on 15 January 2029. Three months would end on
-- Sunday 15 April, hence Monday 16 April 2029; six months end on Sunday 15 July, hence
-- Monday 16 July 2029.
#guard Date.ofDays (statementDeadline [] .current ⟨2029, 1, 15⟩) == ⟨2029, 4, 16⟩
#guard Date.ofDays (statementDeadline [] .reformed ⟨2029, 1, 15⟩) == ⟨2029, 7, 16⟩
-- A statement sent on 15 June 2029 is in time under the new text, not under the old one.
#guard !statementInTime [] .current ⟨2029, 1, 15⟩ ⟨2029, 6, 15⟩
#guard statementInTime [] .reformed ⟨2029, 1, 15⟩ ⟨2029, 6, 15⟩
-- Cash benefits of 5000 paid unduly: 2000 of arrears, then 1000 deductible from ongoing
-- payments; 3000 settled, 2000 left (for recovery, Art. 71).
#guard fromArrears 5000 2000 == 2000
#guard fromOngoing 5000 { arrears := 2000, ongoingDeductible := 1000 } == 1000
#guard cashSettled 5000 { arrears := 2000, ongoingDeductible := 1000 } == 3000
-- Arrears of 6000 cover everything.
#guard cashSettled 5000 { arrears := 6000, ongoingDeductible := 1000 } == 5000
-- Contributions: old text, legislation determined on 1 June 2027: the request for transfer
-- is due by Wednesday 1 September 2027. New text, statement received on 20 March 2029: by
-- Wednesday 20 June 2029.
#guard Date.ofDays (contributionRequestDeadline [] .current ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩)
  == ⟨2027, 9, 1⟩
#guard Date.ofDays (contributionRequestDeadline [] .reformed ⟨2029, 1, 10⟩ ⟨2029, 3, 20⟩)
  == ⟨2029, 6, 20⟩
-- 9000 of contributions received unduly, 7000 owed to the competent institution for the
-- period: 7000 transferred, 2000 refunded to the employer.
#guard contributionSplit true 9000 7000 == some (7000, 2000)
-- 5000 received, 7000 owed: all 5000 transferred, nothing refunded.
#guard contributionSplit true 5000 7000 == some (5000, 0)
-- No request in time: the article gives no outcome.
#guard contributionSplit false 9000 7000 == none
-- Art. 73(6): in a procedure under Art. 6(3) commenced on 1 March 2028, a claim of 1 March
-- 2025 is exactly 36 months old and stays; one of 28 February 2025 is older.
#guard !olderThan36Months ⟨2025, 3, 1⟩ ⟨2028, 3, 1⟩
#guard olderThan36Months ⟨2025, 2, 28⟩ ⟨2028, 3, 1⟩
-- New Art. 73(5): an expired national time limit does not prevent the settlement.
#guard settlementDue .reformed true none ⟨2026, 5, 1⟩
-- Old Art. 73: the Regulation did not exclude such a refusal.
#guard !settlementDue .current true none ⟨2026, 5, 1⟩
-- New Art. 73(6): procedure commenced on 10 January 2029, claim of 1 December 2025.
#guard !settlementDue .reformed false (some ⟨2029, 1, 10⟩) ⟨2025, 12, 1⟩
#guard settlementDue .reformed false (some ⟨2029, 1, 10⟩) ⟨2026, 3, 1⟩

end EuLaw.Social.RecoveryAndOffsettingTests
