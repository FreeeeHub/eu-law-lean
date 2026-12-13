import EuLawLean.Institutions.StaffSocialSecurity

/-!
# Tests: Staff Regulations, family allowances, sickness and accident cover

Arts. 67, 68, 68a, 70 and 72 to 76, Annex VII Arts. 1 to 3 and Annex IVa.

Amounts are in euro cents. Salaries are those of the Art. 66 table "1.7.2025"; the allowance
amounts are those of the 2025 update. Officials, families, incomes, expenses, contribution rates,
weightings and national benefits are illustrative: the sickness contribution rate is fixed by the
joint rules and is not taken from them here.
-/

namespace EuLaw.Institutions.StaffSocialSecurity.Tests

open EuLaw.Time EuLaw.Institutions.StaffRegulations EuLaw.Institutions.StaffSocialSecurity

/-- AD 5 step 1, the usual entry grade for graduates: EUR 6 152.64. -/
def ad5 : Nat := 615264

#guard basicSalary ⟨.AD, 5⟩ 1 == some ad5

/-! ## Annex VII Art. 1: household allowance -/

-- EUR 241.21 plus 2 % of EUR 6 152.64 (EUR 123.05, rounded down): EUR 364.26.
#guard householdAllowanceAmount ad5 == 36426

-- (a) A married official whose spouse does not work.
#guard householdEntitled { married := true }
-- An unmarried official without children or partner: no ground.
#guard !householdEntitled { married := false }
-- (b) A divorced official with one dependent child.
#guard householdEntitled { married := false, dependentChildren := 1 }
-- (d) An official who actually assumes family responsibilities, by special decision.
#guard householdEntitled { married := false, specialDecision := true }

-- (c) Registered partners meeting the four conditions.
def partners : Partnership :=
  { legalDocument := true, noOtherRelationship := true, notRelated := true,
    accessToMarriage := false }
#guard householdEntitled { married := false, partnership := some partners }
-- The same couple with practical and effective access to marriage: no allowance under (c) ...
def marriageable : Partnership := { partners with accessToMarriage := true }
#guard !householdEntitled { married := false, partnership := some marriageable }
-- ... but the allowance under (b) if they have a dependent child.
#guard householdEntitled
  { married := false, partnership := some marriageable, dependentChildren := 1 }
-- Partners who are siblings fail condition (iii).
#guard !householdEntitled
  { married := false, partnership := some { partners with notRelated := false } }

-- Art. 1(3): twelve times AST 3 step 2 (EUR 5 008.16) is EUR 60 097.92 at weighting 100.
#guard spouseIncomeThreshold 10000 == 6009792
-- A spouse earning EUR 70 000 a year, no children: no allowance ...
#guard !householdEntitled { married := true, spouseIncome := 7000000 }
-- ... unless the couple has a child, or by special decision.
#guard householdEntitled { married := true, spouseIncome := 7000000, dependentChildren := 1 }
#guard householdEntitled { married := true, spouseIncome := 7000000, incomeSpecialDecision := true }
-- A spouse earning EUR 58 000 in a country with an illustrative weighting of 95: the threshold
-- falls to EUR 57 093.02, so the allowance is lost; at weighting 100 it is kept.
#guard spouseIncomeThreshold 9500 == 5709302
#guard !householdEntitled { married := true, spouseIncome := 5800000, spouseWeighting := 9500 }
#guard householdEntitled { married := true, spouseIncome := 5800000 }
-- The income test also applies to a recognised partner, treated as a spouse (Art. 1d(1)).
#guard !householdEntitled
  { married := false, partnership := some partners, spouseIncome := 7000000 }

-- Art. 1(4): two officials married to each other; the one with the higher salary receives it.
#guard couplePayee ad5 800000 == (false, true)
#guard couplePayee 800000 ad5 == (true, false)
#guard coupleHouseholdAllowance ad5 800000 == householdAllowanceAmount 800000

