import EuLawLean.Social.AccidentsAtWork

/-!
# Tests: accidents at work, occupational diseases and death grants (Regulation 883/2004)

Concrete cases checked at build time for Arts. 36 to 43. Amounts are illustrative monthly
amounts in euros, not actual national figures. Whether a Member State insures against accidents
at work, what its legislation covers and which conditions it sets are national law: the inputs
used here are assumptions of each case, not statements about the legislations named.
-/

namespace EuLaw.Social.AccidentsAtWorkTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.AccidentsAtWork

/-! ## Art. 36: benefits in kind -/

-- A worker employed in Luxembourg (competent) who lives in France is injured at work. Treated
-- in France, the State of residence: the French institution provides the special benefits in
-- kind under French legislation, on behalf of the Luxembourg institution, which bears the cost
-- (Arts. 17 and 36(2)).
def frontier : Case :=
  { date := ⟨2026, 12, 12⟩, competent := .LU, residence := .FR, place := .FR }
#guard benefitsInKind .literal frontier ==
  some { provider := .FR, providerBranch := .accidentsAtWork, legislation := .FR, payer := .LU,
         payerBranch := .accidentsAtWork, basis := .residence }

-- The same person treated in Luxembourg: the Luxembourg institution provides at its own
-- expense (Art. 18(1)), and nothing is reimbursed.
def frontierInLU : Case := { frontier with place := .LU }
#guard (benefitsInKind .literal frontierInLU).map (·.basis) == some .stayInCompetent
#guard (benefitsInKind .literal frontierInLU).map (reimbursement · 2500 .none) == some 0

-- On holiday in Spain, the person needs follow-up care for the injury: the Spanish institution
-- provides it on behalf of the Luxembourg institution, under either reading (Arts. 19(1) and
-- 36(2)).
def holiday : Case := { frontier with place := .ES, purpose := .stay (some .medical) }
#guard (benefitsInKind .literal holiday).map (·.provider) == some .ES
#guard (benefitsInKind .necessityApplies holiday).map (·.payer) == some .LU

-- During the stay the person seeks care that has not become necessary there: the literal
-- reading of Art. 36(2) gives the special benefits in kind; the other reading does not.
def holidayNotNecessary : Case := { holiday with purpose := .stay none }
#guard (benefitsInKind .literal holidayNotNecessary).isSome
#guard (benefitsInKind .necessityApplies holidayNotNecessary).isNone

-- The person goes to Belgium to be operated on, without authorisation: no right under the
-- Chapter (Art. 20(1)). With the authorisation, the Belgian institution provides the care.
def surgery : Case := { frontier with place := .BE, purpose := .treatment .medical }
#guard (benefitsInKind .literal surgery).isNone
#guard (benefitsInKind .literal { surgery with authorised := true }).map (·.basis) ==
  some .authorisedTreatment

-- Travel to receive long-term care benefits in kind of an accidents at work scheme (assuming
-- the scheme provides them): authorisation needed in December 2026, not from 2 November 2028,
-- when the benefits are due as for a stay (Arts. 19(1) and 20(1) as amended by Regulation (EU)
-- 2026/2359).
def care2026 : Case := { frontier with place := .BE, purpose := .treatment .longTermCare }
def care2029 : Case := { care2026 with date := ⟨2029, 3, 1⟩ }
#guard (benefitsInKind .literal care2026).isNone
#guard (benefitsInKind .literal care2029).map (·.basis) == some .stay
#guard care2029.version == .reformed
-- 1 November 2028 is still under the former text, 2 November 2028 under the new one.
#guard ({ care2026 with date := ⟨2028, 11, 1⟩ } : Case).version == .current
#guard ({ care2026 with date := ⟨2028, 11, 2⟩ } : Case).version == .reformed

/-! ## Art. 36(2a): authorisation -/

