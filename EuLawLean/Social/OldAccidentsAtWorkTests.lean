import EuLawLean.Social.OldAccidentsAtWork

/-!
# Tests: accidents at work, occupational diseases and death grants under Regulation 1408/71

Concrete cases checked at build time for Arts. 52 to 66a. Amounts are illustrative monthly
amounts in euros, periods are in months; neither is a national figure. Whether a Member State
insures against accidents at work, which conditions its legislation sets for an occupational
disease or a death grant, and how it calculates benefits are national law: the inputs used here
are assumptions of each case, not statements about the legislations named.
-/

namespace EuLaw.Social.OldAccidentsAtWorkTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.OldAccidentsAtWork

/-! ## Benefits in kind (Arts. 52 to 55, 61(1)) -/

-- A frontier worker employed in Luxembourg, living in France, injured at work in 2008. Treated
-- in France: the French institution provides the benefits under French legislation on behalf of
-- the Luxembourg institution, which bears the cost (Art. 52(a)).
def frontier : OldCase :=
  { competent := .LU, residence := .FR, place := .FR, frontierWorker := true }
#guard oldBenefitsInKind frontier ==
  some { provider := .FR, providerBranch := .accidentsAtWork, legislation := .FR, payer := .LU,
         basis := .art52, durationLegislation := none }

-- Treated in Luxembourg: the Luxembourg institution, as if he resided there (Art. 53).
#guard (oldBenefitsInKind { frontier with place := .LU }).map (·.basis) == some .art53
-- A worker who goes home to Portugal only every few months is not a frontier worker: a stay in
-- Luxembourg falls under Art. 54(1). After he moves to Luxembourg, Art. 54(2).
def weekly : OldCase := { competent := .LU, residence := .PT, place := .LU }
#guard (oldBenefitsInKind weekly).map (·.basis) == some .art54_1
#guard (oldBenefitsInKind { weekly with residence := .LU, movedAfterEntitlement := true }).map
  (·.basis) == some .art54_2

-- On holiday in Spain, the frontier worker needs care for the injury, or any care: Art. 55(1)(a)
-- sets no condition of necessity. The Spanish institution provides it under Spanish legislation,
-- but the duration of the benefits is that of Luxembourg legislation (Art. 55(1)(i)).
def holiday : OldCase := { frontier with place := .ES }
#guard (oldBenefitsInKind holiday).map (·.provider) == some .ES
#guard (oldBenefitsInKind holiday).map (·.durationLegislation) == some (some .LU)

-- Surgery in Belgium: only with the authorisation of the Luxembourg institution (Art. 55(1)(c)).
def surgery : OldCase := { frontier with place := .BE, purpose := .treatment }
#guard (oldBenefitsInKind surgery).isNone
#guard (oldBenefitsInKind { surgery with authorisedTreatment := true }).map (·.basis) ==
  some .art55c

-- A Portuguese worker living in Luxembourg, injured there, transfers his residence to Portugal
-- while receiving benefits: he needs the authorisation of Art. 55(1)(b); with it, the Portuguese
-- institution provides the benefits, with the duration of Luxembourg legislation.
def goingHome : OldCase :=
  { competent := .LU, residence := .PT, place := .PT, movedAfterEntitlement := true }
#guard (oldBenefitsInKind goingHome).isNone
#guard (oldBenefitsInKind { goingHome with authorisedMove := true }).map
  (fun p => (p.basis, p.durationLegislation)) == some (.art55b, some .LU)

-- The return limb: the Portuguese worker who kept his residence in Portugal, injured and treated
-- in Luxembourg (Art. 54(1)), goes home during his benefits. Art. 55(1)(b) applies, so he needs
-- the authorisation although his residence never changed; under Art. 36(2) of 883/2004 he does
-- not (see below).
def returning : OldCase := { weekly with place := .PT, movedAfterEntitlement := true }
#guard (oldBenefitsInKind returning).isNone
#guard (oldBenefitsInKind { returning with authorisedMove := true }).map (·.basis) == some .art55b

