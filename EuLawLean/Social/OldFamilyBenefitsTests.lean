import EuLawLean.Social.OldFamilyBenefits

/-!
# Tests: family benefits and benefits for pensioners' children and orphans under Regulation
  (EEC) No 1408/71 (Arts. 72 to 79a)

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros for one
child, not actual national figures; periods are in months. Whether a right is acquired under a
legislation, and whether a right rests on an occupation, are assumptions of each example, not
statements about the national legislation concerned. The comparisons with Regulation (EC)
No 883/2004 use the date 1 March 2009 or 12 December 2026 and children born before 2 November 2028,
so that the version of Arts. 67 to 69 in force on 12 December 2026 applies.
-/

namespace EuLaw.Social.OldFamilyBenefitsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.FamilyBenefits
open EuLaw.Social.OldFamilyBenefits

def period2009 : Date := ⟨2009, 3, 1⟩
def born2003 : Date := ⟨2003, 6, 20⟩

/-! ## Aggregation (Arts. 72, 76a and 79(1)(a)) -/

-- A condition of 12 months of employment; 4 months under the legislation and 10 months of
-- employment in another Member State: the condition is met, and only 8 foreign months are needed.
def periods : FamilyPeriods := { own := 4, foreignWork := 10 }
#guard qualifies72 12 periods
#guard foreignTaken72 12 periods == 8
-- 15 months under the legislation: no foreign period is needed.
#guard foreignTaken72 12 { own := 15, foreignWork := 10 } == 0
-- Two years of residence elsewhere do not count under Art. 72, but do under Art. 79(1)(a) and
-- under Art. 6 of Regulation 883/2004.
#guard !qualifies72 12 { own := 0, foreignWork := 0, foreignResidence := 24 }
#guard qualifies79 12 { own := 0, foreignWork := 0, foreignResidence := 24 }
#guard qualifiesArt6 12 { own := 0, foreignWork := 0, foreignResidence := 24 }
-- Art. 76a: a student has aggregation, but not the export of Art. 73.
#guard art72Applies .student && !art73Applies .student
#guard art73Applies .selfEmployed && art74Applies .unemployed

/-! ## Art. 72a: a wholly unemployed frontier worker -/

-- Worked in Luxembourg, resides in France with the family, wholly unemployed and receiving French
-- benefits under Art. 71(1)(a)(ii): French family benefits, by and at the expense of the French
-- institution.
def frontierUnemployed : WhollyUnemployed :=
  { residence := .FR, art71Residence := true, familyResidence := .FR }
#guard art72aState frontierUnemployed == some .FR
-- The family resides in Belgium: Art. 72a does not apply (Art. 74 governs).
#guard art72aState { frontierUnemployed with familyResidence := .BE } == none
-- Art. 71(1)(a)(i) (partial unemployment) instead: Art. 72a does not apply.
#guard art72aState { frontierUnemployed with art71Residence := false } == none
-- The French institution may deduct contributions only if its legislation provides for them.
#guard !art72aDeduction frontierUnemployed
#guard art72aDeduction { frontierUnemployed with deductsContributions := true }
-- Under 883/2004 a person without an activity is subject to the legislation of residence
-- (Art. 11(3)(e)), so the same State is competent for family benefits (Art. 67).
#guard competentState { date := ⟨2026, 12, 12⟩, residence := .FR } none == .FR

/-! ## Arts. 73 and 74 -/

-- A worker subject to German legislation, the children residing in Poland, under a national rule
-- requiring the children to reside in Germany: the condition is deemed satisfied.
#guard entitled73 (fun s res => decide (res = s)) (.subjectTo .DE) .PL
#guard entitled73 (fun s res => decide (res = s)) (.unemploymentFrom .DE) .PL
-- An entry in Annex VI restricting the entitlement (an input) removes it.
#guard !entitled73 (fun s res => decide (res = s)) (.subjectTo .DE) .PL false
-- Same result as Art. 67 of 883/2004.
#guard entitled73 (fun s res => decide (res = s)) (.subjectTo .DE) .PL ==
  entitledArt67 (fun s res => decide (res = s)) .DE .PL

/-! ## The former Art. 73(2) and Case 41/84 Pinna -/

