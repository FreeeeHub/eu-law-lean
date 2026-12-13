import EuLawLean.Social.OldInvalidity

/-!
# Tests: invalidity benefits under Regulation (EEC) No 1408/71 (Arts. 37 to 43a)

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; periods are in months; the preliminary periods, minimum periods and
dates stand for conditions of national law and are not taken from any legislation. Which
legislation is listed in Annex IV, part A, is taken from the Annex only as far as the Member
State has an entry there; the legislations used in the cases are assumed to be the listed ones.
-/

namespace EuLaw.Social.OldInvalidityTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.OldInvalidity

/-! ## Which Regulation governs -/

-- Between France and Germany, an invalidity that arose in 2009 was determined under 1408/71; a
-- claim from 1 May 2010 falls under 883/2004 (`OldPensionCoordination.governing`).
#guard OldPensionCoordination.governing .union ⟨2009, 6, 1⟩ == .reg1408
#guard OldPensionCoordination.governing .union ⟨2010, 5, 1⟩ == .reg883
-- Switzerland: 1408/71 until 31 March 2012.
#guard OldPensionCoordination.governing .swiss ⟨2012, 3, 31⟩ == .reg1408

/-! ## Annex IV, part A, against Annex VI -/

-- Twelve Member States have an entry in part A (the United Kingdom left out), nine in Annex VI.
#guard annexIVAStates.length == 12
#guard Invalidity.annexVIStates.length == 9
-- A listed French legislation, amount independent of the periods: type A under 1408/71 only.
#guard legislationType1408 .FR true true == .typeA
#guard Invalidity.legislationType .FR true true == .typeB
-- The Dutch law of 18 February 1966 (WAO), listed: type A under 1408/71 only.
#guard legislationType1408 .NL true true == .typeA
#guard Invalidity.legislationType .NL true true == .typeB
-- Ireland is in both Annexes.
#guard legislationType1408 .IE true true == .typeA
#guard Invalidity.legislationType .IE true true == .typeA
-- Germany is "None" in part A and absent from Annex VI.
#guard legislationType1408 .DE true true == .typeB
-- Hungary: "None" in part A, an entry in Annex VI.
#guard legislationType1408 .HU true true == .typeB
#guard Invalidity.legislationType .HU true true == .typeA

/-! ## Which regime (Arts. 37(1), 40(1) and 40(2)) -/

-- The types of the same two legislations under each Regulation.
def france1408 : Invalidity.Spell := { state := .FR, type := legislationType1408 .FR true true }
def germany1408 : Invalidity.Spell := { state := .DE, type := legislationType1408 .DE false false }
def france883 : Invalidity.Spell :=
  { state := .FR, type := Invalidity.legislationType .FR true true }
def germany883 : Invalidity.Spell :=
  { state := .DE, type := Invalidity.legislationType .DE false false }

-- Germany, then France, where the incapacity occurs in 2008; the French conditions are satisfied
-- without the German periods, no German invalidity pension is due, no old-age claim.
def frDe : Case1408 :=
  { spells := [germany1408, france1408], typeAtIncapacity := .typeA, satisfiesTypeAAlone := true }
-- Under 1408/71: Art. 40(2), one benefit from the French institution.
#guard regime1408 frDe == .art39
-- The same career under 883/2004 (a review under Art. 87(5)): the French legislation is of type
-- B, so Chapter 5 applies and each State pays a pro rata benefit.
def frDe883 : Invalidity.InvalidityCase :=
  { spells := [germany883, france883], typeAtIncapacity := .typeB, satisfiesTypeAAlone := true }
#guard Invalidity.regime frDe883 == .chapter5

-- Second indent of Art. 40(2): the person also satisfies the German conditions. Chapter 3 under
-- 1408/71; Art. 46(2) of 883/2004, which has no such condition, would keep the single benefit
-- for the same types.
def frDeEntitledDe : Case1408 := { frDe with entitledUnderUnlisted := true }
#guard regime1408 frDeEntitledDe == .chapter3
#guard Invalidity.regime frDeEntitledDe.toCase883 == .singleBenefit

-- Third indent: an old-age claim brings the career back to Chapter 3.
#guard regime1408 { frDe with claimsOldAge := true } == .chapter3
-- Belgium then the Netherlands, both listed: Art. 39, whatever the other flags.
def beNl : Case1408 :=
  { spells := [{ state := .BE, type := .typeA }, { state := .NL, type := .typeA }],
    typeAtIncapacity := .typeA }
#guard regime1408 beNl == .art39