-- Assume (as an input) no insurance against accidents at work in the State of residence: the
-- sickness institution there provides the benefits (Art. 61(1)).
#guard (oldBenefitsInKind { frontier with insuranceAtPlace := false }).map (·.providerBranch) ==
  some .sickness

-- A student injured during a work placement abroad is treated alike (Art. 63a).
#guard oldBenefitsInKind { holiday with person := .student } == oldBenefitsInKind holiday

/-! ## Which Regulation governs -/

-- The Portuguese worker going home without authorisation: no right under 1408/71 in 2009, a
-- right under 883/2004 in 2011 (Art. 17 with Art. 36(2)), between Member States.
#guard (benefitsInKindOn .union ⟨2009, 6, 1⟩ goingHome).isNone
#guard (benefitsInKindOn .union ⟨2009, 6, 1⟩ returning).isNone
#guard (benefitsInKindOn .union ⟨2010, 5, 1⟩ returning).isSome
#guard benefitsInKindOn .union ⟨2011, 6, 1⟩ goingHome ==
  some (.PT, .accidentsAtWork, .PT, .LU)
-- The same with Switzerland competent: 1408/71 until 31 March 2012, 883/2004 from 1 April 2012.
def goingHomeCH : OldCase := { goingHome with competent := .CH }
#guard (benefitsInKindOn .swiss ⟨2012, 3, 31⟩ goingHomeCH).isNone
#guard (benefitsInKindOn .swiss ⟨2012, 4, 1⟩ goingHomeCH).isSome
-- The frontier worker in France: the same result under both Regulations.
#guard benefitsInKindOn .union ⟨2009, 6, 1⟩ frontier ==
  benefitsInKindOn .union ⟨2011, 6, 1⟩ frontier

/-! ## Authorisations (Art. 55(2)) -/

-- The return home may be refused only if it would harm his health or treatment.
#guard art55MoveGranted false false
#guard !art55MoveGranted true false
-- A treatment available in Portugal only after an excessive wait: discretionary under
-- Art. 55(2), compulsory under Art. 36(2a) of 883/2004; not available at all: compulsory under
-- both.
#guard !art55TreatmentMustGrant .late
#guard EuLaw.Social.AccidentsAtWork.art36MustGrant true Availability.late.inTimeB
#guard art55TreatmentMustGrant .unavailable

/-! ## Cash benefits, Art. 56, Art. 58 -/

-- Cash benefits of the frontier worker paid by the French institution by agreement, under
-- Luxembourg legislation and at its expense (Art. 52(b)).
#guard (oldCashBenefits .LU .FR true).provider == .FR
#guard (oldCashBenefits .LU .FR true).legislation == .LU

-- An accident on the way to work, in the Netherlands, of a worker insured in Germany: deemed to
-- occur in Germany (Art. 56), so a condition of territory is met.
#guard territoryMet .DE true (art56Place .DE .NL true)
#guard !territoryMet .DE true .NL

-- Average earnings in Luxembourg: 24 months with 96 000 in Luxembourg and 12 months with 24 000
-- in France; only the Luxembourg earnings count (Art. 58(1)): 4 000 a month.
#guard art58Average .LU [⟨.FR, 12, 24000⟩, ⟨.LU, 24, 96000⟩] == some 4000
-- A spouse and two children, the children living in Portugal: all three count (Art. 58(3)).
#guard art58FamilyCount [true, false, false] == 3
#guard nationalFamilyCount [true, false, false] == 1

/-! ## Occupational disease (Art. 57) -/

-- A miner: 20 years in Belgium (months 61 to 300), then 2 years in France (months 307 to 330);
-- silicosis diagnosed in France in month 340. Assumed conditions (inputs): Belgium requires a
-- first diagnosis in Belgium and a diagnosis within 120 months of the last exposure; France
-- requires 60 months of exposure.
def conditionsSilicosis : MemberState → DiseaseConditions
  | .BE => { firstDiagnosedHere := true, timeLimit := some 120 }
  | .FR => { minimumExposure := some 60 }
  | _ => {}
