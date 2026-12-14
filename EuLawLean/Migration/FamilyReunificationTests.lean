import EuLawLean.Migration.FamilyReunification

/-!
# Directive 2003/86/EC: tests

Invented but realistic situations in two invented national laws: `strict` uses the restrictive
options within the limits of the Directive, `generous` admits the optional family members.
Amounts are monthly, in cents.
-/

namespace EuLaw.Migration.FamilyReunificationTests

open EuLaw.Time EuLaw.Migration.FamilyReunification

/-- A restrictive but compliant law: minimum age 21, two years of residence, Art. 7(1)
    conditions with a reference amount of EUR 1 900, the under-15 and over-12 rules in force
    since 2004 (Arts. 4, 7, 8). -/
def strict : NationalLaw :=
  { minSpouseAge := 21, waitingMonths := 24, requiresAccommodation := true,
    requiresInsurance := true, requiresResources := true, referenceIncome := 190000,
    over12Integration := some ⟨2004, 7, 1⟩, under15Rule := some ⟨2004, 7, 1⟩ }

/-- A generous law: ascendants, adult children, partners, shared custody, refugee dependants
    (Arts. 4(1)(c), 4(2), 4(3), 10(2)). -/
def generous : NationalLaw :=
  { admitsSharedCustody := true, admitsAscendants := true, admitsAdultChildren := true,
    admitsPartners := true, admitsOtherRefugeeDependants := true,
    requiresResources := true, referenceIncome := 150000 }

/-- An engineer with a two-year permit and prospects of permanent residence (Art. 3(1)). -/
def engineer : Sponsor := { permitValidityMonths := 24, age := 34 }

/-- A recognised refugee, status granted on 2 March 2026 (Art. 9). -/
def refugee : Sponsor := { protection := .refugee, refugeeGrant := ⟨2026, 3, 2⟩, age := 40 }

/-- An application lodged on 4 May 2026 by a sponsor with 30 months of residence and EUR 2 100
    of income. -/
def app : Application :=
  { lodged := ⟨2026, 5, 4⟩, sponsorResidenceMonths := 30, monthlyIncome := 210000 }

/-! ## Compliance of national laws (Arts. 4(5), 8, Chakroun) -/

#guard strict.compliant
#guard generous.compliant
-- Art. 4(5): 23 is above the maximum of 21.
#guard !({ strict with minSpouseAge := 23 }).compliant
-- Art. 8: 30 months of residence are too long without the derogation.
#guard !({ strict with waitingMonths := 30 }).compliant
-- Art. 8, second paragraph: a 3-year waiting period is allowed with a reception-capacity law of
-- 1997, but not with one of 2004, nor beyond 36 months.
#guard ({ receptionWaitingMonths := 36, receptionCapacitySince := some ⟨1997, 1, 1⟩ } :
    NationalLaw).compliant
#guard !({ receptionWaitingMonths := 36, receptionCapacitySince := some ⟨2004, 1, 1⟩ } :
    NationalLaw).compliant
#guard !({ receptionWaitingMonths := 37, receptionCapacitySince := some ⟨1997, 1, 1⟩ } :
    NationalLaw).compliant
-- The two paragraphs are alternatives (see Assumptions).
#guard !({ waitingMonths := 24, receptionWaitingMonths := 36,
           receptionCapacitySince := some ⟨1997, 1, 1⟩ } : NationalLaw).compliant
-- Art. 4(6): an under-15 rule introduced in 2006 breaches the standstill.
#guard !({ under15Rule := some ⟨2006, 1, 1⟩ } : NationalLaw).compliant
-- Chakroun: absolute floor, or a higher requirement for family formation, are precluded.
#guard !({ strict with absoluteIncomeFloor := true }).compliant
#guard !({ strict with distinguishesFormation := true }).compliant
-- Art. 5(4) and 15(1): ten months to decide, or seven years to autonomy, are too long.
#guard !({ strict with decisionMonths := 10 }).compliant
#guard !({ strict with autonomousPermitMonths := 84 }).compliant

/-! ## Scope (Art. 3) -/

