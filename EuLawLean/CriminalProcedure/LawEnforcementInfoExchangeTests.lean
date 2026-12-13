import EuLawLean.CriminalProcedure.LawEnforcementInfoExchange

/-!
# Tests for Directive (EU) 2023/977 (Law Enforcement Information Exchange Directive)

Worked cases for `LawEnforcementInfoExchange.lean`. The cases are invented and typical of the
Directive: an urgent request for directly accessible data, a non-urgent request for indirectly
accessible data, a refused request with a partial severance, a mandatory own-initiative sharing
of serious crime information, an English-language SPOC list, and a SIENA exchange under a
derogation.
-/

namespace EuLaw.CriminalProcedure.LawEnforcementInfoExchangeTests

open EuLaw.Time
open EuLaw.CriminalProcedure.LawEnforcementInfoExchange

/-! ## Key dates (Arts. 18 to 23) -/

-- Publication 22.5.2023 (OJ L 134, p. 1); Art. 23: in force on the 20th day, 11.6.2023.
#guard publication == ⟨2023, 5, 22⟩
#guard entryIntoForce == ⟨2023, 6, 11⟩
example : entryIntoForce = ⟨2023, 6, 11⟩ := entryIntoForce_eq
-- Art. 22(1): transposition by 12.12.2024; Art. 13 by 12.6.2027.
#guard transpositionDeadline == ⟨2024, 12, 12⟩
#guard sienaTranspositionDeadline == ⟨2027, 6, 12⟩
-- Art. 20 and Art. 21: Schengen replacement and repeal from 12.12.2024.
#guard schengenReplacement == ⟨2024, 12, 12⟩
#guard repealDate == ⟨2024, 12, 12⟩
-- Art. 19(1): first implementation report 12.6.2026, then every five years after 12.6.2027.
#guard implementationReportDue 0 == ⟨2026, 6, 12⟩
#guard implementationReportDue 1 == ⟨2032, 6, 12⟩
#guard implementationReportDue 3 == ⟨2042, 6, 12⟩
-- Art. 19(2): effectiveness reports from 12.6.2027, every five years.
#guard effectivenessReportDue 0 == ⟨2027, 6, 12⟩
#guard effectivenessReportDue 2 == ⟨2037, 6, 12⟩
-- Art. 18(1): statistics by 1 March each year.
#guard statisticsDeadline 2027 == ⟨2027, 3, 1⟩
-- The whole chronology of Arts. 20 to 23.
example := dates_chronological
example : publication < entryIntoForce := by decide
example : entryIntoForce < transpositionDeadline := by decide
example : repealDate < implementationReportFirst := by decide
example : implementationReportFirst < sienaTranspositionDeadline := by decide
example : (implementationReportDue 4).year = 2047 := by decide
example : (effectivenessReportDue 5).year = 2052 := by decide

/-! ## Art. 1: subject matter and scope -/

-- Art. 1(3): no obligation to use coercive measures, store solely to provide, or provide as
-- evidence without consent.
#guard noObligationImposed false false false
#guard !noObligationImposed true false false
#guard !noObligationImposed false true false
#guard !noObligationImposed false false true
-- Art. 1(2): exchanges specifically regulated by other Union legal acts are excluded.
#guard outsideScope true
#guard !outsideScope false

/-! ## Art. 2: definitions -/

def police : Authority :=
  { policeCustomsOrOther := true, jointEntityMember := false,
    nationalSecurityUnit := false, cisaArticle47LiaisonOfficer := false }
def nationalSecurity : Authority :=
  { policeCustomsOrOther := true, jointEntityMember := false,
    nationalSecurityUnit := true, cisaArticle47LiaisonOfficer := false }
def liaisonOfficer : Authority :=
  { policeCustomsOrOther := false, jointEntityMember := false,
    nationalSecurityUnit := false, cisaArticle47LiaisonOfficer := true }
def jointEntity : Authority :=
  { policeCustomsOrOther := false, jointEntityMember := true,
    nationalSecurityUnit := false, cisaArticle47LiaisonOfficer := false }

-- Art. 2(1): police and joint entities are competent; national security units and Art. 47
-- liaison officers are excluded.
#guard police.isCompetentLawEnforcement
#guard jointEntity.isCompetentLawEnforcement
#guard !nationalSecurity.isCompetentLawEnforcement
#guard !liaisonOfficer.isCompetentLawEnforcement
-- Art. 2(3): both listed sources make a serious criminal offence; none does not.
#guard isSeriousCriminalOffence (some .europeanArrestWarrantOffence)
#guard isSeriousCriminalOffence (some .europolObjectiveOffence)
#guard !isSeriousCriminalOffence none
-- Art. 2(5) to (7): directly accessible beats indirectly accessible; neither means not
-- available.
#guard accessibilityOf true true == some .direct
#guard accessibilityOf false true == some .indirect
#guard accessibilityOf false false == none

/-! ## Art. 3: principles -/

