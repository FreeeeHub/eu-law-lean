import EuLawLean.Social.OldReimbursements

/-!
# Tests: financial provisions of Regulation (EEC) No 574/72 (Title V, Arts. 93 to 107)

Concrete cases checked at build time. Amounts are illustrative, in cents; they are not average
costs published by the Administrative Commission nor amounts of any national scheme. Public
holidays are those passed in each case (none unless stated): only Saturdays and Sundays then
move a time limit.
-/

namespace EuLaw.Social.OldReimbursementsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social EuLaw.Social.OldReimbursements

/-! ## When the Title applies -/

-- Between Member States of the Union, Regulation 574/72 applies until 30 April 2010.
#guard governs .union ⟨2010, 4, 30⟩
#guard !governs .union ⟨2010, 5, 1⟩
-- With Switzerland it applied until 31 March 2012.
#guard governs .swiss ⟨2011, 6, 1⟩

/-! ## The two texts of Art. 95 -/

-- The text printed in the consolidation governs lump sums up to 1997, the text of Regulations
-- 3095/95 and 1223/98 from 1998; in relations with France, up to 2001 and from 2002.
#guard art95Text false 1997 == .perPensioner
#guard art95Text false 1998 == .perCapita
#guard art95Text true 2001 == .perPensioner
#guard art95Text true 2002 == .perCapita

/-! ## Actual amount or lump sums -/

-- Art. 94: members of the family of a worker, residing in another Member State than the worker.
#guard basis false 2005 .art19FamilyElsewhere == .familyLumpSum
-- Art. 95: pensioners under Art. 28 and Art. 28a.
#guard basis false 2005 .art28 == .pensionerLumpSum
#guard basis false 2005 .art28a == .pensionerLumpSum
-- Art. 93: stays (Art. 22), stays of pensioners (Art. 31), pension claimants (Art. 26), students.
#guard [InKindCase.art22, .art31, .art26, .art34a, .art25].all
  (fun c => basis false 2005 c == .actualAmount)
-- Art. 29(1): actual amount for 1997, lump sum from 1998.
#guard basis false 1997 .art29_1 == .actualAmount
#guard basis false 1998 .art29_1 == .pensionerLumpSum

-- Art. 93(2): members of the family residing in another Member State than the worker, staying
-- in the competent State: their own institution of residence refunds; Art. 31: the
-- pensioner's institution of residence; Art. 22 for the worker: the competent institution.
#guard debtor93 true .art21_2 == .ownResidence
#guard debtor93 false .art31 == .ownResidence
#guard debtor93 false .art22 == .competent

/-- A worker insured and residing in France whose wife resides in Italy. -/
def wifeInItaly (place : MemberState) : OldSicknessBenefits.Case :=
  { role := .familyMember, competent := .FR, residence := .IT, place := place,
    insuredResidence := .FR }

-- Treated in Italy: Art. 19(2), refunded by lump sum under Art. 94.
#guard (OldSicknessBenefits.benefitsInKind (wifeInItaly .IT)).bind
  (refundCase (wifeInItaly .IT)) == some .art19FamilyElsewhere
-- Staying in France: Art. 21(2), second subparagraph: the French institution provides on behalf
-- of the Italian one (Art. 93(2)), refunded on the actual amount under Art. 93.
#guard (OldSicknessBenefits.benefitsInKind (wifeInItaly .FR)).map (·.onBehalf) == some .IT
#guard (OldSicknessBenefits.benefitsInKind (wifeInItaly .FR)).bind
  (refundCase (wifeInItaly .FR)) == some .art21_2

/-- A frontier worker insured in Luxembourg, residing in Belgium, treated in Belgium. -/
def frontierInBelgium : OldSicknessBenefits.Case :=
  { competent := .LU, residence := .BE, place := .BE, frontierWorker := true }

-- Art. 19(1): refunded on the actual amount under Art. 93(1).
#guard (OldSicknessBenefits.benefitsInKind frontierInBelgium).bind
  (refundCase frontierInBelgium) == some .art19SameState

