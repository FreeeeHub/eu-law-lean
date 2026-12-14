import EuLawLean.Citizenship.MunicipalElections

/-!
# Tests for Directive 94/80/EC (municipal elections)

Realistic cases for Arts. 2 to 9, 12, 13, 14 and 15 and the Annex.
-/

namespace EuLaw.Citizenship.MunicipalElectionsTests

open EuLaw.Time EuLaw.Citizenship.MunicipalElections

-- Art. 15 and Art. 14: entry into force and transposition (C-323/97: Belgium late)
#guard inForce == ⟨1995, 1, 20⟩
#guard transposedInTime ⟨1995, 12, 31⟩
#guard !transposedInTime ⟨1996, 1, 1⟩
#guard !transposedInTime ⟨1998, 7, 9⟩

-- Art. 12(4): the reports on the derogation
#guard derogationReportDue 0 == ⟨1998, 12, 31⟩
#guard derogationReportDue 1 == ⟨2004, 12, 31⟩
#guard derogationReportDue 5 == ⟨2028, 12, 31⟩

-- Art. 13: elections held everywhere by 15 June 2026 (hypothetical), report by 15 June 2027
#guard applicationReportDue ⟨2026, 6, 15⟩ == ⟨2027, 6, 15⟩

-- Art. 2(2): notification received on Friday 13 March 2026, three months end on Saturday
-- 13 June 2026, moved to Monday 15 June 2026
#guard annexAdaptationDue [] ⟨2026, 3, 13⟩ == ⟨2026, 6, 15⟩

-- Annex: units
#guard AnnexState.all.length == 28
#guard isBasicUnit .FR "commune"
#guard isBasicUnit .FR "section de commune"
#guard !isBasicUnit .FR "département"
#guard isBasicUnit .LU "commune"
#guard isBasicUnit .DE "Kreis"
#guard (annexUnits .DE).length == 6
#guard (annexUnits .HU).length == 9
#guard (annexUnits .SK).length == 7
#guard isBasicUnit .HR "županija"
#guard isBasicUnit .DK "region"
#guard !isBasicUnit .PL "powiat"
#guard isBasicUnit .GB "London boroughs"

-- Art. 2(1)(b): municipal elections
def parisCouncil : Election :=
  { state := .FR, unit := "commune", body := .council, directUniversalSuffrage := true }
def frenchDepartment : Election :=
  { state := .FR, unit := "département", body := .council, directUniversalSuffrage := true }
def indirectMayor : Election :=
  { state := .FR, unit := "commune", body := .head, directUniversalSuffrage := false }
#guard parisCouncil.isMunicipal
#guard !frenchDepartment.isMunicipal
#guard !indirectMayor.isMunicipal

-- Art. 3: fixtures
def italianInLyon : Citizen :=
  { nationalities := ["IT"], residence := .FR, monthsInState := 30, monthsInUnit := 30 }
def dualFrenchItalian : Citizen :=
  { nationalities := ["IT", "FR"], residence := .FR, monthsInState := 30, monthsInUnit := 30 }
def minor : Citizen :=
  { italianInLyon with meetsVoteConditions := false, meetsStandConditions := false }
def frRules : NationalRules := { minUnitMonths := 6 }
def refDate : Date := ⟨2026, 3, 15⟩

#guard mayVote frRules refDate italianInLyon
#guard mayStand frRules refDate italianInLyon
#guard !mayVote frRules refDate dualFrenchItalian
#guard !mayVote frRules refDate minor
#guard !mayStand frRules refDate minor

-- Art. 3(a): a United Kingdom national is no longer a Union citizen
def britonInFrance : Citizen :=
  { italianInLyon with nationalities := ["GB"], unionCitizen := false }
#guard !mayVote frRules refDate britonInFrance
-- Assumption: the United Kingdom as residence State only before 1 February 2020
def frenchInLondon : Citizen :=
  { nationalities := ["FR"], residence := .GB, monthsInState := 24, monthsInUnit := 24 }
