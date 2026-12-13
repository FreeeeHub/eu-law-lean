import EuLawLean.Social.ImplementingFinalProvisions
import EuLawLean.Social.SicknessProcedure
import EuLawLean.Social.Reimbursements

/-!
# Tests: Title V of Regulation (EC) No 987/2009 (Arts. 87 to 97)

Concrete cases checked at build time. Amounts and exchange rates are illustrative, not actual
figures; amounts are in cents, rates in ten-thousandths of a unit of the currency per euro.
"Basic Regulation" means Regulation (EC) No 883/2004.
-/

namespace EuLaw.Social.ImplementingFinalProvisionsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.ImplementingFinalProvisions

/-! ## Art. 97: the table of the second paragraph -/

-- The letters run (a) to (q) in point (1) and (a) to (v) in point (2).
#guard point1.map (·.letter) == "abcdefghijklmnopq".toList.map some
#guard point2.map (·.letter) == "abcdefghijklmnopqrstuv".toList.map some
-- Art. 87(4) and (6) are in point (1)(l); the other paragraphs of Art. 87 were not amended.
#guard stageOf (.art ⟨87, false⟩ (some (p 6))) == some .point1
#guard stageOf (.art ⟨87, false⟩ (some (p 1))) == none
-- Art. 87 as a whole is not listed, only two of its paragraphs.
#guard stageOf (.art ⟨87, false⟩ none) == none
-- Art. 87a, Art. 92 (its deletion), Art. 94a and Annex 1: point (1).
#guard stageOf (.art ⟨87, true⟩ none) == some .point1
#guard stageOf (.art ⟨92, false⟩ none) == some .point1
#guard stageOf (.art ⟨94, true⟩ none) == some .point1
#guard stageOf (.annex 1) == some .point1
-- Art. 96(1a) is in point (1)(p); Art. 96(2) is not listed.
#guard stageOf (.art ⟨96, false⟩ (some (pa 1))) == some .point1
#guard stageOf (.art ⟨96, false⟩ (some (p 2))) == none
-- Art. 14(5a) (registered office) and Art. 15 (prior notification of postings): point (2).
#guard stageOf (.art ⟨14, false⟩ (some (pa 5))) == some .point2
#guard stageOf (.art ⟨15, false⟩ none) == some .point2
-- Art. 14(2) is not listed.
#guard stageOf (.art ⟨14, false⟩ (some (p 2))) == none
-- Art. 81a, inside "Articles 79 to 82" (point (2)(t)); Art. 83 is not listed.
#guard stageOf (.art ⟨81, true⟩ none) == some .point2
#guard stageOf (.art ⟨83, false⟩ none) == none
-- Art. 56(-1), Annex 6: point (2); Art. 64: point (3); Annex 4: not listed.
#guard stageOf (.art ⟨56, false⟩ (some .minusOne)) == some .point2
#guard stageOf (.annex 6) == some .point2
#guard stageOf (.art ⟨64, false⟩ none) == some .point3
#guard stageOf (.annex 4) == none

/-! ## Art. 97: agreement with the other modules on Regulation 987/2009 -/

-- Art. 26(4) (point (1)(e)) in `SicknessProcedure`.
#guard newVersionFrom (.art ⟨26, false⟩ (some (p 4))) false false ==
  some SicknessProcedure.art26_4Date
-- Arts. 65, 66(2) and 68(2) (point (1)(g) to (i)) and Art. 64 (point (3)) in `Reimbursements`.
#guard newVersionFrom (.art ⟨65, false⟩ none) false false ==
  some Reimbursements.amendmentApplication
#guard newVersionFrom (.art ⟨66, false⟩ (some (p 2))) false false ==
  some Reimbursements.amendmentApplication
#guard newVersionFrom (.art ⟨64, false⟩ none) false false == some Reimbursements.art64Application
-- Point (2) provisions of those modules are selected with `versionOn`, which switches on
-- `reformDate`: Arts. 25(1), 31(2), 67(3) and 73.
#guard [(25, 1), (31, 2), (67, 3), (73, 1)].all fun (a, q) =>
  newVersionFrom (.art ⟨a, false⟩ (some (p q))) false false == some reformDate
-- 1 May 2010 in `CoordinationPrinciples` (Art. 91 of the basic Regulation).
#guard entryIntoForce == CoordinationPrinciples.generalApplication

/-! ## Art. 97: dates of the new versions, and Luxembourg -/

