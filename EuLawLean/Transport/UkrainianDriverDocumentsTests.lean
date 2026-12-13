import EuLawLean.Transport.UkrainianDriverDocuments

/-! Cases for Regulation 2022/1280, the Ukrainian driving documents notice C/2025/988
and the Council's decisions on the period of temporary protection. -/

namespace EuLaw.Transport.UkrainianDriverDocuments.Tests

open EuLaw.Time EuLaw.Institutions EuLaw.Transport.DrivingLicences

private def today : Date := ⟨2026, 12, 13⟩
private def endOfProtection : Date := ⟨2028, 3, 4⟩
private def polishGrant : Protection := ⟨.poland, ⟨2022, 4, 1⟩, endOfProtection, none⟩
private def ordinary : UkrainianValidity := ⟨⟨2020, 5, 1⟩, some ⟨2030, 5, 1⟩, true, none⟩
private def licence : UkrainianDocument := { kind := .licence [.B, .C], validity := ordinary }
private def goodsCard : UkrainianDocument := { kind := .internationalCard .goods, validity := ordinary }
private def notice : Extension :=
  ⟨true, some ⟨2024, 9, 1⟩, some ⟨2024, 9, 2⟩⟩

-- The Regulation began five days after publication. The last currently scheduled day
-- is inclusive, including a Saturday. An actual earlier collective end would prevail.
#guard inForce == ⟨2022, 7, 27⟩
#guard !appliesOn ⟨2022, 7, 26⟩ && appliesOn ⟨2022, 7, 27⟩
#guard appliesOn endOfProtection && !appliesOn ⟨2028, 3, 5⟩
#guard !appliesOn today (some ⟨2026, 12, 12⟩)
#guard !appliesOn ⟨2027, 2, 29⟩
#guard ({ polishGrant with lastDay := ⟨2026, 12, 12⟩ }).active today == false

-- Qualifying international professional cards and ordinary licences are distinct.
#guard licenceRecognition polishGrant today licence .C == .accepted
#guard licenceRecognition polishGrant today licence .D == .unavailable
#guard licenceRecognition polishGrant today goodsCard .C == .unavailable
#guard ({ licence with kind := .other }).evidence today == .unavailable
#guard mayDrive polishGrant today licence .B false false
#guard !mayDrive polishGrant today licence .B false true
#guard identityRequestPermitted .passport && identityRequestPermitted .otherAdequateIdentity
#guard !identityRequestPermitted .certifiedTranslation && !identityRequestPermitted .internationalPermit

-- Original expiries and both official communications, irrespective of possession of the
-- actual plastic card. The 2021 boundary is strict. An extension cannot cure withdrawal.
private def expired (year month day : Nat) : UkrainianValidity :=
  { ordinary with expiry := some ⟨year, month, day⟩, extension := some notice }
#guard !(expired 2021 12 31).validOn today && (expired 2022 1 1).validOn today
#guard !(expired 2022 1 1).validOn ⟨2024, 9, 1⟩ && (expired 2022 1 1).validOn ⟨2024, 9, 2⟩
#guard !({ expired 2022 1 1 with extension := some { notice with commissionNotified := none } }).validOn today
#guard !({ expired 2022 1 1 with extension := some { notice with statesNotified := none } }).validOn today
#guard !({ expired 2022 1 1 with extension := some { notice with applicableOnDay := false } }).validOn today
#guard !({ expired 2022 1 1 with otherwiseValid := false }).validOn today
#guard ({ ordinary with expiry := some today }).validOn today
#guard !({ ordinary with expiry := some ⟨2026, 12, 12⟩ }).validOn today
#guard !({ ordinary with issued := ⟨2027, 1, 1⟩ }).validOn today
#guard ({ ordinary with expiry := none }).validOn today

-- Article 7 distinguishes the option to refuse from mandatory non-application.
private def unanswered := { licence with reply := .noAnswer }
private def doubtful := { unanswered with seriousAuthenticityDoubtsEndangeringRoadSafety := true }
#guard licenceRecognition polishGrant today unanswered .B == .accepted
#guard licenceRecognition polishGrant today doubtful .B == .refusalPermitted
#guard licenceRecognition polishGrant today { doubtful with reply := .confirmed } .B == .accepted
#guard licenceRecognition polishGrant today { doubtful with reply := .negative } .B == .refusalPermitted
#guard licenceRecognition polishGrant today { doubtful with reply := .notConsulted } .B == .accepted
#guard mayDrive polishGrant today doubtful .B false false && !mayDrive polishGrant today doubtful .B true false
#guard !preventionComplies unanswered today true true && preventionComplies doubtful today true true
#guard !preventionComplies licence today false false
#guard licenceRecognition polishGrant today { licence with format := .electronic true true true } .B == .accepted
#guard licenceRecognition polishGrant today { licence with format := .electronic true false true } .B == .unavailable
#guard licenceRecognition polishGrant today { doubtful with format := .electronic false true true } .B == .unavailable