#guard principles.length == 5
example : ∀ p : Principle, p ∈ principles := by
  intro p; cases p <;> decide

/-! ## Art. 4: requests -/

def urgentRequest : InfoRequest :=
  { urgent := true,
    urgencyGrounds := [.imminentThreatToLifeOrIntegrity],
    elements := mandatoryElements,
    inAcceptedLanguage := true,
    copySentToOwnSpoc := true,
    copyException := none }
def urgentNoGround : InfoRequest := { urgentRequest with urgencyGrounds := [] }
def incompleteRequest : InfoRequest :=
  { urgentRequest with elements := [.detailedSpecification, .purposeDescription] }
def noCopyNoException : InfoRequest :=
  { urgentRequest with copySentToOwnSpoc := false, copyException := none }
def noCopyWithException : InfoRequest :=
  { urgentRequest with
    copySentToOwnSpoc := false,
    copyException := some CopyException.highlySensitiveInvestigation }

-- Art. 4(4): urgency needs a ground.
#guard urgencyJustified urgentRequest
#guard !urgencyJustified urgentNoGround
-- Art. 4(5): all six elements are mandatory.
#guard elementsComplete urgentRequest
#guard !elementsComplete incompleteRequest
#guard mandatoryElements.length == 6
example : ∀ e : RequestElement, e ∈ mandatoryElements := by
  intro e; cases e <;> decide
-- Art. 4(1) and (2): the copy rule and its exceptions.
#guard copyRuleSatisfied urgentRequest
#guard !copyRuleSatisfied noCopyNoException
#guard copyRuleSatisfied noCopyWithException
example : copyRuleSatisfied noCopyWithException = true :=
  copy_exception_satisfies noCopyWithException .highlySensitiveInvestigation rfl

/-! ## Art. 5: provision of information and time limits -/

-- Art. 5(1): 8 hours urgent + direct; 3 calendar days = 72 hours urgent + indirect;
-- 7 calendar days = 168 hours otherwise.
#guard responseHours true true == 8
#guard responseHours true false == 72
#guard responseHours false true == 168
#guard responseHours false false == 168
example : 8 < 72 ∧ 72 < 168 := responseHours_ordered
example : ∀ d : Bool, responseHours true d < responseHours false d := by
  intro d; exact urgency_shortens_deadline d
example : responseHours true true < responseHours true false ∧
    responseHours false true = responseHours false false := direct_shortens_urgent_only
-- Art. 5(2): deviation only with judicial authorisation, immediate notice and updates.
#guard deviationAllowed true true true
#guard !deviationAllowed false true true
#guard !deviationAllowed true false true
#guard !deviationAllowed true true false
-- Art. 5(3): reply in the request language with SPOC copy or an exception.
#guard replyCompliant true true none
#guard replyCompliant true false (some .nonEmergencyTerrorism)
#guard !replyCompliant false true none
#guard !replyCompliant true false none

/-! ## Art. 6: refusals -/

-- Art. 6(1): refusal needs at least one of the eight grounds (a) to (h).
#guard !refusalAllowed []
#guard refusalAllowed [.notAvailable]
#guard refusalAllowed [.requestNotCompliant]
#guard refusalAllowed [.judicialAuthorisationRefused]
#guard refusalAllowed [.personalDataOutsideArt10b]
#guard refusalAllowed [.inaccurateAndCannotRectify]
#guard refusalAllowed [.objectiveReasonsOfHarm]
#guard refusalAllowed [.minorOffenceOrNonCriminal]
#guard refusalAllowed [.originConsentWithheld]
example : refusalAllowed [] = false := refusal_requires_ground
example : ∀ g : RefusalGround, refusalAllowed [g] := by
  intro g; exact refusal_with_ground g
-- Art. 6(1), last subparagraph: partial refusal still discloses the unaffected parts.
-- A three-part request refused only on part 0: parts 1 and 2 must be provided.
#guard partialRefusalCompliant [.objectiveReasonsOfHarm] 3 [0] [1, 2]
#guard !partialRefusalCompliant [.objectiveReasonsOfHarm] 3 [0] [1]
#guard !partialRefusalCompliant [] 3 [] [0, 1, 2]
example := unaffected_part_must_be_provided [.notAvailable] 3 [0] [1, 2]
  (by decide) 2 (by decide) (by decide)
example : ([1, 2] : List Nat).contains 2 = true := by decide
-- Art. 6(2): the refusal notice stays within the Art. 5(1) clock.
#guard refusalNoticeInTime true true 8
#guard !refusalNoticeInTime true true 9
#guard refusalNoticeInTime false false 168
#guard !refusalNoticeInTime false false 169
-- Art. 6(3): the clock is suspended while a clarification is pending.
#guard clockSuspended true false
#guard !clockSuspended true true
#guard !clockSuspended false false

/-! ## Arts. 7 and 8: own-initiative provision and direct exchanges -/