-- Art. 87(6): new version from 1 November 2026, also for a Luxembourg case.
#guard newVersionFrom (.art ⟨87, false⟩ (some (p 6))) true false == some ⟨2026, 11, 1⟩
-- Art. 64: 1 January 2027.
#guard newVersionFrom (.art ⟨64, false⟩ none) false false == some ⟨2027, 1, 1⟩
-- Art. 56(1): 2 November 2028 in general; for a frontier worker whose last competent State was
-- Luxembourg, from 3 November 2031, or 3 November 2033 after a notified prolongation.
#guard newVersionFrom (.art ⟨56, false⟩ (some (p 1))) false false == some ⟨2028, 11, 2⟩
#guard newVersionFrom (.art ⟨56, false⟩ (some (p 1))) true false == some ⟨2031, 11, 3⟩
#guard newVersionFrom (.art ⟨56, false⟩ (some (p 1))) true true == some ⟨2033, 11, 3⟩
-- Annex 5 (deleted from 2 November 2028) and Art. 70 follow the same rule.
#guard newVersionFrom (.annex 5) true false == some ⟨2031, 11, 3⟩
#guard newVersionFrom (.art ⟨70, false⟩ none) false false == some ⟨2028, 11, 2⟩
-- Art. 56(2) was not amended: no date, for anyone.
#guard newVersionFrom (.art ⟨56, false⟩ (some (p 2))) true false == none
#guard newVersionFrom (.art ⟨56, false⟩ (some (p 2))) false false == none
-- The derogation does not reach Art. 14(1) or Art. 55(1).
#guard newVersionFrom (.art ⟨14, false⟩ (some (p 1))) true false == some ⟨2028, 11, 2⟩
#guard newVersionFrom (.art ⟨55, false⟩ (some (p 1))) true false == some ⟨2028, 11, 2⟩
-- Version of Arts. 56 and 70 for a person whose last competent State was Luxembourg: old on
-- 2 November 2031, new on 3 November 2031; for a person last insured in France, new from 2028.
#guard unemploymentVersion ⟨2031, 11, 2⟩ true false == .current
#guard unemploymentVersion ⟨2031, 11, 3⟩ true false == .reformed
#guard unemploymentVersion ⟨2033, 11, 2⟩ true true == .current
#guard unemploymentVersion ⟨2028, 11, 2⟩ false false == .reformed
#guard unemploymentVersion ⟨2028, 11, 1⟩ false false == .current
-- The other reading of "until" differs on the last day only.
#guard unemploymentVersionExclusive ⟨2031, 11, 2⟩ true false == .reformed
#guard unemploymentVersionExclusive ⟨2031, 11, 1⟩ true false == .current
-- Art. 56a binds France from 2 November 2028, Luxembourg only after the timeframe.
#guard !art56aBinds .FR ⟨2028, 11, 1⟩ false
#guard art56aBinds .FR ⟨2028, 11, 2⟩ false
#guard !art56aBinds .LU ⟨2029, 6, 1⟩ false
#guard art56aBinds .LU ⟨2031, 11, 3⟩ false
#guard !art56aBinds .LU ⟨2031, 11, 3⟩ true

/-! ## Art. 87: checks -/

-- A German pension institution asks the French institution of residence to examine a recipient
-- of an invalidity pension living in France; the examination costs 250 euros.
def exam (date : Date) (shared : Bool) : Check :=
  { kind := .medicalExamination, date, debtorState := .DE, stayState := .FR, expenses := 25000,
    usedForOwnBenefits := shared }

#guard examiningState (exam ⟨2026, 12, 15⟩ false) == some .FR
-- Refunded in full when the French institution does not use the findings itself.
#guard refund (exam ⟨2026, 12, 15⟩ false) == 25000
-- From 1 November 2026, nothing is refunded if it uses them for its own benefits ...
#guard refund (exam ⟨2026, 12, 15⟩ true) == 0
-- ... which, under the wording until 31 October 2026, did not matter.
#guard refund (exam ⟨2026, 10, 15⟩ true) == 25000
-- The recipient lives in Germany: Art. 87 does not apply, no refund.
#guard examiningState { exam ⟨2026, 12, 15⟩ false with stayState := .DE } == none
#guard refund { exam ⟨2026, 12, 15⟩ false with stayState := .DE } == 0
-- An administrative check that the debtor institution did not request: Art. 87 does not apply.
#guard examiningState { exam ⟨2026, 12, 15⟩ false with
  kind := .administrativeCheck, requested := false } == none