-- Both time limits include their endpoints. Individual driving is part of total time.
private def course : ComplementaryTraining := ⟨2100, 150, true, true, .written, true, true⟩
#guard course.sufficient && ({ course with totalMinutes := 3600, testMode := .oral }).sufficient
#guard ({ course with testMode := .computer }).sufficient
#guard !({ course with totalMinutes := 2099 }).sufficient && !({ course with totalMinutes := 3601 }).sufficient
#guard !({ course with individualDrivingMinutes := 149 }).sufficient
#guard !({ course with individualDrivingMinutes := 2101 }).sufficient
#guard !({ course with testMode := .other }).sufficient && !({ course with designatedFacility := false }).sufficient
#guard !({ course with authorisedTester := false }).sufficient && !({ course with concludedWithTest := false }).sufficient

private def professional : ProfessionalRequest :=
  { applicant := polishGrant, requested := true, evidence := .presented goodsCard,
    specificSector := .goods, training := course, euLicenceIssuedBy := some .poland,
    fitnessExamPassed := false, trainingRulesNotifiedBeforeIssue := true,
    qualifyingAttestationIssuer := some .germany }

-- Only the protection State may mark its own EU licence. A card or goods attestation
-- may be issued to a holder of another State's EU licence without a fresh fitness exam.
#guard professionalIssue professional today .poland .qualificationOnLicence == .mayIssue
#guard professionalIssue { professional with nationalTrainingMinutes := 2700 } today .poland .qualificationCard == .unavailable
#guard professionalIssue { professional with nationalTrainingMinutes := 2700, training := { course with totalMinutes := 2700 } } today .poland .qualificationCard == .mayIssue
#guard professionalIssue professional today .germany .qualificationCard == .unavailable
#guard professionalIssue { professional with euLicenceIssuedBy := some .france } today .poland .qualificationOnLicence == .unavailable
#guard professionalIssue { professional with euLicenceIssuedBy := some .france } today .poland .qualificationCard == .mayIssue
#guard professionalIssue { professional with euLicenceIssuedBy := none } today .poland .qualificationCard == .unavailable
#guard professionalIssue { professional with euLicenceIssuedBy := none, fitnessExamPassed := true } today .poland .qualificationCard == .mayIssue
#guard professionalIssue { professional with trainingRulesNotifiedBeforeIssue := false } today .poland .qualificationCard == .unavailable
#guard professionalIssue { professional with requested := false } today .poland .qualificationOnLicence == .unavailable
#guard professionalIssue professional today .germany .goodsAttestation == .mustMarkAttestation
#guard professionalIssue { professional with requested := false } today .germany .goodsAttestation == .mustMarkAttestation
#guard professionalIssue professional today .poland .goodsAttestation == .unavailable
#guard professionalIssue { professional with euLicenceIssuedBy := none } today .germany .goodsAttestation == .unavailable
#guard professionalIssue { professional with training := { course with knowledgeVerified := false } } today .germany .goodsAttestation == .unavailable
#guard professionalIssue { professional with evidence := .presented licence } today .poland .qualificationCard == .unavailable
private def passenger := { professional with
  evidence := .presented { goodsCard with kind := .internationalCard .passengers }
  specificSector := .passengers }
#guard professionalIssue passenger today .germany .goodsAttestation == .unavailable
#guard professionalIssue passenger today .poland .qualificationCard == .mayIssue

-- Commission notification of training rules explicitly precedes cards/licence marks.
#guard professionalIssue { professional with trainingRulesNotifiedBeforeIssue := false } today .germany .goodsAttestation == .mustMarkAttestation

-- A lost qualification card needs a verified valid CPC and a non-duplication check
-- by the protection State. The other issue requirements continue to apply.
private def lostCard (validity : UkrainianValidity) (checkedBy : MemberState)
    (confirmed noOther : Bool) : ProfessionalRequest :=
  { professional with evidence := .declaredLostOrStolen .goods validity checkedBy confirmed noOther }
#guard professionalIssue (lostCard (expired 2022 1 1) .poland true true) today .poland .qualificationCard == .mayIssue
#guard professionalIssue (lostCard ordinary .france true true) today .poland .qualificationCard == .unavailable
#guard professionalIssue (lostCard ordinary .poland true false) today .poland .qualificationCard == .unavailable
#guard professionalIssue (lostCard ordinary .poland false true) today .poland .qualificationCard == .unavailable
#guard professionalIssue (lostCard (expired 2021 12 31) .poland true true) today .poland .qualificationCard == .unavailable