#guard mayVote {} ⟨2018, 5, 3⟩ frenchInLondon
#guard !mayVote {} ⟨2022, 5, 5⟩ frenchInLondon

-- Art. 4(1): 3 months in the State plus 9 in Spain meet a 12-month State period
def newcomer : Citizen :=
  { nationalities := ["PT"], residence := .ES, monthsInState := 3, monthsInOtherMS := 9,
    monthsInUnit := 3, monthsInConstituentPart := 3 }
def stateTwelve : NationalRules := { minStateMonths := 12 }
#guard mayVote stateTwelve refDate newcomer
-- Art. 4(3): a 6-month unit period is not met by residence elsewhere
def unitSix : NationalRules := { minUnitMonths := 6 }
#guard !mayVote unitSix refDate newcomer
-- Art. 4(2): principal residence elsewhere
def secondHome : Citizen := { newcomer with principalResidenceInUnit := false }
#guard !mayVote { principalResidenceRequired := true } refDate secondHome
#guard mayVote {} refDate secondHome
-- Art. 4(3), second subparagraph: a 1992 rule (grandfathered) and a 2005 rule
def cpOld : NationalRules := { constituentPart := some ⟨12, ⟨1992, 1, 1⟩⟩ }
def cpNew : NationalRules := { constituentPart := some ⟨12, ⟨2005, 1, 1⟩⟩ }
#guard !mayVote cpOld refDate newcomer
#guard mayVote cpNew refDate newcomer

-- Art. 5(1): a home-State criminal judgment barring standing
def convicted : Citizen := { italianInLyon with homeStandDeprivation := some .civilOrCriminalCourt }
#guard mayStand frRules refDate convicted
#guard !mayStand { frRules with applyHomeDeprivation := true } refDate convicted
#guard mayVote { frRules with applyHomeDeprivation := true } refDate convicted
def lostByLaw : Citizen := { italianInLyon with homeStandDeprivation := some .operationOfLaw }
#guard mayStand { frRules with applyHomeDeprivation := true } refDate lostByLaw

-- Art. 5(2) and Art. 9(2)(a), (b): declaration and attestation
def noAttestation : Citizen := { italianInLyon with canProduceAttestation := false }
def doubted : Citizen := { noAttestation with declarationDoubted := true }
def declRules : NationalRules := { frRules with requireDeclaration := true }
#guard mayStand declRules refDate noAttestation
#guard !mayStand declRules refDate doubted
#guard !mayStand { frRules with attestationRequiredByLaw := true } refDate noAttestation
def noDeclaration : Citizen := { italianInLyon with canDeclareNotDeprived := false }
#guard !mayStand declRules refDate noDeclaration
#guard mayStand frRules refDate noDeclaration

-- Art. 5(3) and (4): offices of the executive
def reserving : NationalRules := { reserveExecutive := true, reserveInterim := true }
#guard mayHoldOffice reserving italianInLyon .council false
#guard !mayHoldOffice reserving italianInLyon .head false
#guard !mayHoldOffice reserving italianInLyon .deputy true
#guard mayHoldOffice {} italianInLyon .head false
#guard !mayTakePartInParliamentaryElection { excludeFromParliamentaryElection := true }
#guard mayTakePartInParliamentaryElection {}

-- Art. 6: incompatibilities
def mayorAbroad : Citizen := { italianInLyon with equivalentOfficeAbroad := true }
#guard mayHoldSeat {} mayorAbroad
#guard !mayHoldSeat { extendIncompatibility := true } mayorAbroad
#guard !mayHoldSeat {} { italianInLyon with incompatibleNationally := true }