#guard inScope engineer
#guard inScope refugee
-- Art. 3(1): a six-month permit is not enough.
#guard !inScope { engineer with permitValidityMonths := 6 }
-- Art. 3(1): no reasonable prospects (a seasonal worker).
#guard !inScope { engineer with prospectsOfPermanentResidence := false }
-- Art. 3(2): asylum applicant, temporary and subsidiary protection.
#guard !inScope { engineer with protection := .refugeeApplicant }
#guard !inScope { engineer with protection := .temporaryProtection }
#guard !inScope { engineer with protection := .subsidiaryProtection }
-- Art. 3(3): a Union citizen's family is under Directive 2004/38.
#guard assess [] strict { engineer with unionCitizen := true } { relation := .spouse, age := 30 }
    app = .outOfScope

/-! ## The core family (Art. 4(1)) -/

-- The engineer's wife, 31, meets every condition.
#guard assess [] strict engineer { relation := .spouse, age := 31 } app = .authorised
-- Art. 4(5): a 20-year-old wife is too young under `strict`.
#guard assess [] strict engineer { relation := .spouse, age := 20 } app = .refused .minimumAge
-- Art. 4(4): a second wife while the first lives with him.
#guard assess [] strict { engineer with spouseAlreadyResident := true }
    { relation := .spouse, age := 30 } app = .notFamilyMember
-- Art. 4(1)(b): a common child of 8.
#guard assess [] strict engineer { relation := .childOfBoth } app = .authorised
-- Art. 4(1), second subparagraph: a married 17-year-old is not a minor child.
#guard assess [] strict engineer { relation := .childOfBoth, age := 17, married := true } app =
    .notFamilyMember
-- Art. 4(1)(c): a child in shared custody: only with the option and the other parent's consent.
#guard assess [] strict engineer
    { relation := .childOfSponsor, custody := .shared,
      otherCustodianAgrees := true } app = .notFamilyMember
#guard assess [] generous engineer
    { relation := .childOfSponsor, custody := .shared,
      otherCustodianAgrees := true } app = .authorised
#guard assess [] generous engineer { relation := .childOfSponsor, custody := .shared } app =
    .notFamilyMember
-- Art. 4(6): a 16-year-old: other grounds under `strict`, family reunification under `generous`.
#guard assess [] strict engineer { relation := .childOfBoth, age := 16 } app = .otherGrounds
#guard assess [] generous engineer { relation := .childOfBoth, age := 16 } app = .authorised
-- Art. 4(1), last subparagraph: a 13-year-old arriving alone who fails the condition.
#guard assess [] strict engineer
    { relation := .childOfBoth, age := 13,
      arrivesIndependently := true, meetsIntegrationCondition := false } app =
    .refused .integrationCondition
-- ... but not if she arrives with the family, nor at 11.
#guard assess [] strict engineer
    { relation := .childOfBoth, age := 13,
      meetsIntegrationCondition := false } app = .authorised
#guard assess [] strict engineer
    { relation := .childOfBoth, age := 11,
      arrivesIndependently := true, meetsIntegrationCondition := false } app = .authorised

/-! ## Optional family members (Art. 4(2), (3)) -/

-- A dependent mother without family support at home.
#guard assess [] strict engineer { relation := .ascendant, age := 66 } app = .notFamilyMember
#guard assess [] generous engineer { relation := .ascendant, age := 66 } app = .authorised
#guard assess [] generous engineer
    { relation := .ascendant, age := 66,
      properFamilySupport := true } app = .notFamilyMember
-- An adult son unable to work for health reasons.
#guard assess [] generous engineer
    { relation := .adultChild, age := 24,
      unableForHealth := true } app = .authorised
#guard assess [] generous engineer { relation := .adultChild, age := 24 } app = .notFamilyMember
-- An unmarried partner of eight years.
#guard assess [] generous engineer { relation := .partner, age := 33 } app = .authorised
#guard assess [] generous engineer
    { relation := .partner, age := 33,
      relationshipAttested := false } app = .notFamilyMember

/-! ## Procedure and conditions (Arts. 5 to 8, 16) -/

-- Art. 8: only 18 months of residence.
#guard assess [] strict engineer { relation := .spouse, age := 31 }
    { app with sponsorResidenceMonths := 18 } = .refused .waitingPeriod
-- Art. 7(1)(a) and (b).
#guard assess [] strict engineer { relation := .spouse, age := 31 }
    { app with hasAccommodation := false } = .refused .accommodation