def miner : DiseaseClaim :=
  { career := [⟨.BE, 240, 300⟩, ⟨.FR, 24, 330⟩], diagnosedIn := .FR, diagnosisMonth := 340,
    conditions := conditionsSilicosis }
-- On their own periods neither legislation is satisfied: France lacks exposure, Belgium the
-- diagnosis on its territory.
#guard !conditionsMet false miner .FR
#guard !conditionsMet false miner .BE
-- With Art. 57(2) and (4), both are; France, the last, pays exclusively (Art. 57(1)).
#guard conditionsMet true miner .FR
#guard art57State miner == some .FR
-- If French legislation were not satisfied for another reason, Belgium would be designated: the
-- 10 months since the French exposure count for its time limit (Art. 57(3)).
def minerBE : DiseaseClaim :=
  { miner with conditions := fun s => if s = .FR then { otherConditions := false }
                                      else conditionsSilicosis s }
#guard art57State minerBE == some .BE

-- Sclerogenic pneumoconiosis: the cash benefits of 900 are divided in proportion to the periods
-- of old-age insurance, 30 years in Belgium and 10 in France (Art. 57(5)); a third share is
-- rounded down. Under Art. 38 of 883/2004, France would bear it all.
#guard art57Cost .sclerogenicPneumoconiosis .FR 900 [⟨.BE, 360⟩, ⟨.FR, 120⟩] ==
  [(.BE, 675), (.FR, 225)]
#guard art57Cost .sclerogenicPneumoconiosis .FR 1000 [⟨.BE, 240⟩, ⟨.FR, 120⟩] ==
  [(.BE, 666), (.FR, 333)]
#guard art57Cost .other .FR 900 [⟨.BE, 360⟩, ⟨.FR, 120⟩] == art38Cost .FR 900

/-! ## Transport (Art. 59) -/

-- The frontier worker taken home to France from a Luxembourg hospital: no authorisation needed.
#guard art59TransportMet { competent := .LU, residence := .FR, destination := .FR,
                           legislationProvides := true, frontierWorker := true }
#guard !art59TransportMet { competent := .LU, residence := .PT, destination := .PT,
                            legislationProvides := true }

/-! ## Aggravation (Art. 60) -/

-- Point (a): a Belgian pension for an occupational disease rises from 400 to 600.
def aggrA : OldAggravation :=
  { base := { first := .BE, activityElsewhere := none, firstWithout := 400, firstWith := 600 } }
#guard paid60 aggrA == [(.BE, 600)]
-- Point (b): the person worked in Germany while receiving the pension; Germany would pay 300
-- before and 450 after the aggravation. As Art. 39(b) of 883/2004: Belgium 400, Germany 150.
def aggrB : OldAggravation :=
  { aggrA with base := { aggrA.base with activityElsewhere := some .DE, secondBefore := 300,
                                          secondAfter := 450 } }
#guard paid60 aggrB == [(.BE, 400), (.DE, 150)]
#guard paid60 aggrB == EuLaw.Social.AccidentsAtWork.aggravationPayments aggrB.base
-- Point (d): a national rule halving benefits does not apply under point (b), but does under (a).
#guard paidAfterRules60 aggrB (fun _ x => x / 2) == [(.BE, 400), (.DE, 150)]
#guard paidAfterRules60 aggrA (fun _ x => x / 2) == [(.BE, 300)]
-- Point (c): sclerogenic pneumoconiosis, no right under German legislation. Belgium pays 600 and
-- Germany bears 200; under Art. 39(b) of 883/2004 the person would get 400.
def aggrC : OldAggravation :=
  { base := { first := .BE, activityElsewhere := some .DE, firstWithout := 400, firstWith := 600 },
    disease := .sclerogenicPneumoconiosis, secondEntitled := false }
