import EuLawLean.InternalMarket.LawyersEstablishment

/-!
# Directive 98/5/EC (establishment of lawyers): tests

Realistic cases run through `EuLaw.InternalMarket.LawyersEstablishment`: registration with the
three-month certificate of Art. 3(2), the facts of Wilson (C-506/04) and Monachos Eirinaios
(C-431/17), the reserved activities of Art. 5 and the integration routes of Art. 10.
-/

namespace EuLaw.InternalMarket.LawyersEstablishmentTests

open EuLaw.Time EuLaw.InternalMarket.LawyersEstablishment

/-! ## Definitions and dates (Arts. 1 and 14 to 17) -/

def rechtsanwalt : Person := { home := .DE, title := "Rechtsanwalt" }
def solicitorIE : Person := { home := .IE, title := "Solicitor" }
def radca : Person := { home := .PL, title := "Radca prawny" }
def odvjetnik : Person := { home := .HR, title := "Odvjetnik" }
def ukBarrister : Person := { home := .UK, title := "Barrister" }

-- Art. 1(2)(a): a German Rechtsanwalt is a lawyer.
#guard rechtsanwalt.isLawyer ⟨2026, 12, 11⟩
-- Art. 1(2)(a): "Notar" is not a listed title.
#guard !({ rechtsanwalt with title := "Notar" } : Person).isLawyer ⟨2026, 12, 11⟩
-- Art. 1(2)(a): a non-national of a Member State is not a lawyer within the Directive.
#guard !({ rechtsanwalt with nationalOfMemberState := false } : Person).isLawyer ⟨2026, 12, 11⟩
-- Art. 1(2)(a), Act of Accession 2003: a Polish radca prawny counts from 1 May 2004.
#guard !radca.isLawyer ⟨2004, 4, 30⟩
#guard radca.isLawyer ⟨2004, 5, 1⟩
-- Art. 1(2)(a), Directive 2013/25/EU: a Croatian odvjetnik counts from 1 July 2013.
#guard !odvjetnik.isLawyer ⟨2013, 6, 30⟩
#guard odvjetnik.isLawyer ⟨2013, 7, 1⟩
-- Art. 1(2)(a): UK titles count until the end of the transition period only.
#guard ukBarrister.isLawyer ⟨2020, 12, 31⟩
#guard !ukBarrister.isLawyer ⟨2021, 1, 1⟩
-- Art. 1(4): provision of services falls under Directive 77/249/EEC, not this Directive.
#guard !rightToPractise rechtsanwalt .FR .services ⟨2026, 12, 11⟩
#guard rightToPractise rechtsanwalt .FR .permanent ⟨2026, 12, 11⟩
-- Art. 2: the right is to practise in another Member State.
#guard !rightToPractise rechtsanwalt .DE .permanent ⟨2026, 12, 11⟩
-- Arts. 15 to 17.
#guard entryIntoForce == ⟨1998, 3, 14⟩
#guard reportDeadline == ⟨2008, 3, 14⟩
#guard transpositionDeadline == ⟨2000, 3, 14⟩

/-! ## Registration (Art. 3) -/

def strictHost : HostRegistrationRules := { requiresRecentCertificate := true }
def cert : Certificate := { issued := ⟨2026, 9, 1⟩ }
def ownCert : Certificate := { issued := ⟨2026, 9, 1⟩, presentedByHomeAuthority := false }

-- Art. 3(2): a certificate issued on 1 September 2026 is valid until 1 December 2026.
#guard mustRegister [] strictHost rechtsanwalt .LU cert ⟨2026, 12, 1⟩
#guard !mustRegister [] strictHost rechtsanwalt .LU cert ⟨2026, 12, 2⟩
-- Art. 3(2): without the option, an older certificate is still enough.
#guard mustRegister [] {} rechtsanwalt .LU cert ⟨2027, 3, 1⟩
-- Art. 3(2): the option covers certificates presented by the home authority only.
#guard mustRegister [] strictHost rechtsanwalt .LU ownCert ⟨2027, 3, 1⟩
-- Art. 3(2) with Reg. 1182/71, Art. 3(4): issued on 28 February 2026, the three months end on
-- Thursday 28 May 2026; issued on 30 November 2025, they end on Saturday 28 February 2026 and
-- run on to Monday 2 March 2026.
#guard mustRegister [] strictHost rechtsanwalt .LU { issued := ⟨2026, 2, 28⟩ } ⟨2026, 5, 28⟩
#guard !mustRegister [] strictHost rechtsanwalt .LU { issued := ⟨2026, 2, 28⟩ } ⟨2026, 5, 29⟩
#guard mustRegister [] strictHost rechtsanwalt .LU { issued := ⟨2025, 11, 30⟩ } ⟨2026, 3, 2⟩
#guard !mustRegister [] strictHost rechtsanwalt .LU { issued := ⟨2025, 11, 30⟩ } ⟨2026, 3, 3⟩
-- Art. 3(2): the certificate must attest home registration.
def noHomeCert : Certificate := { cert with attestsHomeRegistration := false }
#guard !mustRegister [] {} rechtsanwalt .LU noHomeCert ⟨2026, 10, 1⟩

