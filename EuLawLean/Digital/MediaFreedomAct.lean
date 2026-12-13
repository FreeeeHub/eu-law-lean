import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2024/1083 (European Media Freedom Act)

Source: OJ L, 2024/1083, 17.4.2024, ELI <http://data.europa.eu/eli/reg/2024/1083/oj>,
CELEX `32024R1083`. The original text of 17 April 2024 is in force (checked against CELLAR
on 13 December 2026; the four corrigenda R(01)-R(04) affect only the NLD, SPA, CES and
EST/SLK language versions, not ENG).

## What is modelled

* Chapter I (Arts. 1-2): subject matter, the seven acts whose rules are unaffected
  (Art. 1(2)(a)-(g)), the Member State stricter-rules clause (Art. 1(3)) and the 21 definitions
  (Art. 2(1)-(21)).
* Chapter II (Arts. 3-6): the right of recipients (Art. 3), the rights of media service
  providers with the Art. 4(4)-(5) derogations and the Art. 4(6)-(9) safeguards, the public
  service media safeguards (Art. 5) and the transparency duties (Art. 6).
* Chapter III (Arts. 7-25): independent authorities (Art. 7), the Board (Arts. 8-13) with the
  two-thirds majority rule (Art. 10(3)) and the one-year renewable Chair term (Art. 10(5)),
  structured cooperation with the 14-calendar-day accelerated clock (Art. 14(6)), enforcement
  requests, guidance and third-country coordination (Arts. 15-17), the VLOP declaration and the
  24-hour statement of reasons (Art. 18), structured dialogue and customisation (Arts. 19-20),
  national measures and media market concentrations (Arts. 21-23), audience measurement
  (Art. 24) and state advertising with the 100 000 inhabitant exemption (Art. 25(2)).
* Chapter IV (Arts. 26-29): annual monitoring (Art. 26), evaluation by 8 August 2028 and every
  four years thereafter (Art. 27), the amendments to Directive 2010/13/EU (Art. 28) and the
  staged entry into force and application dates (Art. 29).

## Assumptions

* Legal qualifications that the Regulation leaves to the facts (whether a measure is
  "justified", "proportionate", whether a risk is "serious and grave") are boolean inputs.
* "Calendar days" (Art. 14(6)) are counted as plain days, not working days: the Regulation
  does not invoke Regulation (EEC, Euratom) No 1182/71 for them.
* The 24 hours of Art. 18(4)(b) are counted in minutes on one clock, like the 72 hours of the
  GDPR (`hourPeriodEnd`).
-/

namespace EuLaw.Digital.MediaFreedomAct

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Timeline (Arts. 27 and 29) -/

/-- Publication in the Official Journal: OJ L, 2024/1083, 17 April 2024. -/
def publication : Date := ⟨2024, 4, 17⟩

/-- Art. 29, first paragraph: entry into force on the twentieth day following publication,
    i.e. 7 May 2024. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 29(a): Article 3 applies from 8 November 2024. -/
def art3Date : Date := ⟨2024, 11, 8⟩

/-- Art. 29(b): Article 4(1) and (2), Article 6(3), Articles 7 to 13 and Article 28 apply from
    8 February 2025. -/
def feb2025Date : Date := ⟨2025, 2, 8⟩

/-- Art. 29(c): Articles 14 to 17 apply from 8 May 2025. -/
def may2025Date : Date := ⟨2025, 5, 8⟩

/-- Art. 29, second paragraph: the Regulation applies from 8 August 2025. -/
def generalApplicationDate : Date := ⟨2025, 8, 8⟩

/-- Art. 29(d): Article 20 applies from 8 May 2027. -/
def art20Date : Date := ⟨2027, 5, 8⟩

/-- Art. 27(1): the first evaluation report is due by 8 August 2028. -/
def firstEvaluationDeadline : Date := ⟨2028, 8, 8⟩

/-- Art. 27(1): evaluation every four years after the first one (48 calendar months). -/
def evaluationDeadline (n : Nat) : Date := firstEvaluationDeadline.addMonths (48 * n)

/-- Art. 29: the date from which Article `art`, paragraph `para` applies (`para = 0` stands for
    the whole article). -/
def appliesFrom (art para : Nat) : Date :=
  if art = 3 then art3Date
  else if art = 4 ∧ (para = 1 ∨ para = 2) then feb2025Date
  else if art = 6 ∧ para = 3 then feb2025Date
  else if 7 ≤ art ∧ art ≤ 13 then feb2025Date
  else if art = 28 then feb2025Date
  else if 14 ≤ art ∧ art ≤ 17 then may2025Date
  else if art = 20 then art20Date
  else generalApplicationDate

/-- Whether Article `art`, paragraph `para` applies on day `d`. -/
def applies (art para : Nat) (d : Date) : Bool := decide (appliesFrom art para ≤ d)

theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 5, 7⟩ := by decide

