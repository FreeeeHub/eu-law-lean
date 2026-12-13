import EuLawLean.Social.Reimbursements

/-!
# Tests: reimbursement of benefits in kind between institutions (Arts. 62 to 69 of Regulation
(EC) No 987/2009)

Concrete cases checked at build time. Amounts are illustrative, in cents; they are not actual
average costs published by the Administrative Commission. The main refinancing rate used for
Art. 68(2) is illustrative too. Public holidays are those passed in each case (none unless
stated): only Saturdays and Sundays then move a time limit.
-/

namespace EuLaw.Social.ReimbursementsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.Reimbursements

/-! ## Art. 62: actual expenditure -/

-- Para. 1: 950 euros shown in the accounts, at most the institution's own rates: reimbursed in
-- full.
#guard itemReimbursement ⟨some 95000, 0, 100000⟩ == 95000
-- Para. 3: the accounts show 1 200 euros, but the rates for the institution's own insured
-- persons give 1 000 euros: only 1 000 euros are reimbursed.
#guard itemReimbursement ⟨some 120000, 0, 100000⟩ == 100000
-- Para. 2: the amount is not shown in the accounts; the lump sum of 800 euros is used.
#guard itemReimbursement ⟨none, 80000, 90000⟩ == 80000
-- A claim with part of the amount not shown: the two parts add up.
#guard actualReimbursement [⟨some 95000, 0, 100000⟩, ⟨none, 80000, 90000⟩] == 175000

/-! ## Art. 63 and Annex 3: which basis -/

-- Spain is in Annex 3: benefits in kind for pensioners residing there, insured elsewhere, are
-- reimbursed on fixed amounts.
#guard basis .ES .pensioners == .fixedAmounts
-- Ireland, for family members not residing with the insured person (Art. 17).
#guard basis .IE .familyMembersElsewhere == .fixedAmounts
-- France is not in Annex 3: actual expenditure.
#guard basis .FR .pensioners == .actualExpenditure
-- Scheduled treatment or a stay in Spain: actual expenditure even though Spain is in Annex 3.
#guard basis .ES .otherSickness == .actualExpenditure
-- An accident at work: always actual costs (Art. 41(1) of the basic Regulation).
#guard basis .SE .accidentAtWork == .actualExpenditure
-- Finland, Malta and the Netherlands are not listed in Annex 3.
#guard [MemberState.FI, .MT, .NL].all (fun s => !claimsFixedAmounts s)

/-! ## Art. 64: fixed amounts -/

-- Age groups on 12 December 2026 (original wording): 19, 20, 64 and 65 years.
#guard [19, 20, 64, 65].map (ageGroup .original) == [1, 2, 2, 3]
-- From 2027 (amended wording): 64, 65, 74, 75, 84 and 85 years.
#guard [64, 65, 74, 75, 84, 85].map (ageGroup .amended) == [1, 2, 2, 3, 3, 4]
-- Fixed amounts for 2026 keep the old age groups, those for 2027 use the new ones.
#guard art64WordingForYear 2026 == .original
#guard art64WordingForYear 2027 == .amended
-- On 12 December 2026 the new Art. 64 does not apply yet under either reading.
#guard art64WordingOnDate ⟨2026, 12, 12⟩ == .original

-- Art. 64(2): an expenditure of 60 million euros for 10 000 persons gives 6 000 euros a person.
#guard annualAverageCost 6000000000 10000 == 600000

-- Para. 1: with an annual average cost of 6 000 euros, the monthly amount is 400 euros with the
-- 20 % reduction and 425 euros with the 15 % reduction.
#guard monthlyFixed 600000 2000 == 40000
#guard monthlyFixed 600000 1500 == 42500

-- Para. 3 and Annex IV: Portugal entered Annex IV of the basic Regulation on 1 November 2026.
-- Pensioners insured in Portugal: 15 % in October 2026, 20 % from November 2026.
#guard inAnnexIV ⟨2026, 10, 1⟩ .PT == false
#guard inAnnexIV ⟨2026, 11, 1⟩ .PT == true
-- Germany has always been in Annex IV; Italy never was.
#guard inAnnexIV ⟨2025, 1, 1⟩ .DE == true
#guard inAnnexIV ⟨2027, 1, 1⟩ .IT == false
-- Family members: 20 % even where the competent Member State is not in Annex IV.
#guard reductionBp .familyMember false == 2000
#guard reductionBp .pensioner false == 1500

/-- Pensioners insured in Portugal residing in Spain in 2026, old age group 3 (65 and over),
    with an illustrative annual average cost of 6 000 euros. -/
def portugalToSpain2026 : FixedAmountCase :=
  { year := 2026, debtor := .PT, cost := fun i => if i = 3 then 600000 else 0 }

-- Para. 4: ten person-months in October (15 %: 425 euros each) and ten in November (20 %:
-- 400 euros each): 8 250 euros.
#guard totalFixed portugalToSpain2026
  [⟨10, 3, .pensioner, 10⟩, ⟨11, 3, .pensioner, 10⟩] == 825000