/-- A pensioner residing in Italy without a right there, with a pension from France only. -/
def italianResident : PensionersSickness.Pensioner :=
  { residence := .IT, pensions := [⟨.FR, true, 300, 2010⟩], entitledInResidence := false,
    residenceBasedScheme := false }

-- Art. 28: benefits in Italy are refunded by France by the lump sum of Art. 95.
#guard pensionerCase (OldPensionersSickness.oldOutcome italianResident) == some .art28
-- A stay in Spain (Art. 31): Spain is refunded by the Italian institution on the actual amount
-- (Art. 93(1) and (2)); the lump sum paid by France covers it (van der Duin, grounds). Under
-- 883/2004 the stay is charged to France (`OldPensionersSickness.stay_charge_differs`) and,
-- outside Art. 63(2)(b) of 987/2009, refunded on actual expenditure.
#guard OldPensionersSickness.oldStayCharge italianResident .IT .ES true false false ==
  some (.ES, .IT)
#guard Reimbursements.basis .ES .otherSickness == .actualExpenditure

/-! ## Art. 93: actual amount -/

-- 950 euros in the accounts, below the providing institution's rates: refunded in full.
#guard refund93 ⟨some 95000, 0, 100000⟩ none == 95000
-- Para. 4: 1 200 euros in the accounts, 1 000 euros at the institution's own rates.
#guard refund93 ⟨some 120000, 0, 100000⟩ none == 100000
-- Para. 3: amount not shown in the accounts: the lump sum of 800 euros.
#guard refund93 ⟨none, 80000, 90000⟩ none == 80000
-- Para. 6: an agreed method giving 700 euros replaces the lump sum.
#guard refund93 ⟨none, 80000, 90000⟩ (some (.otherMethod 70000)) == 70000
-- Art. 36(3) of the Regulation: a waiver.
#guard refund93 ⟨some 95000, 0, 100000⟩ (some .waiver) == 0
-- Art. 104(1): a waiver in force before the Regulation and left out of Annex 5 has no effect.
#guard refund93 ⟨some 95000, 0, 100000⟩ (inEffect (some ⟨.waiver, true, false⟩)) == 95000
#guard refund93 ⟨some 95000, 0, 100000⟩ (inEffect (some ⟨.waiver, true, true⟩)) == 0
-- Art. 96: an accident at work treated for 3 000 euros: the same rule.
#guard refund96 ⟨some 300000, 0, 400000⟩ none == 300000

/-! ## Art. 97: unemployment benefits -/

-- Three months of benefits of 1 100 euros paid under Art. 69: 3 300 euros refunded.
#guard refund97 330000 none == 330000
-- Art. 97(2): a waiver between the two Member States.
#guard refund97 330000 (some .waiver) == 0

/-! ## Arts. 94 and 95: lump sums -/

-- Art. 94: an average cost of 2 400 euros per family, 10 families on the list for the whole
-- year (120 family-months): 2 400 x 10 x 80 % = 19 200 euros.
#guard art94LumpSum ⟨24000000000, 100000, 120⟩ == 1920000

/-- Illustrative data: 10 million euros spent on 2 000 pensioners and 500 members of their
    families; on the list, 10 pensioners and 10 members of their families all year. -/
def pensionerData : PensionerData := ⟨1000000000, 2000, 500, 120, 120⟩

-- Printed text: 5 000 euros per pensioner, 10 pensioners: 40 000 euros.
#guard art95LumpSum .perPensioner pensionerData == 4000000
-- Text of 1998: 4 000 euros per capita, 20 persons: 64 000 euros. The texts differ where the
-- persons on the list have more members of the family than the average.
#guard art95LumpSum .perCapita pensionerData == 6400000

-- Art. 64 of 987/2009 with the same average cost and a 20 % reduction: 160 euros a month for
-- 120 person-months, the same 19 200 euros.
#guard Reimbursements.monthlyFixed 240000 2000 * 120 == art94LumpSum ⟨24000000000, 100000, 120⟩
-- Pensioners insured in Italy (not in Annex IV of 883/2004): 15 % under 987/2009, 20 % here;
-- insured in Germany: 20 % in both.
#guard Reimbursements.reductionBp .pensioner (Reimbursements.inAnnexIV ⟨2027, 1, 1⟩ .IT) == 1500
#guard Reimbursements.reductionBp .pensioner (Reimbursements.inAnnexIV ⟨2027, 1, 1⟩ .DE) ==
  reductionBp