/-- Art. 29 and Art. 27(1): the staged dates are strictly chronological, from entry into force
    (7 May 2024) to the first evaluation (8 August 2028). -/
theorem art29_chronological :
    entryIntoForce < art3Date ∧ art3Date < feb2025Date ∧ feb2025Date < may2025Date ∧
    may2025Date < generalApplicationDate ∧ generalApplicationDate < art20Date ∧
    art20Date < firstEvaluationDeadline := by
  decide

theorem appliesFrom_values :
    appliesFrom 3 0 = art3Date ∧
    appliesFrom 4 1 = feb2025Date ∧ appliesFrom 4 2 = feb2025Date ∧
    appliesFrom 4 3 = generalApplicationDate ∧
    appliesFrom 6 3 = feb2025Date ∧ appliesFrom 6 1 = generalApplicationDate ∧
    appliesFrom 7 0 = feb2025Date ∧ appliesFrom 12 0 = feb2025Date ∧ appliesFrom 13 0 = feb2025Date ∧
    appliesFrom 14 0 = may2025Date ∧ appliesFrom 17 0 = may2025Date ∧
    appliesFrom 18 0 = generalApplicationDate ∧ appliesFrom 25 0 = generalApplicationDate ∧
    appliesFrom 20 0 = art20Date ∧ appliesFrom 28 0 = feb2025Date := by
  decide

/-- Staged application is monotone: once an article applies, it keeps applying. -/
theorem applies_mono (art para : Nat) {d1 d2 : Date} (h1 : applies art para d1 = true)
    (h : d1 ≤ d2) : applies art para d2 = true := by
  unfold applies at h1 ⊢
  have h1' : appliesFrom art para ≤ d1 := by simpa using h1
  have h2 : appliesFrom art para ≤ d2 := Nat.le_trans h1' h
  simpa using h2

theorem evaluation_deadlines :
    evaluationDeadline 0 = ⟨2028, 8, 8⟩ ∧ evaluationDeadline 1 = ⟨2032, 8, 8⟩ ∧
    evaluationDeadline 0 < evaluationDeadline 1 ∧ evaluationDeadline 1 < evaluationDeadline 2 := by
  decide

/-! ## Chapter I: general provisions (Arts. 1-2) -/

/-- Art. 1(2)(a)-(g): the seven acts whose rules this Regulation does not affect. -/
inductive UnaffectedAct where
  | directive2000_31     -- Art. 1(2)(a): Directive 2000/31/EC
  | directive2019_790    -- Art. 1(2)(b): Directive (EU) 2019/790
  | regulation2019_1150  -- Art. 1(2)(c): Regulation (EU) 2019/1150
  | regulation2022_2065  -- Art. 1(2)(d): Regulation (EU) 2022/2065
  | regulation2022_1925  -- Art. 1(2)(e): Regulation (EU) 2022/1925
  | regulation2024_900   -- Art. 1(2)(f): Regulation (EU) 2024/900
  | regulation2016_679   -- Art. 1(2)(g): Regulation (EU) 2016/679
  deriving DecidableEq, Repr

/-- Art. 1(3): Member States may adopt more detailed or stricter rules in the fields covered by
    Chapter II, Chapter III, Section 5 and Article 25, if they ensure a higher level of
    protection for media pluralism or editorial independence and comply with Union law. -/
def stricterRulesAllowed (chapterII chapterIIISec5 art25 : Bool)
    (higherProtection compliesWithUnionLaw : Bool) : Bool :=
  (chapterII ∨ chapterIIISec5 ∨ art25) && higherProtection && compliesWithUnionLaw

/-- Art. 2(1), 2(2) and 2(8): the constitutive elements of a media service and of editorial
    responsibility. -/
structure MediaService where
  /-- Art. 2(1): provides programmes or press publications. -/
  providesProgrammesOrPress : Bool
  /-- Art. 2(1): to the general public, by any means, to inform, entertain or educate. -/
  toGeneralPublic : Bool
  /-- Art. 2(1): the principal purpose of the service (or a dissociable section) is that. -/
  principalPurpose : Bool
  /-- Art. 2(1) and 2(8): under the editorial responsibility of a media service provider. -/
  editorialResponsibility : Bool
  /-- Art. 2(2): provided by a natural or legal person whose professional activity it is. -/
  professionalProvider : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): a media service exists when all its elements are present. -/
def MediaService.isMediaService (m : MediaService) : Bool :=
  m.providesProgrammesOrPress && m.toGeneralPublic && m.principalPurpose &&
  m.editorialResponsibility && m.professionalProvider

/-- Art. 2(3): a public service media provider is entrusted with a public service remit under
    national law and receives national public funding for it. -/
def isPublicServiceMediaProvider (publicServiceRemit nationalPublicFunding : Bool) : Bool :=
  publicServiceRemit && nationalPublicFunding