-- Wilson (C-506/04), operative part point 2: a UK barrister in Luxembourg in 2003 cannot be
-- refused registration for failing a language interview.
def luxLanguageTest : HostRegistrationRules := { extraConditions := [.languageTest] }
#guard mustRegister [] luxLanguageTest ukBarrister .LU { issued := ⟨2003, 2, 1⟩ } ⟨2003, 3, 1⟩

-- Monachos Eirinaios (C-431/17): a monk registered as a lawyer in Cyprus must be registered in
-- Greece despite the incompatibility under Greek law.
def monk : Person := { home := .CY, title := "Δικηγόρος" }
def greekBar : HostRegistrationRules := { extraConditions := [.statusIncompatibility] }
#guard mustRegister [] greekBar monk .EL { issued := ⟨2015, 9, 1⟩ } ⟨2015, 10, 1⟩

-- Art. 3(3): an Irish solicitor in the United Kingdom registers with the solicitors' authority,
-- an Irish barrister with that of barristers; a German lawyer chooses.
#guard commonLawAuthority .UK solicitorIE == some .solicitors
#guard commonLawAuthority .UK { solicitorIE with title := "Barrister" } == some .barristers
#guard commonLawAuthority .IE ukBarrister == some .barristers
#guard commonLawAuthority .IE rechtsanwalt == none

/-! ## Title and activities (Arts. 4 and 5) -/

-- Art. 4(1): "Rechtsanwalt" in German complies; Art. 4(2): a host may require the bar.
#guard titleUseCompliant {} {}
#guard !titleUseCompliant { requireHomeBody := true } {}
#guard titleUseCompliant { requireHomeBody := true } { indicatesHomeBody := true }
-- Art. 4(1): a translation into the host language does not comply.
#guard !titleUseCompliant {} { officialLanguageOfHome := false }

-- Art. 5(1): advice on host law is open.
#guard permission {} false (.advice .host) == .free
-- Art. 5(2): a host with a prescribed category for conveyancing excludes a lawyer from a State
-- that reserves conveyancing to notaries, not one from a State that does not.
def conveyancingHost : HostActivityRules := { deedsCategory := true, excludesDeeds := true }
#guard permission conveyancingHost true .estateOrLandDeeds == .excluded
#guard permission conveyancingHost false .estateOrLandDeeds == .free
-- Art. 5(3): representation with a local lawyer; supreme court specific rules.
def courtHost : HostActivityRules :=
  { representationReserved := true, requiresConjunction := true, supremeCourtRules := true }
#guard permission courtHost false .representation == .inConjunction
#guard permission courtHost false .supremeCourt == .specificRules
#guard permission { courtHost with supremeCourtRules := false } false .supremeCourt == .inConjunction

/-! ## Conduct, discipline, salaried practice, remedies (Arts. 6 to 9) -/

-- Art. 6(3): no home cover, full host cover; equivalent cover, nothing; partial, top-up.
#guard insuranceDemand true .noCover == .fullCover
#guard insuranceDemand true .equivalentCover == .nothing
#guard insuranceDemand true .partialCover == .topUp
#guard insuranceDemand false .noCover == .nothing
-- Art. 6(2).
#guard !representationCompliant false
-- Art. 7(5): a suspension at home is a suspension in the host State.
#guard hostStanding .withdrawnTemporarily == .prohibitedTemporarily
-- Art. 7(2).
#guard !mayInitiateProceedings false
-- Art. 8: an in-house lawyer where the host allows it only in law firms.
def lawFirmsOnly : Employer → Bool
  | .lawyer | .lawFirm => true
  | _ => false