#guard assess [] strict engineer { relation := .spouse, age := 31 }
    { app with hasInsurance := false } = .refused .insurance
-- Art. 7(1)(c): EUR 1 800 against a reference of EUR 1 900, refused unless the individual
-- examination finds it sufficient (Chakroun).
#guard assess [] strict engineer { relation := .spouse, age := 31 }
    { app with monthlyIncome := 180000 } = .refused .resources
#guard assess [] strict engineer { relation := .spouse, age := 31 }
    { app with monthlyIncome := 180000, individuallySufficient := true } = .authorised
-- Art. 5(3): applying from inside the territory.
#guard assess [] strict engineer { relation := .spouse, age := 31 }
    { app with inTerritory := true } = .refused .lodgedInTerritory
#guard assess [] { strict with acceptsInlandApplications := true } engineer
    { relation := .spouse, age := 31 } { app with inTerritory := true } = .authorised
-- Arts. 6(1), 16(1)(b), 16(2)(b).
#guard assess [] strict engineer { relation := .spouse, age := 31 }
    { app with publicPolicyThreat := true } = .refused .publicPolicy
#guard assess [] strict engineer { relation := .spouse, age := 31 }
    { app with noRealRelationship := true } = .refused .noRealRelationship
#guard assess [] strict engineer { relation := .spouse, age := 31 }
    { app with convenience := true } = .refused .convenience
-- Art. 5(4): lodged 4 May 2026, decision due by 4 February 2027 (a Thursday).
#guard decisionDeadline [] ⟨2026, 5, 4⟩ = (Date.mk 2027 2 4).toDays
#guard decisionInTime [] ⟨2026, 5, 4⟩ ⟨2027, 2, 4⟩ false
#guard !decisionInTime [] ⟨2026, 5, 4⟩ ⟨2027, 2, 5⟩ false
-- Lodged 6 March 2026: nine months end on Sunday 6 December 2026, so Monday 7 December.
#guard decisionDeadline [] ⟨2026, 3, 6⟩ = (Date.mk 2026 12 7).toDays
-- Art. 8, second paragraph: with a 3-year waiting period the permit comes on 4 May 2029.
#guard permitNotBefore
    { receptionWaitingMonths := 36, receptionCapacitySince := some ⟨1997, 1, 1⟩ }
    engineer { relation := .spouse, age := 31 } app = (Date.mk 2029 5 4).toDays

/-! ## Refugees (Arts. 9 to 12) -/

-- Art. 12: the wife applies on 20 May 2026, within three months of 2 March 2026, with no
-- income at all: no Art. 7 and no waiting period.
#guard withinThreeMonths [] refugee { lodged := ⟨2026, 5, 20⟩ }
#guard assess [] strict refugee { relation := .spouse, age := 35 }
    { lodged := ⟨2026, 5, 20⟩, sponsorResidenceMonths := 3, hasAccommodation := false } =
    .authorised
-- Three months end on 2 June 2026; an application on 3 June is late.
#guard withinThreeMonths [] refugee { lodged := ⟨2026, 6, 2⟩ }
#guard !withinThreeMonths [] refugee { lodged := ⟨2026, 6, 3⟩ }
#guard assess [] strict refugee { relation := .spouse, age := 35 }
    { lodged := ⟨2026, 6, 3⟩, sponsorResidenceMonths := 3 } = .refused .resources
-- Art. 12(1), second subparagraph: special links with a third country.
#guard assess [] { strict with usesThirdCountryLinks := true } refugee
    { relation := .spouse, age := 35 }
    { lodged := ⟨2026, 5, 20⟩, hasAccommodation := false, thirdCountryLinks := true } =
    .refused .accommodation
-- Art. 9(2): a marriage after entry, where the law confines Chapter V.
#guard assess [] { strict with confinesRefugeeChapter := true } refugee
    { relation := .spouse, age := 35, relationshipPredatesEntry := false }
    { lodged := ⟨2026, 5, 20⟩, sponsorResidenceMonths := 3 } = .refused .waitingPeriod
-- Art. 11(2): no marriage certificate, but other evidence.
#guard assess [] strict refugee { relation := .spouse, age := 35 }
    { lodged := ⟨2026, 5, 20⟩, documentaryEvidence := false, otherEvidence := true } =
    .authorised