/-- Art. 2(5): a press publication is one as defined in Art. 2(4) of Directive (EU) 2019/790. -/
def isPressPublication (asDefined2019_790 : Bool) : Bool := asDefined2019_790

/-- Art. 2(6): an audiovisual media service is one as defined in Art. 1(1)(a) of Directive
    2010/13/EU. -/
def isAudiovisualMediaService (asDefined2010_13 : Bool) : Bool := asDefined2010_13

/-- Art. 2(7): an editorial decision is taken regularly, for editorial responsibility, and is
    linked to the day-to-day operation of the provider. -/
def isEditorialDecision (regularBasis editorialResponsibility dayToDay : Bool) : Bool :=
  regularBasis && editorialResponsibility && dayToDay

/-- Art. 2(9)-(12): platform and video-sharing terms defined by Regulation (EU) 2022/2065 and
    Directive 2010/13/EU. -/
def isOnlinePlatform (asDefined2022_2065 : Bool) : Bool := asDefined2022_2065
def isVlop (designated33_4 : Bool) : Bool := designated33_4
def isVideoSharingPlatformService (asDefined2010_13 : Bool) : Bool := asDefined2010_13
def isVideoSharingPlatformProvider (asDefined2010_13 : Bool) : Bool := asDefined2010_13

/-- Art. 2(13): a national regulatory authority or body is designated under Art. 30 of Directive
    2010/13/EU. -/
def isNationalRegulatoryAuthority (designatedArt30 : Bool) : Bool := designatedArt30

/-- Art. 2(14): a user interface controls or manages access to and use of media services
    providing programmes. -/
def isUserInterface (controlsAccessToProgrammes : Bool) : Bool := controlsAccessToProgrammes

/-- Art. 2(15): a media market concentration is a concentration under Art. 3 of Regulation
    (EC) No 139/2004 involving at least one media service provider or online platform provider
    giving access to media content. -/
def isMediaMarketConcentration (concentration139_2004 mediaParty : Bool) : Bool :=
  concentration139_2004 && mediaParty

/-- Art. 2(16)-(17): audience measurement, and proprietary audience measurement that does not
    follow industry standards agreed through self-regulation. -/
def isAudienceMeasurement (collectsUserData advertisingDecisions : Bool) : Bool :=
  collectsUserData && advertisingDecisions
def isProprietaryAudienceMeasurement (followsIndustryStandards : Bool) : Bool :=
  !followsIndustryStandards

/-- Art. 2(18)-(19): public authority or entity, and state advertising. -/
def isPublicAuthorityOrEntity (governmentControlled : Bool) : Bool := governmentControlled
def isStateAdvertising (byPublicAuthority forPayment : Bool) : Bool :=
  byPublicAuthority && forPayment

/-- Art. 2(20): intrusive surveillance software exploits vulnerabilities of products with
    digital elements to enable covert surveillance. -/
def isIntrusiveSurveillanceSoftware (exploitsVulnerabilities covertSurveillance : Bool) : Bool :=
  exploitsVulnerabilities && covertSurveillance

/-- Art. 2(21): media literacy equips citizens with critical thinking skills to use media
    effectively and safely. -/
def isMediaLiteracy (criticalThinking effectiveSafeUse : Bool) : Bool :=
  criticalThinking && effectiveSafeUse

/-! ## Chapter II: rights and duties (Arts. 3-6) -/

/-- Art. 3: recipients of media services have the right to access a plurality of editorially
    independent media content; Member States must respect it and put framework conditions in
    place. -/
def rightOfRecipientsRespected (plurality editoriallyIndependent frameworkConditions : Bool) : Bool :=
  plurality && editoriallyIndependent && frameworkConditions

/-- Art. 4(3): the three measures Member States shall not take. -/
inductive ProhibitedMeasure where
  /-- Art. 4(3)(a): obliging disclosure of journalistic sources or confidential communications. -/
  | discloseSource
  /-- Art. 4(3)(b): detain, sanction, intercept, inspect, surveil, search and seizure. -/
  | detainOrSurveil
  /-- Art. 4(3)(c): deploying intrusive surveillance software. -/
  | deploySurveillance
  deriving DecidableEq, Repr

/-- Art. 4(5)(b): the serious-crime grounds for deploying intrusive surveillance software. -/
inductive SeriousCrimeGround where
  /-- Art. 4(5)(b)(i): an offence listed in Art. 2(2) of Framework Decision 2002/584/JHA,
      punishable by a maximum custodial sentence of at least three years. -/
  | frameworkDecisionOffence
  /-- Art. 4(5)(b)(ii): another serious crime punishable by a maximum custodial sentence of at
      least five years. -/
  | otherSeriousCrime
  deriving DecidableEq, Repr

