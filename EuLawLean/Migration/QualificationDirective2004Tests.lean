import EuLawLean.Migration.QualificationDirective2004

/-!
# Council Directive 2004/83/EC (first Qualification Directive): tests

Invented but realistic applicants, checked with `#guard`: dates and territorial scope
(Arts. 37 to 40 with Art. 40 of Directive 2011/95/EU and Art. 41 of Regulation 2024/1347),
assessment (Arts. 4 and 5), actors and internal protection (Arts. 6 to 8), persecution and
reasons (Arts. 9 and 10), serious harm (Art. 15), exclusion (Arts. 12 and 17), the status
decision (Arts. 2, 13 and 18), cessation and revocation (Arts. 11, 14, 16 and 19), and the
content of protection (Arts. 20 to 33). The dates on which Ireland becomes bound by Regulation
2024/1347 are hypothetical.
-/

namespace EuLaw.Migration.QualificationDirective2004.Tests

open EuLaw.Time EuLaw.Migration.QualificationDirective2004

/-! ## Dates and territorial scope (Arts. 37 to 40) -/

#guard entryIntoForceDate == ⟨2004, 10, 20⟩
#guard transposedInTime ⟨2006, 10, 9⟩ && !transposedInTime ⟨2006, 10, 10⟩
#guard informationDue.addMonths 6 == firstReportDue
#guard reportIntervalOk 60 && !reportIntervalOk 61
-- Before entry into force nothing binds; afterwards every Member State except Denmark.
#guard instrumentOn none .other ⟨2004, 10, 19⟩ == .none
#guard instrumentOn none .other ⟨2004, 10, 20⟩ == .dir2004_83
#guard instrumentOn none .denmark ⟨2010, 1, 1⟩ == .none
-- Art. 40 of Directive 2011/95/EU: the recast takes over on 21 December 2013.
#guard instrumentOn none .other ⟨2013, 12, 20⟩ == .dir2004_83
#guard instrumentOn none .other ⟨2013, 12, 21⟩ == .dir2011_95
-- Art. 41 of Regulation 2024/1347: the Regulation takes over on 12 June 2026.
#guard instrumentOn none .other ⟨2026, 6, 11⟩ == .dir2011_95
#guard instrumentOn none .other ⟨2026, 6, 12⟩ == .reg2024_1347
-- Ireland: still the Directive in December 2026 if not bound by the Regulation.
#guard instrumentOn none .ireland ⟨2026, 12, 13⟩ == .dir2004_83
-- A hypothetical opt-in taking effect on 1 March 2027.
#guard instrumentOn (some ⟨2027, 3, 1⟩) .ireland ⟨2027, 2, 28⟩ == .dir2004_83
#guard instrumentOn (some ⟨2027, 3, 1⟩) .ireland ⟨2027, 3, 1⟩ == .reg2024_1347
-- The United Kingdom: until the end of the transition period.
#guard instrumentOn none .unitedKingdom ⟨2020, 12, 31⟩ == .dir2004_83
#guard instrumentOn none .unitedKingdom ⟨2021, 1, 1⟩ == .none

/-! ## Assessment (Arts. 4 and 5) -/

#guard seriousIndication true false && !seriousIndication true true && !seriousIndication false false
#guard ({ genuineEffort := true, allElements := true, coherent := true, goodReasonForDelay := true,
          credible := true } : BenefitOfDoubt).noConfirmationNeeded true
#guard !({ genuineEffort := true, allElements := true, coherent := true, credible := true }
          : BenefitOfDoubt).noConfirmationNeeded true
-- Without a duty on the applicant, Art. 4(5) does not apply.
#guard ({} : BenefitOfDoubt).noConfirmationNeeded false
#guard surPlaceRefusal true true true && !surPlaceRefusal false true true
#guard !surPlaceRefusal true false true

/-! ## Actors and internal protection (Arts. 6 to 8) -/

-- A militia (non-State actor) where the police act but the applicant has no access.
#guard Actor.nonState.counts { state := some ⟨true, false⟩ }
-- An international force with reasonable steps and access (C-175/08 Abdulla).
#guard !Actor.nonState.counts { controlling := some ⟨true, true⟩ }
#guard Actor.state.counts { state := some ⟨true, true⟩ }
#guard ({ ipaApplied := true, noRiskThere := true, reasonablyStay := true } : IPAFacts).excludesNeed
#guard !({ noRiskThere := true, reasonablyStay := true } : IPAFacts).excludesNeed
#guard !({ ipaApplied := true, noRiskThere := true } : IPAFacts).excludesNeed

/-! ## Persecution and reasons (Arts. 9 and 10) -/