-- Art. 39(1) to (3): the French institution pays if its conditions are met; otherwise the Belgian
-- legislation, under which the person is still entitled.
#guard payingState39 .FR true (some .BE) == some .FR
#guard payingState39 .FR false (some .BE) == some .BE

-- Chapter 3 by analogy: Germany 120 months, France 240 months, theoretical amounts 1500 and 1200;
-- each pays its pro rata share (1500 * 120 / 360 = 500, 1200 * 240 / 360 = 800).
def claimsFrDe : List PensionClaim :=
  [{ state := .DE, periods := 120, independent := none, theoretical := 1500 },
   { state := .FR, periods := 240, independent := none, theoretical := 1200 }]
#guard awards1408 .chapter3 none 0 claimsFrDe == [(.DE, 500), (.FR, 800)]
-- The same amounts as Chapter 5 of 883/2004 on the same claims.
#guard awards1408 .chapter3 none 0 claimsFrDe == awards claimsFrDe
-- Art. 39: only the French institution, its national amount.
#guard awards1408 .art39 (some .FR) 1100 claimsFrDe == [(.FR, 1100)]

/-! ## Aggregation (Art. 38) -/

-- Case C-481/93 Moscato (facts simplified): a clause on the state of health at affiliation with
-- a six-month period; three months of Dutch insurance before the incapacity. Alone, the clause
-- may apply; with six months of insurance in Belgium counted as Dutch periods, it may not.
#guard riskSelectionMayApply
  { windowMonths := 6, monthsInsuredHere := 3, monthsInsuredElsewhere := 0 }
#guard !riskSelectionMayApply
  { windowMonths := 6, monthsInsuredHere := 3, monthsInsuredElsewhere := 6 }

-- Art. 38(3): a special scheme for self-employed persons not listed in Annex IV, part B, counts
-- all foreign periods (here 60 months of another occupation), a listed one does not.
def selfEmployedClaim : PensionSpecialSchemes.SpecialSchemeClaim :=
  { requirement := .specialScheme, ownSpecial := 100, ownGeneral := 0,
    foreign := [{ months := 60 }], affiliatedGeneral := false }
#guard periods38 (.selfEmployedSpecial false) selfEmployedClaim == 160
#guard periods38 (.selfEmployedSpecial true) selfEmployedClaim == 100

/-! ## Art. 39(4) to (6) -/

-- Art. 39(4): a spouse residing in Italy counts as if residing in the competent State.
#guard familyCounted39 [{ child := false, residesInCompetentState := false },
  { child := true, residesInCompetentState := false }] == 1
-- Art. 39(5): a foreign pension of 500 gross, 420 net: 500 under 1408/71, 420 under Art. 44(4)
-- of 883/2004 for a legislation that applies its rule after deductions.
#guard taken39 { countsForeign := true, afterDeductions := true }
  { gross := 500, net := 420 } == 500
#guard Invalidity.takenForInvalidity { countsForeign := true, afterDeductions := true }
  { gross := 500, net := 420 } == 420
-- Art. 39(6): a frontier worker resident in Belgium, last employed in the Netherlands, wholly
-- unemployed under Art. 71(1)(a)(ii): the Belgian institution pays, on the Dutch wages if none
-- were received in Belgium.
#guard institution39_6 { residence := .BE, art71 := true } .NL == .BE
#guard institution39_6 { residence := .BE, art71 := false } .NL == .NL
#guard wages39_6 [2400, 2450] [] == [2400, 2450]

/-! ## Preliminary period (Art. 40(3)) -/

-- A listed legislation requiring 12 months of sickness benefits (illustrative): 4 months there,
-- then 8 months of sickness benefits in the second Member State: completed.
#guard preliminaryCompleted 12 { firstState := 4, sicknessSecond := 8, invaliditySecond := 0 }
#guard !preliminaryCompleted 12 { firstState := 4, sicknessSecond := 6, invaliditySecond := 0 }
-- The preliminary period expires on 1 February 2005; sickness benefits in the second State ran
-- until 31 March 2005, with no invalidity benefit there: the right starts on 1 April 2005.
#guard rightFrom ⟨2005, 2, 1⟩ none ⟨2005, 3, 31⟩ == ⟨2005, 4, 1⟩
-- An invalidity right in the second State from 1 March 2005: under point (i) the right starts on
-- 1 March 2005; the other reading (the later of the two dates) would give 1 April 2005. The two
-- readings differ only when the entitlement to sickness benefits in the second State runs past
-- the start of its invalidity right, as assumed here to show the difference.
#guard rightFrom ⟨2005, 2, 1⟩ (some ⟨2005, 3, 1⟩) ⟨2005, 3, 31⟩ == ⟨2005, 3, 1⟩
#guard rightFromLater ⟨2005, 2, 1⟩ (some ⟨2005, 3, 1⟩) ⟨2005, 3, 31⟩ == ⟨2005, 4, 1⟩
-- A preliminary period expiring later than both dates: its expiry.
#guard rightFrom ⟨2005, 6, 1⟩ none ⟨2005, 3, 31⟩ == ⟨2005, 6, 1⟩

