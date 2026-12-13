import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.Qualification

/-!
# Council Directive 2004/83/EC: the first Qualification Directive

Council Directive 2004/83/EC of 29 April 2004 on minimum standards for the qualification and
status of third country nationals or stateless persons as refugees or as persons who otherwise
need international protection and the content of the protection granted, OJ L 304, 30.9.2004,
p. 12, ELI <http://data.europa.eu/eli/dir/2004/83/oj>, CELEX 32004L0083.

## Version used and legal status

Original text 32004L0083 (CELLAR); CELLAR records no consolidated version and no amending act.
The recitals were read.

* Directive 2011/95/EU (the recast) repealed it "for the Member States bound by this Directive
  with effect from 21 December 2013" (Art. 40 of Directive 2011/95/EU). Ireland and the United
  Kingdom did not take part in the recast (its recital 50), so the Directive stayed binding on
  them.
* Regulation (EU) 2024/1347, Art. 41, second paragraph: "To the extent that Council Directive
  2004/83/EC continued to be binding upon Member States not bound by Directive 2011/95/EU,
  Directive 2004/83/EC is repealed with effect from the date on which those Member States are
  bound by this Regulation". Ireland is not bound by the Regulation at adoption (its recital 77,
  Art. 4a(1) of Protocol No 21, "without prejudice to Article 4 of that Protocol"). Whether and
  when Ireland becomes bound under Art. 4 of Protocol No 21 is not checked here: it is a
  parameter (`irelandBound`).
* The United Kingdom took part (recital 38). Under Arts. 126 and 127 of the Withdrawal
  Agreement, Union law applied to it until the end of the transition period, 31 December 2020;
  the model stops the Directive for it on 1 January 2021.
* Denmark is not bound (recital 40).

Pending proposals were not checked: the act is being replaced by Regulation 2024/1347, already
modelled in `EuLaw.Migration.Qualification`, which this module reuses for comparisons.

## Case law read and modelled

The operative parts of these judgments of the Court of Justice were read (CELLAR texts):

* C-465/07 Elgafaji (17 February 2009): Art. 15(c) does not require evidence of specific
  targeting; the threat is exceptionally established by the level of indiscriminate violence
  alone; paragraph 39: the more the applicant is specifically affected, the lower the level of
  violence required (`ViolenceFacts.individualThreat`).
* C-175/08 Abdulla (2 March 2010): Art. 11(1)(e) cessation needs a significant and
  non-temporary change, effective protection by an Art. 7(1) actor and no other reason to fear
  persecution; Art. 7(1)(b) actors include international organisations, also through a
  multinational force (`CessationFacts`).
* C-31/09 Bolbol (17 June 2010) and C-364/11 El Kott (19 December 2012): Art. 12(1)(a) applies
  only to a person who actually availed himself of the assistance; it ceased "for any reason"
  also when the person was forced to leave; the ipso facto entitlement means automatic refugee
  status, subject to Art. 12(1)(b), (2) and (3) (`Art1D`).
* C-57/09 and C-101/09 B and D (9 November 2010): exclusion under Art. 12(2)(b) and (c) needs
  an individual assessment (membership of a listed organisation is not enough), no present
  danger and no proportionality test; Art. 3 allows national asylum for an excluded person if it
  cannot be confused with refugee status (`ExclusionFinding`, `nationalAsylumOk`).
* C-71/11 and C-99/11 Y and Z (5 September 2012) and C-199/12 to C-201/12 X, Y and Z
  (7 November 2013): the applicant cannot be expected to abstain from religious practice or to
  conceal sexual orientation; criminalisation of homosexual acts is not persecution per se,
  imprisonment actually applied is (`mayExpectAbstention`, `criminalisationIsPersecution`).
* C-285/12 Diakité (30 January 2014): internal armed conflict under Art. 15(c) exists when State
  forces confront armed groups or groups confront each other, without classification under
  international humanitarian law (`internalArmedConflict`).
* C-542/13 M'Bodj (18 December 2014): leave to reside for medical reasons is not subsidiary
  protection unless the person is intentionally deprived of health care
  (`medicalCaseIsSubsidiary`).
* C-472/13 Shepherd (26 February 2015): Art. 9(2)(e) covers all military personnel, includes
  indirect participation where support would be indispensable, and requires refusal to be the
  only means to avoid the crimes (`MilitaryServiceFacts`).
* C-373/13 T. (24 June 2015): the residence permit may be revoked under Art. 24(1) or Art. 21(3);
  a refugee whose expulsion is suspended keeps the benefits of Chapter VII
  (`permitRevocable`, `keepsChapterVII`).

## Assumptions

* Qualitative assessments (severity, well-founded fear, real risk, effectiveness of protection,
  reasonableness of staying) are Boolean inputs meaning "established by the competent
  authority".
* Art. 8 is an option of the Member State ("may determine"): the input `ipaApplied` says the
  Member State applies it in the case; Art. 8(3) technical obstacles to return are ignored.
* Art. 15: the model keeps the first kind of harm established, in the order of the Article.
* Art. 14(1) and Art. 19(1) apply to "applications for international protection filed after the
  entry into force of this Directive": the model counts an application filed on 20 October 2004,
  the day of entry into force, as filed after it.
* Art. 38(1) "before 10 October 2006": measures in force on 9 October 2006 at the latest.
* Durations of permits are in months.

Not modelled: Art. 1 (subject matter), Art. 22 (information), Arts. 34 to 36 (repatriation,
cooperation, staff); Art. 3 and Art. 30 only in part.
-/

namespace EuLaw.Migration.QualificationDirective2004

open EuLaw.Time

/-! ## Dates and territorial scope (Arts. 37 to 40) -/

/-- Art. 39 (title of the act): adopted on 29 April 2004. -/
def adoptionDate : Date := ⟨2004, 4, 29⟩

/-- Art. 39: published in OJ L 304 of 30 September 2004. -/
def publicationDate : Date := ⟨2004, 9, 30⟩

/-- Art. 39: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publicationDate none

/-- Art. 39: the Directive entered into force on 20 October 2004. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2004, 10, 20⟩ := by decide

/-- Art. 38(1): transposition "before 10 October 2006". -/
def transpositionDeadline : Date := ⟨2006, 10, 10⟩

/-- Art. 38(1): national measures in force on `d` are in time if `d` is before 10 October
    2006. -/
def transposedInTime (d : Date) : Bool := decide (d < transpositionDeadline)