-- Mr Pinna, subject to French legislation, children staying in Italy in 1977: the former
-- Art. 73(2) designated Italy; the current Art. 73 designates France.
#guard formerArt73State .FR .IT == .IT
#guard (Ground.subjectTo .FR).state == .FR
-- A worker subject to Belgian legislation was not affected.
#guard formerArt73State .BE .IT == .BE
-- Point 2 of the operative part: for October 1977, only a person who had claimed before
-- 15 January 1986 may rely on the invalidity; for 1987, anyone may.
#guard !pinnaInvocable ⟨1977, 10, 1⟩ none
#guard pinnaInvocable ⟨1977, 10, 1⟩ (some ⟨1984, 1, 11⟩)
#guard !pinnaInvocable ⟨1977, 10, 1⟩ (some ⟨1986, 3, 1⟩)
#guard pinnaInvocable ⟨1987, 2, 1⟩ none

/-! ## Art. 75 -/

-- The German institution pays wherever the payee resides.
#guard provider75 (.subjectTo .DE) .PL == .DE
-- Benefits not used for the children, at the request of the Polish institution: paid to the
-- person actually maintaining them, as under Art. 68a of 883/2004.
#guard payee75 true true false == .maintainer
#guard payee75 true false false == .beneficiary
-- Under an agreement of Art. 75(3), paid to that person directly.
#guard payee75 false false true == .maintainer

/-! ## Art. 76: the father works in Germany, the mother works in Luxembourg where the family
  resides -/

-- Germany 250 under Art. 73, Luxembourg 300 by reason of the mother's occupation.
def deLu : Overlap76 :=
  { residence := .LU, residenceAmount := 300, byOccupation := true, appliedThere := true,
    competent := .DE, competentAmount := 250 }
-- Germany is suspended up to 300: it pays nothing; Luxembourg pays 300.
#guard art76 deLu == some ⟨300, 0⟩
-- Germany 300, Luxembourg 200: Germany pays the difference, 100.
def deLu2 : Overlap76 := { deLu with residenceAmount := 200, competentAmount := 300 }
#guard art76 deLu2 == some ⟨200, 100⟩
-- Under 883/2004 (Art. 68(1)(b)(i) and (2)), the same payments.
#guard priority (deLu2.toOverlap period2009 born2003) == some .LU
#guard paidBy (deLu2.toOverlap period2009 born2003) (.category .other) .LU == 200
#guard paidBy (deLu2.toOverlap period2009 born2003) (.category .other) .DE == 100
#guard received (deLu2.toOverlap period2009 born2003) == 300
-- Art. 76(2): no application in Luxembourg; Germany may act as if 200 were granted there and
-- pays 100, so that the family receives only 100; if it does not, it pays 300.
#guard art76 { deLu2 with appliedThere := false } == some ⟨0, 100⟩
#guard art76 { deLu2 with appliedThere := false } false == some ⟨0, 300⟩
-- Under 883/2004, an application to the German institution, which has not priority, is
-- forwarded to the Luxembourg institution and keeps its date (Art. 68(3)).
#guard (handle (deLu2.toOverlap period2009 born2003) ⟨.DE, period2009⟩).map (·.forward) ==
  some true
-- The Luxembourg right does not rest on an occupation: Art. 76 does not apply (Art. 10(1)(a) of
-- Regulation 574/72).
#guard art76 { deLu2 with byOccupation := false } == none

/-! ## Art. 77: a pensioner with Belgian and French pensions -/