/-! ## Degree of invalidity (Art. 40(4), Annex V) -/

-- A French decision recognising invalidity binds a Belgian institution where the cell says
-- "Concordance".
#guard degreeBinding1408 .FR .BE true true
-- Case 232/82 Baccini: a later Belgian decision that there is no invalidity does not bind the
-- Italian institution.
#guard !degreeBinding1408 .BE .IT true false
-- Italy and Luxembourg are not in each other's tables; Germany is not in Annex V.
#guard !degreeBinding1408 .LU .IT true true
#guard !degreeBinding1408 .FR .DE true true
-- A Luxembourg decision may bind a French institution under 1408/71, never under 883/2004.
#guard degreeBinding1408 .LU .FR true true
#guard !Invalidity.degreeBinding .LU .FR true

/-! ## Aggravation (Art. 41) -/

-- Point (a): benefits from France only, no other legislation since: the French institution,
-- under its own legislation. Under 883/2004, with a career that was not type A only: Chapter 5.
#guard aggravationRule false false == .ownLegislation
#guard Invalidity.regimeAfterAggravation false false == .chapter5
-- Point (b): subject to German legislation since; the new benefits total 700 against 1000
-- before: supplement of 300 from the institution previously liable.
#guard aggravationRule false true == .asNewClaim
#guard supplement41 false true 1000 700 == 300
-- Para. 2: benefits from two States: Chapter 3, no supplement (883/2004 would give 300).
#guard aggravationRule true true == .chapter3
#guard supplement41 true true 1000 700 == 0
#guard Invalidity.aggravationSupplement 1000 700 == 300
-- Point (d): Dutch benefit 900, benefit of the last State 1200: the last State pays 300, total
-- 1200. With a last-State benefit of 600, it pays nothing and the total is the Dutch 900.
#guard dutchRuleApplies true
  { sameIllness := true, occupationalWithSupplement := true, sinceOnlyAnnexIVA := true }
#guard lastStateBenefit41d true 900 1200 == 300
#guard total41d true 900 1200 == 1200
#guard total41d true 900 600 == 900
-- Point (e): no entitlement elsewhere: the first institution provides.
#guard provider41e .NL none == .NL

/-! ## Resumption, conversion and recalculation (Arts. 42 and 43) -/

-- Art. 42(1): benefits paid by Belgium and France, suspended, then resumed: the same
-- institutions, even if the person has since been subject to another legislation.
#guard resumption .suspension [.BE, .FR] .art39 == .sameInstitutions [.BE, .FR]
-- Art. 42(2): after withdrawal, a new determination.
#guard resumption .withdrawal [.BE, .FR] .chapter3 == .newDetermination .chapter3
-- Art. 43(2): no conversion yet, conditions still met: invalidity benefits continue.
#guard providedBy43 { state := .FR, conversionApplies := false, invalidityConditionsMet := true }
  == .invalidity
-- Art. 43(3): an Art. 39 benefit converted while the Belgian old-age conditions are not met:
-- Belgian invalidity benefits from the date of conversion.
#guard bridging43 true false
-- Art. 43(4): satisfying the conditions of a listed French legislation: no recalculation under
-- 1408/71, a recalculation under 883/2004; of a German legislation: both.
#guard !recalculation43 .FR true true true false
#guard recalculation883 .FR true true true false
#guard recalculation43 .DE false false true false

/-! ## Civil servants (Art. 43a) -/

#guard appliesToCivilServants43a .art38_1
#guard !appliesToCivilServants43a .art38_2_3
#guard appliesToCivilServants43a .section3
-- Art. 43a(3): only the salaries received under the legislation applied.
#guard salaries43a .FR [(.FR, 3000), (.BE, 3500), (.FR, 3100)] == [3000, 3100]
-- Art. 43a(2): a closed French scheme with 150 recognised months against a minimum of 180 falls
-- back to the general scheme (minimum 120).
#guard outcome43a 180 120
  { ownSchemeRequired := true, recognised := 150, ownGeneral := 0, foreign := 60 } == .general

end EuLaw.Social.OldInvalidityTests