/-- Art. 37(1): the Member States send their information by 10 October 2007. -/
def informationDue : Date := ⟨2007, 10, 10⟩

/-- Art. 37(1): the Commission reports by 10 April 2008. -/
def firstReportDue : Date := ⟨2008, 4, 10⟩

/-- Art. 37(1): the Member States' deadline is six months before the report. -/
theorem information_six_months_before : informationDue.addMonths 6 = firstReportDue := by decide

/-- Art. 37(2): after the first report, reports follow at least every five years: a later
    report presented `months` after the previous one complies if `months ≤ 60`. -/
def reportIntervalOk (months : Nat) : Bool := decide (months ≤ 60)

/-- Art. 40 of Directive 2011/95/EU: the repeal for the Member States bound by the recast takes
    effect on 21 December 2013. -/
def recastRepealDate : Date := ⟨2013, 12, 21⟩

/-- Art. 41 of Regulation 2024/1347: Directive 2011/95/EU is repealed with effect from
    12 June 2026 (the Regulation applies from that day, Art. 42). -/
def regulationDate : Date := EuLaw.Migration.Qualification.applicationDate

/-- Arts. 126 and 127 of the Withdrawal Agreement: the first day after the transition period,
    from which the Directive no longer applies to the United Kingdom. -/
def ukEndDate : Date := ⟨2021, 1, 1⟩

/-- Art. 40 and recitals 38 to 40: the position of a State with regard to the Directive. -/
inductive Position where
  /-- Denmark: not bound (recital 40). -/
  | denmark
  /-- Ireland: took part (recital 39) and stayed out of the recast. -/
  | ireland
  /-- The United Kingdom: took part (recital 38), stayed out of the recast, left the Union. -/
  | unitedKingdom
  /-- Every other Member State: bound by the recast. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 39 and 40, Art. 40 of Directive 2011/95/EU and Art. 41 of Regulation 2024/1347: the
    instrument on qualification binding a State on `d`. -/
inductive Instrument where
  /-- No Union instrument (Denmark, or before entry into force). -/
  | none
  /-- This Directive. -/
  | dir2004_83
  /-- Directive 2011/95/EU. -/
  | dir2011_95
  /-- Regulation (EU) 2024/1347. -/
  | reg2024_1347
  deriving DecidableEq, Repr

/-- Art. 41, second paragraph, of Regulation 2024/1347: the Directive stops binding Ireland on
    the day Ireland is bound by the Regulation (`irelandBound`, `none` if not yet known). -/
def instrumentOn (irelandBound : Option Date) (p : Position) (d : Date) : Instrument :=
  if d < entryIntoForceDate then .none
  else match p with
    | .denmark => .none
    | .unitedKingdom => if d < ukEndDate then .dir2004_83 else .none
    | .ireland =>
      match irelandBound with
      | some b => if d < b then .dir2004_83 else .reg2024_1347
      | none => .dir2004_83
    | .other =>
      if d < recastRepealDate then .dir2004_83
      else if d < regulationDate then .dir2011_95 else .reg2024_1347

/-- Art. 41 of Regulation 2024/1347: as long as Ireland is not bound by the Regulation, the
    Directive still binds it on any day after its entry into force. -/
theorem ireland_still_bound (d : Date) (h : entryIntoForceDate ≤ d) :
    instrumentOn none .ireland d = .dir2004_83 := by
  unfold instrumentOn
  have : ¬ d < entryIntoForceDate := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h' h)
  simp [this]

/-- Art. 40 of Directive 2011/95/EU: from 21 December 2013 the Directive no longer binds the
    other Member States. -/
theorem other_not_bound (b : Option Date) (d : Date) (h : recastRepealDate ≤ d) :
    instrumentOn b .other d ≠ .dir2004_83 := by
  have h1 : ¬ d < entryIntoForceDate := by
    intro h'
    have : entryIntoForceDate.toDays < recastRepealDate.toDays := by decide
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (Nat.lt_trans h' this) h)
  have h2 : ¬ d < recastRepealDate := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h' h)
  unfold instrumentOn
  simp only [h1, h2, ite_false]
  split <;> simp

/-- Recital 40: Denmark is never bound. -/
theorem denmark_never (b : Option Date) (d : Date) : instrumentOn b .denmark d = .none := by
  unfold instrumentOn
  split <;> rfl

/-! ## Assessment of facts (Arts. 4 and 5) -/

/-- Art. 4(4): past persecution or serious harm, or direct threats of it, is a serious
    indication of a well-founded fear or real risk, unless there are good reasons to consider
    that it will not be repeated. -/
def seriousIndication (pastHarm goodReasonsNoRepeat : Bool) : Bool :=
  pastHarm && !goodReasonsNoRepeat

/-- Art. 4(5)(a) to (e): the conditions under which unsupported statements need no
    confirmation. -/
structure BenefitOfDoubt where
  /-- Art. 4(5)(a): genuine effort to substantiate. -/
  genuineEffort : Bool := false
  /-- Art. 4(5)(b): all elements submitted and a satisfactory explanation for missing ones. -/
  allElements : Bool := false
  /-- Art. 4(5)(c): coherent, plausible statements not contradicting available information. -/
  coherent : Bool := false
  /-- Art. 4(5)(d): applied at the earliest possible time. -/
  earliestTime : Bool := false
  /-- Art. 4(5)(d): good reason shown for not applying earlier. -/
  goodReasonForDelay : Bool := false
  /-- Art. 4(5)(e): general credibility established. -/
  credible : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(5): where the Member State puts the duty to substantiate on the applicant
    (`applicantDuty`, Art. 4(1)), unsupported aspects need no confirmation when (a) to (e) are
    all met; where it does not, Art. 4(5) does not restrict the assessment. -/
def BenefitOfDoubt.noConfirmationNeeded (applicantDuty : Bool) (b : BenefitOfDoubt) : Bool :=
  !applicantDuty ||
    (b.genuineEffort && b.allElements && b.coherent && (b.earliestTime || b.goodReasonForDelay) &&
      b.credible)

/-- Art. 4(5)(e): without general credibility the benefit of the doubt is lost. -/
theorem no_credibility_no_benefit (b : BenefitOfDoubt) (h : b.credible = false) :
    b.noConfirmationNeeded true = false := by
  simp [BenefitOfDoubt.noConfirmationNeeded, h]

/-- Art. 5(3): in a subsequent application, a Member State may normally refuse refugee status
    when the risk rests on circumstances the applicant created by his own decision since
    leaving (the option is used: `optionUsed`). Arts. 5(1) and (2): otherwise sur place events
    and activities may found the fear. -/
def surPlaceRefusal (optionUsed subsequentApplication selfCreated : Bool) : Bool :=
  optionUsed && subsequentApplication && selfCreated

/-! ## Actors of persecution and of protection (Arts. 6 and 7) -/

/-- Art. 6(a) to (c): actors of persecution or serious harm. -/
inductive Actor where
  /-- Art. 6(a): the State. -/
  | state
  /-- Art. 6(b): parties or organisations controlling the State or a substantial part of its
      territory. -/
  | controllingParty
  /-- Art. 6(c): non-State actors. -/
  | nonState
  deriving DecidableEq, Repr

/-- Art. 7(2): protection offered by an actor of protection (Art. 7(1)(a) or (b), the latter
    including international organisations and, after C-175/08 Abdulla, a multinational force). -/
structure ProtectionOffer where
  /-- Art. 7(2): reasonable steps, inter alia an effective legal system. -/
  reasonableSteps : Bool
  /-- Art. 7(2): the applicant has access to the protection. -/
  access : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): protection is generally provided (no "non-temporary" requirement, unlike
    Art. 7(2) of Regulation 2024/1347). -/