#guard salariedAllowed lawFirmsOnly .lawFirm
#guard !salariedAllowed lawFirmsOnly .privateEnterprise

-- Wilson (C-506/04), operative part point 1: Conseil disciplinaire et administratif, appeal
-- body mostly of lawyers, Cour de cassation on points of law only.
def wilsonRemedy : Remedy :=
  { firstInstanceOnlyHostLawyers := true, appealMostlyHostLawyers := true,
    supremeCourtLawOnly := true }
#guard !wilsonRemedy.compliant
#guard !Decision.compliant ⟨.refusalToRegister, true, wilsonRemedy⟩
#guard Decision.compliant ⟨.refusalToRegister, true, {}⟩
-- Art. 9: an unreasoned cancellation does not comply.
#guard !Decision.compliant ⟨.cancellation, false, {}⟩

/-! ## Integration (Art. 10) -/

-- Art. 10(1): three years in host law.
def threeYearsHostLaw : Experience := { monthsInHost := 36, monthsInHostLaw := 36 }
#guard route1 threeYearsHostLaw
#guard exempt threeYearsHostLaw
-- Art. 10(1): two years in host law are not enough...
def twoYearsHostLaw : Experience := { monthsInHost := 40, monthsInHostLaw := 24 }
#guard !route1 twoYearsHostLaw
#guard !exempt twoYearsHostLaw
-- ... but Art. 10(3) opens after a favourable interview.
#guard route3 { twoYearsHostLaw with interviewFavourable := true }
-- Art. 10(3): two years in the host State are not enough either.
#guard !exempt { monthsInHost := 24, monthsInHostLaw := 10, interviewFavourable := true }
-- Art. 10(1): interruptions beyond everyday life break the record.
#guard !exempt { threeYearsHostLaw with effectiveAndRegular := false }
-- Art. 10(4): pending disciplinary proceedings justify a refusal.
#guard !exempt { threeYearsHostLaw with publicPolicyBar := true }

-- Art. 10(1) and Art. 14 of Directive 2005/36/EC: after the exemption, no aptitude test.
def substantial : EuLaw.Social.ProfessionalQualifications.Compensation :=
  { substantialDifferences := true }
#guard !measureLawful threeYearsHostLaw substantial .d .d .aptitudeTest
#guard measureLawful threeYearsHostLaw substantial .d .d .none
-- Art. 10(2): without the exemption, an aptitude test or an adaptation period up to three years.
#guard measureLawful twoYearsHostLaw substantial .d .d .aptitudeTest
#guard measureLawful twoYearsHostLaw substantial .d .d (.adaptation 36)
#guard !measureLawful twoYearsHostLaw substantial .d .d (.adaptation 37)
-- Art. 10(2): the host, not the lawyer, chooses the measure.
#guard !EuLaw.Social.ProfessionalQualifications.applicantChooses (diplomaCase substantial) .d .d
-- Art. 10(6).
#guard titlesUsed true == .hostAndHome

/-! ## Groupings (Arts. 11 and 12) -/

-- Art. 11(5): a firm with outside investors may be refused where the host bans mixed firms.
#guard mayRefuseGroupingPractice true { nonLawyerCapital := true }
#guard !mayRefuseGroupingPractice false { nonLawyerCapital := true }
#guard !mayRefuseGroupingPractice true {}
-- Art. 11(1) and (5): a branch whose fundamental rules are incompatible may be opposed.
#guard !jointPracticeAvailable true true .branch
#guard jointPracticeAvailable true true .withHostLawyers
-- Art. 11: no joint practice if the host does not allow it for its own lawyers.
#guard !jointPracticeAvailable false false .differentStates
-- Art. 12.
#guard nameCompliant true false { legalForm := true }
#guard !nameCompliant true false {}

-- Arts. 7(2) to (4), 10(5), 13.
#guard mustInform .home == .host && mustInform .host == .home
#guard !({ cooperatesThroughout := true, homeMaySubmitOnAppeal := false } : HostProceedings).compliant
#guard homeAuthorisationAfterHostDecision .intact .prohibitedPermanently == .intact
#guard !({ collaborateClosely := true, mutualAssistance := true, confidentialityPreserved := false } : AuthorityConduct).compliant

end EuLaw.InternalMarket.LawyersEstablishmentTests