-- The treatment is not among the benefits of the State of residence and cannot be given there
-- in time: Art. 20(2) does not compel the authorisation, Art. 36(2a) does.
#guard !art20MustGrant false false
#guard art36MustGrant true false
#guard authorisationGranted true false false
-- Available in time at home: the competent institution decides.
#guard !authorisationGranted true true false
#guard authorisationGranted true true true

/-! ## Art. 40(1) and (2): no insurance against accidents at work -/

-- Assume the State of residence has no insurance against accidents at work: its sickness
-- institution provides the benefits, still on behalf of the competent institution (Art. 40(1)).
#guard (benefitsInKind .literal { frontier with insuranceAtPlace := false }).map
  (·.providerBranch) == some .sickness

-- Assume the competent State has no such insurance. A person entitled there to sickness
-- benefits in kind, injured during a stay abroad: the Chapter applies and the sickness
-- institution of the competent State bears the cost (Art. 40(2)).
def noInsurance : Case := { holiday with insuranceInCompetent := false, sicknessEntitled := true }
#guard (benefitsInKind .literal noInsurance).map (·.payerBranch) == some .sickness
-- Not entitled to sickness benefits in kind there: no right under the Chapter.
#guard (benefitsInKind .literal { noInsurance with sicknessEntitled := false }).isNone
-- Injured in the competent State itself: Art. 40(2) does not extend the Chapter.
#guard (benefitsInKind .literal { noInsurance with occurredAbroad := false }).isNone

/-! ## Art. 36(3) and Art. 21: cash benefits -/

-- Daily allowances of the Luxembourg institution, paid directly, or by the French institution
-- by agreement, in both cases under Luxembourg legislation and at Luxembourg's expense.
#guard cashBenefits .LU .FR false == { provider := .LU, legislation := .LU, payer := .LU }
#guard cashBenefits .LU .FR true == { provider := .FR, legislation := .LU, payer := .LU }

-- Average income over the reference period: 6 months in Luxembourg at 4200 a month, 6 months
-- earlier in France at 2400 a month. Only the Luxembourg periods count: 4200.
def incomes : List IncomePeriod :=
  [{ state := .FR, months := 6, income := 14400 }, { state := .LU, months := 6, income := 25200 }]
#guard averageIncome .LU incomes == some 4200
#guard averageIncome .DE incomes == none

/-! ## Art. 37: transport -/

-- An injured frontier worker is driven home to France: no authorisation needed.
#guard transportCostsMet
  { competent := .LU, residence := .FR, destination := .FR, legislationProvides := true,
    frontierWorker := true }
-- A posted worker injured in Luxembourg, residing in Portugal, needs prior authorisation.
def posted : Transport :=
  { competent := .LU, residence := .PT, destination := .PT, legislationProvides := true }
#guard !transportCostsMet posted
#guard transportCostsMet { posted with authorised := true }
-- A transport to a hospital in a third Member State is not covered by Art. 37(1).
#guard !transportCostsMet { posted with authorised := true, destination := .ES }

-- The body of a worker killed in an accident in Luxembourg, residing in Portugal, is taken to
-- Portugal for burial (Art. 37(2)); burial in Spain is not covered.
def body : BodyTransport :=
  { competent := .LU, residenceAtAccident := .PT, burial := .PT, legislationProvides := true }
#guard bodyTransportCostsMet body
#guard !bodyTransportCostsMet { body with burial := .ES }

/-! ## Art. 38: exposure in several Member States -/

-- A miner exposed to silica in Poland, then Germany, then Belgium, who develops silicosis.
-- Belgium, the last State, pays if its conditions are satisfied; otherwise Germany.
def miner (be : Bool) : List Exposure :=
  [{ state := .PL, conditionsSatisfied := true }, { state := .DE, conditionsSatisfied := true },
   { state := .BE, conditionsSatisfied := be }]
#guard art38State (miner true) == some .BE
#guard art38State (miner false) == some .DE
-- Alternation: Belgium, Germany, Belgium again; only Germany's conditions satisfied.
#guard art38State
  [{ state := .BE, conditionsSatisfied := false }, { state := .DE, conditionsSatisfied := true },
   { state := .BE, conditionsSatisfied := false }] == some .DE