def ProtectionOffer.provided (o : ProtectionOffer) : Bool := o.reasonableSteps && o.access

/-- Art. 7(1)(a) and (b): the offers of the State and of controlling parties or organisations. -/
structure ProtectionActors where
  /-- Art. 7(1)(a): the State. -/
  state : Option ProtectionOffer := none
  /-- Art. 7(1)(b): controlling parties or organisations, including international ones. -/
  controlling : Option ProtectionOffer := none
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): protection is available in the country of origin. -/
def ProtectionActors.available (p : ProtectionActors) : Bool :=
  (p.state.map ProtectionOffer.provided).getD false ||
    (p.controlling.map ProtectionOffer.provided).getD false

/-- Art. 6(c): a non-State actor counts only if the Art. 6(a) and (b) actors are unable or
    unwilling to protect. -/
def Actor.counts (p : ProtectionActors) : Actor → Bool
  | .state => true
  | .controllingParty => true
  | .nonState => !p.available

/-- Art. 6(c): a non-State actor never counts when protection is available. -/
theorem nonState_not_counts {p : ProtectionActors} (h : p.available = true) :
    Actor.nonState.counts p = false := by
  simp [Actor.counts, h]

/-- Art. 7(2) compared with Art. 7(2) of Regulation 2024/1347: a temporary protection with
    reasonable steps and access is enough under the Directive, not under the Regulation. -/
theorem temporary_protection_differs :
    ProtectionOffer.provided ⟨true, true⟩ = true ∧
      Qualification.ProtectionOffer.effective ⟨true, false, true⟩ = false := ⟨rfl, rfl⟩

/-! ## Internal protection (Art. 8) -/

/-- Art. 8(1) and (2): the facts about a part of the country of origin, assessed at the time of
    the decision with regard to general and personal circumstances. -/
structure IPAFacts where
  /-- Art. 8(1): the Member State uses the option in this case. -/
  ipaApplied : Bool := false
  /-- Art. 8(1): no well-founded fear and no real risk of serious harm there. -/
  noRiskThere : Bool := false
  /-- Art. 8(1): the applicant can reasonably be expected to stay there. -/
  reasonablyStay : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1) and (3): the applicant is not in need of international protection because of an
    internal protection alternative (technical obstacles to return do not matter). -/
def IPAFacts.excludesNeed (f : IPAFacts) : Bool :=
  f.ipaApplied && f.noRiskThere && f.reasonablyStay

/-- Art. 8(1): without the Member State's choice to apply it, there is no internal protection
    alternative (under Art. 8(1) of Regulation 2024/1347 the examination is mandatory where the
    State is not the actor). -/
theorem ipa_optional (f : IPAFacts) (h : f.ipaApplied = false) : f.excludesNeed = false := by
  simp [IPAFacts.excludesNeed, h]

/-! ## Acts of and reasons for persecution (Arts. 9 and 10) -/

/-- Art. 9(1)(a) and (b): the act qualifies as persecution. -/
structure PersecutionFacts where
  /-- Art. 9(1)(a): severe violation of basic human rights, in particular of the
      non-derogable rights of Art. 15(2) ECHR. -/
  severeViolation : Bool := false
  /-- Art. 9(1)(b): an accumulation of measures affecting the person in a similar manner. -/
  severeAccumulation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1): an act of persecution within the meaning of Art. 1(A) Geneva Convention. -/
def PersecutionFacts.isPersecution (p : PersecutionFacts) : Bool :=
  p.severeViolation || p.severeAccumulation

/-- Art. 9(2)(a) to (f): forms acts of persecution can take ("inter alia"). -/
inductive PersecutionForm where
  /-- Art. 9(2)(a): physical or mental violence, including sexual violence. -/
  | violence
  /-- Art. 9(2)(b): discriminatory legal, administrative, police or judicial measures. -/
  | discriminatoryMeasures
  /-- Art. 9(2)(c): disproportionate or discriminatory prosecution or punishment. -/
  | disproportionatePunishment
  /-- Art. 9(2)(d): denial of judicial redress resulting in such punishment. -/
  | denialOfRedress
  /-- Art. 9(2)(e): punishment for refusing military service including Art. 12(2) crimes. -/
  | militaryServiceRefusal
  /-- Art. 9(2)(f): acts of a gender-specific or child-specific nature. -/
  | genderOrChildSpecific
  deriving DecidableEq, Repr

/-- Art. 9(2)(c) with C-199/12 X, Y and Z, operative part 2: criminalisation of homosexual acts
    is not persecution per se; a term of imprisonment actually applied is a disproportionate or
    discriminatory punishment. -/
def criminalisationIsPersecution (imprisonmentActuallyApplied : Bool) : Bool :=
  imprisonmentActuallyApplied

/-- Art. 9(2)(e) with C-472/13 Shepherd: the facts on a refusal of military service. -/
structure MilitaryServiceFacts where
  /-- The service, in that conflict, would include war crimes (also where highly likely). -/
  warCrimesLikely : Bool := false
  /-- The applicant would take part directly or provide indispensable support (all military
      personnel, including logistic or support staff, are covered). -/
  directOrIndispensable : Bool := false
  /-- Refusal is the only means to avoid participation (no conscientious objector procedure
      was available, or it was used). -/
  onlyMeans : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(2)(e) with C-472/13 Shepherd: the form of persecution is engaged. -/