-- Art. 1(5): the children live with two different persons, two with one and one with the
-- other: the allowance is divided two thirds and one third.
#guard splitByChildren 36426 [2, 1] == [24284, 12142]
-- Three equal shares of EUR 100: the cent lost to rounding is not paid.
#guard (splitByChildren 10000 [1, 1, 1]).sum == 9999
-- The custodian is an official entitled in her own right: the higher of the two only.
#guard custodianHousehold 40000 36426 == 40000

/-! ## Annex VII Art. 2 and Art. 67(3): dependent child allowance -/

-- A child of ten: EUR 527.06.
#guard ({ link := .ownChild, age := 10 } : Child).allowance == 52706
-- A student of 20, on application: due; without application: not due.
#guard ({ link := .ownChild, age := 20, training := true, applied := true } : Child).allowance
  == 52706
#guard ({ link := .ownChild, age := 20, training := true } : Child).allowance == 0
-- At 26 the training no longer counts.
#guard ({ link := .ownChild, age := 26, training := true, applied := true } : Child).allowance
  == 0
-- Art. 2(5): a son of 30 prevented by invalidity from earning a livelihood.
#guard ({ link := .ownChild, age := 30, unableToEarn := true } : Child).allowance == 52706
-- A child of the spouse not actually maintained by the official.
#guard ({ link := .ownChild, age := 8, maintained := false } : Child).allowance == 0
-- Guardianship under the law of a Member State counts; under the law of a third country it does
-- not (T-283/17 SH v Commission).
#guard ({ link := .guardianship true, age := 12 } : Child).allowance == 52706
#guard ({ link := .guardianship false, age := 12 } : Child).allowance == 0
-- Art. 67(3): disability, heavy expenditure and decision: doubled.
def disabledChild : Child :=
  { link := .ownChild, age := 9, disability := true, heavyExpenditure := true,
    doublingDecision := true }
#guard disabledChild.allowance == 105412
-- Without proof of heavy expenditure: single allowance (T-671/24 GY v Commission).
#guard { disabledChild with heavyExpenditure := false }.allowance == 52706
-- Art. 2(4): a parent whom the official must maintain at heavy expense, by special decision.
#guard ({ legalResponsibility := true, heavyExpenditure := true, specialDecision := true }
  : AssimilatedPerson).treated
#guard !({ legalResponsibility := true, heavyExpenditure := true, specialDecision := false }
  : AssimilatedPerson).treated
#guard ({ legalResponsibility := true, heavyExpenditure := true, specialDecision := true }
  : AssimilatedPerson).allowance == 52706
-- Art. 2(6): both parents, in two institutions, claim child 1: one allowance.
#guard childAllowancesPaid [1, 1] == 52706
#guard childAllowancesPaid [1, 2, 1, 2] == 105412

/-! ## Annex VII Art. 3: education allowance -/

-- A pupil of eight at a fee-charging primary school, fees EUR 400 and transport EUR 50: capped
-- at EUR 357.62.
#guard educationAllowance
  { age := 8, attends := some .primary, feeCharging := true, fees := 40000, transport := 5000 }
  == 35762
-- A free school: only the transport counts.
#guard educationAllowance
  { age := 8, attends := some .primary, fees := 40000, transport := 3000 } == 3000
-- 50 km from a European school: the ceiling doubles and the fee condition does not apply.
#guard educationAllowance
  { age := 12, attends := some .secondary, fees := 60000, distance := true } == 60000
#guard educationAllowance
  { age := 12, attends := some .secondary, fees := 90000, distance := true } == 71524