/-- Art. 4(4)(a)-(d): the cumulative conditions for a derogation from Art. 4(3)(a)-(b). -/
structure DerogationConditions where
  /-- Art. 4(4)(a): provided for by Union or national law. -/
  providedByLaw : Bool
  /-- Art. 4(4)(b): in compliance with Art. 52(1) of the Charter and other Union law. -/
  charterCompliant : Bool
  /-- Art. 4(4)(c): justified case-by-case by an overriding reason of public interest. -/
  overridingPublicInterest : Bool
  /-- Art. 4(4)(c): proportionate. -/
  proportionate : Bool
  /-- Art. 4(4)(d): prior authorisation by a judicial authority or an independent and impartial
      decision-making authority, or subsequent authorisation without undue delay in duly
      justified exceptional and urgent cases. -/
  authorised : Bool
  deriving DecidableEq, Repr

/-- Art. 4(4): all five conditions must hold together. -/
def DerogationConditions.satisfied (c : DerogationConditions) : Bool :=
  c.providedByLaw && c.charterCompliant && c.overridingPublicInterest && c.proportionate &&
  c.authorised

theorem derogation_satisfied_iff (c : DerogationConditions) :
    c.satisfied = true ↔ c.providedByLaw = true ∧ c.charterCompliant = true ∧
      c.overridingPublicInterest = true ∧ c.proportionate = true ∧ c.authorised = true := by
  unfold DerogationConditions.satisfied; simp [and_assoc]

/-- Art. 4(4): a measure under Art. 4(3)(a) or (b) may be taken when the conditions are met. -/
def sourceMeasureLawful (c : DerogationConditions) : Bool := c.satisfied

/-- Art. 4(5): the additional conditions for deploying intrusive surveillance software
    (Art. 4(3)(c)). -/
structure SurveillanceDeployment where
  /-- Art. 4(5)(a): the Art. 4(4) conditions also apply. -/
  derogation : DerogationConditions
  /-- Art. 4(5)(b): the investigation targets a serious crime. -/
  ground : SeriousCrimeGround
  /-- Art. 4(5), last subparagraph: no measure under Art. 4(3)(a)-(b) would be adequate and
      sufficient to obtain the information sought. -/
  noAdequateLesserMeasure : Bool
  deriving DecidableEq, Repr

/-- Art. 4(5): deployment of intrusive surveillance software is lawful only if the Art. 4(4)
    conditions hold and no lesser measure would suffice (the crime ground is part of the
    deployment record). -/
def SurveillanceDeployment.lawful (s : SurveillanceDeployment) : Bool :=
  s.derogation.satisfied && s.noAdequateLesserMeasure

/-- Art. 4(5): satisfying the Art. 4(4) conditions, however, is not enough for deploying
    intrusive surveillance software; the no-lesser-measure condition is also required. -/
theorem publicInterest_notEnough_for_surveillance (c : DerogationConditions)
    (g : SeriousCrimeGround) (h : c.satisfied = true) :
    (⟨c, g, false⟩ : SurveillanceDeployment).lawful = false := by
  unfold SurveillanceDeployment.lawful; simp [h]

/-- Art. 4(4) vs Art. 4(5): the same conditions that justify a source-disclosure measure do not
    by themselves justify surveillance software. -/
theorem sourceMeasureLawful_but_surveillance_not (c : DerogationConditions)
    (g : SeriousCrimeGround) (h : c.satisfied = true) :
    sourceMeasureLawful c = true ∧ (⟨c, g, false⟩ : SurveillanceDeployment).lawful = false := by
  exact ⟨by unfold sourceMeasureLawful; simp [h], publicInterest_notEnough_for_surveillance c g h⟩

/-- Art. 4(6): surveillance measures and surveillance software must be regularly reviewed by a
    judicial or independent authority. -/
def regularReviewEnsured (judicialOrIndependentReview : Bool) : Bool := judicialOrIndependentReview

/-- Art. 4(8): the persons concerned have a right to effective judicial protection (Art. 47 of
    the Charter), with assistance from an independent authority or a self-regulatory body. -/
def effectiveJudicialProtection (rightToJudicialProtection assistanceAvailable : Bool) : Bool :=
  rightToJudicialProtection && assistanceAvailable

/-- Art. 5: the safeguards for the independent functioning of public service media providers. -/
structure PublicServiceSafeguards where
  /-- Art. 5(1): editorial and functional independence, impartial plurality of information and
      opinions. -/
  independenceAndPlurality : Bool
  /-- Art. 5(2): transparent, open, effective, non-discriminatory appointment; objective,
      proportionate criteria laid down in advance; sufficient term of office. -/
  transparentAppointment : Bool
  /-- Art. 5(2): dismissal only exceptionally, duly justified, with prior notification and
      judicial review. -/
  reasonedDismissalWithReview : Bool
  /-- Art. 5(3): transparent and objective funding criteria; adequate, sustainable and
      predictable financial resources. -/
  sustainableFunding : Bool
  /-- Art. 5(4): monitoring by independent authorities, results made public. -/
  independentMonitoring : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1)-(4): all safeguards together. -/
