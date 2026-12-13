import EuLawLean.Social.OldPensionersSickness

/-!
# Tests: sickness benefits of pension claimants and pensioners under Regulation (EEC) No 1408/71

Arts. 26 to 34. Concrete cases checked at build time, with the comparison with Arts. 22 to 30 of
Regulation (EC) No 883/2004. Whether a person is entitled to benefits in kind under a
legislation, and whether that legislation is residence based, are assumptions of each case, not
statements about the national law of the States named. Periods are in months; `lastSubject` is
a year. Pension and contribution amounts are illustrative monthly amounts in euros.
-/

namespace EuLaw.Social.OldPensionersSicknessTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.PensionersSickness
open EuLaw.Social.OldPensionCoordination (Framework governing)
open EuLaw.Social.OldPensionersSickness

/-! ## Art. 27: pensions from France and Spain, residence in Spain -/

-- 35 years in France, 5 in Spain, entitled in Spain where the person lives: Spain bears the cost
-- although the French period is far longer, as under Art. 23 of 883/2004.
def frES : PensionSource :=
  { state := .FR, entitledInKind := true, months := 420, lastSubject := 2003 }
def esES : PensionSource :=
  { state := .ES, entitledInKind := true, months := 60, lastSubject := 2008 }
def inSpain : Pensioner :=
  { residence := .ES, pensions := [frES, esES], entitledInResidence := true,
    residenceBasedScheme := false }

#guard oldOutcome inSpain == .art27 .ES
#guard oldCostBearer inSpain == some .ES
#guard (oldOutcome inSpain).toNew == outcome inSpain
#guard oldCashBenefitsState inSpain == some .ES

-- A single pension from Spain: Art. 27 needs pensions from two or more States; Spain bears the
-- cost under its own legislation.
#guard oldOutcome { inSpain with pensions := [esES] } == .ownState .ES
-- Two Spanish pensions (two schemes) are still pensions from one State.
#guard oldOutcome { inSpain with pensions := [esES, { esES with months := 24 }] } == .ownState .ES

/-! ## Art. 28: no right in the State of residence -/

-- Residence in Italy, assumed here to give no right to this person; pensions from France
-- (20 years, until 1995) and Belgium (20 years, until 2005), entitled under both.
def fr20 : PensionSource :=
  { state := .FR, entitledInKind := true, months := 240, lastSubject := 1995 }
def be20 : PensionSource :=
  { state := .BE, entitledInKind := true, months := 240, lastSubject := 2005 }
def inItaly : Pensioner :=
  { residence := .IT, pensions := [fr20, be20], entitledInResidence := false,
    residenceBasedScheme := false }

-- Art. 28(2)(b): same period, Belgium was the last legislation.
#guard oldOutcome inItaly == .art28 .BE
-- The longest period prevails: 25 years in France.
#guard oldOutcome { inItaly with pensions := [{ fr20 with months := 300 }, be20] } == .art28 .FR
-- Art. 28(2)(a): only France would grant benefits in kind.
#guard oldOutcome { inItaly with pensions := [fr20, { be20 with entitledInKind := false }] }
  == .art28 .FR
-- Art. 28(1): no pension State would grant benefits in kind.
#guard oldOutcome { inItaly with
    pensions := [{ fr20 with entitledInKind := false }, { be20 with entitledInKind := false }] }
  == .noRight
-- Same State as under Art. 24 of 883/2004.
#guard oldCostBearer inItaly == costBearer inItaly

/-! ## Art. 34(1): two pensions from France -/

-- A French basic and a French complementary pension: one pension State, so Art. 28(2)(a).
def frBasic : PensionSource :=
  { state := .FR, entitledInKind := true, months := 300, lastSubject := 2005 }
def frComplementary : PensionSource :=
  { state := .FR, entitledInKind := true, months := 300, lastSubject := 2005 }
def twoFrench : Pensioner := { inItaly with pensions := [frBasic, frComplementary] }

#guard (merged twoFrench).pensions.length == 1
#guard oldOutcome twoFrench == .art28 .FR
-- Adding the complementary pension to a person with the basic pension changes nothing.
#guard oldOutcome twoFrench == oldOutcome { inItaly with pensions := [frBasic] }
-- With a Belgian pension too: France (25 years) bears the cost, Belgium (20 years) does not.
#guard oldOutcome { inItaly with pensions := [frBasic, be20, frComplementary] } == .art28 .FR

/-! ## Art. 28a: residence-based scheme, pension from Germany only, residence in Portugal -/

def de40 : PensionSource :=
  { state := .DE, entitledInKind := true, months := 480, lastSubject := 2008 }
def inPortugal : Pensioner :=
  { residence := .PT, pensions := [de40], entitledInResidence := true,
    residenceBasedScheme := true }