def MilitaryServiceFacts.covered (m : MilitaryServiceFacts) : Bool :=
  m.warCrimesLikely && m.directOrIndispensable && m.onlyMeans

/-- Art. 10(1)(a) to (e): the reasons for persecution. -/
inductive Reason where
  /-- Art. 10(1)(a): race (colour, descent, ethnic group). -/
  | race
  /-- Art. 10(1)(b): religion (theistic, non-theistic, atheistic beliefs, worship, conduct). -/
  | religion
  /-- Art. 10(1)(c): nationality (not only citizenship). -/
  | nationality
  /-- Art. 10(1)(d): membership of a particular social group. -/
  | socialGroup
  /-- Art. 10(1)(e): political opinion, acted upon or not. -/
  | politicalOpinion
  deriving DecidableEq, Repr

/-- Art. 10(1)(d), first and second indents: the two features of a particular social group. -/
structure SocialGroupFacts where
  /-- First indent: innate characteristic, unchangeable common background, or a characteristic
      or belief so fundamental that one should not be forced to renounce it. -/
  sharedCharacteristic : Bool
  /-- Second indent: a distinct identity, the group being perceived as different. -/
  distinctIdentity : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1)(d): both indents ("and"); after C-199/12 X, Y and Z (operative part 1), criminal
    laws specifically targeting homosexuals support the second feature. -/
def SocialGroupFacts.isGroup (g : SocialGroupFacts) : Bool :=
  g.sharedCharacteristic && g.distinctIdentity

/-- Art. 10(2): it is immaterial whether the applicant has the characteristic, provided it is
    attributed to him or her by the actor of persecution. -/
def characteristicEstablished (actual attributed : Bool) : Bool := actual || attributed

/-- Art. 2(c) with C-71/11 Y and Z (operative part 2) and C-199/12 X, Y and Z (operative
    part 3): the authorities cannot expect the applicant to abstain from religious practice or
    to conceal sexual orientation (identity-related conduct) to avoid persecution. -/
def mayExpectAbstention (identityRelated : Bool) : Bool := !identityRelated

/-- Art. 2(c) with C-71/11 and C-199/12: never for identity-related conduct. -/
theorem no_discretion_requirement : mayExpectAbstention true = false := rfl

/-- Art. 9(3) and Art. 2(c): the connection between a reason of Art. 10 and the acts of
    persecution (the Directive, unlike Art. 9(3) of Regulation 2024/1347, does not mention the
    absence of protection against them). -/
structure Nexus where
  /-- Art. 10(1): the reason, if any (established under Art. 10(2)). -/
  reason : Option Reason := none
  /-- Art. 9(3): the acts of persecution are connected with the reason. -/
  linkedToActs : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(3): the nexus holds. -/
def Nexus.holds (n : Nexus) : Bool := n.reason.isSome && n.linkedToActs

/-! ## Serious harm (Art. 15) -/

/-- Art. 15(a) to (c): the kinds of serious harm. -/
inductive SeriousHarm where
  /-- Art. 15(a): death penalty or execution. -/
  | deathPenalty
  /-- Art. 15(b): torture or inhuman or degrading treatment or punishment in the country of
      origin. -/
  | torture
  /-- Art. 15(c): serious and individual threat by reason of indiscriminate violence in an armed
      conflict. -/
  | indiscriminateViolence
  deriving DecidableEq, Repr

/-- Art. 15(c) with C-285/12 Diakité: an internal armed conflict exists when State forces
    confront armed groups or armed groups confront each other; no classification under
    international humanitarian law, nor separate tests of intensity, organisation or duration. -/
def internalArmedConflict (stateVsGroups groupsVsGroups : Bool) : Bool :=
  stateVsGroups || groupsVsGroups

/-- Art. 15(c) with C-465/07 Elgafaji: the facts of the third kind of serious harm. -/
structure ViolenceFacts where
  /-- Art. 15(c): the person is a civilian. -/
  civilian : Bool := true
  /-- Art. 15(c): an international or internal armed conflict (see `internalArmedConflict`). -/
  armedConflict : Bool := false
  /-- Elgafaji, operative part, second indent: the level of indiscriminate violence is so high
      that a civilian would face a real risk solely on account of presence in the region. -/
  exceptionalViolence : Bool := false
  /-- Elgafaji, paragraph 39: indiscriminate violence, at a lower level, combined with factors
      particular to the applicant's circumstances showing a serious and individual threat. -/
  personalFactorsSuffice : Bool := false
  deriving DecidableEq, Repr

/-- Art. 15(c) with C-465/07 Elgafaji: the serious and individual threat is established (no
    evidence of specific targeting is required, operative part, first indent). -/
def ViolenceFacts.individualThreat (v : ViolenceFacts) : Bool :=
  v.exceptionalViolence || v.personalFactorsSuffice

/-- Art. 15(c): all its conditions are met. -/
def ViolenceFacts.qualifies (v : ViolenceFacts) : Bool :=
  v.civilian && v.armedConflict && v.individualThreat

/-- Art. 15(c) with C-465/07 Elgafaji: exceptional indiscriminate violence suffices for a
    civilian in an armed conflict, whatever the personal factors. -/
theorem exceptional_violence_suffices (v : ViolenceFacts) (hc : v.civilian = true)
    (ha : v.armedConflict = true) (he : v.exceptionalViolence = true) : v.qualifies = true := by
  simp [ViolenceFacts.qualifies, ViolenceFacts.individualThreat, hc, ha, he]

/-- Art. 15(c): never without an armed conflict. -/
theorem no_conflict_no_15c (v : ViolenceFacts) (h : v.armedConflict = false) :
    v.qualifies = false := by
  simp [ViolenceFacts.qualifies, h]

/-- Art. 15: the serious harm of which there is a real risk (first point established, in the
    order of the Article). -/
def seriousHarmOf (deathPenalty torture : Bool) (v : ViolenceFacts) : Option SeriousHarm :=
  if deathPenalty then some .deathPenalty
  else if torture then some .torture
  else if v.qualifies then some .indiscriminateViolence
  else none

/-- Art. 15(b) and Arts. 2(e), 3, 18 with C-542/13 M'Bodj: a risk to health from the absence
    of adequate treatment in the country of origin is serious harm only if the person is
    intentionally deprived of health care. -/
def medicalCaseIsSubsidiary (intentionalDeprivation : Bool) : Bool := intentionalDeprivation