-- A university student: higher education needs no fee condition.
#guard educationAllowance { age := 20, attends := some .higherEducation, fees := 20000 } == 20000
-- Art. 3(2): a child of three, and a child of six not yet at school.
#guard educationAllowance { age := 3, attends := none } == 12876
#guard educationAllowance { age := 6, attends := none } == 12876
-- A young person of 19 who has left school: nothing, not the flat amount.
#guard educationAllowance { age := 19, attends := none, leftSchool := true } == 0
-- A student of 27: the allowance ended at 26.
#guard educationAllowance { age := 27, attends := some .higherEducation, fees := 20000 } == 0
-- Art. 3(1), second subparagraph: primary school from September 2020, education finished in
-- June 2033, born in March 2014.
#guard educationPeriod ⟨2020, 9, 1⟩ ⟨2033, 6, 30⟩ ⟨2014, 3, 10⟩ ⟨2020, 9, 15⟩
#guard !educationPeriod ⟨2020, 9, 1⟩ ⟨2033, 6, 30⟩ ⟨2014, 3, 10⟩ ⟨2020, 8, 31⟩
#guard educationPeriod ⟨2020, 9, 1⟩ ⟨2033, 6, 30⟩ ⟨2014, 3, 10⟩ ⟨2033, 6, 1⟩
#guard !educationPeriod ⟨2020, 9, 1⟩ ⟨2033, 6, 30⟩ ⟨2014, 3, 10⟩ ⟨2033, 7, 1⟩
-- A student born in March 2000 still studying in 2027: the allowance ends in March 2026.
#guard educationPeriod ⟨2006, 9, 1⟩ ⟨2027, 6, 30⟩ ⟨2000, 3, 10⟩ ⟨2026, 3, 31⟩
#guard !educationPeriod ⟨2006, 9, 1⟩ ⟨2027, 6, 30⟩ ⟨2000, 3, 10⟩ ⟨2026, 4, 1⟩

/-! ## Arts. 67(2), 67(4) and 68: other sources and payment to another person -/

def family : FamilyAllowances := { household := 36426, dependentChild := 52706, education := 35762 }

-- A national child benefit of EUR 300 and a study grant of EUR 154.17 a month (the grant of
-- EUR 1 850 a year in F-83/10 Giannakouris).
def national : List OtherAllowance :=
  [{ kind := .dependentChild, amount := 30000 }, { kind := .education, amount := 15417 }]
#guard netAllowance family national .household == 36426
#guard netAllowance family national .dependentChild == 22706
#guard netAllowance family national .education == 20345
#guard netTotal family national == 79477
-- A national child benefit of EUR 600 wipes out the dependent child allowance but not the
-- household allowance: EUR 721.88 against EUR 648.94 if pooled.
def largeChildBenefit : List OtherAllowance := [{ kind := .dependentChild, amount := 60000 }]
#guard netTotal family largeChildBenefit == 72188
#guard family.household + family.dependentChild + family.education
  - otherTotal largeChildBenefit == 64894

-- Art. 67(4): the child allowance paid to the other parent in a country with an illustrative
-- weighting of 95, and outside the Union (weighting 100).
#guard paidToOtherPerson 52706 (some 9500) == 50070
#guard paidToOtherPerson 52706 none == 52706

-- Art. 68: the allowances continue under Art. 41.
#guard familyAllowancesContinue .art41Allowance
#guard !familyAllowancesContinue .other

/-! ## Art. 68a and Annex IVa: part-time work -/

-- An AD 5 official, married, one child, working 80 %.
def ad5Pay : Pay :=
  { basic := ad5, householdBasic := 24121, householdSalaryPart := 12305,
    dependentChild := 52706 }
#guard ad5Pay.full == 704396
-- 80 % of basic salary and 2 % part (EUR 5 020.55), plus EUR 241.21 and EUR 527.06 in full.
#guard partTimePay ad5Pay 8000 == 578882
#guard partTimeAllowed 5000
#guard !partTimeAllowed 4000
-- Annex IVa Art. 4: half time before retirement, service percentage 40 %: 60 % applies; 60 %:
-- 70 % applies.
#guard halfTimeBasic ad5 4000 == 369158
#guard halfTimeBasic ad5 6000 == 430684
-- After a year of half time at 60 %, not retiring: repay what exceeded 50 %.
#guard halfTimeRepayment (12 * 369158) (12 * ad5) false == 738312
#guard halfTimeRepayment (12 * 369158) (12 * ad5) true == 0