def PublicServiceSafeguards.complete (s : PublicServiceSafeguards) : Bool :=
  s.independenceAndPlurality && s.transparentAppointment && s.reasonedDismissalWithReview &&
  s.sustainableFunding && s.independentMonitoring

/-- Art. 6(1)(a)-(d): the ownership and funding information media service providers must make
    easily and directly accessible. -/
structure OwnershipTransparency where
  /-- Art. 6(1)(a): legal name(s) and contact details. -/
  legalNameAndContact : Bool
  /-- Art. 6(1)(b): direct or indirect owners with shareholdings enabling influence, including
      state or public ownership. -/
  owners : Bool
  /-- Art. 6(1)(c): beneficial owners as defined in Art. 3(6) of Directive (EU) 2015/849. -/
  beneficialOwners : Bool
  /-- Art. 6(1)(d): total annual amount of public funds for state advertising and of advertising
      revenues from third-country public authorities or entities. -/
  stateAdvertisingAmounts : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the transparency information is complete. -/
def OwnershipTransparency.complete (t : OwnershipTransparency) : Bool :=
  t.legalNameAndContact && t.owners && t.beneficialOwners && t.stateAdvertisingAmounts

/-- Art. 6(3): news and current affairs providers must take measures guaranteeing the
    independence of editorial decisions, including free decisions within the editorial line
    (Art. 6(3)(a)) and disclosure of conflicts of interest (Art. 6(3)(b)). -/
def editorialIndependenceMeasures (freeEditorialDecisions conflictDisclosure : Bool) : Bool :=
  freeEditorialDecisions && conflictDisclosure

/-! ## Chapter III, Section 1: independent media authorities (Art. 7) -/

/-- Art. 7(3): Member States must ensure that national regulatory authorities or bodies have
    adequate financial, human and technical resources. -/
def nraAdequateResources (financial human technical : Bool) : Bool :=
  financial && human && technical

/-! ## Chapter III, Section 2: the European Board for Media Services (Arts. 8-13) -/

/-- Art. 8(1)-(2): the Board is established and replaces ERGA. -/
def boardEstablished : Bool := true

/-- Art. 9: the Board acts in full independence and neither seeks nor takes instructions. -/
def boardIndependent (noInstructions : Bool) : Bool := noInstructions

/-- Art. 10(3): the Board takes decisions by a two-thirds majority of its members with voting
    rights. Modelled in `Nat` as `3 * votesFor >= 2 * totalMembers`. -/
def twoThirdsMajority (votesFor totalMembers : Nat) : Bool := decide (2 * totalMembers ≤ 3 * votesFor)

theorem twoThirdsMajority_iff (v t : Nat) : twoThirdsMajority v t = true ↔ 2 * t ≤ 3 * v := by
  unfold twoThirdsMajority; simp

/-- Art. 10(3): monotonicity in the number of votes for. -/
theorem twoThirdsMajority_mono_votes {v1 v2 t : Nat} (h : v1 ≤ v2)
    (h1 : twoThirdsMajority v1 t = true) : twoThirdsMajority v2 t = true := by
  rw [twoThirdsMajority_iff] at h1 ⊢; omega

/-- Art. 10(3): the exact boundary with 27 voting members: 18 votes pass, 17 do not. -/
theorem twoThirdsMajority_27 :
    twoThirdsMajority 18 27 = true ∧ twoThirdsMajority 17 27 = false := by
  decide

/-- Art. 10(3): below the two-thirds line the decision fails. -/
theorem not_twoThirdsMajority {v t : Nat} (h : 3 * v < 2 * t) : twoThirdsMajority v t = false := by
  unfold twoThirdsMajority; rw [decide_eq_false]; omega

/-- Art. 10(5): the Chair is elected for a one-year term, renewable once; the Vice-Chair likewise
    supports the Chair. -/
def chairTermYears : Nat := 1

/-- Art. 10(6): the Commission representative participates without voting rights. -/
def commissionNonVoting : Bool := true

/-- Art. 11(1)-(2): the Commission provides an adequately resourced secretariat acting on the
    sole instructions of the Board. -/
def secretariatIndependent (providedByCommission adequatelyResourced soleInstructions : Bool) : Bool :=
  providedByCommission && adequatelyResourced && soleInstructions

/-- Art. 12(1)-(3): the Board consults the relevant media sectors on matters beyond the
    audiovisual sector and makes the results public where possible. -/
def consultationDone (sectorsConsulted resultsPublic wherePossible : Bool) : Bool :=
  sectorsConsulted && (resultsPublic || !wherePossible)