/-! ## Art. 99: administration costs -/

-- An agreed increase of 5 % on 1 000 euros.
#guard withAdministrationCosts 100000 500 == 105000

/-! ## Art. 100: late claims -/

-- Benefits provided in 2005: the three years end on Wednesday 31 December 2008.
#guard !mayDisregard .frenchText [] false 2005 ⟨2000, 1, 1⟩ ⟨2008, 12, 31⟩
-- The English text, comparing calendar years, lets any claim submitted in 2008 be disregarded,
-- for example on 2 June 2008; not one submitted in 2007.
#guard mayDisregard .englishText [] false 2005 ⟨2000, 1, 1⟩ ⟨2008, 6, 2⟩
#guard !mayDisregard .frenchText [] false 2005 ⟨2000, 1, 1⟩ ⟨2008, 6, 2⟩
#guard !mayDisregard .englishText [] false 2005 ⟨2000, 1, 1⟩ ⟨2007, 12, 31⟩
-- From 1 January 2009 both readings let it be disregarded.
#guard mayDisregard .frenchText [] false 2005 ⟨2000, 1, 1⟩ ⟨2009, 1, 1⟩
-- Benefits provided in 2008: 31 December 2011 is a Saturday; under Art. 3(4) of Regulation
-- 1182/71 the period ends on Monday 2 January 2012.
#guard !mayDisregard .frenchText [] false 2008 ⟨2000, 1, 1⟩ ⟨2012, 1, 2⟩
-- Para. 2: lump sums whose average costs were published on 15 March 2007: the three years end
-- on Monday 15 March 2010.
#guard !mayDisregard .frenchText [] true 2004 ⟨2007, 3, 15⟩ ⟨2010, 3, 15⟩
#guard mayDisregard .frenchText [] true 2004 ⟨2007, 3, 15⟩ ⟨2010, 3, 16⟩
-- "May be disregarded": settled if the debtor institution does not invoke the limit.
#guard settled .frenchText [] false 2005 ⟨2000, 1, 1⟩ ⟨2010, 1, 4⟩ false
#guard !settled .frenchText [] false 2005 ⟨2000, 1, 1⟩ ⟨2010, 1, 4⟩ true

-- Against Art. 67 of 987/2009. Benefits provided in March 2005, recorded in the accounts in
-- September 2009, claimed on 15 June 2010: in time under Art. 67(1) (12 months from the end of
-- the half-year of recording), late under Art. 100 (counted from the year of provision).
#guard Reimbursements.considered [] ⟨2010, 6, 15⟩ (Reimbursements.actualClaimEnd ⟨2009, 9, 1⟩ none)
#guard mayDisregard .frenchText [] false 2005 ⟨2000, 1, 1⟩ ⟨2010, 6, 15⟩
-- Provided and recorded in March 2005, claimed on 1 June 2007: lapsed under Art. 67(4), in time
-- under Art. 100.
#guard !Reimbursements.considered [] ⟨2007, 6, 1⟩ (Reimbursements.actualClaimEnd ⟨2005, 3, 1⟩ none)
#guard !mayDisregard .frenchText [] false 2005 ⟨2000, 1, 1⟩ ⟨2007, 6, 1⟩

/-! ## Arts. 101 and 102: statement of claims and refund procedure -/

/-- Illustrative claims between institutions. -/
def claims : List YearClaim :=
  [⟨2005, ⟨.ES, .FR, 1000000, .settled⟩⟩, ⟨2005, ⟨.ES, .FR, 500000, .pending⟩⟩,
   ⟨2005, ⟨.FR, .ES, 300000, .pending⟩⟩, ⟨2006, ⟨.ES, .FR, 700000, .pending⟩⟩]