-- 240 months in Belgium and 180 in France, rights under both; the pensioner resides in Belgium,
-- the children in France.
def bePension : PastLegislation := { state := .BE, months := 240, rightAcquired := true }
def frPension : PastLegislation := { state := .FR, months := 180, rightAcquired := true }
def pensioner : Pensioner := { residence := .BE, pensions := [frPension, bePension] }
-- Art. 77(2)(b)(i): Belgium, the State of residence of the pensioner.
#guard art77 pensioner == some .BE
-- Art. 68(1)(b)(ii) of 883/2004: France, the State of residence of the children.
def amounts : MemberState → Nat := fun s => if s = .BE then 120 else if s = .FR then 150 else 0
#guard priority (pensioner.toOverlap period2009 born2003 .FR amounts) == some .FR
-- Under 883/2004 France pays 150 and Belgium no supplement, whether or not the pensions rest on
-- aggregation.
#guard received (pensioner.toOverlap period2009 born2003 .FR amounts) == 150
#guard paidBy (pensioner.toOverlap period2009 born2003 .FR amounts) (.category .other) .BE == 0
-- Under 1408/71 Belgium pays 120. If the French pension is acquired under French legislation
-- alone, France pays a supplement of 30 and the family also receives 150 (Case 733/79 Laterza,
-- Case 1/88 Baldi, point 3), but the supplement comes from France, not Belgium.
#guard supplements 120 [{ state := .FR, amount := 150, solelyNational := true }] == [(.FR, 30)]
#guard received77 .BE .BE 120 [{ state := .FR, amount := 150, solelyNational := true }] == 150
-- If the French pension rests on aggregation, no supplement: the family receives 120
-- (Case C-59/95 Bastos Moriana), less than the 150 of 883/2004.
#guard received77 .BE .BE 120 [{ state := .FR, amount := 150, solelyNational := false }] == 120
-- French benefits lower than Belgian ones: no supplement.
#guard received77 .BE .BE 120 [{ state := .FR, amount := 100, solelyNational := true }] == 120
-- Two other States with national rights, 150 and 180: supplements of 30 and 30, the family
-- receives the highest amount, 180.
def frNational : OtherRight := { state := .FR, amount := 150, solelyNational := true }
def luNational : OtherRight := { state := .LU, amount := 180, solelyNational := true }
#guard supplements 120 [frNational, luNational] == [(.FR, 30), (.LU, 30)]
-- Case 1/88 Baldi: Italian invalidity pension only (Art. 77(2)(a)), residing in Italy with lower
-- Italian allowances (illustrative 60); Belgian benefits of 140 for invalidity pensioners, the
-- Belgian right acquired under Belgian legislation alone: Belgium pays the difference, 80.
def itPension : PastLegislation := { state := .IT, months := 120, rightAcquired := true }
#guard art77 { residence := .IT, pensions := [itPension] } == some .IT
#guard received77 .IT .IT 60 [{ state := .BE, amount := 140, solelyNational := true }] == 140
-- The State designated is not that of residence (point (b)(ii)): no supplement is computed.
#guard received77 .ES .BE 120 [{ state := .FR, amount := 150, solelyNational := true }] == 120
-- The pensioner moves to Spain: no Spanish pension, so the longest period, Belgium.
#guard art77 { pensioner with residence := .ES } == some .BE
-- No right in Belgium: the next in decreasing order of the periods, France.
def noRightBE : PastLegislation := { bePension with rightAcquired := false }
#guard art77 { residence := .ES, pensions := [frPension, noRightBE] } == some .FR
-- No right anywhere: no State is designated.
#guard art77 { residence := .ES, pensions := [{ frPension with rightAcquired := false },
  { bePension with rightAcquired := false }] } == none
-- Case C-471/99 Martínez Domínguez: the pensioner resides in Belgium, the Belgian conditions
-- are not met (for example an age-limit); France, with the right resting on aggregation, is not
-- designated under point (b)(ii); the wording alone would designate it.
def frAggregated : PastLegislation := frPension
#guard art77 { residence := .BE, pensions := [frAggregated, noRightBE] } == none
#guard designateText .BE [frAggregated, noRightBE] == some .FR
-- With the French pension acquired under French legislation alone, France is designated.
def frNationalPension : PastLegislation := { frPension with solelyNational := true }
#guard art77 { residence := .BE, pensions := [frNationalPension, noRightBE] } == some .FR
-- A single pension, from France: French legislation, wherever the pensioner resides; under
-- Art. 67 of 883/2004 too.
#guard art77 { residence := .ES, pensions := [frPension] } == some .FR
-- Art. 79(2): 180 months in each, the pensioner was last subject to French legislation: France;
-- `FamilyBenefits.longestWithRight` keeps the order of the list and gives Belgium.
def tie : List PastLegislation :=
  [{ bePension with months := 180 }, { frPension with lastSubject := true }]
#guard art77 { residence := .ES, pensions := tie } == some .FR
#guard (longestWithRight (tie.map (·.toOrphan))).map (·.state) == some .BE

/-! ## Art. 78: orphans -/