/-- Art. 13(1)(a)-(p): the tasks of the Board. -/
inductive BoardTask where
  | technicalExpertise      -- Art. 13(1)(a)
  | promoteCooperation      -- Art. 13(1)(b)
  | opinionAvmsd            -- Art. 13(1)(c)
  | opinionCooperation      -- Art. 13(1)(d)(i)
  | opinionEnforcement      -- Art. 13(1)(d)(ii)
  | opinionThirdCountryMeasures -- Art. 13(1)(d)(iii)
  | opinionVlopDialogue     -- Art. 13(1)(e)
  | opinionNationalMeasures -- Art. 13(1)(f)
  | opinionDraftAssessment  -- Art. 13(1)(g)
  | opinionConcentration    -- Art. 13(1)(h)
  | guidelines              -- Art. 13(1)(i)
  | mediate                 -- Art. 13(1)(j)
  | harmonisedStandards     -- Art. 13(1)(k)
  | coordinateThirdCountry  -- Art. 13(1)(l)
  | structuredDialogue      -- Art. 13(1)(m)
  | audienceBestPractices   -- Art. 13(1)(n)
  | mediaLiteracy           -- Art. 13(1)(o)
  | annualReport            -- Art. 13(1)(p)
  deriving DecidableEq, Repr

/-! ## Chapter III, Section 3: regulatory cooperation (Arts. 14-17) -/

/-- Art. 14(6): the requested authority must reply to and do its utmost to address a request for
    accelerated cooperation within 14 calendar days. -/
def acceleratedCooperationDays : Nat := 14

/-- Art. 14(3)(a)-(c): the only grounds on which a requested authority may refuse a request for
    cooperation. -/
def refusalJustified (notCompetent infringesLaw unjustifiedScope : Bool) : Bool :=
  notCompetent || infringesLaw || unjustifiedScope

/-- Art. 14(6): a reply within the 14-calendar-day clock. -/
def acceleratedReplyOnTime (requestDay replyDay : Nat) : Bool :=
  replyDay ≤ requestDay + acceleratedCooperationDays

theorem acceleratedReply_boundary :
    acceleratedReplyOnTime 100 114 = true ∧ acceleratedReplyOnTime 100 115 = false := by
  decide

/-- Art. 15(1)-(4): a duly justified request for enforcement of the obligations of
    video-sharing platform providers under Art. 28b(1)-(3) of Directive 2010/13/EU; disagreement
    may be referred to the Board for mediation and opinion. -/
def enforcementRequestDulyJustified (justified proportionate competentRequested : Bool) : Bool :=
  justified && proportionate && competentRequested

/-- Art. 16(1)-(3): the Board fosters best practices and assists the Commission with guidelines
    and opinions. -/
def guidanceAssistance (bestPractices guidelinesAssistance opinionsAssistance : Bool) : Bool :=
  bestPractices && guidelinesAssistance && opinionsAssistance

/-- Art. 17(1): coordination of measures concerning media services from outside the Union that
    prejudice or present a serious and grave risk of prejudice to public security, at the
    request of the national regulatory authorities or bodies of at least two Member States. -/
def thirdCountryCoordination (atLeastTwoMemberStates seriousGraveRisk targetsUnionAudience : Bool) : Bool :=
  atLeastTwoMemberStates && seriousGraveRisk && targetsUnionAudience

/-! ## Chapter III, Section 4: digital environment (Arts. 18-20) -/

/-- Art. 18(1)(a)-(g): the declaration a media service provider may submit on a very large
    online platform. -/
structure VlopDeclaration where
  /-- Art. 18(1)(a): declares that it is a media service provider. -/
  declaresMediaService : Bool
  /-- Art. 18(1)(b): declares compliance with Art. 6(1). -/
  declaresArt6Compliance : Bool
  /-- Art. 18(1)(c): declares editorial independence from Member States, political parties and
      third countries. -/
  declaresIndependence : Bool
  /-- Art. 18(1)(d): declares regulatory oversight or adherence to a recognised co-regulatory
      or self-regulatory mechanism. -/
  declaresOversight : Bool
  /-- Art. 18(1)(e): declares that AI-generated content is subject to human review or editorial
      control. -/
  declaresHumanReviewAI : Bool
  /-- Art. 18(1)(f): provides legal name and contact details, including an email address. -/
  providesContact : Bool
  /-- Art. 18(1)(g): provides the contact details of the relevant national regulatory authority
      or body or self-regulatory mechanism. -/
  providesRegulatorContact : Bool
  deriving DecidableEq, Repr

/-- Art. 18(1): the declaration is complete only with all seven elements. -/
def VlopDeclaration.complete (d : VlopDeclaration) : Bool :=
  d.declaresMediaService && d.declaresArt6Compliance && d.declaresIndependence &&
  d.declaresOversight && d.declaresHumanReviewAI && d.providesContact && d.providesRegulatorContact

theorem vlopDeclaration_complete_iff (d : VlopDeclaration) :
    d.complete = true ↔ d.declaresMediaService = true ∧ d.declaresArt6Compliance = true ∧
      d.declaresIndependence = true ∧ d.declaresOversight = true ∧ d.declaresHumanReviewAI = true ∧
      d.providesContact = true ∧ d.providesRegulatorContact = true := by
  unfold VlopDeclaration.complete; simp [and_assoc]