-- Art. 101(1): three claims in the statement for 2005.
#guard (statementOf 2005 claims).length == 3
-- Art. 102(2): France owes Spain 15 000 euros for 2005, Spain owes France 3 000 euros; each
-- pays in full, where the new Art. 66(2) of 987/2009 allows offsetting down to 12 000 euros.
#guard owed .FR .ES (statementOf 2005 claims) == 1500000
#guard owed .ES .FR (statementOf 2005 claims) == 300000
#guard transfers 1500000 300000 == (1500000, 300000)
#guard Reimbursements.transfers .amended true 1500000 300000 == (1200000, 0)

-- Art. 102(3): benefits provided in March 2005 are refunded between 1 July and 31 December
-- 2005; those of September 2005 in the first half of 2006.
#guard refundStart ⟨2005, 3, 10⟩ == ⟨2005, 7, 1⟩
#guard refundEnd ⟨2005, 3, 10⟩ == ⟨2005, 12, 31⟩
#guard refundStart ⟨2005, 9, 10⟩ == ⟨2006, 1, 1⟩
#guard refundEnd ⟨2005, 9, 10⟩ == ⟨2006, 6, 30⟩
-- Art. 102(5): an agreed time limit replaces it.
#guard refundDeadline (some ⟨2006, 3, 31⟩) ⟨2005, 3, 10⟩ == ⟨2006, 3, 31⟩
-- Art. 102(4): advances on 1 January and 1 July; advances of 18 000 euros against a lump sum of
-- 19 200 euros leave 1 200 euros to pay.
#guard advanceDates 2005 == [⟨2005, 1, 1⟩, ⟨2005, 7, 1⟩]
#guard lumpBalance 1920000 1800000 == (120000, 0)

/-! ## Art. 105: checks and examinations -/

-- A medical examination charged 250 euros: refunded, unless waived (Annex 5).
#guard refund105 25000 none == 25000
#guard refund105 25000 (some .waiver) == 0
-- Art. 87(6) of 987/2009: no refund from 1 November 2026 where the findings are used for the
-- examining institution's own benefits; Art. 105 has no such rule.
#guard CoordinationCooperation.checkRefund ⟨2026, 12, 1⟩ 25000 true == 0

/-! ## Art. 106: cash benefits paid abroad -/

-- Germany pays 500 euros to a recipient in Austria and 300 euros at home: 500 euros notified.
#guard cashAbroad .DE [⟨.DE, .AT, 50000⟩, ⟨.DE, .DE, 30000⟩, ⟨.FR, .AT, 10000⟩] == 50000

/-! ## Art. 107: currency conversion -/

-- Para. 2: rates applicable in May 2007 are based on January 2007 and published in February.
#guard referenceMonth ⟨2007, 5, 10⟩ == (2007, 1)
#guard publicationMonth ⟨2007, 5, 10⟩ == (2007, 2)
-- Rates applicable in February 2007 are based on October 2006, published in November 2006.
#guard referenceMonth ⟨2007, 2, 1⟩ == (2006, 10)
#guard publicationMonth ⟨2007, 2, 1⟩ == (2006, 11)
-- Para. 1: Art. 70(1) of the Regulation, on the date fixed by the Administrative Commission.
#guard rateSource (some .art70_1) ⟨2007, 5, 10⟩ ⟨2007, 6, 1⟩ == .quarterlyAverage 2007 1
-- Para. 6 and Wagener: family allowances for the differential supplement (Art. 10 of the
-- implementing Regulation, not in para. 1) at the official rate on the day of payment.
#guard rateSource none ⟨2007, 5, 10⟩ ⟨2007, 6, 1⟩ == .dayOfPayment ⟨2007, 6, 1⟩
-- Art. 90 of 987/2009: the reference rate on the date fixed by the Administrative Commission.
#guard rateSource987 ⟨2011, 6, 1⟩ == .referenceRateOn ⟨2011, 6, 1⟩
-- Conversion of 1 000 Swiss francs at 0.8 euro per franc: 800 euros.
#guard convert 100000 8 10 == 80000

end EuLaw.Social.OldReimbursementsTests