/-! ## Art. 70: death -/

-- Death on 15 January 2027: full remuneration until 30 April 2027; the following day is the
-- first day of the fourth month.
#guard remunerationEnd ⟨2027, 1, 15⟩ == ⟨2027, 4, 30⟩
#guard (remunerationEnd ⟨2027, 1, 15⟩).addDays 1 == ⟨2027, 5, 1⟩
-- Death on 3 November 2027: until 29 February 2028 (a leap year).
#guard remunerationEnd ⟨2027, 11, 3⟩ == ⟨2028, 2, 29⟩
#guard (remunerationEnd ⟨2027, 11, 3⟩).addDays 1 == ⟨2028, 3, 1⟩
-- Monthly remuneration of EUR 7 000: four monthly amounts, none without spouse or child.
#guard art70Amount 700000 true == 2800000
#guard art70Amount 700000 false == 0

/-! ## Art. 72: sickness insurance -/

-- An expenditure of EUR 1 000 recognised by the joint rules.
#guard reimbursement {} 100000 == 80000
#guard reimbursement { listedService := true } 100000 == 85000
#guard reimbursement { fullRateCase := true } 100000 == 100000
-- Cancer treatment in hospital, but following an occupational disease under Art. 73: 85 %.
#guard reimbursement { fullRateCase := true, listedService := true, art73 := true } 100000
  == 85000
#guard reimbursement { fullRateCase := true, art73 := true } 100000 == 80000

-- Insured persons.
#guard insured (.spouse false)
#guard !insured (.spouse true)
#guard insured (.partner marriageable false)
#guard !insured (.partner { partners with legalDocument := false } false)

-- The official's share with an illustrative total rate of 5.1 %: one third (EUR 104.59) ...
#guard officialShare 510 ad5 == 10459
-- ... and with an illustrative rate of 9 %, the 2 % ceiling (EUR 123.05).
#guard officialShare 900 ad5 == 12305

-- Art. 72(1a): service ends on 31 March 2027; application by 30 April 2027.
#guard applicationDeadline ⟨2027, 3, 31⟩ == ⟨2027, 4, 30⟩
#guard applicationDeadline ⟨2027, 1, 15⟩ == ⟨2027, 2, 28⟩
def leaver : Leaver :=
  { termination := ⟨2027, 3, 31⟩, application := ⟨2027, 4, 30⟩, gainful := false }
#guard leaverCovered leaver ⟨2027, 9, 30⟩
#guard !leaverCovered leaver ⟨2027, 10, 1⟩
#guard !leaverCovered { leaver with application := ⟨2027, 5, 2⟩ } ⟨2027, 6, 1⟩
#guard !leaverCovered { leaver with gainful := true } ⟨2027, 6, 1⟩
-- Serious illness notified in time: neither limit applies.
#guard leaverCovered { leaver with seriousIllness := true } ⟨2028, 6, 1⟩
-- Art. 72(1b): divorce decree absolute on 10 June 2027: covered for one year.
#guard exDependantCovered ⟨2027, 6, 10⟩ ⟨2028, 6, 9⟩ false
#guard !exDependantCovered ⟨2027, 6, 10⟩ ⟨2028, 6, 10⟩ false

-- Art. 72(2a) and (2b): early retirement with EUR 3 000 paid and EUR 3 500 before the
-- reduction: the base is raised to AST 1 step 1 (EUR 3 754.39).
#guard contributionBase .retiredEarly { pension := 300000, pensionBeforeReduction := 350000 }
  == 375439
#guard contributionBase .retiredEarly { pension := 450000, pensionBeforeReduction := 500000 }
  == 500000