#guard oldOutcome inPortugal == .art28a .DE
#guard (oldOutcome inPortugal).toNew == .art25 .DE
-- Rundgren, point 2: a Portuguese pension to which the person might be entitled but which is not
-- paid is not listed; once Portugal actually pays a pension, Art. 27 applies instead.
def pt5 : PensionSource :=
  { state := .PT, entitledInKind := true, months := 60, lastSubject := 2009 }
#guard oldOutcome { inPortugal with pensions := [de40, pt5] } == .art27 .PT
-- No pension State would grant benefits in kind: Portugal keeps the cost (assumption).
#guard oldOutcome { inPortugal with pensions := [{ de40 with entitledInKind := false }] }
  == .residual .PT
-- Insurance-based legislation of residence, no pension from it: none of Arts. 27 to 28a.
#guard oldOutcome { inPortugal with residenceBasedScheme := false } == .otherBasis

/-! ## Art. 34(2): entitled on the basis of an activity -/

-- The pensioner works in Portugal: treated as an employed person, Arts. 27 to 33 do not apply.
#guard oldOutcome { inPortugal with activity := true } == .activity
#guard oldCostBearer { inPortugal with activity := true } == none

/-! ## Which Regulation governs -/

-- Between Member States, 1408/71 until 30 April 2010, 883/2004 from 1 May 2010: the same State
-- bears the cost on both dates.
#guard governing .union ⟨2010, 4, 30⟩ == .reg1408
#guard bearerOn .union ⟨2010, 4, 30⟩ inItaly == some .BE
#guard bearerOn .union ⟨2010, 5, 1⟩ inItaly == some .BE
-- Switzerland: the change took place on 1 April 2012.
#guard bearerOn .swiss ⟨2012, 3, 31⟩ inPortugal == some .DE
#guard bearerOn .swiss ⟨2012, 4, 1⟩ inPortugal == some .DE

/-! ## Art. 26: pension claimants -/

-- A claim for a French pension by a person living in Italy, entitled in Italy during the
-- investigation only by paying contributions himself to the Italian institution.
def claimIT : OldClaimant :=
  { awarded := { inItaly with pensions := [fr20] }, ceasesDuringInvestigation := true,
    entitledInResidence := true, entitledElsewhereIfResiding := false,
    contributionsCollectedBy := some .IT, paid := [true, false, true, false, true] }

-- Art. 26(2), cumulative reading: the second unpaid month is month 3 (from 0); the right ends at
-- its end.
#guard claimantEntitledIn .cumulative claimIT 3
#guard !claimantEntitledIn .cumulative claimIT 4
-- Consecutive reading: no two consecutive unpaid months, the right goes on.
#guard claimantEntitledIn .consecutive claimIT 4
-- Art. 26(3): Italy collected the contributions and bears the cost.
#guard oldClaimantCharge .art28Only claimIT == some .IT
-- Art. 22(2) of 883/2004: France, which becomes competent under Art. 24.
#guard claimantCharge ⟨claimIT.awarded, true, true⟩ == some .FR

-- No contributions collected: France, competent under Art. 28 after the award, refunds Italy.
def claimNoContrib : OldClaimant := { claimIT with contributionsCollectedBy := none, paid := [] }
#guard oldClaimantCharge .art28Only claimNoContrib == some .FR
#guard claimantEntitledIn .cumulative claimNoContrib 12

-- A claimant in Portugal (residence-based scheme) of a German pension: after the award Art. 28a
-- applies. Literal reading of Art. 26(3): Portugal keeps the cost; other reading: Germany.
def claimPT : OldClaimant :=
  { awarded := inPortugal, ceasesDuringInvestigation := true, entitledInResidence := true,
    entitledElsewhereIfResiding := false }
#guard oldClaimantCharge .art28Only claimPT == some .PT
#guard oldClaimantCharge .withArt28a claimPT == some .DE
-- Art. 22(2) of 883/2004 charges Germany (Art. 25).
#guard claimantCharge ⟨claimPT.awarded, true, true⟩ == some .DE

-- No cessation of entitlement during the investigation: Art. 26 gives nothing.
#guard oldClaimantCharge .art28Only { claimPT with ceasesDuringInvestigation := false } == none

/-! ## Art. 29: members of the family -/

-- The pensioner lives in Portugal (cost borne by Germany); the spouse lives in Austria: Austria
-- provides, Germany pays.
#guard oldFamilyInKind inPortugal .AT false == some (.AT, .DE)
#guard oldFamilyInKind inPortugal .AT false == inKind inPortugal .AT
-- A child living in Germany, the competent State: Germany provides at its own expense.
#guard oldFamilyInKind inPortugal .DE false == some (.DE, .DE)
-- Art. 29(2): the spouse moves to Portugal; Portugal provides under its legislation.
#guard oldFamilyInKind inPortugal .PT false == some (.PT, .DE)
-- Art. 34(2): the spouse works in Austria and is entitled there on that basis.
#guard oldFamilyInKind inPortugal .AT true == none
-- Cash benefits: Germany, or Portugal on its behalf by agreement.
#guard cashProvider inPortugal .PT false == some .DE
#guard cashProvider inPortugal .PT true == some .PT