/-- Art. 18(4)(b): the media service provider has 24 hours from receipt of the statement of
    reasons to reply (less in a crisis, but still enough for a meaningful reply). -/
def replyWindowHours : Nat := 24

/-- Art. 18(4): before a suspension or visibility restriction takes effect, the VLOP must send a
    statement of reasons and give the 24-hour reply window, unless an urgent crisis exception
    applies (Art. 18(4) last subparagraph). Times are minutes on one clock. -/
def suspensionLawful (statementAtMin suspensionAtMin : Nat) (crisis : Bool)
    (statementSent : Bool) : Bool :=
  statementSent && (crisis || decide (statementAtMin + replyWindowHours * 60 ≤ suspensionAtMin))

/-- Art. 18(4)(b): a suspension taking effect within the 24-hour window, without the crisis
    exception, is unlawful. -/
theorem suspension_within_24h_unlawful (s t : Nat) (h : t < s + 24 * 60) :
    suspensionLawful s t false true = false := by
  unfold suspensionLawful replyWindowHours
  simp only [Bool.true_and, Bool.false_or]
  rw [decide_eq_false]; omega

/-- Art. 18(4)(b): a suspension taking effect at least 24 hours after the statement of reasons
    is lawful (no crisis needed). -/
theorem suspension_after_24h_lawful (s t : Nat) (h : s + 24 * 60 ≤ t) :
    suspensionLawful s t false true = true := by
  unfold suspensionLawful replyWindowHours
  simp only [Bool.true_and, Bool.false_or]
  rw [decide_eq_true]; omega

/-- Art. 18(4) last subparagraph: in a crisis the suspension may take effect earlier, even
    within the 24-hour window. -/
theorem suspension_crisis_exception (s t : Nat) (_h : t < s + 24 * 60) :
    suspensionLawful s t true true = true := by
  unfold suspensionLawful; simp

/-- Art. 18(4)(a): without a statement of reasons there is no lawful suspension at all. -/
theorem suspension_without_statement_unlawful (s t : Nat) (crisis : Bool) :
    suspensionLawful s t crisis false = false := by
  unfold suspensionLawful; simp

/-- Art. 18(5): complaints by media service providers must be processed with priority and
    without undue delay. -/
def priorityComplaintHandling (priority withoutUndueDelay : Bool) : Bool :=
  priority && withoutUndueDelay

/-- Art. 19(1)-(2): the Board organises an annual structured dialogue between VLOPs, media
    service providers and civil society, and reports to the Commission. -/
def structuredDialogueAnnual (dialogueHeld reportedToCommission : Bool) : Bool :=
  dialogueHeld && reportedToCommission

/-- Art. 20(1)-(2): users can easily change the default configuration of devices and user
    interfaces; manufacturers, developers and importers must provide that functionality. -/
def customisationRight (easyChange providedByManufacturer : Bool) : Bool :=
  easyChange && providedByManufacturer

/-! ## Chapter III, Section 5: well-functioning media market (Arts. 21-23) -/

/-- Art. 21(1): a national measure liable to affect media pluralism or editorial independence
    must be duly justified and proportionate, and reasoned, transparent, objective and
    non-discriminatory. -/
def nationalMeasureLawful (justified proportionate reasoned transparent objective
    nonDiscriminatory : Bool) : Bool :=
  justified && proportionate && reasoned && transparent && objective && nonDiscriminatory

/-- Art. 21(3): an individually and directly concerned media service provider has a right of
    appeal before an independent appellate body. -/
def appealRight (independentAppellateBody expertise timely : Bool) : Bool :=
  independentAppellateBody && expertise && timely

/-- Art. 22(1)(a)-(e) and 22(2)(a)-(e): the elements of the assessment of a media market
    concentration. -/
structure ConcentrationAssessment where
  /-- Art. 22(1)(a): rules transparent, objective, proportionate, non-discriminatory. -/
  rulesFair : Bool
  /-- Art. 22(1)(b): advance notification or powers to obtain information. -/
  notificationOrPowers : Bool
  /-- Art. 22(1)(c): national regulatory authorities responsible or substantively involved. -/
  nraInvolved : Bool
  /-- Art. 22(1)(d)-(e): criteria and timeframes set out in advance. -/
  criteriaAndTimeframes : Bool
  /-- Art. 22(2)(a): impact on media pluralism and formation of public opinion. -/
  pluralismImpact : Bool
  /-- Art. 22(2)(b): safeguards for editorial independence. -/
  editorialSafeguards : Bool
  /-- Art. 22(2)(c): economic sustainability in the absence of the concentration. -/
  economicSustainability : Bool
  /-- Art. 22(2)(d)-(e): rule of law report findings and commitments offered. -/
  findingsAndCommitments : Bool
  deriving DecidableEq, Repr