#guard point60 aggrC == .c .DE
#guard paid60 aggrC == [(.BE, 600)]
#guard cost60 aggrC == [(.BE, 400), (.DE, 200)]
-- Para. 2: a pneumoconiosis whose cost was divided between Belgium (240 months) and France
-- (120 months), France designated; benefits rise from 900 to 1 200 after new work in Germany.
-- France pays 1 200; Belgium and France keep sharing 900, Germany bears 300.
def aggr2 : OldAggravation :=
  { base := { first := .FR, activityElsewhere := some .DE, firstWithout := 900, firstWith := 1200 },
    disease := .sclerogenicPneumoconiosis, division := some [⟨.BE, 240⟩, ⟨.FR, 120⟩] }
#guard paid60 aggr2 == [(.FR, 1200)]
#guard cost60 aggr2 == [(.BE, 600), (.FR, 300), (.DE, 300)]
-- Without new work, the 1 200 are divided as before.
#guard cost60 { aggr2 with base := { aggr2.base with activityElsewhere := none } } ==
  [(.BE, 800), (.FR, 400)]

/-! ## Arts. 61 to 63 -/

-- A competent scheme which is not compulsory insurance (an input): the employer or insurer
-- provides the benefits in France directly (Art. 61(4)), and nothing is reimbursed (Art. 63).
def frontierProvision : OldProvision :=
  (oldBenefitsInKind frontier).getD (frontier.onBehalf .art52 false)
#guard art61Provider false frontierProvision == .employerOrInsurer
#guard art61Provider true frontierProvision == .institution .FR .accidentsAtWork
#guard art63Reimbursement false frontierProvision 2500 .none == 0
-- Compulsory insurance: Luxembourg reimburses France the actual cost, 2 500, unless the two
-- States agreed another method or a waiver (Art. 63).
#guard art63Reimbursement true frontierProvision 2500 .none == 2500
#guard art63Reimbursement true frontierProvision 2500 .waiver == 0
-- A foreign accident before is counted (Art. 61(5)), which national law alone would not do; one
-- after, compensated in the other State, is not (Art. 61(6)).
#guard art61EarlierCounted true true
#guard !nationalEarlierCounted true true
#guard !art61LaterCounted true false true
#guard art61LaterCounted true false false
-- Several schemes: a miner claiming from the miners' institution gets the miners' scheme, others
-- the steel scheme (Art. 62(1)).
#guard art62Scheme true true true true == .miners
#guard art62Scheme true true false true == .steelManualWorkers
-- A maximum of 52 weeks, 10 already provided in Luxembourg and 20 in France (Art. 62(2)).
#guard art62Remaining 52 10 20 true == 22
#guard art62Remaining 52 10 20 false == 42

/-! ## Death grants (Arts. 64 to 66a) -/

-- A legislation requiring 60 months of insurance for a death grant: 24 months there and 48
-- elsewhere qualify (Art. 64).
#guard !nationalQualifies .IT 60 [(.IT, 24), (.DE, 48)]
#guard art64Qualifies 60 [(.IT, 24), (.DE, 48)]
-- A worker insured in Italy dies in Austria; his widow lives in Germany: deemed death in Italy,
-- grant due though she lives abroad (Art. 65(1) and (2)).
#guard art65Met .employed .IT { deathInTerritory := true, entitledResident := true } .AT .DE .IT
#guard art65Met .studentFamilyMember .IT { deathInTerritory := true } .AT .DE .IT
#guard !art65Met .outsideScope .IT { deathInTerritory := true } .AT .DE .IT
-- A pensioner living in Spain with German benefits in kind under Art. 28: Germany pays the grant
-- as if he lived there (Art. 66). Under Art. 28a, not under 1408/71, but under Art. 43 of
-- 883/2004.
#guard oldPensionerGrant (.art28 .DE) { deceasedResident := true } .ES .DE .ES == some true
#guard oldPensionerGrant (.art28a .DE) { deceasedResident := true } .ES .DE .ES == some false
#guard newPensionerGrant (.art28a .DE) { deceasedResident := true } .ES .DE .ES == some true

end EuLaw.Social.OldAccidentsAtWorkTests