#guard ({ severeAccumulation := true } : PersecutionFacts).isPersecution
#guard !({} : PersecutionFacts).isPersecution
-- C-199/12 X, Y and Z: a law never enforced versus prison sentences actually imposed.
#guard !criminalisationIsPersecution false && criminalisationIsPersecution true
-- C-472/13 Shepherd: a mechanic supporting helicopter units in a conflict with likely war
-- crimes, no conscientious objector procedure available.
#guard ({ warCrimesLikely := true, directOrIndispensable := true, onlyMeans := true }
          : MilitaryServiceFacts).covered
#guard !({ warCrimesLikely := true, directOrIndispensable := true } : MilitaryServiceFacts).covered
#guard (SocialGroupFacts.mk true true).isGroup && !(SocialGroupFacts.mk false true).isGroup
#guard characteristicEstablished false true && !characteristicEstablished false false
#guard !mayExpectAbstention true && mayExpectAbstention false
#guard ({ reason := some .politicalOpinion, linkedToActs := true } : Nexus).holds
#guard !({ reason := some .religion } : Nexus).holds
#guard !({ linkedToActs := true } : Nexus).holds

/-! ## Serious harm (Art. 15) -/

#guard internalArmedConflict true false && internalArmedConflict false true
#guard !internalArmedConflict false false
-- C-465/07 Elgafaji: exceptional violence for a civilian.
#guard ({ armedConflict := true, exceptionalViolence := true } : ViolenceFacts).qualifies
-- Lower violence with personal factors (paragraph 39).
#guard ({ armedConflict := true, personalFactorsSuffice := true } : ViolenceFacts).qualifies
-- A combatant, or violence without an armed conflict.
#guard !({ civilian := false, armedConflict := true, exceptionalViolence := true }
          : ViolenceFacts).qualifies
#guard !({ exceptionalViolence := true } : ViolenceFacts).qualifies
#guard seriousHarmOf true true {} == some .deathPenalty
#guard seriousHarmOf false true {} == some .torture
#guard seriousHarmOf false false { armedConflict := true, exceptionalViolence := true } ==
  some .indiscriminateViolence
#guard seriousHarmOf false false {} == none
#guard !medicalCaseIsSubsidiary false && medicalCaseIsSubsidiary true

/-! ## Exclusion (Arts. 12 and 17) -/

#guard Art1D.receivingAssistance.excludes && !Art1D.assistanceCeased.excludes
#guard Art1D.assistanceCeased.ipsoFacto && !Art1D.notConcerned.ipsoFacto
-- C-57/09 B and D: membership of a listed organisation without individual responsibility.
#guard !(ExclusionFinding.mk .unPurposes false).excludes
#guard (ExclusionFinding.mk .unPurposes true).excludes
#guard (ExclusionFinding.mk .art1E false).excludes
#guard nationalAsylumOk false && !nationalAsylumOk true
#guard optionalSPExclusion true true true true && !optionalSPExclusion false true true true
#guard !optionalSPExclusion true true true false

/-! ## The status decision (Arts. 2, 13 and 18) -/

/-- Arts. 2(c), 9(1)(a) and 10(1)(e): a journalist arrested twice for articles against the
    government. -/
def journalist : Case :=
  { persecution := { severeViolation := true }
    nexus := { reason := some .politicalOpinion, linkedToActs := true } }

#guard journalist.status == .refugee

/-- Art. 8(1): the same journalist, with an internal protection alternative applied by the
    Member State. -/
def journalistIPA : Case :=
  { journalist with ipa := { ipaApplied := true, noRiskThere := true, reasonablyStay := true } }

#guard journalistIPA.status == .none

/-- Art. 15(c) with C-465/07 Elgafaji: a civilian from a province in an internal armed
    conflict with exceptional violence. -/
def civilian : Case :=
  { harm := seriousHarmOf false false { armedConflict := true, exceptionalViolence := true } }

#guard civilian.status == .subsidiary

/-- The same civilian with a serious crime (Art. 17(1)(b)). -/
def civilianCrime : Case := { civilian with spExclusions := [.seriousCrime] }

#guard civilianCrime.status == .none

/-- A former UNRWA beneficiary forced to leave the camp (C-364/11 El Kott). -/
def unrwa : Case := { art1D := .assistanceCeased }

#guard unrwa.status == .refugee

/-- The same, still receiving assistance (C-31/09 Bolbol). -/
def unrwaReceiving : Case := { art1D := .receivingAssistance }

#guard unrwaReceiving.status == .none

/-- The journalist, with an individually attributed war crime (Art. 12(2)(a)): neither status
    (Art. 17(1)(a) is established too). -/
def journalistExcluded : Case :=
  { journalist with
    refugeeExclusions := [⟨.crimeAgainstPeace, true⟩]
    harm := some .torture
    spExclusions := [.crimeAgainstPeace] }

#guard journalistExcluded.status == .none

/-- Art. 12(1)(b) has no counterpart in Art. 17(1): a person with the rights of nationals in a
    third country, at risk of torture at home, gets subsidiary protection. -/