-- The deceased worked 300 months in Germany and 120 in Italy, with a right under both; the orphan
-- resides in Italy.
def deLeg : PastLegislation := { state := .DE, months := 300, rightAcquired := true }
def itLeg : PastLegislation := { state := .IT, months := 120, rightAcquired := true }
def orphan : Orphan := { residence := .IT, legislations := [deLeg, itLeg] }
-- Art. 78(2)(b)(i): Italy.
#guard art78 orphan == some .IT
-- Art. 69(1) of 883/2004 for additional or special orphans' benefits, no right under the
-- legislation designated by Arts. 67 and 68 (here Austria): Germany, the longest period.
#guard orphanState .AT false (orphan.legislations.map (·.toOrphan)) == some .DE
-- The orphan resides in Austria, where the deceased never worked: Germany (French text of
-- Art. 78(2)(b)(i), "one of these States").
#guard art78 { orphan with residence := .AT } == some .DE
-- The deceased was a pensioner whose children's benefits came under Belgian legislation: Belgian
-- legislation remains applicable to the orphans (Art. 78(2), last subparagraph).
#guard art78 { orphan with art77State := some .BE } == some .BE
-- Case 1/88 Baldi, point 1: the deceased mother was never a worker; Art. 78(2) does not apply.
#guard art78 { orphan with deceasedWorker := false } == none
-- Case 807/79 Gravina: Italian orphans' benefits 50, German ones 90 under German legislation
-- alone: Germany pays the difference, 40.
#guard received77 .IT .IT 50 [{ state := .DE, amount := 90, solelyNational := true }] == 90

/-! ## Which chapter governs a benefit (Arts. 44(3), 77(1), 78a and 79a) -/

#guard chapterOf { benefit := .allowance } == .chapter8
#guard chapterOf { benefit := .childIncrease } == .chapter8
#guard chapterOf { benefit := .childIncrease, accidentScheme := true } == .accidents
-- An orphan's pension: Chapter 8 if the deceased was covered by an Annex VIII scheme, otherwise
-- a survivor's pension under Chapter 3; a civil servants' scheme stays under Chapter 3.
#guard chapterOf { benefit := .orphansPension, annexVIII := true } == .chapter8
#guard chapterOf { benefit := .orphansPension } == .chapter3
-- `OldPensionCoordination.PensionItem.orphansPension` is the orphan's pension "to be granted in
-- accordance with" Chapter 8 (Art. 44(3)), that is the case of Art. 78a.
#guard OldPensionCoordination.inChapter3 .orphansPension == false
#guard chapterOf { benefit := .orphansPension, annexVIII := true, civilServants := true } ==
  .chapter3
-- Art. 79a(2): 60 months in a general scheme and 120 in a civil servants' scheme count as 180
-- for a condition of the general scheme.
#guard generalSchemePeriods79a 60 120 == 180
-- Under 883/2004 a benefit paid as a pension follows the pensions chapter (Art. 69(2)).
#guard orphanRules true == .pensions

/-! ## Art. 79(1)(b): an increase equal to a tenth of the pension -/

-- Theoretical amount 1500 (as if all 420 months had been completed in that State), 240 months
-- there: pro rata pension 857. The increase is calculated on 1500, giving 150, not 85.
def claim : PensionClaim :=
  { state := .BE, periods := 240, independent := none, theoretical := 1500 }
#guard proRata claim.theoretical claim.periods 420 == 857
#guard benefit79 (· / 10) claim == 150
#guard proRata claim.theoretical claim.periods 420 / 10 == 85

/-! ## Art. 79(3): the children become entitled by virtue of an activity -/

-- Chapter 8 right 300 (Belgium), 200 actually paid by virtue of the activity (Germany): under
-- Cases 115/77 Laumann and 100/78 Rossi the Belgian right is suspended up to 200, Belgium pays
-- 100 and the family receives 300, as under Art. 68(2) of 883/2004.
#guard chapter8Pays .upToOverlap 300 200 true == 100
#guard received (suspensionOverlap period2009 born2003 .DE .BE .DE 300 200) == 300
-- The wording read alone would suspend the Belgian right in full: the family would receive 200.
#guard chapter8Pays .full 300 200 true == 0
-- Case 100/78 Rossi, point 1: the other parent has not actually become entitled; no suspension.
#guard chapter8Pays .upToOverlap 300 200 false == 300

/-! ## Which Regulation governs -/

-- Between Belgium and France: 1408/71 until 30 April 2010 (Belgium, the pensioner's residence),
-- 883/2004 from 1 May 2010 (France, the children's residence).
#guard pensionerChildrenState .union ⟨2010, 4, 30⟩ born2003 pensioner .FR amounts == some .BE
#guard pensionerChildrenState .union ⟨2010, 5, 1⟩ born2003 pensioner .FR amounts == some .FR
-- The same family under an agreement referring to 1408/71 that has not been modified: Art. 77.
#guard pensionerChildrenState (.other none) ⟨2026, 12, 12⟩ born2003 pensioner .FR amounts ==
  some .BE

end EuLaw.Social.OldFamilyBenefitsTests