/-- An average cost that does not divide evenly: 1 000.01 euros. -/
def unevenCost : FixedAmountCase := { year := 2025, debtor := .DE, cost := fun _ => 100001 }

-- The monthly amount, 66.6672 euros, is rounded down to 66.66 euros; over 12 person-months the
-- rounded product is 799.92 euros, the exact one 800.00 euros: less than one cent a month lost.
#guard entryAmount unevenCost ⟨1, 1, .familyMember, 12⟩ == 79992
#guard entryExact unevenCost ⟨1, 1, .familyMember, 12⟩ == 80000

-- Para. 7: the old method of Regulation (EEC) No 574/72 could be used until 1 May 2015.
#guard oldMethodAllowed ⟨2015, 5, 1⟩ && !oldMethodAllowed ⟨2015, 5, 2⟩

/-! ## Art. 65: notification of average costs -/

-- The costs for 2024 are notified by 31 December 2026, under the new Art. 65; those for 2023
-- were due by 31 December 2025, under the old one.
#guard notificationDeadline 2024 == ⟨2026, 12, 31⟩
#guard art65Wording 2024 == .amended
#guard art65Wording 2023 == .original
-- Old wording: no notification, the last determined costs are taken.
#guard costsUsed .original ⟨false, false, false, false⟩ == .lastDetermined
-- New wording: an approved request gives the costs of the preceding year, republished.
#guard costsUsed .amended ⟨false, true, true, false⟩ == .precedingYear
-- ... but not if an authorisation was granted for the previous year (para. 4).
#guard costsUsed .amended ⟨false, true, true, true⟩ == .unavailable
-- A Member State that requests authorisation every year and is always approved obtains it only
-- every other year.
#guard (List.range 4).map (authorised (fun _ => true) (fun _ => true)) == [true, false, true, false]

/-! ## Art. 67: time limits -/

-- Para. 1: expenditure recorded on 15 March 2027 (first half-year): introduce the claim by
-- 30 June 2028, a Friday.
#guard actualClaimEnd ⟨2027, 3, 15⟩ none == ⟨2028, 6, 30⟩
#guard Date.ofDays (limit [] (actualClaimEnd ⟨2027, 3, 15⟩ none)) == ⟨2028, 6, 30⟩
-- Recorded on 10 September 2026 (second half-year): by 31 December 2027.
#guard actualClaimEnd ⟨2026, 9, 10⟩ none == ⟨2027, 12, 31⟩

-- Para. 2: average costs published on 14 April 2027: the 12 months following April 2027 end on
-- Sunday 30 April 2028; with 1 May a public holiday, the claim may be introduced on 2 May 2028.
#guard fixedClaimEnd ⟨2027, 4, 14⟩ none == ⟨2028, 4, 30⟩
#guard Date.ofDays (limit [⟨2028, 5, 1⟩] (fixedClaimEnd ⟨2027, 4, 14⟩ none)) == ⟨2028, 5, 2⟩
-- Published in February 2027: the 12 following months end on 29 February 2028 (leap year);
-- Art. 3(2)(c) of Regulation 1182/71 applied literally from 28 February 2027 gives
-- 28 February 2028.
#guard fixedClaimEnd ⟨2027, 2, 5⟩ none == ⟨2028, 2, 29⟩
#guard literalEnd ⟨2027, 2, 5⟩ 12 == ⟨2028, 2, 28⟩
-- Inventories for 2026 are presented by 31 December 2027.
#guard inventoryDeadline 2026 == ⟨2027, 12, 31⟩

-- Para. 3, both wordings: expenditure recorded in March 2026 (half-year ending 30 June 2026).
-- Benefits granted provisionally (Art. 6(5)), institution identified on 10 October 2027: the
-- 12 months run from that date.
#guard actualClaimEnd ⟨2026, 3, 1⟩ (some ⟨.provisionalBenefits, ⟨2027, 10, 10⟩⟩) ==
  ⟨2028, 10, 10⟩
-- Benefits provided by an institution that was not competent (Art. 73(2)), identified on
-- 10 October 2027: the old wording does not postpone the period.
#guard actualClaimEnd ⟨2026, 3, 1⟩ (some ⟨.notCompetent, ⟨2027, 10, 10⟩⟩) == ⟨2027, 6, 30⟩
-- The same case identified on 10 December 2028, under the new wording: postponed.
#guard actualClaimEnd ⟨2028, 3, 1⟩ (some ⟨.notCompetent, ⟨2028, 12, 10⟩⟩) == ⟨2029, 12, 10⟩

-- Para. 4: a claim introduced on 3 July 2028 against a time limit of 30 June 2028 is not
-- considered; one introduced on 30 June 2028 is.
#guard !considered [] ⟨2028, 7, 3⟩ ⟨2028, 6, 30⟩
#guard considered [] ⟨2028, 6, 30⟩ ⟨2028, 6, 30⟩