def art1E : Case :=
  { journalist with refugeeExclusions := [⟨.art1E, false⟩], harm := some .torture }

#guard art1E.status == .subsidiary

/-! ## Cessation and revocation (Arts. 11, 14, 16 and 19) -/

#guard ({ clauses := [.reAvailed] } : CessationFacts).ceased
#guard !({ clauses := [.circumstancesCeased], durableChange := true } : CessationFacts).ceased
#guard ({ clauses := [.circumstancesCeased], durableChange := true, protectionVerified := true }
          : CessationFacts).ceased
-- C-175/08 Abdulla: another reason to fear persecution remains.
#guard !({ clauses := [.circumstancesCeased], durableChange := true, protectionVerified := true,
           otherFear := true } : CessationFacts).ceased
#guard spCeased true true && !spCeased true false
#guard cessationRevocationApplies ⟨2004, 10, 20⟩ && !cessationRevocationApplies ⟨2004, 10, 19⟩
#guard ({ ceased := true } : RefugeeRevocationFacts).mustRevoke ⟨2008, 1, 1⟩
#guard !({ ceased := true } : RefugeeRevocationFacts).mustRevoke ⟨2003, 1, 1⟩
#guard ({ misrepresentation := true } : RefugeeRevocationFacts).mustRevoke ⟨2003, 1, 1⟩
#guard !({ seriousCrimeDanger := true } : RefugeeRevocationFacts).mustRevoke ⟨2008, 1, 1⟩
#guard ({ seriousCrimeDanger := true } : RefugeeRevocationFacts).mayRevoke ⟨2008, 1, 1⟩
#guard geneva14_6Rights.length == 7
#guard !({ optionalGround := true } : SPRevocationFacts).mustRevoke ⟨2008, 1, 1⟩
#guard ({ optionalGround := true } : SPRevocationFacts).mayRevoke ⟨2008, 1, 1⟩
#guard ({ excluded := true } : SPRevocationFacts).mustRevoke ⟨2008, 1, 1⟩

/-! ## Content of protection (Arts. 20 to 33) -/

#guard mayReduceBenefits true && !mayReduceBenefits false
#guard specificSituationConsidered true true && !specificSituationConsidered true false
#guard mayRefoule false true false && !mayRefoule true true true && !mayRefoule false false false
-- C-373/13 T.: support for a listed organisation, assessed individually, below Art. 21(2).
#guard permitRevocable true false && !permitRevocable false false
#guard keepsChapterVII true true false && !keepsChapterVII true true true
-- Art. 2(h): family members.
#guard ({ relation := .spouse } : Relative).isFamilyMember false
#guard !({ relation := .unmarriedPartner } : Relative).isFamilyMember false
#guard ({ relation := .unmarriedPartner } : Relative).isFamilyMember true
#guard !({ relation := .minorChild, unmarriedDependent := false } : Relative).isFamilyMember true
#guard !({ relation := .spouse, existedInOrigin := false } : Relative).isFamilyMember true
-- Art. 23(5): a dependent grandmother who lived with the family.
#guard ({ relation := .otherRelative, livedTogetherDependent := true } : Relative).claimsBenefits
  false true false false
#guard !({ relation := .otherRelative, livedTogetherDependent := true } : Relative).claimsBenefits
  false false false false
#guard !({ relation := .spouse } : Relative).claimsBenefits false false false true
-- Art. 24: permits.
#guard permitOk .refugee 36 && !permitOk .refugee 24 && permitOk .refugee 24 true
#guard permitOk .subsidiary 12 && !permitOk .subsidiary 11
-- Art. 25: travel documents.
#guard travelDocumentDue .refugee false false false
#guard !travelDocumentDue .refugee true false false
#guard travelDocumentDue .subsidiary false true true && !travelDocumentDue .subsidiary false false true
-- Arts. 26 to 33.
#guard !labourMarketTestAllowed .refugee && labourMarketTestAllowed .subsidiary
#guard accessToOfferedPost true
#guard educationComparator true == .nationals && educationComparator false == .legallyResidentTCN
#guard accommodationComparator == .legallyResidentTCN
#guard !mayLimitToCoreBenefits .refugee && mayLimitToCoreBenefits .subsidiary
#guard coreBenefitsOk [.minimumIncome, .illness, .pregnancy, .parental] [.minimumIncome, .illness]
#guard !coreBenefitsOk [.minimumIncome] [.minimumIncome, .pregnancy]
#guard integrationDue .refugee false && !integrationDue .subsidiary false
#guard Placement.fosterFamily.allowed && !Placement.unsuitable.allowed
#guard isUnaccompaniedMinor 16 false && !isUnaccompaniedMinor 16 true && !isUnaccompaniedMinor 18 false

end EuLaw.Migration.QualificationDirective2004.Tests