-- Art. 7: Belgium-style compulsory voting (hypothetical rules)
def compulsory : NationalRules := { compulsoryVoting := true }
def registered : Citizen := { italianInLyon with residence := .BE, expressedWish := true }
def unregistered : Citizen := { italianInLyon with residence := .BE }
#guard obligedToVote compulsory refDate registered
#guard !obligedToVote compulsory refDate unregistered
#guard registrationSetupLawful { automaticRegistration := true }
#guard !registrationSetupLawful { compulsoryVoting := true, automaticRegistration := true }
#guard onRoll { automaticRegistration := true } refDate italianInLyon
#guard !onRoll {} refDate italianInLyon

-- Arts. 8(2) and 9: documents
#guard rollRequestLawful [.identityDocument, .nationalityDeclaration, .addressDeclaration]
#guard !rollRequestLawful [.identityDocument, .lastHomeAddress]
#guard candidacyRequestLawful declRules italianInLyon
  [.nationalityDeclaration, .notDeprivedStatement, .lastHomeAddress, .identityDocument]
#guard !candidacyRequestLawful declRules italianInLyon [.homeAttestation]
#guard candidacyRequestLawful declRules doubted [.homeAttestation]

-- Art. 8(3): removal from the roll
#guard removalLawful true .ownRequest
#guard !removalLawful false .ownRequest
#guard removalLawful false .noLongerEligible
#guard !removalLawful true .moveWithinState

-- Art. 12(1): a State with 37 % non-national Union citizens (hypothetical figures)
def share : EuLaw.Citizenship.EPElections.Electorate := { nonNationals := 37, total := 100 }
#guard mayDerogate share
#guard !mayDerogate { nonNationals := 20, total := 100 }
-- six-year council term: up to 72 months (vote) and 144 months (stand)
#guard derogationLawful share 6 ⟨72, 144⟩
#guard !derogationLawful share 6 ⟨84, 144⟩
#guard !derogationLawful share 6 ⟨72, 150⟩
#guard !derogationLawful { nonNationals := 10, total := 100 } 6 ⟨12, 24⟩
-- a derogating State with a six-year term using the full caps (hypothetical rules)
def derogating : NationalRules := { derogation := some ⟨72, 144⟩ }
def fiveYears : Citizen :=
  { nationalities := ["PT"], residence := .LU, monthsInState := 60, monthsInUnit := 60 }
def tenYears : Citizen := { fiveYears with monthsInState := 120, monthsInUnit := 120 }
#guard !mayVote derogating refDate fiveYears
#guard mayVote derogating refDate tenYears
#guard !mayStand derogating refDate tenYears
#guard mayStand derogating refDate { tenYears with monthsInState := 144 }

-- Art. 12(2): Belgian list communicated 1 Oct 2023, elections on 13 Oct 2024 (dates assumed)
#guard belgianDerogationLawful 6 72
#guard !belgianDerogationLawful 6 73
#guard belgianListTimely ⟨2023, 10, 1⟩ ⟨2024, 10, 13⟩
#guard !belgianListTimely ⟨2023, 11, 1⟩ ⟨2024, 10, 13⟩
def beUnits : NationalRules := { derogation := some (belgianDerogation 72) }
def frenchInBrussels : Citizen :=
  { nationalities := ["FR"], residence := .BE, monthsInState := 24, monthsInUnit := 24 }
#guard !mayVote beUnits refDate frenchInBrussels
#guard mayStand beUnits refDate frenchInBrussels

-- Art. 1: a Belgian residing in France votes in French municipal elections under the Directive.
#guard withinDirective true false && !withinDirective true true
#guard !affectedByDirective .thirdCountryNational
-- Art. 10(2): the same remedy as French voters.
#guard remedyFor (fun _ => some "recours devant le tribunal judiciaire") .candidacyRejected == some "recours devant le tribunal judiciaire"
-- Art. 10(1): informed on 2 March for a roll closing on 6 March.
#guard informedInGoodTime ⟨2026, 3, 2⟩ ⟨2026, 3, 6⟩ && !informedInGoodTime ⟨2026, 3, 7⟩ ⟨2026, 3, 6⟩
#guard !art11Met true false

end EuLaw.Citizenship.MunicipalElectionsTests