/-! ## Exclusion (Arts. 12 and 17) -/

/-- Art. 12(1)(a) with C-31/09 Bolbol and C-364/11 El Kott: position under Art. 1(D) of the
    Geneva Convention. -/
inductive Art1D where
  /-- Not a person who actually availed himself of the assistance of a UN organ or agency other
      than UNHCR (Bolbol: mere eligibility does not count). -/
  | notConcerned
  /-- Actually receiving that assistance: excluded (first sentence). -/
  | receivingAssistance
  /-- The assistance ceased for any reason, including a forced departure beyond the person's
      control (El Kott, operative part 1), the position not being definitely settled: ipso facto
      entitled to the benefits of the Directive (second sentence). -/
  | assistanceCeased
  deriving DecidableEq, Repr

/-- Art. 12(1)(a), first sentence. -/
def Art1D.excludes : Art1D → Bool
  | .receivingAssistance => true
  | _ => false

/-- Art. 12(1)(a), second sentence, with C-364/11 El Kott (operative part 2): automatic refugee
    status. -/
def Art1D.ipsoFacto : Art1D → Bool
  | .assistanceCeased => true
  | _ => false

/-- Art. 12(1)(b), (2) and (3): the other exclusion grounds from refugee status. -/
inductive RefugeeExclusion where
  /-- Art. 12(1)(b): rights and obligations of nationals of the country of residence. -/
  | art1E
  /-- Art. 12(2)(a): crime against peace, war crime or crime against humanity. -/
  | crimeAgainstPeace
  /-- Art. 12(2)(b): serious non-political crime outside the country of refuge before admission,
      that is before the residence permit based on refugee status is issued. -/
  | seriousNonPoliticalCrime
  /-- Art. 12(2)(c): acts contrary to the purposes and principles of the United Nations. -/
  | unPurposes
  deriving DecidableEq, Repr

/-- Art. 12(2) with C-57/09 B and D: the finding of serious reasons on a ground of Art. 12(2). -/
structure ExclusionFinding where
  /-- The ground. -/
  ground : RefugeeExclusion
  /-- B and D, operative part 1 (on points (b) and (c); the model applies it to point (a) too,
      since Art. 12(2) always requires serious reasons for considering that the person
      committed the act): an individual assessment of the specific facts attributed individual
      responsibility (Art. 12(3) covers instigators and participants); membership of a listed
      organisation is not enough by itself. -/
  individualResponsibility : Bool
  deriving DecidableEq, Repr

/-- Art. 12(2) with C-57/09 B and D: a finding excludes when individual responsibility is
    established; neither a present danger nor a proportionality test is required (operative
    parts 2 and 3), so neither is an input. Art. 12(1)(b) needs no such finding. -/
def ExclusionFinding.excludes (e : ExclusionFinding) : Bool :=
  match e.ground with
  | .art1E => true
  | _ => e.individualResponsibility

/-- Art. 3 with C-57/09 B and D (operative part 4): a Member State may grant national asylum to
    a person excluded under Art. 12(2) if it cannot be confused with refugee status. -/
def nationalAsylumOk (riskOfConfusion : Bool) : Bool := !riskOfConfusion

/-- Art. 17(1)(a) to (d) and (2): the mandatory exclusion grounds from subsidiary
    protection. -/
inductive SPExclusion where
  /-- Art. 17(1)(a): crime against peace, war crime or crime against humanity. -/
  | crimeAgainstPeace
  /-- Art. 17(1)(b): a serious crime (no limit to non-political crimes or to the time before
      admission). -/
  | seriousCrime
  /-- Art. 17(1)(c): acts contrary to the purposes and principles of the United Nations. -/
  | unPurposes
  /-- Art. 17(1)(d): danger to the community or the security of the Member State. -/
  | danger
  deriving DecidableEq, Repr

/-- Art. 17(3): the optional exclusion: crimes outside Art. 17(1), punishable by imprisonment
    in the Member State, committed before admission, the person having left solely to avoid
    the sanctions; `used` is the Member State's choice. -/
def optionalSPExclusion (used punishableByImprisonment beforeAdmission leftSolelyToAvoid : Bool) :
    Bool :=
  used && punishableByImprisonment && beforeAdmission && leftSolelyToAvoid

/-! ## The status decision (Arts. 2(c), 2(e), 13 and 18) -/

/-- Arts. 2 to 17: the case as established by the competent authority. -/
structure Case where
  /-- Art. 9(1). -/
  persecution : PersecutionFacts := {}
  /-- Art. 9(3). -/
  nexus : Nexus := {}
  /-- Art. 15: the serious harm of which there is a real risk. -/
  harm : Option SeriousHarm := none
  /-- Art. 6. -/
  actor : Actor := .state
  /-- Art. 7. -/
  protection : ProtectionActors := {}
  /-- Art. 8. -/
  ipa : IPAFacts := {}
  /-- Art. 5(3): refusal of refugee status for a self-created risk (`surPlaceRefusal`). -/
  surPlaceRefused : Bool := false
  /-- Art. 12(1)(a). -/
  art1D : Art1D := .notConcerned
  /-- Art. 12(1)(b), (2) and (3): the findings made. -/
  refugeeExclusions : List ExclusionFinding := []
  /-- Art. 17(1) and (2): the grounds established. -/
  spExclusions : List SPExclusion := []
  /-- Art. 17(3) (`optionalSPExclusion`). -/
  optionalSPExcluded : Bool := false
  deriving Repr

/-- Art. 2(c): the well-founded fear of persecution for a reason, from a relevant actor,
    without internal protection. -/
def Case.fearOfPersecution (c : Case) : Bool :=
  c.persecution.isPersecution && c.nexus.holds && c.actor.counts c.protection &&
    !c.ipa.excludesNeed

/-- Art. 12(1)(b), (2) and (3): excluded on a ground other than Art. 1(D). -/
def Case.otherRefugeeExclusion (c : Case) : Bool := c.refugeeExclusions.any ExclusionFinding.excludes

/-- Art. 2(c) and Art. 12, with C-364/11 El Kott: the person is a refugee. -/
def Case.isRefugee (c : Case) : Bool :=
  !c.art1D.excludes && !c.otherRefugeeExclusion &&
    (c.art1D.ipsoFacto || (c.fearOfPersecution && !c.surPlaceRefused))