-- Paras. 5 and 6 and Art. 68(1): a claim introduced on 10 February 2027. Down payment by
-- 31 August 2027, payment by 31 August 2028 (not 28 August), disputes settled by
-- 28 February 2030.
#guard downPaymentEnd ⟨2027, 2, 10⟩ == ⟨2027, 8, 31⟩
#guard paymentEnd ⟨2027, 2, 10⟩ == ⟨2028, 8, 31⟩
#guard disputeEnd ⟨2027, 2, 10⟩ == ⟨2030, 2, 28⟩
-- Para. 5, second sentence: rejected for a relevant reason on 1 March 2028, within the 18
-- months: no obligation to pay; rejected only in September 2028: still due.
#guard !mustPay [] ⟨2027, 2, 10⟩ (some ⟨2028, 3, 1⟩)
#guard mustPay [] ⟨2027, 2, 10⟩ (some ⟨2028, 9, 4⟩)

-- Para. 7: a dispute referred to the Audit Board on 15 March 2027: opinion within six months,
-- by 30 September 2027; referred on 15 March 2029, within nine months, by 31 December 2029.
#guard opinionEnd ⟨2027, 3, 15⟩ == ⟨2027, 9, 30⟩
#guard opinionEnd ⟨2029, 3, 15⟩ == ⟨2029, 12, 31⟩

/-! ## Art. 66: offsetting and independent claims -/

-- New para. 2: A owes 5 000 euros to B, B owes 3 000 euros to A; with offsetting only
-- 2 000 euros move, from A to B.
#guard transfers .amended true 500000 300000 == (200000, 0)
-- Old wording: both amounts are paid.
#guard transfers .original true 500000 300000 == (500000, 300000)
-- Para. 1: a contested claim of 1 000 euros does not hold up two others of 2 000 and
-- 3 000 euros.
#guard amountDue [(200000, .pending), (100000, .contested), (300000, .settled)] == 500000

/-! ## Art. 68: interest and down payments -/

/-- A claim of 10 000 euros introduced on 10 February 2027, with a down payment of
    9 000 euros (exactly 90 %) made on 1 August 2027 and accepted. -/
def withDownPayment : Claim :=
  { amount := 1000000, introduced := ⟨2027, 2, 10⟩,
    downPayment := some ⟨900000, ⟨2027, 8, 1⟩, true⟩ }

-- Para. 1, second sentence: interest only from the end of the 36 months (28 February 2030),
-- on the remaining 1 000 euros.
#guard interest [] withDownPayment ==
  { afterDay := (⟨2030, 2, 28⟩ : Date).toDays, base := 100000 }
-- Para. 3: the liaison body declines the offer: the same.
#guard interest [] { withDownPayment with downPayment := some ⟨900000, ⟨2027, 8, 1⟩, false⟩ } ==
  interest [] withDownPayment
-- 8 999.99 euros is below 90 %: interest from the end of the 18 months (31 August 2028), on
-- what remains after the down payment.
#guard interest [] { withDownPayment with downPayment := some ⟨899999, ⟨2027, 8, 1⟩, true⟩ } ==
  { afterDay := (⟨2028, 8, 31⟩ : Date).toDays, base := 100001 }
-- A down payment of 90 % made on 1 September 2027, after the six months: no effect.
#guard interest [] { withDownPayment with downPayment := some ⟨900000, ⟨2027, 9, 1⟩, true⟩ } ==
  { afterDay := (⟨2028, 8, 31⟩ : Date).toDays, base := 100000 }
-- No down payment: interest on 10 000 euros from 31 August 2028.
#guard interest [] { withDownPayment with downPayment := none } ==
  { afterDay := (⟨2028, 8, 31⟩ : Date).toDays, base := 1000000 }

-- Para. 2: with an illustrative main refinancing rate of 2.15 %, a payment due on
-- 31 August 2028 bears interest at 4.15 %; one due on 31 October 2026 at 2.15 % (old wording);
-- one due on 15 November 2026 at 4.15 %.
#guard interestRateBp (fun _ => 215) ⟨2028, 8, 31⟩ == 415
#guard interestRateBp (fun _ => 215) ⟨2026, 10, 31⟩ == 215
#guard interestRateBp (fun _ => 215) ⟨2026, 11, 15⟩ == 415
-- The reference rate is the one in force on the first day of the month of the due date.
#guard interestRateBp (fun d => if d == ⟨2028, 8, 1⟩ then 200 else 300) ⟨2028, 8, 31⟩ == 400

/-! ## Art. 69: positions notified to the Audit Board -/

/-- Three claims of the year: Spain against Portugal (settled and pending), France against Spain
    (contested). -/
def claims2027 : List StatementClaim :=
  [⟨.ES, .PT, 400000, .settled⟩, ⟨.ES, .PT, 100000, .pending⟩, ⟨.FR, .ES, 50000, .contested⟩]

-- Spain as creditor: 5 000 euros introduced, 4 000 settled, none contested.
#guard creditorPosition .ES claims2027 == ⟨500000, 400000, 0⟩
-- Spain as debtor: 500 euros received, contested.
#guard debtorPosition .ES claims2027 == ⟨50000, 0, 50000⟩

end EuLaw.Social.ReimbursementsTests