/-! ## Art. 30: substantial benefits in kind -/

-- A hearing aid on the Administrative Commission's list, recognised in Belgium before the cost
-- passed to France: Belgium pays even if it is supplied later.
def hearingAid : SubstantialBenefit :=
  { listed := true, recognisedBy := .BE, recognisedBeforeChange := true }
#guard substantialBearer hearingAid (some .FR) == some .BE
#guard substantialBearer { hearingAid with recognisedBeforeChange := false } (some .FR)
  == some .FR

/-! ## Art. 31: stays -/

-- The pensioner living in Italy, cost borne by Belgium, falls ill in Spain: Spain provides, at
-- the expense of the Italian institution. Under Art. 27(4) of 883/2004, Belgium.
#guard oldStayCharge inItaly .IT .ES true false false == some (.ES, .IT)
#guard stayCostBearer inItaly .stay .IT false == some .BE
-- A benefit not necessary during the stay is not covered.
#guard oldStayCharge inItaly .IT .ES false false false == none
-- Art. 31(2) with Art. 22(1a): a listed benefit (for example dialysis) needs prior agreement.
#guard oldStayCharge inItaly .IT .ES true true false == none
#guard oldStayCharge inItaly .IT .ES true true true == some (.ES, .IT)
-- A child of the pensioner living in Austria, staying in Spain: charged to Austria.
#guard oldStayCharge inItaly .AT .ES true false false == some (.ES, .AT)
-- Stay in Belgium, the competent State, listed in Annex IV of 883/2004: under 883/2004 a full
-- right on 12 December 2026; under Section 5 of 1408/71, only the necessary benefits.
#guard stayRight inItaly ⟨2026, 12, 12⟩ .IT .BE == .full
#guard oldStayCharge inItaly .IT .BE false false false == none
-- A single pension from the State of residence: Art. 31 still applies.
#guard oldStayCharge { inSpain with pensions := [esES] } .ES .FR true false false
  == some (.FR, .ES)
-- No right under the legislation of a pension State (residual case): no Art. 31.
#guard oldStayCharge { inPortugal with pensions := [{ de40 with entitledInKind := false }] }
    .PT .ES true false false == none

/-! ## Art. 33: contributions -/

-- Nikula: a pensioner in Finland, entitled there, with Finnish (500) and Swedish (1500) pensions;
-- Finland bears the cost (Art. 27). Its contribution, computed on both pensions, is 700, but may
-- not exceed the Finnish pension.
def inFinland : Pensioner :=
  { residence := .FI,
    pensions := [⟨.FI, true, 120, 2005⟩, ⟨.SE, true, 360, 1995⟩],
    entitledInResidence := true, residenceBasedScheme := false }
def computedFI : MemberState → Nat := fun s => if s = .FI then 700 else 0
def pensionFI : MemberState → Nat := fun s => if s = .FI then 500 else if s = .SE then 1500 else 0
#guard oldAllowedDeduction inFinland computedFI pensionFI .FI == 500
-- Art. 30(1) of 883/2004 sets no such limit.
#guard allowedDeduction .current .asSickness .sickness inFinland computedFI .FI == 700
-- Sweden does not bear the cost and deducts nothing.
#guard oldAllowedDeduction inFinland (fun _ => 100) pensionFI .SE == 0

-- van Delft: a Dutch pensioner in Spain without a right there; the Netherlands bear the cost
-- (Art. 28) and deduct from the Dutch pension, whether or not the person registered in Spain.
def inSpainNL : Pensioner :=
  { residence := .ES, pensions := [⟨.NL, true, 400, 2008⟩], entitledInResidence := false,
    residenceBasedScheme := false }
#guard oldAllowedDeduction inSpainNL (fun _ => 80) (fun _ => 1200) .NL == 80

-- Residual case (Portugal keeps the cost): under 1408/71 Portugal pays no pension and deducts
-- nothing; under the 883/2004 model it may recover the deduction computed under its law.
def residualPT : Pensioner :=
  { inPortugal with pensions := [{ de40 with entitledInKind := false }] }
#guard oldAllowedDeduction residualPT (fun _ => 60) (fun s => if s = .DE then 900 else 0) .PT == 0
#guard allowedDeduction .current .asSickness .sickness residualPT (fun _ => 60) .PT == 60

-- Art. 33(2): in the case of Art. 28a, no sickness contribution by virtue of residence in
-- Portugal; Rundgren, point 3: nor for old-age contributions where Germany bears similar
-- benefits. Otherwise the contribution remains due.
#guard oldResidenceContribution .sicknessMaternity inPortugal 40 == 0
#guard oldResidenceContribution (.other true) inPortugal 40 == 0
#guard oldResidenceContribution (.other false) inPortugal 40 == 40
#guard oldResidenceContribution .sicknessMaternity residualPT 40 == 40

end EuLaw.Social.OldPensionersSicknessTests