-- Art. 87(2): the findings bind the German institution, unless it sends its own doctor.
#guard findingsBind (exam ⟨2026, 12, 15⟩ false) false
#guard !findingsBind (exam ⟨2026, 12, 15⟩ false) true
-- The recipient may be asked to come to Germany only if fit to travel and travel is paid.
#guard mayAskToReturn true true
#guard !mayAskToReturn true false
#guard !mayAskToReturn false true
-- Art. 87(4): the long-term care benefits are those of Art. 34, then of Art. 1(vb).
#guard ltcReference ⟨2026, 10, 31⟩ == .art34
#guard ltcReference ⟨2026, 11, 1⟩ == .art1vb

/-! ## Arts. 87a, 88, 89, 91 and 95: duties -/

#guard evaluationOnTime ⟨2031, 11, 2⟩
#guard !evaluationOnTime ⟨2031, 11, 3⟩
-- No evaluation duty before 1 November 2026; Art. 89(3) until 31 October 2026.
#guard !taskExists .evaluateAndReport ⟨2026, 10, 31⟩
#guard taskExists .evaluateAndReport ⟨2026, 11, 1⟩
#guard taskExists .ensureInstitutionsApply ⟨2026, 10, 31⟩
#guard !taskExists .ensureInstitutionsApply ⟨2026, 11, 1⟩
-- Powers, not obligations: Advisory Committee opinions, extension of the EESSI transition.
#guard !mandatory .adviseOnInformation && !mandatory .extendTransition
#guard mandatory .compileStatistics && responsible .compileStatistics == .competentAuthorities
#guard responsible .fixExchangeRateDate == .administrativeCommission
-- Art. 88(2): a liaison body notified without an electronic address lacks an electronic
-- identity; Art. 88(4): Belgium answers for the accuracy of its own entries.
#guard !hasElectronicIdentity ⟨.BE, .liaisonBody, some "BE:1234", none⟩
#guard hasElectronicIdentity ⟨.BE, .liaisonBody, some "BE:1234", some "be-liaison@example"⟩
#guard accuracyResponsibility ⟨.BE, .liaisonBody, some "BE:1234", none⟩ == .BE
-- Art. 95: the transitional period ran until 30 April 2012, unless extended.
#guard inTransition ⟨2012, 4, 30⟩ none
#guard !inTransition ⟨2012, 5, 1⟩ none
#guard !inTransition ⟨2010, 4, 30⟩ none
-- An illustrative extension to 1 July 2019 keeps 2015 inside the period.
#guard inTransition ⟨2015, 6, 1⟩ (some ⟨2019, 7, 1⟩)

/-! ## Art. 90 and Decision H12 -/

-- 1 January 2027 is a Friday and a TARGET closing day; 4 January 2027 is a Monday.
def closed2027 : List Date := [⟨2027, 1, 1⟩, ⟨2027, 3, 26⟩, ⟨2027, 3, 29⟩]
#guard (⟨2027, 1, 4⟩ : Date).weekday == .monday
-- Para. 6(a): final request for offsetting sent on Monday 4 January 2027: the rate of
-- Thursday 31 December 2026.
#guard rateDate closed2027 (.offsetting ⟨2027, 1, 4⟩) == some ⟨2026, 12, 31⟩
-- Para. 6(b): first request for recovery sent on Tuesday 30 March 2027, after Good Friday and
-- Easter Monday: the rate of Thursday 25 March 2027.
#guard rateDate closed2027 (.recovery ⟨2027, 3, 30⟩) == some ⟨2027, 3, 25⟩
-- A request sent on a Wednesday: the rate of the Tuesday.
#guard rateDate closed2027 (.recovery ⟨2027, 6, 9⟩) == some ⟨2027, 6, 8⟩
-- Para. 3(b): one amount taken into account for a benefit applied in March 2027: the rate of
-- 1 February 2027; in January 2027, the rate of 1 December 2026.
#guard rateDate [] (.singleAmount ⟨2027, 3, 15⟩) == some ⟨2027, 2, 1⟩
#guard rateDate [] (.singleAmount ⟨2027, 1, 10⟩) == some ⟨2026, 12, 1⟩
-- Para. 3(a): earnings of the year 2026: the rate of 31 December 2026.
#guard rateDate [] (.periodAmounts ⟨2026, 12, 31⟩) == some ⟨2026, 12, 31⟩
-- Para. 5: indexation due on 1 July 2027: the rate of 1 June 2027, unless national law says
-- otherwise.
#guard rateDate [] (.indexation ⟨2027, 7, 1⟩ none) == some ⟨2027, 6, 1⟩
#guard rateDate [] (.indexation ⟨2027, 7, 1⟩ (some ⟨2027, 5, 15⟩)) == some ⟨2027, 5, 15⟩
-- Para. 7: reimbursable period ending on 17 September 2027: the rate of 1 September 2027.
#guard rateDate [] (.unemploymentReimbursement ⟨2027, 9, 17⟩) == some ⟨2027, 9, 1⟩
-- Para. 2: any other operation, the day it is performed.
#guard rateDate [] (.other ⟨2027, 2, 10⟩) == some ⟨2027, 2, 10⟩
-- Conversion: 1 000 Swiss francs at an illustrative 0.9300 franc per euro give 1 075.26 euros
-- (rounded down); 1 000 Swedish kronor at 11.0000 per euro give 84.54 Swiss francs.
#guard convert 100000 9300 10000 == 107526
#guard convert 100000 110000 9300 == 8454
#guard convert 100000 10000 10000 == 100000