-- A survivor's pension of EUR 2 000 is also raised; an invalidity allowance is not.
#guard contributionBase .survivorOfServing { pension := 200000 } == 375439
#guard contributionBase .invalidityAllowance { pension := 300000 } == 300000
-- Art. 72(2c): dismissed under Art. 51, last salary AST 3 step 2, half of an illustrative 5.1 %.
#guard formerShare .dismissedArt51 510 { pension := 0, lastBasicSalary := 500816 } == 12770
-- An orphan of a former official who left early is covered only on application.
#guard !formerCovered .orphanOfEarlyLeaver false false
#guard formerCovered .orphanOfEarlyLeaver false true
#guard !formerCovered .retiredEarly true false
#guard formerCovered .retiredAtPensionableAge true false

-- Art. 72(3): EUR 4 000 not reimbursed over twelve months exceeds half of EUR 6 152.64; EUR 3 000
-- does not.
#guard specialReimbursementDue 400000 ad5
#guard !specialReimbursementDue 300000 ad5

-- Art. 72(4): the spouse's national scheme pays EUR 700 of EUR 1 000; the Union scheme would pay
-- EUR 850 and pays the difference, EUR 150.
#guard jsisAfterOther 85000 70000 == 15000
#guard jsisAfterOther 85000 90000 == 0

/-! ## Art. 73: occupational disease and accident -/

def annualAd5 : Nat := annualBasic (List.replicate 12 ad5)
#guard annualAd5 == 7383168
-- Death lump sum: five annual salaries, EUR 369 158.40.
#guard deathLumpSum annualAd5 == 36915840
-- The law of succession gives the spouse 10 %: raised to 25 %; 50 %: kept.
#guard spouseShare (deathLumpSum annualAd5) 3691584 == 9228960
#guard spouseShare (deathLumpSum annualAd5) 18457920 == 18457920
-- No spouse or children, a grandchild: other descendants.
#guard deathBeneficiaries false true true == .otherDescendants
#guard deathBeneficiaries false false false == .institution
-- Total permanent invalidity: eight annual salaries; partial at 15 % on the scale.
#guard totalInvalidityLumpSum annualAd5 == 59065344
#guard partialInvalidityLumpSum annualAd5 1500 == 8859801
-- The official's contribution of EUR 10 asked by the rules is capped at 0.1 %, EUR 6.15.
#guard accidentShare 1000 ad5 == 615
-- Hospital costs of EUR 2 000 after an accident: Art. 72 pays 85 %, Art. 73 the remaining
-- EUR 300.
#guard accidentExpenseCover 200000 170000 30000 == 30000
#guard !accidentCovered ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩
#guard accidentCovered ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩

/-! ## Arts. 74 to 76 -/

#guard birthGrantPaid .birth 1 0 == 19831
-- A national birth grant of EUR 100 is deducted.
#guard birthGrantPaid .birth 1 10000 == 9831
-- Both parents are officials: one grant.
#guard birthGrantPaid .birth 2 0 == 19831
-- Adoption of a dependent child of four; a child of five gives no grant.
#guard birthGrantPaid (.adoption 4 true) 1 0 == 19831
#guard birthGrantPaid (.adoption 5 true) 1 0 == 0
-- Termination of pregnancy after six and after seven completed months.
#guard birthGrantPaid (.terminationOfPregnancy 6) 1 0 == 0
#guard birthGrantPaid (.terminationOfPregnancy 7) 1 0 == 19831

-- Art. 75: an official dies on mission; a dependent parent living elsewhere.
#guard bodyTransport .official true == some .placeOfDeathToOrigin
#guard bodyTransport .official false == some .employmentToOrigin
#guard bodyTransport .spouse true == some .employmentToOrigin
#guard bodyTransport (.otherDependant false) false == none
#guard bodyTransport (.otherDependant true) false == some .employmentToOrigin

-- Art. 76: a former official in difficulty because of a disability.
#guard aidPossible .formerOfficial (some .disability) true
#guard !aidPossible .formerOfficial none true
#guard !aidPossible .other (some .familyCircumstances) true

end EuLaw.Institutions.StaffSocialSecurity.Tests