/-- Art. 22(1)-(2): the assessment is complete when all elements are covered. -/
def ConcentrationAssessment.complete (a : ConcentrationAssessment) : Bool :=
  a.rulesFair && a.notificationOrPowers && a.nraInvolved && a.criteriaAndTimeframes &&
  a.pluralismImpact && a.editorialSafeguards && a.economicSustainability && a.findingsAndCommitments

/-- Art. 23(1)-(3): in the absence of a national assessment, the Board draws up an opinion on a
    media market concentration likely to affect the internal market; the Commission may issue
    its own opinion; both are made public. -/
def boardOpinionOnConcentration (ownInitiativeOrCommissionRequest internalMarketEffect madePublic : Bool) : Bool :=
  ownInitiativeOrCommissionRequest && internalMarketEffect && madePublic

/-! ## Chapter III, Section 6: economic resources (Arts. 24-25) -/

/-- Art. 24(1): audience measurement systems must comply with seven principles. -/
def audienceMeasurementCompliant (transparency impartiality inclusiveness proportionality
    nonDiscrimination comparability verifiability : Bool) : Bool :=
  transparency && impartiality && inclusiveness && proportionality && nonDiscrimination &&
  comparability && verifiability

/-- Art. 24(2): proprietary audience measurement must disclose its methodology free of charge and
    be independently audited once a year. -/
def proprietaryMeasurementDuties (methodologyDisclosed annualAudit : Bool) : Bool :=
  methodologyDisclosed && annualAudit

/-- Art. 25(1): public funds for state advertising or supply or service contracts are awarded
    under transparent, objective, proportionate and non-discriminatory criteria and procedures. -/
def stateAdvertisingAwardLawful (transparent objective proportionate nonDiscriminatory : Bool) : Bool :=
  transparent && objective && proportionate && nonDiscriminatory

/-- Art. 25(2): the annual public disclosure covers legal names (a), business groups (b) and the
    total and per-provider amounts (c). -/
structure StateAdvertisingDisclosure where
  /-- Art. 25(2)(a): legal names of the providers from which services were purchased. -/
  legalNames : Bool
  /-- Art. 25(2)(b): legal names of the business groups (may be omitted for exempt subnational
      entities). -/
  businessGroups : Bool
  /-- Art. 25(2)(c): total annual amount and annual amounts per provider. -/
  amounts : Bool
  deriving DecidableEq, Repr

/-- Art. 25(2): territorial entities of less than 100 000 inhabitants, and entities they
    control, are exempt from the business-group obligation (point (b)). -/
def subnationalExempt (inhabitants : Nat) : Bool := decide (inhabitants < 100000)

/-- Art. 25(2): the disclosure is complete; an exempt subnational entity may omit the business
    groups. -/
def disclosureComplete (d : StateAdvertisingDisclosure) (exempt : Bool) : Bool :=
  d.legalNames && (exempt || d.businessGroups) && d.amounts

/-- Art. 25(2) boundary: 99 999 inhabitants are exempt, 100 000 are not. -/
theorem subnationalExempt_boundary :
    subnationalExempt 99999 = true ∧ subnationalExempt 100000 = false := by
  decide

/-- Art. 25(2): exemption is monotone downwards in population. -/
theorem subnationalExempt_mono {a b : Nat} (h : a ≤ b) (hb : subnationalExempt b = true) :
    subnationalExempt a = true := by
  unfold subnationalExempt at hb ⊢
  have hb' : b < 100000 := by simpa using hb
  simpa using Nat.lt_of_le_of_lt h hb'

/-- Art. 25(2): an exempt subnational entity with otherwise complete information is compliant
    without business groups. -/
theorem exempt_entity_compliant_without_businessGroups :
    disclosureComplete { legalNames := true, businessGroups := false, amounts := true } true = true := by
  unfold disclosureComplete; simp

/-! ## Chapter IV: final provisions (Arts. 26-29) -/

/-- Art. 26(1)-(4): the Commission independently and continuously monitors the internal market
    for media services, annually, and presents the results to the European Parliament. -/
def monitoringExercise (independent annual presentedToEP : Bool) : Bool :=
  independent && annual && presentedToEP

/-- Art. 27(1): evaluation by 8 August 2028 and every four years thereafter (see
    `evaluationDeadline`). Art. 27(2): the first evaluation examines the Board secretariat. -/
def firstEvaluationExaminesSecretariat : Bool := true

/-- Art. 28(1): Article 30b of Directive 2010/13/EU is deleted. -/
def art30bDeleted : Bool := true

/-- Art. 28(2): references to Article 30b of Directive 2010/13/EU are construed as references to
    Art. 13(1)(c) of this Regulation. -/
def art30bReferencesConstruedAsArt13_1_c : Bool := true

/-- Art. 29, last paragraph: the Regulation is binding in its entirety and directly applicable
    in all Member States. -/
def bindingDirectlyApplicable : Bool := true

end EuLaw.Digital.MediaFreedomAct