/-! ## Art. 93 -/

#guard art93 ⟨2026, 10, 31⟩ == [.art87]
#guard art93 ⟨2026, 11, 1⟩ == [.art87, .art87a, .art87b]
-- Art. 87b(1) and (3): a contingency of 1 January 2028 under the new Art. 14(1) gives rights from
-- 2 November 2028; a contingency of 2029 from its own date.
#guard rightFrom (.art ⟨14, false⟩ (some (p 1))) ⟨2028, 1, 1⟩ == ⟨2028, 11, 2⟩
#guard rightFrom (.art ⟨14, false⟩ (some (p 1))) ⟨2029, 3, 1⟩ == ⟨2029, 3, 1⟩
-- Art. 64 (point (3)): from 1 January 2027.
#guard rightFrom (.art ⟨64, false⟩ none) ⟨2026, 12, 1⟩ == ⟨2027, 1, 1⟩

/-! ## Art. 94a -/

-- A frontier worker last insured in Luxembourg applies on 1 October 2031; the claim is still
-- handled on 1 January 2032 under the old Arts. 56 and 70.
#guard art94a_1 ⟨2031, 10, 1⟩ ⟨2032, 1, 1⟩ true false == .current
-- Applying on 4 November 2031, the new version.
#guard art94a_1 ⟨2031, 11, 4⟩ ⟨2032, 1, 1⟩ true false == .reformed
-- A worker last insured in Belgium applying on 1 November 2028 keeps the old version in 2029.
#guard art94a_1 ⟨2028, 11, 1⟩ ⟨2029, 2, 1⟩ false false == .current
#guard art94a_1 ⟨2028, 11, 2⟩ ⟨2029, 2, 1⟩ false false == .reformed
-- Art. 94a(2): a settlement of claims started on 30 June 2028 keeps the old Art. 73.
#guard art94a_2_3 ⟨2028, 6, 30⟩ ⟨2029, 6, 30⟩ == .current
-- Art. 94a(3): a request for recovery made on 3 November 2028 follows the new Section 3.
#guard art94a_2_3 ⟨2028, 11, 3⟩ ⟨2029, 6, 30⟩ == .reformed

/-! ## Art. 96 -/

def greenland : Context96 := { residual := some .greenland }
-- Situations under Regulation 1661/85 (Greenland): Art. 107 of Regulation 574/72 until
-- 31 October 2026, Art. 90 from 1 November 2026; its other provisions still apply.
#guard conversionRule greenland ⟨2026, 10, 31⟩ == .reg574Art107
#guard conversionRule greenland ⟨2026, 11, 1⟩ == .art90
#guard reg574Applies greenland ⟨2026, 12, 12⟩ 10
-- Any other situation: Regulation 574/72 repealed from 1 May 2010.
#guard conversionRule {residual := none} ⟨2015, 1, 1⟩ == .art90
#guard conversionRule {residual := none} ⟨2010, 4, 30⟩ == .reg574Art107
-- An agreement amended on the basis of the implementing Regulation no longer refers to 574/72.
#guard !reg574Applies {residual := some .agreement, updated := true} ⟨2015, 1, 1⟩ 10
-- Art. 96(2): a reference in Directive 98/49/EC is read as one to Regulation 987/2009.
#guard referenceTo574 {residual := none} ⟨2020, 1, 1⟩ == .reg987
#guard referenceTo574 {residual := some .thirdCountryNationals} ⟨2020, 1, 1⟩ == .reg574

end EuLaw.Social.ImplementingFinalProvisionsTests