#guard assess [] strict engineer { relation := .spouse, age := 31 }
    { app with documentaryEvidence := false, otherEvidence := true } = .refused .noEvidence
-- Art. 10(3)(a): the parents of an unaccompanied minor refugee, even under `strict`, where they
-- have the resources; Art. 12(1) covers only the Art. 4(1) family, so Art. 7(1) may apply.
#guard assess [] strict { refugee with unaccompaniedMinor := true, age := 16 }
    { relation := .ascendant, age := 45, dependent := false }
    { lodged := ⟨2026, 4, 1⟩, monthlyIncome := 200000 } = .authorised
#guard assess [] strict { refugee with unaccompaniedMinor := true, age := 16 }
    { relation := .ascendant, age := 45, dependent := false }
    { lodged := ⟨2026, 4, 1⟩ } = .refused .resources
-- Art. 10(3)(b): a guardian, where no parent can be traced and the law allows it.
#guard assess [] { strict with admitsGuardianOfMinorRefugee := true }
    { refugee with unaccompaniedMinor := true, ascendantsTraceable := false, age := 16 }
    { relation := .guardian, age := 50 } { lodged := ⟨2026, 4, 1⟩, monthlyIncome := 200000 } =
    .authorised
-- Art. 10(2): a dependent sister of a refugee.
#guard assess [] generous refugee { relation := .other, age := 29 }
    { lodged := ⟨2026, 4, 1⟩, monthlyIncome := 160000 } = .authorised
#guard assess [] generous engineer { relation := .other, age := 29 } app = .notFamilyMember

/-! ## Residence (Arts. 6, 13 to 16) -/

#guard firstPermitOk 12
#guard !firstPermitOk 6
#guard mayRestrictEmployment { relation := .ascendant }
#guard !mayRestrictEmployment { relation := .spouse }
-- Art. 15(1): the wife after five years; a son who came at 10 and is now 19.
#guard autonomy strict { relation := .spouse, age := 36 } { residenceMonths := 60 } = .entitled
#guard autonomy strict { relation := .spouse, age := 36 } { residenceMonths := 59 } =
    .none
#guard autonomy strict { relation := .childOfBoth, age := 19 } { residenceMonths := 108 } =
    .entitled
-- Art. 15(1): not if she holds a permit on other grounds.
#guard autonomy strict { relation := .spouse, age := 36 }
    { residenceMonths := 72, otherPermit := true } = .none
-- Art. 15(3): divorce after two years: discretionary; particularly difficult circumstances.
#guard autonomy strict { relation := .spouse, age := 30 }
    { residenceMonths := 24, bereavementOrSeparation := true } = .discretionary
#guard autonomy strict { relation := .spouse, age := 30 }
    { residenceMonths := 24, particularlyDifficult := true } = .entitled
-- Art. 15(2): a parent.
#guard autonomy generous { relation := .ascendant, age := 70 } { residenceMonths := 72 } =
    .discretionary
-- Arts. 6(3) and 16(3).
#guard !mayWithdraw false .illnessAfterIssue
#guard mayWithdraw false .sponsorResidenceEnded
#guard !mayWithdraw true .sponsorResidenceEnded
-- Art. 16(1)(a): EUR 1 500 of the sponsor plus EUR 500 of the wife meet EUR 1 900.
#guard !renewalResourcesOk strict 150000 0 false
#guard renewalResourcesOk strict 150000 50000 false

/-! ## Dates (Arts. 19 to 21) -/

#guard entryIntoForce < transpositionDeadline
#guard adoptionDate < entryIntoForce
#guard transpositionDeadline < firstReportDate

-- Art. 1: a Union citizen sponsor is outside the Directive.
#guard withinPurpose true true && !withinPurpose false true
-- Art. 17: a refusal on income grounds that ignores the ties with the country of origin fails.
#guard !adverseDecisionLawful .rejection true { natureAndSolidityOfRelationships := true, durationOfResidence := true, tiesWithCountryOfOrigin := false }
#guard adverseDecisionLawful .withdrawal true { natureAndSolidityOfRelationships := true, durationOfResidence := true, tiesWithCountryOfOrigin := true }
-- Art. 18: a family member may challenge a removal order.
#guard mayChallenge .removal true

end EuLaw.Migration.FamilyReunificationTests