-- Art. 7(2): serious criminal offence, no Art. 6(1)(c)/(f) ground: mandatory sharing.
#guard ownInitiativeMandatory true false false
#guard !ownInitiativeMandatory true true false
#guard !ownInitiativeMandatory true false true
#guard !ownInitiativeMandatory false false false
example : ownInitiativeMandatory true false false = true :=
  ownInitiative_mandatory_for_serious
example : ownInitiativeMandatory true true false = false ∧
    ownInitiativeMandatory true false true = false := ownInitiative_excused_by_6_1_c_or_f
-- Arts. 8(1) to (3): direct exchanges need copies to both SPOCs or an exception.
#guard directExchangeCopySatisfied true none
#guard directExchangeCopySatisfied false (some .nonEmergencyTerrorism)
#guard !directExchangeCopySatisfied false none

/-! ## Art. 9: judicial authorisation -/

-- Art. 9(1): no cross-border authorisation where none is required domestically.
#guard judicialAuthorisationParity false false
#guard judicialAuthorisationParity false true
#guard !judicialAuthorisationParity true true
-- Art. 9(2) and (3): immediate steps and decision under national law.
#guard judicialAuthorisationProcedure true true
#guard !judicialAuthorisationProcedure false true

/-! ## Art. 10: personal data -/

#guard personalDataCompliant true true true
#guard !personalDataCompliant false true true
#guard !personalDataCompliant true false true
#guard !personalDataCompliant true true false

/-! ## Art. 11: languages -/

#guard languageListCompliant [.english]
#guard languageListCompliant [.german, .english]
#guard !languageListCompliant [.german, .french]
example : languageListCompliant [.english] = true ∧
    languageListCompliant [.french, .english, .german] = true := english_always_accepted
example : languageListCompliant [.french, .german] = false := english_mandatory

/-! ## Art. 12: Europol -/

#guard europolCopyCompliant true true true
#guard !europolCopyCompliant false true true
#guard !europolCopyCompliant true false true
#guard !europolCopyCompliant true true false

/-! ## Art. 13: SIENA -/

-- Art. 13(1): SIENA by default; Art. 13(2): only the three derogations displace it.
#guard sienaRequired none
#guard !sienaRequired (some .thirdCountriesOrInterpol)
#guard !sienaRequired (some .urgency)
#guard !sienaRequired (some .technicalOrOperationalIncident)
example : sienaRequired none = true ∧
    ∀ d : SienaDerogation, sienaRequired (some d) = false := siena_default_unless_exception
#guard directlyConnectedToSiena

/-! ## Arts. 14 to 17: Single Point of Contact -/

-- Art. 14(2): the six tasks (a) to (f).
#guard spocTasks.length == 6
example : ∀ t : SpocTask, t ∈ spocTasks := by
  intro t; cases t <;> decide
-- Art. 14(3): 24/7 operation and 24/7 judicial authorities on call.
#guard spocOperates247
#guard judicialAuthoritiesOnCall247
-- Art. 14(4): Commission notification within one month.
#guard commissionNotificationDeadline ⟨2026, 1, 15⟩ == ⟨2026, 2, 15⟩
#guard commissionNotificationDeadline ⟨2026, 12, 20⟩ == ⟨2027, 1, 20⟩
-- Art. 15(2): Europol national unit, SIRENE Bureau, Interpol NCB.
example : ∀ u : SpocUnit, u ∈ [.europolNationalUnit, .sireneBureau, .interpolNcb] := by
  intro u; cases u <;> decide
-- Art. 16(1): the eight case management capabilities (a) to (h).
#guard caseManagementCapabilities.length == 8
example : ∀ c : CaseManagementCapability, c ∈ caseManagementCapabilities := by
  intro c; cases c <;> decide
-- Art. 16(4): first retention review within six months.
#guard firstRetentionReview ⟨2026, 1, 15⟩ == ⟨2026, 7, 15⟩
#guard firstRetentionReview ⟨2026, 8, 31⟩ == ⟨2027, 2, 28⟩
-- Art. 17(2): Heads of SPOCs meet at least once a year.
#guard headsMeetingIntervalYears == 1

/-! ## Arts. 18 and 19: statistics and reporting -/

-- Art. 18(2): the four minimum statistics (a) to (d).
#guard statItems.length == 4
example : ∀ s : StatItem, s ∈ statItems := by
  intro s; cases s <;> decide
-- Art. 18(1): by 1 March each year; Art. 19: the report dates above.
example : statisticsDeadline 2024 == ⟨2024, 3, 1⟩ := by decide

/-! ## Arts. 20 to 24: final provisions -/

-- Art. 20: Schengen Arts. 39 and 46 replaced from 12.12.2024; Art. 21: repeal from the same
-- date; Art. 22: transposition dates; Art. 23: entry into force 11.6.2023; Art. 24:
-- addressed to the Member States.
#guard schengenReplacement == repealDate
#guard repealDate == transpositionDeadline
#guard addressedToMemberStates
example : transpositionDeadline < sienaTranspositionDeadline := by decide

end EuLaw.CriminalProcedure.LawEnforcementInfoExchangeTests