-- Art. 4(5) gives the verifying protection State an option after a loss, subject
-- to the procedures for the goods attestation and its issuing State.
private def missingCard := { lostCard ordinary .poland true true with qualifyingAttestationIssuer := some .poland }
#guard professionalIssue missingCard today .poland .goodsAttestation == .mayIssue
#guard professionalIssue { missingCard with requested := false } today .poland .goodsAttestation == .unavailable
#guard professionalIssue (lostCard ordinary .poland true true) today .germany .goodsAttestation == .unavailable

-- Heavy categories always need an examination, light categories depend on the national
-- choice. An adverse determination is distinct from inability to check Ukrainian rights.
private def verified : RightsCheck := .verified ordinary [.B, .C] true
private def replace (v : RightsCheck) (c : Category) (light pass natLaw : Bool) : Replacement :=
  replacementRoute polishGrant today .poland true v c light pass natLaw
#guard replace verified .B false false true == .unionModel
#guard replace verified .B true false true == .unavailable && replace verified .B true true true == .unionModel
#guard replace verified .C false false true == .unavailable && replace verified .C false true true == .unionModel
#guard replace verified .D true true true == .unavailable
#guard replace (.verified ordinary [.B] false) .B false true true == .unavailable
#guard replace (.verified (expired 2022 1 1) [.B] true) .B false false false == .unionModel
#guard replace .impossible .B false false true == .differentNationalModel
#guard replace .impossible .B false true false == .unavailable && replace .adverse .B false true true == .unavailable
#guard replacementRoute polishGrant today .germany true verified .B false true true == .unavailable
#guard replacementRoute polishGrant today .poland false verified .B false true true == .unavailable
#guard nationalReplacementUsable polishGrant ⟨2024, 1, 1⟩ today .poland .poland true
#guard !nationalReplacementUsable polishGrant ⟨2024, 1, 1⟩ today .poland .france true
#guard !nationalReplacementUsable polishGrant ⟨2024, 1, 1⟩ today .france .france true
#guard !nationalReplacementUsable polishGrant ⟨2024, 1, 1⟩ ⟨2028, 3, 5⟩ .poland .poland true

-- A real issue must occur. The obsolete date following a 95.01 code does not shorten
-- protection, but expiry of the underlying licence does.
private def issued95 (day : Date) (licenceEnds : Option Date) :=
  issuedQualification? professional day .poland .qualificationCard licenceEnds true
#guard (issued95 ⟨2024, 10, 1⟩ (some today)).any (fun d => d.printed2025Suffix &&
  d.provesQualification polishGrant today .goods && !d.provesQualification polishGrant today .passengers)
#guard !(issued95 ⟨2024, 10, 1⟩ (some today)).any (fun d => d.recognised polishGrant ⟨2026, 12, 14⟩)
#guard (issued95 today none).any (fun d => !d.printed2025Suffix && d.recognised polishGrant endOfProtection)
#guard (issuedQualification? professional today .poland .qualificationCard none false).isNone
#guard (issued95 today (some ⟨2026, 12, 12⟩)).isNone
private def restored : Issued :=
  { state := .poland, issueDay := ⟨2023, 7, 1⟩, form := .replacementLicence,
    licensedCategories := [.B], printed2025Suffix := true }
#guard restored.provesReplacedRight polishGrant endOfProtection .B
#guard !restored.provesReplacedRight polishGrant today .C
#guard !restored.provesQualification polishGrant today .goods && !restored.recognised polishGrant ⟨2028, 3, 5⟩
#guard issueCommunication restored true == (true, true)
#guard issueCommunication { restored with issueDay := today } true == (true, false)
#guard Carrier.goodsAttestation.mark == ("95.01", "driver attestation, remarks")
#guard Carrier.replacementLicence.mark == ("99.01", "licence, field 12")

-- Parliament and Council are both recipients. The Commission's six-month clock starts
-- in July 2022 and remains anchored to the date of entry into force.
#guard reportingAnniversary 0 == ⟨2023, 1, 27⟩ && reportingAnniversary 1 == ⟨2023, 7, 27⟩
#guard reportComplete 0 ⟨2023, 1, 27⟩ [] true true true true
#guard !reportComplete 0 ⟨2023, 1, 27⟩ [] true false true true
#guard !reportComplete 0 ⟨2023, 1, 28⟩ [] true true true true
#guard reportingDeadline 0 [⟨2023, 1, 27⟩] == (⟨2023, 1, 30⟩ : Date).toDays

end EuLaw.Transport.UkrainianDriverDocuments.Tests