/-- Art. 2(e) and Art. 17: the person is eligible for subsidiary protection. -/
def Case.isEligibleForSP (c : Case) : Bool :=
  !c.isRefugee && c.harm.isSome && c.actor.counts c.protection && !c.ipa.excludesNeed &&
    c.spExclusions.isEmpty && !c.optionalSPExcluded

/-- Arts. 13 and 18: the status the Member State "shall grant". -/
inductive Status where
  /-- Art. 13: refugee status. -/
  | refugee
  /-- Art. 18: subsidiary protection status. -/
  | subsidiary
  /-- Neither. -/
  | none
  deriving DecidableEq, Repr

/-- Arts. 13 and 18: the status granted. -/
def Case.status (c : Case) : Status :=
  if c.isRefugee then .refugee else if c.isEligibleForSP then .subsidiary else .none

/-- Art. 2(e): subsidiary protection is only for a person who does not qualify as a refugee, so
    the two cannot both hold. -/
theorem refugee_not_sp (c : Case) (h : c.isRefugee = true) : c.isEligibleForSP = false := by
  simp [Case.isEligibleForSP, h]

/-- Art. 12(2) with C-57/09 B and D: an exclusion with individual responsibility always
    prevails over the fear of persecution. -/
theorem exclusion_prevails (c : Case) (e : ExclusionFinding) (hm : e ∈ c.refugeeExclusions)
    (he : e.excludes = true) : c.isRefugee = false := by
  have : c.otherRefugeeExclusion = true := List.any_eq_true.mpr ⟨e, hm, he⟩
  simp [Case.isRefugee, this]

/-- Art. 12(1)(a) with C-364/11 El Kott: when the assistance has ceased and no other exclusion
    applies, refugee status follows without a separate test of persecution. -/
theorem ipso_facto_refugee (c : Case) (h1 : c.art1D = .assistanceCeased)
    (h2 : c.otherRefugeeExclusion = false) : c.status = .refugee := by
  simp [Case.status, Case.isRefugee, h1, h2, Art1D.excludes, Art1D.ipsoFacto]

/-- Art. 17(1)(d): a danger to the community excludes from subsidiary protection whatever the
    harm. -/
theorem danger_excludes_sp (c : Case) (h : SPExclusion.danger ∈ c.spExclusions) :
    c.isEligibleForSP = false := by
  have : c.spExclusions.isEmpty = false := by
    cases hl : c.spExclusions with
    | nil => rw [hl] at h; cases h
    | cons _ _ => rfl
  simp [Case.isEligibleForSP, this]

/-! ## Cessation (Arts. 11 and 16) -/

/-- Art. 11(1)(a) to (f): the cessation clauses for refugees. -/
inductive CessationClause where
  /-- Art. 11(1)(a): voluntary re-availment of protection. -/
  | reAvailed
  /-- Art. 11(1)(b): voluntary re-acquisition of nationality. -/
  | reAcquired
  /-- Art. 11(1)(c): new nationality and its protection. -/
  | newNationality
  /-- Art. 11(1)(d): voluntary re-establishment. -/
  | reEstablished
  /-- Art. 11(1)(e): the circumstances ceased (national). -/
  | circumstancesCeased
  /-- Art. 11(1)(f): the circumstances ceased (stateless person able to return). -/
  | statelessCanReturn
  deriving DecidableEq, Repr

/-- Art. 11(2): points (e) and (f) rest on a change of circumstances. -/
def CessationClause.changeBased : CessationClause → Bool
  | .circumstancesCeased => true
  | .statelessCanReturn => true
  | _ => false

/-- Art. 11 with C-175/08 Abdulla: the facts relevant to cessation. -/
structure CessationFacts where
  /-- Art. 11(1): the clauses whose facts are established. -/
  clauses : List CessationClause := []
  /-- Art. 11(2): the change is significant and non-temporary. -/
  durableChange : Bool := false
  /-- Abdulla, operative part 1, second indent: an Art. 7(1) actor takes reasonable steps,
      operates an effective legal system, and the person will have access to it. -/
  protectionVerified : Bool := false
  /-- Abdulla, operative parts 1 and 2: another reason to fear persecution remains (assessed with
      the same standard of probability as at the grant). -/
  otherFear : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2) with C-175/08 Abdulla: a clause operates (there is no proviso for
    compelling reasons in the Directive). -/
def CessationFacts.operates (f : CessationFacts) (g : CessationClause) : Bool :=
  !g.changeBased || (f.durableChange && f.protectionVerified && !f.otherFear)

/-- Art. 11: the person has ceased to be a refugee. -/
def CessationFacts.ceased (f : CessationFacts) : Bool := f.clauses.any f.operates

/-- Art. 11(2): a temporary change never ends refugee status under points (e) and (f). -/
theorem temporary_change_no_cessation (f : CessationFacts) (h : f.durableChange = false)
    (hg : ∀ g ∈ f.clauses, g.changeBased = true) : f.ceased = false := by
  unfold CessationFacts.ceased
  rw [List.any_eq_false]
  intro g hm
  simp [CessationFacts.operates, hg g hm, h]

/-- Art. 11 compared with Art. 11(1), second subparagraph, of Regulation 2024/1347: a refugee
    with compelling reasons arising out of previous persecution ceases to be one under the
    Directive (no proviso) but not under the Regulation. -/
theorem compelling_reasons_differ :
    CessationFacts.ceased
        { clauses := [.circumstancesCeased], durableChange := true, protectionVerified := true } =
      true ∧
    Qualification.RefugeeCessationFacts.ceased
        { grounds := [.circumstancesCeased], durableChange := true, compellingReasons := true } =
      false := by decide

/-- Art. 16(1) and (2): cessation of eligibility for subsidiary protection. -/
def spCeased (circumstancesChanged durableChange : Bool) : Bool :=
  circumstancesChanged && durableChange

/-! ## Revocation, ending or refusal to renew (Arts. 14 and 19) -/

/-- Art. 14(1) and Art. 19(1): the mandatory revocation for cessation applies to applications
    filed after the entry into force of the Directive (see the assumptions). -/
def cessationRevocationApplies (filed : Date) : Bool := decide (entryIntoForceDate ≤ filed)