#guard art38State [{ state := .BE, conditionsSatisfied := false }] == none

/-! ## Art. 39: aggravation -/

-- A Belgian occupational disease pension of 400. The disease worsens.
-- (a) No exposing activity elsewhere since: Belgium pays 600, taking the aggravation into
-- account.
def belgian : Aggravation :=
  { first := .BE, activityElsewhere := none, firstWithout := 400, firstWith := 600 }
#guard aggravationPayments belgian == [(.BE, 600)]
-- (b) The person worked in a German mine meanwhile: Belgium keeps paying 400; Germany pays the
-- difference between what its legislation would give after (450) and before (300): 150.
def withGermany : Aggravation :=
  { belgian with activityElsewhere := some .DE, secondBefore := 300, secondAfter := 450 }
#guard aggravationPayments withGermany == [(.BE, 400), (.DE, 150)]
-- (c) A national rule cutting each benefit by 50 cannot be invoked under point (b) ...
#guard paidAfterNationalRules withGermany (fun _ a => a - 50) == [(.BE, 400), (.DE, 150)]
-- ... whereas Art. 39(c) does not prevent it under point (a).
#guard paidAfterNationalRules belgian (fun _ a => a - 50) == [(.BE, 550)]
-- If the second legislation gives no more after the aggravation, the supplement is zero.
#guard supplement 450 450 == 0

/-! ## Art. 40(3): earlier or later accidents -/

#guard foreignAccidentEquivalent false false
#guard !foreignAccidentEquivalent true false
#guard !foreignAccidentEquivalent false true

/-! ## Art. 41: reimbursement -/

-- The French institution provided care for 2500 on behalf of the Luxembourg institution.
def french : Provision :=
  { provider := .FR, providerBranch := .accidentsAtWork, legislation := .FR, payer := .LU,
    payerBranch := .accidentsAtWork, basis := .residence }
#guard reimbursement french 2500 .none == 2500
#guard reimbursement french 2500 .waiver == 0
#guard reimbursement french 2500 (.otherMethod 2200) == 2200
-- Actual costs even for a Member State that uses fixed amounts for sickness benefits.
#guard accidentsBasis true == .actualExpenditure
#guard sicknessBasis true == .fixedAmounts

/-! ## Arts. 42 and 43: death grants -/

-- A worker insured in France dies on holiday in Spain; the legislation requires the death to
-- occur in France (assumption): the death is deemed to have occurred in France.
#guard art42Met .FR { deathInTerritory := true } .ES .FR .FR
-- The widow lives in Portugal; a condition that she live in France does not apply.
#guard art42Met .FR { entitledResident := true } .FR .PT .FR
-- A pensioner with a German pension only, resident in Spain and not entitled to benefits in
-- kind there in his own right: the German institution bears the cost of his benefits in kind
-- (Art. 24), so it provides the death grant, as though he had resided in Germany.
def retiree : EuLaw.Social.PensionersSickness.Pensioner :=
  { residence := .ES, entitledInResidence := false, residenceBasedScheme := false,
    pensions := [{ state := .DE, entitledInKind := true, months := 480, lastSubject := 1 }] }
#guard art43State retiree == some .DE
#guard art43Met .DE { deceasedResident := true } .ES .ES .ES
-- With a Spanish pension as well and a right in Spain, Art. 23 applies: no Art. 43 case.
def retireeInSpain : EuLaw.Social.PensionersSickness.Pensioner :=
  { residence := .ES, entitledInResidence := true, residenceBasedScheme := false,
    pensions := [{ state := .ES, entitledInKind := true, months := 120, lastSubject := 2 },
                 { state := .DE, entitledInKind := true, months := 360, lastSubject := 1 }] }
#guard art43State retireeInSpain == none

end EuLaw.Social.AccidentsAtWorkTests
