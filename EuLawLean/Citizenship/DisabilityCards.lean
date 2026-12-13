import EuLawLean.Citizenship.FamilyMembers
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# European Disability Card and European Parking Card (Directives (EU) 2024/2841 and 2024/2842)

These cards prove a disability status, an entitlement to disability-related services, or a
parking right already recognised by the State of residence. The visitor receives the conditions
actually offered to comparable local holders. National assessments, immigration decisions,
the merits of national benefits, case-specific reasonableness and other EU rights are inputs.
The dates below describe the common EU timetable. Earlier pilots and more favourable rights
under other laws are outside the model. The geographical domain is the EU Member States.

Sources: [Directive 2024/2841, corrected text](https://eur-lex.europa.eu/eli/dir/2024/2841/2024-11-14/eng),
[Directive 2024/2842](https://eur-lex.europa.eu/eli/dir/2024/2842/oj/eng).
The [October 2026 corrigendum](https://eur-lex.europa.eu/eli/dir/2024/2841/corrigendum/2026-10-13/oj/eng)
corrects the yellow colour specification in Annex II. [Delegated Regulation 2026/1436](https://eur-lex.europa.eu/eli/reg_del/2026/1436/oj/eng)
supplements the rules for the physical cards. It does not establish the digital-version storage
specifications under Art. 9(2). Neither technical specifications nor graphical layouts are modelled.
-/

namespace EuLaw.Citizenship.DisabilityCards

open EuLaw.Time EuLaw.Institutions

/-- Art. 22 and Directive 2024/2842 Art. 7: twentieth day after publication on 14 November 2024. -/
def entryIntoForce : Date := ⟨2024, 12, 4⟩
/-- Art. 21 and Directive 2024/2842 Art. 6: adopt and publish by this date. -/
def transpositionDeadline : Date := ⟨2027, 6, 5⟩
/-- Both directives require application of the national measures from this date. -/
def appliesFrom : Date := ⟨2028, 6, 5⟩

inductive Card where
  | disability | parking
  deriving DecidableEq, Repr

/-- Arts. 3 and 4 and Directive 2024/2842 Arts. 1 and 2. Family status here is the relationship
under Art. 2(2) or 3(2) of Directive 2004/38 to a Union citizen exercising free movement.
Third-country nationals include stateless persons. Disability and parking entitlements are
separate findings made by the competent authority or body in the Member State of residence. -/
structure Resident where
  residence : MemberState
  unionCitizen : Bool
  mobileCitizenFamily : FamilyMembers.Status := .none
  legallyResident : Bool := true
  disabilityOrServiceEntitlement : Bool := false
  parkingEntitlement : Bool := false
  deriving Repr

inductive Basis where
  | mainDirective | extension
  deriving DecidableEq, Repr

def Resident.basis (r : Resident) : Option Basis :=
  if r.unionCitizen || r.mobileCitizenFamily != .none then some .mainDirective
  else if r.legallyResident then some .extension else none

/-- Art. 23 and Directive 2024/2842 Art. 8, recitals 11 and 12: only the extension has opt-outs. -/
def Basis.binds : Basis → MemberState → Bool
  | .mainDirective, _ => true
  | .extension, .denmark | .extension, .ireland => false
  | .extension, _ => true

def Resident.recognised (r : Resident) : Card → Bool
  | .disability => r.disabilityOrServiceEntitlement
  | .parking => r.parkingEntitlement

/-- The State whose obligation is being tested is the home State for issuance and the host
State for equal access. Possession of a valid card is a separate fact for a visitor. -/
def Resident.beneficiaryIn (r : Resident) (state : MemberState) (card : Card) : Bool :=
  r.recognised card && r.basis.any (·.binds state)

/-- Art. 4: optional indication for accompaniment, an assistance animal, or increased support
need under national law/practice. Its absence is no condition on the Art. 5 right. -/
def mayMarkA (accompaniedOrUsesAssistanceAnimal increasedSupportNeed : Bool) : Bool :=
  accompaniedOrUsesAssistanceAnimal || increasedSupportNeed

inductive Offer where
  | treatyService | passengerTransport | otherActivityOrFacility | reservedParking
  | coordinatedSocialSecurity | socialProtectionOrEmploymentBenefit | socialAssistanceArt24
  | longTermInclusionHabilitationOrRehabilitation | individuallyAssessedAdditionalCriteria
  deriving DecidableEq, Repr

/-- Arts. 1 and 2(1),(3): paid and unpaid activities, public and private providers, including
voluntary offers. The last category of exclusion requires individual needs and additional
criteria assessed individually or decided as a specific service entitlement. -/
def Offer.card : Offer → Option Card
  | .treatyService | .passengerTransport | .otherActivityOrFacility => some .disability
  | .reservedParking => some .parking
  | _ => none

inductive Recipient where
  | holder | accompanyingOrAssistingPerson | assistanceAnimal
  deriving DecidableEq, Repr

structure Visit where
  host : MemberState
  arrival : Date
  assessment : Date
  /-- The person has an independent right to make this visit, including any immigration limits. -/
  lawfulVisit : Bool
  /-- Participation in a Union mobility programme covering this visit on the assessment date. -/
  inProgrammeNow : Bool := false
  /-- Host's longer-stay option covers this holder on this date. -/
  hostExtendsStay : Bool := false
  deriving Repr

/-- Art. 2(2) and Art. 3(7): up to three calendar months, or a covered longer period. Elapsed
duration is compared at the same time of day on the two dates. A visit of exactly three months
qualifies. This is a duration of stay, not a deadline extended for holidays. -/
def Visit.coveredDuration (v : Visit) : Bool :=
  v.arrival.Valid && v.assessment.Valid && v.arrival ≤ v.assessment &&
    (v.assessment ≤ v.arrival.addMonths 3 || v.inProgrammeNow || v.hostExtendsStay)

/-- Arts. 5 and 6. The supplied offer is the condition actually available in that State to
comparable local holders *for the indicated recipient*, taking account of any specific rule
of Union law. Accompanying persons include recognised assistants, and assistance animals meet
the national definition. Each necessary companion may be assessed. The card proves the
relevant status without a second assessment of the underlying entitlement by the host; it creates no parking tariff or concession of its own. Directive 2024/2842
Art. 3 leaves entry and other mobility rules intact. -/
def equalAccess (r : Resident) (v : Visit) (held : Card) (validCard : Bool)
    (offer : Offer) (who : Recipient) (offeredLocally : Bool) : Bool :=
  appliesFrom ≤ v.assessment && v.host != r.residence && v.lawfulVisit && v.coveredDuration &&
    r.basis.any (·.binds v.host) && validCard && offer.card == some held && offeredLocally &&
    !(held == .parking && who == .assistanceAnimal)

/-- Art. 2(6): for an independent EU right for which proof of disability may be required,
the European Disability Card may only be required if the Member State merged its documents. -/
def europeanCardMayBeRequiredForOtherRight (proofMayBeRequired documentsMerged : Bool) : Bool :=
  proofMayBeRequired && documentsMerged

inductive Request where
  | direct | byBeneficiary | byAuthorisedPerson | byUnauthorisedPerson
  deriving DecidableEq, Repr

/-- Arts. 7(4) and 8(4): eligible routes to issuance or renewal by the residence State.
Whether disability cards are issued directly is a national procedural fact. -/
def issueOrRenew (r : Resident) (onDate : Date) (card : Card) (way : Request)
    (issuesDirectly : Bool) : Bool :=
  onDate.Valid && appliesFrom ≤ onDate && r.beneficiaryIn r.residence card &&
    match way with
    | .byBeneficiary | .byAuthorisedPerson => true
    | .direct => card == .disability && issuesDirectly
    | .byUnauthorisedPerson => false

/-- Art. 7(4): guidance on applying must be given when there is no direct issuance. -/
def mustInformAboutApplication (issuedDirectly : Bool) : Bool := !issuedDirectly

/-- Art. 7(6): the residence State determines the longest possible period, taking account of
the relevant domestic document or recognition procedure where applicable. These case-specific
validity assessments may include an indefinite duration. The Directive supplies no fixed term. -/
inductive Validity where
  | untilDate (lastDay : Date) | indefinite
  deriving DecidableEq, Repr

def disabilityValidityComplies (chosen longestPossible : Validity) : Bool :=
  match chosen with
  | .untilDate d => d.Valid && chosen == longestPossible
  | .indefinite => chosen == longestPossible

inductive Operation where
  | issue | renew | replaceLostOrDamaged
  deriving DecidableEq, Repr

/-- Arts. 7(4) and 8(4): fee and actual administrative costs use the same minor currency unit.
A disability card is free to issue and renew. Loss or damage is a separate fee permission.
The Directive sets no separate rule for replacing a lost or damaged parking card. -/
def feePermitted (card : Card) (op : Operation) (fee adminCosts : Nat)
    (preventsOrDiscourages : Bool) : Option Bool :=
  match card, op with
  | .disability, .issue | .disability, .renew => some (fee == 0)
  | .parking, .replaceLostOrDamaged => none
  | _, _ => some (fee == 0 || (fee ≤ adminCosts && !preventsOrDiscourages))

/-- Art. 7(4): the same period as for the national document or recognition procedure.
The applicable national last day, including its computation, is supplied. -/
def disabilityTimely (decision nationalDeadline : Date) : Bool :=
  decision.Valid && nationalDeadline.Valid && decision ≤ nationalDeadline

/-- Art. 8(4): the authority must act within a reasonable period. The 90-day limit is
qualified only while required assessments are ongoing. The ordinary procedural last day
is computed under Regulation 1182/71 using the place of action's public holidays. -/
def parkingTimely (application decision : Date) (reasonable requiredAssessmentsOngoing : Bool)
    (holidays : List Date := []) : Bool :=
  application.Valid && decision.Valid && application ≤ decision && reasonable &&
    (requiredAssessmentsOngoing ||
      decision ≤ Reg1182_71.periodEndDate holidays application (.days 90))

inductive Format where
  | physical | digital | both
  deriving DecidableEq, Repr

structure DigitalRollout where
  storageSpecificationsLaidDown : Bool
  /-- The reasonable time after the Art. 9(2) specifications has elapsed. -/
  reasonableTimeElapsed : Bool := false
  /-- Digital version is actually offered, including an earlier disability-card rollout. -/
  available : Bool := false
  deriving Repr

/-- Art. 7(5) and Art. 8(6): options that a holder must be allowed to request under
these provisions. A digital disability card becomes obligatory after a reasonable interval;
digital parking cards depend on the national decision and always accompany a physical card. -/
def mayRequestFormat (card : Card) (rollout : DigitalRollout) (format : Format) : Bool :=
  match card, format with
  | _, .physical => true
  | .parking, .digital => false
  | .parking, .both => rollout.storageSpecificationsLaidDown && rollout.available
  | .disability, _ =>
    rollout.storageSpecificationsLaidDown && (rollout.available || rollout.reasonableTimeElapsed)

/-- Art. 8(5): the last day for replacement of Recommendation 98/376/EC parking cards. -/
def replacementDeadline : Date := ⟨2029, 12, 5⟩

/-- The duty to replace an existing Recommendation card arises upon the beneficiary's request,
and at the latest on the final day even without a request. -/
def mustReplaceLegacy (assessment : Date) (recommendationCard requested : Bool) : Bool :=
  assessment.Valid && appliesFrom ≤ assessment && recommendationCard &&
    (requested || replacementDeadline ≤ assessment)

/-- Optional territorial equivalence during the transition. “Until that date” includes
5 December as the final day. The old card must still be valid and issued before 5 June 2028. -/
def legacyEquivalence (issued assessment : Date) (validRecommendationCard hostAllows : Bool) : Bool :=
  issued.Valid && assessment.Valid && issued < appliesFrom && appliesFrom ≤ assessment &&
    assessment ≤ replacementDeadline && validRecommendationCard && hostAllows

/-- Art. 8(5) combined with Art. 6: an eligible old parking card in a host which
allows equivalence is usable on the same terms during the transition. -/
def equalAccessWithLegacyParking (r : Resident) (v : Visit) (issued : Date)
    (validRecommendationCard hostAllows : Bool) (who : Recipient) (offeredLocally : Bool) : Bool :=
  equalAccess r v .parking (legacyEquivalence issued v.assessment validRecommendationCard hostAllows)
    .reservedParking who offeredLocally

/-- Art. 9(3),(4) and Art. 15: both implementing acts (accessible digital versions and
common storage specifications) require prior consultation of the three constituencies. The
ordinary examination procedure applies to these digital interoperability specifications.
The ballot records the votes of the Member States in the committee, not those of consultees. -/
def digitalImplementingOutcome (consultedPersons consultedOrganisations consultedNationalExperts : Bool)
    (committee : Ballot) (appeal : Option Ballot := none) : Option Comitology.Outcome :=
  if consultedPersons && consultedOrganisations && consultedNationalExperts then
    some (Comitology.finalOutcome {} committee appeal)
  else none

/-- Art. 10(2): serious *or* systematic abuse encountered in a different Member State
requires notification to the issuer, followed by appropriate action under the issuer's law. -/
def notifyIssuer (host issuer : MemberState) (serious systematic : Bool) : Bool :=
  host != issuer && (serious || systematic)

/-- Art. 12: at least one authority or body for issue, renewal and withdrawal and at least one
contact point. The Commission must be informed of the contact points by 5 June 2025. -/
def designationsComply (competentAuthorities contactPoints : Nat) (notified : Date) : Bool :=
  competentAuthorities > 0 && contactPoints > 0 && notified.Valid && notified ≤ (⟨2025, 6, 5⟩ : Date)

/-- Art. 11(1),(4): public, free information on obtaining, renewing and withdrawing the cards.
The accessible public information must include digital and easy-to-read formats. An assistive
format requested by a person with disabilities must also be provided on request. -/
def proceduresInformationComplies (publicAccessible digital easyToRead free clearCompleteUserFriendly
    meetsAccessibilityRequirements assistiveFormatRequested requestedFormatGiven : Bool) : Bool :=
  publicAccessible && digital && easyToRead && free && clearCompleteUserFriendly &&
    meetsAccessibilityRequirements && (!assistiveFormatRequested || requestedFormatGiven)

/-- Art. 13: representative organisations must be actively consulted and involved throughout
development, implementation and evaluation of the two cards. -/
def organisationsInvolved (duringDevelopment duringImplementation duringEvaluation : Bool) : Bool :=
  duringDevelopment && duringImplementation && duringEvaluation

/-- Art. 14(6): objections concern the notified delegated act on the two physical cards.
Either institution may extend the two-month period by two more months. The scrutiny last
day follows Regulation 1182/71; early clearance requires express waivers by both institutions.
The caller supplies timely objections and waivers actually made by the assessment date.
This is the scrutiny condition, separate from publication and the act's own application date. -/
def scrutinyCleared (notification onDate : Date) (parliamentExtends councilExtends
    parliamentObjects councilObjects parliamentWaives councilWaives : Bool)
    (holidays : List Date := []) : Bool :=
  let months := if parliamentExtends || councilExtends then 4 else 2
  notification.Valid && onDate.Valid && notification ≤ onDate && !parliamentObjects && !councilObjects &&
    ((parliamentWaives && councilWaives) ||
      Reg1182_71.periodEndDate holidays notification (.months months) < onDate)

inductive Representation where
  | person | designatedRepresentative | publicBody | privateBody
  deriving DecidableEq, Repr

/-- Art. 16(2)(a): appeal against a card decision in the person's own name or through a
representative designated by them, acting on their behalf with their or their guardian's approval. -/
def mayAppealCardDecision (who : Representation) (actsOnBehalf approvedByPersonOrGuardian : Bool) : Bool :=
  who == .person ||
    (who == .designatedRepresentative && actsOnBehalf && approvedByPersonOrGuardian)

/-- Art. 16(2)(b),(c): action before a court or competent administrative body for non-compliance.
An eligible national body acts on behalf of or in support of the rights holder with their
approval. A private body additionally needs a legitimate interest in compliance. -/
def mayEnforceNoncompliance (who : Representation)
    (bodyDesignated actingForPerson personApproves legitimateInterest : Bool) : Bool :=
  who == .person || (bodyDesignated && actingForPerson && personApproves &&
    (who == .publicBody || (who == .privateBody && legitimateInterest)))

/-- Art. 17: the national measures must be implemented, effective, proportionate and dissuasive
and accompanied by effective remedial action. They need not take the form of a monetary fine. -/
def measuresComply (rulesForAuthoritiesAndPrivateOperators implemented effective proportionate
    dissuasive effectiveRemedy : Bool) : Bool :=
  rulesForAuthoritiesAndPrivateOperators && implemented && effective && proportionate && dissuasive &&
    effectiveRemedy

/-- Art. 18(1),(2),(4): public offers must be disclosed; disclosure by private operators is
encouraged. Cross-border passenger operators additionally must clearly identify which terms
apply to different journey segments where the relevant Union rules apply. -/
structure DisclosureDuties where
  mustPublishOffers : Bool
  hostMustEncouragePublication : Bool
  mustInformOnJourneySegments : Bool
  deriving DecidableEq, Repr

def disclosureDuties (publicAuthority crossBorderPassengerRuleApplies : Bool) : DisclosureDuties :=
  ⟨publicAuthority, !publicAuthority, crossBorderPassengerRuleApplies⟩

/-- Art. 19: deadline for the Union webpage linking to national websites. -/
def unionWebpageDeadline : Date := ⟨2028, 12, 5⟩
/-- Art. 19(1),(2): a dedicated webpage links to all national websites. The language
complexity is at most B1 on the CEFR, in addition to the sign-language and access requirements. -/
inductive CEFR where
  | a1 | a2 | b1 | b2 | c1 | c2
  deriving DecidableEq, Repr

def unionWebpageComplies (established : Date) (nationalLinks allOfficialLanguages
    internationalSign allNationalSignLanguages accessibleAndEasyRead meetsAccessibilityRequirements : Bool)
    (level : CEFR) : Bool :=
  established.Valid && established ≤ unionWebpageDeadline && nationalLinks && allOfficialLanguages &&
    internationalSign && allNationalSignLanguages && accessibleAndEasyRead && meetsAccessibilityRequirements &&
    (level == .a1 || level == .a2 || level == .b1)

/-- Art. 20(3): separate Commission assessment of remaining free-movement gaps. -/
def gapsAssessmentDeadline : Date := ⟨2029, 6, 5⟩
/-- Art. 20(1): first Commission report in 2031 and then every four years. -/
def reportDeadline (index : Nat) : Date := ⟨2031 + 4 * index, 6, 5⟩

/-- Directive 2024/2842 Art. 5: covered third-country nationals must be included in the main
Directive's reporting and assessment. This also includes non-EU family under the main Directive. -/
def withinReport (r : Resident) : Bool :=
  r.beneficiaryIn r.residence .disability || r.beneficiaryIn r.residence .parking

/-- Directive 2024/2842 Art. 4: specific language facilitation is a national option. -/
def languageFacilitationUnderExtension (r : Resident) (state : MemberState) (stateProvides : Bool) : Bool :=
  r.basis == some .extension && (r.beneficiaryIn state .disability || r.beneficiaryIn state .parking) &&
    stateProvides

/-- Art. 21 and Directive 2024/2842 Art. 6: national measures must be adopted and published by
the deadline, communicated forthwith, and carry the reference themselves or on publication.
Member States choose the method of reference. Application of those measures is gated separately. -/
def transpositionComplies (adopted published : Date) (communicatedForthwith
    referencedInMeasure referencedOnPublication : Bool) : Bool :=
  adopted.Valid && published.Valid && adopted ≤ published && published ≤ transpositionDeadline &&
    communicatedForthwith && (referencedInMeasure || referencedOnPublication)

theorem no_equal_access_without_local_offer (r : Resident) (v : Visit) (c : Card)
    (valid : Bool) (offer : Offer) (who : Recipient) :
    equalAccess r v c valid offer who false = false := by simp [equalAccess]

theorem benefit_excluded_for_any_card (r : Resident) (v : Visit) (c : Card) (valid : Bool)
    (offer : Offer) (excluded : offer.card = none) (who : Recipient) (localOffer : Bool) :
    equalAccess r v c valid offer who localOffer = false := by simp [equalAccess, excluded]

theorem disability_card_cannot_claim_reserved_parking (r : Resident) (v : Visit)
    (valid : Bool) (who : Recipient) (localOffer : Bool) :
    equalAccess r v .disability valid .reservedParking who localOffer = false := by
  simp [equalAccess, Offer.card]

theorem home_recognition_required (r : Resident) (state : MemberState) (card : Card)
    (absent : r.recognised card = false) : r.beneficiaryIn state card = false := by
  simp [Resident.beneficiaryIn, absent]

theorem mandatory_programme_duration (v : Visit) (a : v.arrival.Valid) (d : v.assessment.Valid)
    (order : v.arrival ≤ v.assessment) (active : v.inProgrammeNow = true) :
    v.coveredDuration = true := by simp [Visit.coveredDuration, a, d, order, active]

theorem disability_renewal_free (fee costs : Nat) (deterrent : Bool) :
    feePermitted .disability .renew fee costs deterrent = some true ↔ fee = 0 := by
  simp [feePermitted]

theorem no_digital_only_parking (rollout : DigitalRollout) :
    mayRequestFormat .parking rollout .digital = false := rfl

end EuLaw.Citizenship.DisabilityCards