/-- Art. 14: the facts on a refugee after the grant. -/
structure RefugeeRevocationFacts where
  /-- Art. 14(1): ceased under Art. 11 (demonstrated by the Member State, Art. 14(2)). -/
  ceased : Bool := false
  /-- Art. 14(3)(a): should have been or is excluded under Art. 12. -/
  excluded : Bool := false
  /-- Art. 14(3)(b): decisive misrepresentation or omission, including false documents. -/
  misrepresentation : Bool := false
  /-- Art. 14(4)(a): reasonable grounds for regarding him or her as a danger to security. -/
  securityDanger : Bool := false
  /-- Art. 14(4)(b): convicted by final judgment of a particularly serious crime and a danger
      to the community. -/
  seriousCrimeDanger : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(1) and (3): the Member State "shall" revoke, end or refuse to renew. -/
def RefugeeRevocationFacts.mustRevoke (f : RefugeeRevocationFacts) (filed : Date) : Bool :=
  (f.ceased && cessationRevocationApplies filed) || f.excluded || f.misrepresentation

/-- Art. 14(4) and (5): the Member State "may" revoke, end or refuse to renew, or refuse to
    grant where no decision has yet been taken. -/
def RefugeeRevocationFacts.mayRevoke (f : RefugeeRevocationFacts) (filed : Date) : Bool :=
  f.mustRevoke filed || f.securityDanger || f.seriousCrimeDanger

/-- Art. 14(6): persons under Art. 14(4) or (5) keep the rights of Arts. 3, 4, 16, 22, 31, 32 and
    33 of the Geneva Convention while present in the Member State. -/
def geneva14_6Rights : List Nat := [3, 4, 16, 22, 31, 32, 33]

/-- Art. 14(4) and (5): what is mandatory is also allowed. -/
theorem must_imp_may (f : RefugeeRevocationFacts) (d : Date) (h : f.mustRevoke d = true) :
    f.mayRevoke d = true := by
  simp [RefugeeRevocationFacts.mayRevoke, h]

/-- Art. 14(4): a danger to security alone allows, but does not require, revocation. -/
theorem security_only_optional (d : Date) :
    ({ securityDanger := true } : RefugeeRevocationFacts).mustRevoke d = false ∧
      ({ securityDanger := true } : RefugeeRevocationFacts).mayRevoke d = true := by
  simp [RefugeeRevocationFacts.mustRevoke, RefugeeRevocationFacts.mayRevoke]

/-- Art. 19: the facts on a beneficiary of subsidiary protection after the grant. -/
structure SPRevocationFacts where
  /-- Art. 19(1): ceased under Art. 16 (demonstrated by the Member State, Art. 19(4)). -/
  ceased : Bool := false
  /-- Art. 19(2): should have been excluded under Art. 17(3). -/
  optionalGround : Bool := false
  /-- Art. 19(3)(a): should have been or is excluded under Art. 17(1) and (2). -/
  excluded : Bool := false
  /-- Art. 19(3)(b): decisive misrepresentation or omission. -/
  misrepresentation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 19(1) and (3): mandatory revocation. -/
def SPRevocationFacts.mustRevoke (f : SPRevocationFacts) (filed : Date) : Bool :=
  (f.ceased && cessationRevocationApplies filed) || f.excluded || f.misrepresentation

/-- Art. 19(2): optional revocation on the Art. 17(3) ground. -/
def SPRevocationFacts.mayRevoke (f : SPRevocationFacts) (filed : Date) : Bool :=
  f.mustRevoke filed || f.optionalGround

/-! ## Content of international protection (Arts. 20 to 33) -/

/-- Art. 20(6) and (7): benefits may be reduced when the status was obtained on activities
    engaged in for the sole or main purpose of creating the conditions for recognition. -/
def mayReduceBenefits (opportunisticActivities : Bool) : Bool := opportunisticActivities

/-- Art. 20(3) and (4): the listed vulnerable persons are taken into account only after an
    individual evaluation found special needs. -/
def specificSituationConsidered (listedVulnerable foundSpecialNeeds : Bool) : Bool :=
  listedVulnerable && foundSpecialNeeds

/-- Art. 21(2): where international obligations do not prohibit it, a refugee may be refouled if
    there are reasonable grounds to regard him or her as a danger to security, or if convicted
    by final judgment of a particularly serious crime and a danger to the community. -/
def mayRefoule (prohibitedByObligations securityDanger seriousCrimeDanger : Bool) : Bool :=
  !prohibitedByObligations && (securityDanger || seriousCrimeDanger)

/-- Arts. 21(3) and 24(1) with C-373/13 T. (operative part 1): the residence permit of a refugee
    may be revoked for compelling reasons of national security or public order (Art. 24(1)),
    which support for a listed terrorist organisation may be after an individual assessment
    (operative part 2), or where Art. 21(2) applies (Art. 21(3)). -/
def permitRevocable (compellingReasons art21_2Applies : Bool) : Bool :=
  compellingReasons || art21_2Applies

/-- C-373/13 T. (operative part 2): a refugee whose permit was revoked and whose expulsion is
    suspended keeps the benefits of Chapter VII unless an express exception applies. -/
def keepsChapterVII (stillRefugee expulsionSuspended expressException : Bool) : Bool :=
  stillRefugee && expulsionSuspended && !expressException

/-- Art. 2(h): a family member of the beneficiary. -/
inductive FamilyRelation where
  /-- First indent: spouse. -/
  | spouse
  /-- First indent: unmarried partner in a stable relationship. -/
  | unmarriedPartner
  /-- Second indent: minor child of the couple or of the beneficiary. -/
  | minorChild
  /-- Art. 23(5): another close relative (not a family member under Art. 2(h)). -/
  | otherRelative
  deriving DecidableEq, Repr

/-- Art. 2(h): the facts on a relative. -/
structure Relative where
  /-- The relation. -/
  relation : FamilyRelation
  /-- Art. 2(h): the family already existed in the country of origin. -/
  existedInOrigin : Bool := true
  /-- Art. 2(h): present in the same Member State in relation to the application. -/
  presentSameMS : Bool := true
  /-- Art. 2(h), second indent: unmarried and dependent (children). -/
  unmarriedDependent : Bool := true
  /-- Art. 23(5): lived together and was wholly or mainly dependent when leaving. -/
  livedTogetherDependent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(h): whether the relative is a family member; an unmarried partner counts only if the
    Member State treats unmarried couples comparably to married couples in its law on
    aliens. -/
def Relative.isFamilyMember (r : Relative) (unmarriedComparable : Bool) : Bool :=
  r.existedInOrigin && r.presentSameMS &&
    match r.relation with
    | .spouse => true
    | .unmarriedPartner => unmarriedComparable
    | .minorChild => r.unmarriedDependent
    | .otherRelative => false

/-- Art. 23(2) to (5): the relative may claim the benefits of Arts. 24 to 34 (not qualifying
    individually, not excluded under Chapters III and V, no refusal for national security or
    public order, other close relatives if the Member State extends the Article). -/
def Relative.claimsBenefits (r : Relative) (unmarriedComparable extendsTo23_5 excluded
    securityRefusal : Bool) : Bool :=
  !excluded && !securityRefusal &&
    (r.isFamilyMember unmarriedComparable ||
      (extendsTo23_5 && r.relation == .otherRelative && r.livedTogetherDependent))

/-- Art. 23(3): an excluded relative never claims the benefits. -/
theorem excluded_relative_no_benefits (r : Relative) (u e s : Bool) :
    r.claimsBenefits u e true s = false := by
  simp [Relative.claimsBenefits]

/-- The two statuses of Arts. 13 and 18, for the content of protection. -/
inductive Beneficiary where
  /-- A beneficiary of refugee status. -/
  | refugee
  /-- A beneficiary of subsidiary protection status. -/
  | subsidiary
  deriving DecidableEq, Repr

/-- Art. 24(1) and (2): the minimum validity in months of the residence permit (refugees three
    years, subsidiary protection one year); a family member of a refugee may get less than three
    years (Art. 24(1), second subparagraph), so no minimum applies. -/
def minPermitMonths (b : Beneficiary) (familyMemberOfRefugee : Bool := false) : Nat :=
  match b with
  | .refugee => if familyMemberOfRefugee then 0 else 36
  | .subsidiary => 12

/-- Art. 24: a permit valid for `months` complies (renewable unless compelling reasons of
    national security or public order otherwise require). -/
def permitOk (b : Beneficiary) (months : Nat) (familyMemberOfRefugee : Bool := false) : Bool :=
  decide (minPermitMonths b familyMemberOfRefugee ≤ months)

/-- Art. 24 compared with Art. 24(4) of Regulation 2024/1347: the initial minimum durations of
    three years and one year are the same. -/
theorem same_initial_minimum : minPermitMonths .refugee = 36 ∧ minPermitMonths .subsidiary = 12 :=
  ⟨rfl, rfl⟩

/-- Art. 24: the refugee minimum is three times the subsidiary minimum. -/
theorem refugee_permit_longer : minPermitMonths .subsidiary * 3 = minPermitMonths .refugee := rfl

/-- Art. 25(1) and (2): travel documents are due (a refugee: the Geneva Convention document; a
    beneficiary of subsidiary protection: only if unable to obtain a national passport, at
    least for serious humanitarian reasons), unless compelling reasons of national security or
    public order otherwise require. -/
def travelDocumentDue (b : Beneficiary) (compellingReasons unableToGetPassport
    seriousHumanitarianReasons : Bool) : Bool :=
  !compellingReasons &&
    match b with
    | .refugee => true
    | .subsidiary => unableToGetPassport && seriousHumanitarianReasons

/-- Art. 26(1) and (3): employment is authorised immediately after the grant; only for
    subsidiary protection may the labour market situation be taken into account, including a
    prioritisation for a limited period set by national law. -/
def labourMarketTestAllowed : Beneficiary → Bool
  | .refugee => false
  | .subsidiary => true

/-- Art. 26(3), third sentence: a beneficiary of subsidiary protection with an offer under the
    national prioritisation rules gets access to the post. -/
def accessToOfferedPost (offerUnderPrioritisationRules : Bool) : Bool :=
  offerUnderPrioritisationRules

/-- Art. 27(1) and (2): the comparator for access to education: minors as nationals, adults as
    legally resident third country nationals. -/
inductive Comparator where
  /-- Nationals of the Member State. -/
  | nationals
  /-- Third country nationals legally resident. -/
  | legallyResidentTCN
  deriving DecidableEq, Repr

/-- Art. 27(1) and (2). -/
def educationComparator (minor : Bool) : Comparator :=
  if minor then .nationals else .legallyResidentTCN

/-- Art. 31 (accommodation) and Art. 32 (freedom of movement): the comparator is legally resident
    third country nationals. -/
def accommodationComparator : Comparator := .legallyResidentTCN

/-- Art. 28(1) and (2), Art. 29(1) and (2): social assistance and health care as nationals; for
    subsidiary protection the Member State may limit them to core benefits (recital 34: at least
    minimum income support, assistance in illness, pregnancy and parental assistance, as granted
    to nationals). -/
def mayLimitToCoreBenefits : Beneficiary → Bool
  | .refugee => false
  | .subsidiary => true

/-- Recital 34: the core benefits floor. -/
inductive CoreBenefit where
  /-- Minimum income support. -/
  | minimumIncome
  /-- Assistance in case of illness. -/
  | illness
  /-- Assistance in case of pregnancy. -/
  | pregnancy
  /-- Parental assistance. -/
  | parental
  deriving DecidableEq, Repr

/-- Art. 28(2) with recital 34: a limited package covers at least the core benefits granted to
    nationals. -/
def coreBenefitsOk (granted grantedToNationals : List CoreBenefit) : Bool :=
  grantedToNationals.all (· ∈ granted)

/-- Art. 33(1) and (2): integration programmes are due for refugees, and for subsidiary
    protection where the Member State considers it appropriate. -/
def integrationDue (b : Beneficiary) (consideredAppropriate : Bool) : Bool :=
  match b with
  | .refugee => true
  | .subsidiary => consideredAppropriate

/-- Art. 30(3)(a) to (d): the placements allowed for an unaccompanied minor. -/
inductive Placement where
  /-- Art. 30(3)(a): with adult relatives. -/
  | adultRelatives
  /-- Art. 30(3)(b): with a foster family. -/
  | fosterFamily
  /-- Art. 30(3)(c): in centres specialised in accommodation for minors. -/
  | specialisedCentre
  /-- Art. 30(3)(d): in other accommodation suitable for minors. -/
  | otherSuitable
  /-- Not among the placements of Art. 30(3). -/
  | unsuitable
  deriving DecidableEq, Repr

/-- Art. 30(3): the placement is allowed. -/
def Placement.allowed : Placement → Bool
  | .unsuitable => false
  | _ => true

/-- Art. 2(i): an unaccompanied minor is below 18 and not effectively in the care of a
    responsible adult (including one left unaccompanied after entry). -/
def isUnaccompaniedMinor (age : Nat) (inCareOfResponsibleAdult : Bool) : Bool :=
  decide (age < 18) && !inCareOfResponsibleAdult

end EuLaw.Migration.QualificationDirective2004
