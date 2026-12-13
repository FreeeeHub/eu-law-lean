import EuLawLean.Time.Reg1182_71

/-!
# Council Directive 2003/86/EC: the right to family reunification

Source: Council Directive 2003/86/EC of 22 September 2003 on the right to family reunification,
OJ L 251, 3.10.2003, p. 12, ELI <http://data.europa.eu/eli/dir/2003/86/oj>, retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32003L0086>). Legal basis: Art. 63(3)(a)
EC (now Art. 79(2)(a) TFEU).

## Status on 11 December 2026

* In force, never amended. CELLAR lists only the consolidation 02003L0086-20031003 (the original
  text, which CELLAR does not serve) and five corrigenda (32003L0086R(01) to R(05)). The only
  proposal linked to the Directive in CELLAR, COM(2007) 637 (EU Blue Card), led to Directive
  2009/50/EC; no amending proposal was pending on 11 December 2026.
* Other acts lay down special rules for particular sponsors (for example the family members of
  EU Blue Card holders, Art. 17 of Directive (EU) 2021/1883); not modelled.
* Denmark and Ireland do not take part (recitals 17 and 18); the United Kingdom did not either.

## Provisions modelled

* Art. 2: definitions (sponsor, refugee, family reunification whatever the date the family
  relationship arose, unaccompanied minor).
* Art. 3: scope. A sponsor holding a residence permit valid for one year or more with
  reasonable prospects of permanent residence (Art. 3(1)); excluded: asylum applicants,
  temporary and subsidiary protection (Art. 3(2)); family members of a Union citizen (Art. 3(3)).
* Art. 4: the core family (Art. 4(1)(a) to (d)), the age of majority and the marriage condition,
  the over-12 integration condition (Art. 4(1), last subparagraph), the optional family members
  (Art. 4(2) and (3)), polygamy (Art. 4(4)), the minimum age of the spouses, at most 21
  (Art. 4(5)), and the under-15 application rule (Art. 4(6)).
* Art. 5: application from outside the territory unless the Member State accepts otherwise
  (Art. 5(3)); written decision within nine months, extendable without a fixed limit in
  exceptional cases (Art. 5(4)); documentary evidence (Art. 5(2), in part).
* Art. 6: public policy, public security and public health (Art. 6(1), (2)); no refusal of
  renewal on the sole ground of illness or disability arising after issue (Art. 6(3)).
* Art. 7: accommodation, sickness insurance, stable and regular resources (Art. 7(1)), with the
  reading of Chakroun; integration measures for refugees only after the grant (Art. 7(2)).
* Art. 8: waiting period of at most two years of lawful residence, or, by derogation, at most
  three years between the application and the issue of the permit where the legislation in force
  on the date of adoption takes reception capacity into account.
* Arts. 9 to 12: refugees. Art. 9(2) option, Art. 10 (no over-12 condition, other dependants,
  unaccompanied minors), Art. 11(2) (other evidence), Art. 12 (no Art. 7 evidence for the
  Art. 4(1) family, unless special links with a third country or an application later than three
  months after the grant of refugee status; no waiting period).
* Art. 13: entry once the application is accepted, first permit of at least one year.
* Art. 14: labour-market test of at most 12 months (Art. 14(2)), restriction for Art. 4(2)
  relatives (Art. 14(3)).
* Art. 15: autonomous residence permit at the latest after five years.
* Art. 16: refusal and withdrawal grounds, family contributions on renewal (Art. 16(1)(a)), end
  of the sponsor's residence (Art. 16(3)).
* Art. 1: purpose (third-country national sponsors residing lawfully).
* Art. 17: individual examination weighing the three factors, a condition of every adverse
  decision (see the case law).
* Art. 18: legal challenge against the four adverse decisions (procedure left to national law).
* Arts. 19 to 21: first report by 3 October 2007, transposition by 3 October 2005, entry into
  force on the day of publication (3 October 2003).

Not modelled: the content of the
"grounds other than family reunification" of Art. 4(6); Art. 13(3) (sponsor's permit expiry,
"in principle" only).

## Case law

* European Parliament v Council, C-540/03 (Grand Chamber, 27 June 2006): action for annulment
  of the last subparagraph of Art. 4(1), Art. 4(6) and Art. 8 dismissed. Para. 97: Art. 8 allows
  a maximum of two years' lawful residence, or a waiting period of no more than three years
  between the application and the issue of the permit. Paras. 99 and 100: a waiting period
  cannot be imposed without taking account, in specific cases, of all the relevant factors
  (Art. 17); reception capacity does not authorise a quota system. Para. 88: under Art. 4(6) the
  Member State must still examine an over-15 application in the interests of the child.
* Chakroun, C-578/08 (4 March 2010): Art. 7(1)(c) is to be interpreted strictly (para. 43); a
  Member State may indicate a reference amount but not impose a minimum income below which all
  reunifications are refused irrespective of an actual examination (para. 48); and it may not
  distinguish, in applying the income requirement, according to whether the family relationship
  arose before or after the sponsor's entry (operative part, point 2; Art. 2(d)).

## Assumptions

* Ages are in whole years at the date of the application; Art. 4(5) is also checked on that date
  (the Directive refers to the time the spouse joins).
* "Aged over 12 years" (Art. 4(1)) is read as having reached the age of 12 in whole years; the
  stricter reading (13 or more) would only change the boundary case.
* "Existing legislation on the date of implementation" (Art. 4(1) and 4(6)) is read as a rule in
  force on 3 October 2005, the transposition date of Art. 20.
* Art. 8, second paragraph, replaces the first paragraph for the Member State that uses it (it
  is "by way of derogation"): such a State does not add the two years of residence on top.
* The optional grounds of refusal of Arts. 6, 7 and 16 are taken to be used by the Member State
  when its law requires the condition; the model gives the outcome under that national law.
* The individual examination of resources (Chakroun) is a factual input.
* Art. 12(1) exempts from Art. 7 only the family members "referred to in Article 4(1)". Read
  literally, the parents of an unaccompanied minor refugee (Art. 10(3)(a)) and other dependants
  (Art. 10(2)) may still be required to meet Art. 7(1); the model follows the text.
* Amounts are monthly, in cents. Time limits are counted under Regulation 1182/71.
-/

namespace EuLaw.Migration.FamilyReunification

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 8, 19 to 21) -/

/-- Date of adoption, 22 September 2003 (reference date of Art. 8, second paragraph). -/
def adoptionDate : Date := ⟨2003, 9, 22⟩

/-- Art. 21: entry into force on the day of publication, OJ L 251 of 3 October 2003. -/
def entryIntoForce : Date := ⟨2003, 10, 3⟩

/-- Art. 20: transposition by 3 October 2005; also read as the "date of implementation" of
    Art. 4(1), last subparagraph, and Art. 4(6) (see Assumptions). -/
def transpositionDeadline : Date := ⟨2005, 10, 3⟩

/-- Art. 19: first Commission report not later than 3 October 2007. -/
def firstReportDate : Date := ⟨2007, 10, 3⟩

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 3(2): the protection status of the sponsor. -/
inductive Protection where
  /-- No international protection: an ordinary permit holder. -/
  | none
  /-- Art. 2(b): a recognised refugee under the Geneva Convention (Chapter V). -/
  | refugee
  /-- Art. 3(2)(a): applicant for refugee status without a final decision. -/
  | refugeeApplicant
  /-- Art. 3(2)(b): temporary protection, granted or applied for. -/
  | temporaryProtection
  /-- Art. 3(2)(c): a subsidiary form of protection, granted or applied for. -/
  | subsidiaryProtection
  deriving DecidableEq, Repr

/-- The sponsor (Art. 2(c)). -/
structure Sponsor where
  /-- Art. 2(a), 3(3): a Union citizen is not a sponsor; his family falls under Dir 2004/38. -/
  unionCitizen : Bool := false
  /-- Art. 3(1): period of validity of the residence permit, in months. -/
  permitValidityMonths : Nat := 12
  /-- Art. 3(1): reasonable prospects of obtaining the right of permanent residence. -/
  prospectsOfPermanentResidence : Bool := true
  /-- Art. 3(2). -/
  protection : Protection := .none
  /-- Art. 9: date on which refugee status was granted (relevant only for refugees). -/
  refugeeGrant : Date := ⟨2025, 1, 1⟩
  /-- Art. 10(3): the refugee is an unaccompanied minor (Art. 2(f)). -/
  unaccompaniedMinor : Bool := false
  /-- Art. 10(3)(b): the refugee has relatives in the direct ascending line who can be traced. -/
  ascendantsTraceable : Bool := true
  /-- Art. 4(4): the sponsor already has a spouse living with him in the territory. -/
  spouseAlreadyResident : Bool := false
  /-- Art. 4(5): age of the sponsor in whole years. -/
  age : Nat := 30
  deriving DecidableEq, Repr

/-- Art. 3(2)(a) to (c): the statuses excluded from the Directive. -/
def Protection.excluded : Protection → Bool
  | .refugeeApplicant | .temporaryProtection | .subsidiaryProtection => true
  | .none | .refugee => false

/-- Art. 3(1) to (3): the Directive applies to this sponsor. -/
def inScope (s : Sponsor) : Bool :=
  !s.unionCitizen && s.permitValidityMonths ≥ 12 && s.prospectsOfPermanentResidence &&
    !s.protection.excluded

/-! ## National law: the options of the Directive -/

/-- The national transposition, with the options the Directive leaves to Member States.
    `Option Date` fields give the date since which a national rule has been in force. -/
structure NationalLaw where
  /-- Art. 4(1), second subparagraph: age of majority set by national law. -/
  ageOfMajority : Nat := 18
  /-- Art. 4(1)(c), (d), second sentences: children in shared custody, with agreement. -/
  admitsSharedCustody : Bool := false
  /-- Art. 4(2)(a): dependent first-degree ascendants. -/
  admitsAscendants : Bool := false
  /-- Art. 4(2)(b): adult unmarried children unable to provide for themselves for health reasons. -/
  admitsAdultChildren : Bool := false
  /-- Art. 4(3): unmarried and registered partners and their children. -/
  admitsPartners : Bool := false
  /-- Art. 4(4), second subparagraph: limits the children of a further spouse and the sponsor. -/
  limitsFurtherSpouseChildren : Bool := false
  /-- Art. 4(1), last subparagraph: integration condition for children over 12 arriving
      independently, in force since the given date. -/
  over12Integration : Option Date := none
  /-- Art. 4(6): applications for minor children to be submitted before 15, since the date. -/
  under15Rule : Option Date := none
  /-- Art. 4(5): minimum age of the sponsor and the spouse (0: none). -/
  minSpouseAge : Nat := 0
  /-- Art. 5(3), second subparagraph: accepts applications made in the territory. -/
  acceptsInlandApplications : Bool := false
  /-- Art. 5(4): national time limit for the decision, in months. -/
  decisionMonths : Nat := 9
  /-- Art. 7(1)(a). -/
  requiresAccommodation : Bool := false
  /-- Art. 7(1)(b). -/
  requiresInsurance : Bool := false
  /-- Art. 7(1)(c). -/
  requiresResources : Bool := false
  /-- Art. 7(1)(c): reference amount, monthly, in cents. -/
  referenceIncome : Nat := 0
  /-- Art. 7(1)(c): the reference amount is an absolute floor, without individual examination
      (precluded, Chakroun, C-578/08, para. 48). -/
  absoluteIncomeFloor : Bool := false
  /-- Art. 7(1)(c) with Art. 2(d): a higher requirement where the family was formed after entry
      (precluded, Chakroun, C-578/08, operative part, point 2). -/
  distinguishesFormation : Bool := false
  /-- Art. 7(2), second subparagraph: integration measures applied to refugees before the grant
      of family reunification (precluded). -/
  refugeeIntegrationBeforeGrant : Bool := false
  /-- Art. 8, first paragraph: months of lawful residence required of the sponsor. -/
  waitingMonths : Nat := 0
  /-- Art. 8, second paragraph: months between the application and the issue of the permit. -/
  receptionWaitingMonths : Nat := 0
  /-- Art. 8, second paragraph: legislation taking reception capacity into account, in force
      since the given date. -/
  receptionCapacitySince : Option Date := none
  /-- Art. 9(2): Chapter V confined to family relationships predating entry. -/
  confinesRefugeeChapter : Bool := false
  /-- Art. 10(2): other family members dependent on the refugee. -/
  admitsOtherRefugeeDependants : Bool := false
  /-- Art. 10(3)(b): guardian or other family member of an unaccompanied minor refugee. -/
  admitsGuardianOfMinorRefugee : Bool := false
  /-- Art. 12(1), second subparagraph: requires Art. 7 evidence where reunification is possible
      in a third country with special links. -/
  usesThirdCountryLinks : Bool := false
  /-- Art. 13(2): duration of the first residence permit, in months. -/
  firstPermitMonths : Nat := 12
  /-- Art. 14(2): labour-market test period, in months. -/
  labourMarketTestMonths : Nat := 0
  /-- Art. 15(1): years of residence, in months, after which the autonomous permit is due. -/
  autonomousPermitMonths : Nat := 60
  /-- Art. 15(1), second subparagraph: autonomous permit of the spouse or partner limited to a
      breakdown of the relationship. -/
  autonomousOnlyOnBreakdown : Bool := false
  /-- Art. 17, C-540/03 paras. 99 and 100: each application is examined individually. -/
  individualAssessment : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(1), last subparagraph, and Art. 4(6): a national derogation is allowed only if it was
    already in the legislation on the date of implementation (or if there is none). -/
def existedOnImplementation : Option Date → Bool
  | none => true
  | some d => decide (d ≤ transpositionDeadline)

/-- Art. 8, second paragraph: the legislation in force on the date of adoption took reception
    capacity into account. -/
def NationalLaw.derogationApplies (law : NationalLaw) : Bool :=
  match law.receptionCapacitySince with
  | none => false
  | some d => decide (d ≤ adoptionDate)

/-- Art. 8: total waiting period imposed, in months (one of the two paragraphs is used). -/
def NationalLaw.waitingPeriod (law : NationalLaw) : Nat :=
  law.waitingMonths + law.receptionWaitingMonths

/-- Art. 8: either at most two years of lawful residence (first paragraph), or, where the
    derogation applies, at most three years between application and permit (second paragraph),
    used instead of the first (see Assumptions). -/
def NationalLaw.waitingCompliant (law : NationalLaw) : Bool :=
  (law.receptionWaitingMonths == 0 && law.waitingMonths ≤ 24) ||
    (law.derogationApplies && law.waitingMonths == 0 && law.receptionWaitingMonths ≤ 36)

/-- Whether the national law stays within the limits of the Directive: Art. 4(1) last
    subparagraph and 4(6) (standstill), Art. 4(5) (at most 21), Art. 5(4) (nine months),
    Art. 7(1)(c) as read in Chakroun, Art. 7(2), Art. 8, Art. 13(2) (one year), Art. 14(2)
    (12 months), Art. 15(1) (five years), Art. 17 (individual examination, C-540/03). -/
def NationalLaw.compliant (law : NationalLaw) : Bool :=
  law.minSpouseAge ≤ 21 && law.waitingCompliant &&
    existedOnImplementation law.over12Integration &&
    existedOnImplementation law.under15Rule &&
    law.decisionMonths ≤ 9 && !law.absoluteIncomeFloor && !law.distinguishesFormation &&
    !law.refugeeIntegrationBeforeGrant && law.firstPermitMonths ≥ 12 &&
    law.labourMarketTestMonths ≤ 12 && law.autonomousPermitMonths ≤ 60 &&
    law.individualAssessment

/-! ## Family members (Arts. 4 and 10) -/

/-- Arts. 4 and 10: the relation of the applicant to the sponsor. -/
inductive Relation where
  /-- Art. 4(1)(a): the spouse (a further spouse if `spouseAlreadyResident`, Art. 4(4)). -/
  | spouse
  /-- Art. 4(1)(b): a child of the sponsor and the spouse, adopted children included. -/
  | childOfBoth
  /-- Art. 4(1)(c): a child of the sponsor only. -/
  | childOfSponsor
  /-- Art. 4(1)(d): a child of the spouse only. -/
  | childOfSpouse
  /-- Art. 4(4), second subparagraph: a child of a further spouse and the sponsor. -/
  | childOfFurtherSpouse
  /-- Art. 4(2)(a): a first-degree relative in the ascending line of the sponsor or spouse. -/
  | ascendant
  /-- Art. 4(2)(b): an adult child of the sponsor or spouse. -/
  | adultChild
  /-- Art. 4(3): an unmarried partner in a duly attested stable long-term relationship, or a
      registered partner. -/
  | partner
  /-- Art. 4(3): a child of the partner. -/
  | childOfPartner
  /-- Art. 10(3)(b): the legal guardian of an unaccompanied minor refugee. -/
  | guardian
  /-- Any other relative (Art. 10(2) for refugees). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(1)(c), (d): custody of the child. -/
inductive Custody where
  | sole
  | shared
  | none
  deriving DecidableEq, Repr

/-- The family member applying (facts relevant to Arts. 4, 9 and 10). -/
structure Member where
  relation : Relation
  /-- Age in whole years at the date of the application. -/
  age : Nat := 8
  /-- Art. 4(1), second subparagraph, Art. 4(2)(b), 4(3): married. -/
  married : Bool := false
  /-- Art. 4(1)(c), (d). -/
  custody : Custody := .sole
  /-- Art. 4(1)(c), (d): the other person sharing custody has agreed. -/
  otherCustodianAgrees : Bool := false
  /-- Art. 4(1)(c), (d), 4(2)(a), 10(2): dependent on the sponsor or spouse. -/
  dependent : Bool := true
  /-- Art. 4(2)(a): enjoys proper family support in the country of origin. -/
  properFamilySupport : Bool := false
  /-- Art. 4(2)(b), 4(3): objectively unable to provide for own needs on account of health. -/
  unableForHealth : Bool := false
  /-- Art. 4(3), Art. 5(2): the stable long-term relationship is duly attested. -/
  relationshipAttested : Bool := true
  /-- Art. 4(1), last subparagraph: the child arrives independently of the rest of the family. -/
  arrivesIndependently : Bool := false
  /-- Art. 4(1), last subparagraph: meets the national integration condition. -/
  meetsIntegrationCondition : Bool := true
  /-- Art. 9(2), Art. 2(d): the family relationship predates the sponsor's entry. -/
  relationshipPredatesEntry : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(1)(b) to (d) and 4(4): the minor children of the core family. -/
def Relation.isChild : Relation → Bool
  | .childOfBoth | .childOfSponsor | .childOfSpouse | .childOfFurtherSpouse => true
  | _ => false

/-- Art. 4(1): the core family (spouse and minor children), to which Art. 12(1) refers. -/
def Relation.isCore (r : Relation) : Bool := r == .spouse || r.isChild

/-- Art. 4(1), second subparagraph: below the national age of majority and not married. -/
def isMinor (law : NationalLaw) (m : Member) : Bool :=
  m.age < law.ageOfMajority && !m.married

/-- Art. 4(1)(c), (d): sole custody and dependency, or shared custody with agreement where the
    Member State allows it. -/
def custodyOk (law : NationalLaw) (m : Member) : Bool :=
  match m.custody with
  | .sole => m.dependent
  | .shared => law.admitsSharedCustody && m.otherCustodianAgrees && m.dependent
  | .none => false

/-- Art. 4(2)(b), 4(3): adult, unmarried and unable to provide for own needs for health
    reasons. -/
def adultInNeed (law : NationalLaw) (m : Member) : Bool :=
  m.age ≥ law.ageOfMajority && !m.married && m.unableForHealth

/-- Art. 9(1), (2): Chapter V (refugees) applies to this family member. -/
def refugeeChapter (law : NationalLaw) (s : Sponsor) (m : Member) : Bool :=
  s.protection == .refugee && (!law.confinesRefugeeChapter || m.relationshipPredatesEntry)

/-- Arts. 4 and 10: the applicant is a family member whose entry the Member State authorises
    under its law (before the age rules of Art. 4(1), last subparagraph, 4(5) and 4(6)). -/
def familyMember (law : NationalLaw) (s : Sponsor) (m : Member) : Bool :=
  let ref := refugeeChapter law s m
  match m.relation with
  | .spouse => !s.spouseAlreadyResident
  | .childOfBoth => isMinor law m
  | .childOfSponsor | .childOfSpouse => isMinor law m && custodyOk law m
  | .childOfFurtherSpouse =>
      isMinor law m && custodyOk law m && !law.limitsFurtherSpouseChildren
  | .ascendant =>
      (ref && s.unaccompaniedMinor) ||
        (law.admitsAscendants && m.dependent && !m.properFamilySupport) ||
        (ref && law.admitsOtherRefugeeDependants && m.dependent)
  | .adultChild =>
      (law.admitsAdultChildren && adultInNeed law m) ||
        (ref && law.admitsOtherRefugeeDependants && m.dependent)
  | .partner => law.admitsPartners && m.relationshipAttested
  | .childOfPartner =>
      law.admitsPartners && (isMinor law m || adultInNeed law m)
  | .guardian | .other =>
      (ref && law.admitsOtherRefugeeDependants && m.dependent) ||
        (ref && s.unaccompaniedMinor && !s.ascendantsTraceable &&
          law.admitsGuardianOfMinorRefugee)

/-- Art. 4(6): the Member State requires applications for minor children before 15 and the
    child was 15 or older: entry on grounds other than family reunification. -/
def over15 (law : NationalLaw) (m : Member) : Bool :=
  law.under15Rule.isSome && m.relation.isChild && m.age ≥ 15

/-- Art. 4(1), last subparagraph, not for children of refugees (Art. 10(1)): a child aged over
    12 arriving independently who fails the national integration condition. -/
def failsOver12 (law : NationalLaw) (s : Sponsor) (m : Member) : Bool :=
  law.over12Integration.isSome && m.relation.isChild && !refugeeChapter law s m &&
    m.age ≥ 12 && m.arrivesIndependently && !m.meetsIntegrationCondition

/-- Art. 4(5): the sponsor or the spouse is below the national minimum age. -/
def belowMinimumAge (law : NationalLaw) (s : Sponsor) (m : Member) : Bool :=
  m.relation == .spouse && (s.age < law.minSpouseAge || m.age < law.minSpouseAge)

/-! ## Application and conditions (Arts. 5 to 8, 11, 12, 16) -/

/-- The facts of an application (Arts. 5 to 8, 11, 12 and 16). -/
structure Application where
  /-- Art. 5(4): date on which the application was lodged. -/
  lodged : Date
  /-- Art. 5(3): the family member is already in the territory. -/
  inTerritory : Bool := false
  /-- Art. 5(2): documentary evidence of the family relationship. -/
  documentaryEvidence : Bool := true
  /-- Art. 11(2): other evidence of the relationship (assessed under national law). -/
  otherEvidence : Bool := false
  /-- Art. 8, first paragraph: months of lawful residence of the sponsor. -/
  sponsorResidenceMonths : Nat := 24
  /-- Art. 7(1)(a). -/
  hasAccommodation : Bool := true
  /-- Art. 7(1)(b). -/
  hasInsurance : Bool := true
  /-- Art. 7(1)(c): stable and regular monthly resources, in cents. -/
  monthlyIncome : Nat := 0
  /-- Art. 7(1)(c), Chakroun para. 48: the individual examination finds the resources
      sufficient although below the reference amount. -/
  individuallySufficient : Bool := false
  /-- Art. 12(1), second subparagraph: reunification possible in a third country with which
      the sponsor or the family member has special links. -/
  thirdCountryLinks : Bool := false
  /-- Art. 6(1): threat to public policy, public security or public health. -/
  publicPolicyThreat : Bool := false
  /-- Art. 16(1)(b): no real marital or family relationship. -/
  noRealRelationship : Bool := false
  /-- Art. 16(1)(c): the sponsor or the unmarried partner is married to, or in a stable
      relationship with, another person. -/
  otherRelationship : Bool := false
  /-- Art. 16(2)(a): false information or documents, fraud or other unlawful means. -/
  fraud : Bool := false
  /-- Art. 16(2)(b): marriage, partnership or adoption of convenience. -/
  convenience : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1), third subparagraph: the application was lodged within three months after the
    grant of refugee status (period under Reg 1182/71). -/
def withinThreeMonths (hol : List Date) (s : Sponsor) (a : Application) : Bool :=
  decide (a.lodged.toDays ≤ periodEnd hol s.refugeeGrant (.months 3))

/-- Arts. 7(1) and 12(1): the Member State may require evidence of the Art. 7(1) conditions.
    For a refugee's Art. 4(1) family it may not, unless there are special links with a third
    country (second subparagraph) or the application is late (third subparagraph). -/
def art7Applies (hol : List Date) (law : NationalLaw) (s : Sponsor) (m : Member)
    (a : Application) : Bool :=
  !(refugeeChapter law s m && m.relation.isCore) ||
    (law.usesThirdCountryLinks && a.thirdCountryLinks) || !withinThreeMonths hol s a

/-- Art. 7(1)(c) as read in Chakroun (C-578/08, para. 48): the reference amount is met, or the
    individual examination finds the resources sufficient (unless the law has an absolute
    floor, which the Directive precludes). -/
def resourcesOk (law : NationalLaw) (a : Application) : Bool :=
  a.monthlyIncome ≥ law.referenceIncome || (!law.absoluteIncomeFloor && a.individuallySufficient)

/-- Art. 8, first paragraph, and Art. 12(2): the sponsor has resided long enough (no waiting
    period for refugees). -/
def waitingSatisfied (law : NationalLaw) (s : Sponsor) (m : Member) (a : Application) : Bool :=
  refugeeChapter law s m || a.sponsorResidenceMonths ≥ law.waitingMonths

/-- Arts. 5(2) and 11(2): the relationship is proven. For refugees other evidence suffices and
    the lack of documents alone is no ground for rejection. -/
def evidenceOk (law : NationalLaw) (s : Sponsor) (m : Member) (a : Application) : Bool :=
  a.documentaryEvidence || (refugeeChapter law s m && a.otherEvidence)

/-- Grounds of refusal (Arts. 4 to 8 and 16). -/
inductive Ground where
  /-- Art. 4(5). -/
  | minimumAge
  /-- Art. 4(1), last subparagraph. -/
  | integrationCondition
  /-- Art. 5(3). -/
  | lodgedInTerritory
  /-- Arts. 5(2), 11(2). -/
  | noEvidence
  /-- Art. 8 and C-540/03 para. 97. -/
  | waitingPeriod
  /-- Art. 7(1)(a). -/
  | accommodation
  /-- Art. 7(1)(b). -/
  | insurance
  /-- Art. 7(1)(c). -/
  | resources
  /-- Art. 6(1). -/
  | publicPolicy
  /-- Art. 16(1)(b). -/
  | noRealRelationship
  /-- Art. 16(1)(c). -/
  | otherRelationship
  /-- Art. 16(2)(a). -/
  | fraud
  /-- Art. 16(2)(b). -/
  | convenience
  deriving DecidableEq, Repr

/-- The outcome of an application (Arts. 3, 4, 5(4) and 13(1)). -/
inductive Outcome where
  /-- Art. 3: the Directive does not apply. -/
  | outOfScope
  /-- Arts. 4 and 10: not a family member admitted under the Directive and national law. -/
  | notFamilyMember
  /-- Art. 4(6): entry and residence to be authorised on grounds other than family
      reunification (and examined in the child's interest, C-540/03 para. 88). -/
  | otherGrounds
  /-- Arts. 4 to 8 and 16: rejected, with reasons (Art. 5(4), third subparagraph). -/
  | refused (g : Ground)
  /-- Art. 13(1): accepted; entry is authorised. -/
  | authorised
  deriving DecidableEq, Repr

/-- The conditions checked, in order, with the ground of refusal when a check fails (`true`
    means the condition is not met): Arts. 4(5), 4(1) last subparagraph, 5(3), 5(2) and 11(2),
    8 and 12(2), 7(1) and 12(1), 6(1), 16(1)(b), (c) and 16(2)(a), (b). -/
def failures (hol : List Date) (law : NationalLaw) (s : Sponsor) (m : Member) (a : Application) :
    List (Bool × Ground) :=
  [ (belowMinimumAge law s m, .minimumAge),
    (failsOver12 law s m, .integrationCondition),
    (a.inTerritory && !law.acceptsInlandApplications, .lodgedInTerritory),
    (!evidenceOk law s m a, .noEvidence),
    (!waitingSatisfied law s m a, .waitingPeriod),
    (art7Applies hol law s m a && law.requiresAccommodation && !a.hasAccommodation,
      .accommodation),
    (art7Applies hol law s m a && law.requiresInsurance && !a.hasInsurance, .insurance),
    (art7Applies hol law s m a && law.requiresResources && !resourcesOk law a, .resources),
    (a.publicPolicyThreat, .publicPolicy),
    (a.noRealRelationship, .noRealRelationship),
    (a.otherRelationship, .otherRelationship),
    (a.fraud, .fraud),
    (a.convenience, .convenience) ]

/-- Helper: the first failed check of a list (Art. 5(4): reasons are given). -/
def firstFailure : List (Bool × Ground) → Option Ground
  | [] => none
  | (b, g) :: l => if b then some g else firstFailure l

/-- Helper: the first failed check is one of the failed checks (Art. 5(4)). -/
theorem mem_of_firstFailure {l : List (Bool × Ground)} {g : Ground}
    (h : firstFailure l = some g) : (true, g) ∈ l := by
  induction l with
  | nil => simp [firstFailure] at h
  | cons x l ih =>
    obtain ⟨b, g'⟩ := x
    cases b with
    | true =>
      simp only [firstFailure, ite_true, Option.some.injEq] at h
      subst h; exact List.mem_cons_self
    | false =>
      simp only [firstFailure, Bool.false_eq_true, ite_false] at h
      exact List.mem_cons_of_mem _ (ih h)

/-- The decision on an application under the Directive and the national law: Art. 3 (scope),
    Arts. 4 and 10 (family members), Art. 4(6) (over 15), then the checks of `failures`;
    otherwise entry is authorised (Art. 13(1)). -/
def assess (hol : List Date) (law : NationalLaw) (s : Sponsor) (m : Member) (a : Application) :
    Outcome :=
  if !inScope s then .outOfScope
  else if !familyMember law s m then .notFamilyMember
  else if over15 law m then .otherGrounds
  else match firstFailure (failures hol law s m a) with
    | some g => .refused g
    | none => .authorised

/-- Art. 5(4): last day for the written decision, nine months after the application (Reg
    1182/71). -/
def decisionDeadline (hol : List Date) (lodged : Date) : Nat :=
  periodEnd hol lodged (.months 9)

/-- Art. 5(4): the decision is in time if notified by the deadline, or if the deadline was
    extended in exceptional circumstances linked to complexity (no limit is set). -/
def decisionInTime (hol : List Date) (lodged notified : Date) (extended : Bool) : Bool :=
  extended || decide (notified.toDays ≤ decisionDeadline hol lodged)

/-- Art. 8, second paragraph: earliest day of issue of the residence permit where the
    derogation is used (no waiting period for refugees, Art. 12(2)). -/
def permitNotBefore (law : NationalLaw) (s : Sponsor) (m : Member) (a : Application) : Nat :=
  if refugeeChapter law s m then a.lodged.toDays
  else (Period.months law.receptionWaitingMonths).lastDay a.lodged

/-! ## Residence (Arts. 6, 13 to 16) -/

/-- Art. 13(2): the first residence permit lasts at least one year (and is renewable). -/
def firstPermitOk (months : Nat) : Bool := months ≥ 12

/-- Art. 14(3): employment may be restricted for the relatives of Art. 4(2). -/
def mayRestrictEmployment (m : Member) : Bool :=
  m.relation == .ascendant || m.relation == .adultChild

/-- Facts relevant to the autonomous permit of Art. 15. -/
structure AutonomyFacts where
  /-- Art. 15(1): months of residence of the family member. -/
  residenceMonths : Nat := 0
  /-- Art. 15(1): a residence permit was granted for reasons other than family reunification. -/
  otherPermit : Bool := false
  /-- Art. 15(1), second subparagraph: breakdown of the family relationship. -/
  breakdown : Bool := false
  /-- Art. 15(3): widowhood, divorce, separation, or death of a first-degree relative. -/
  bereavementOrSeparation : Bool := false
  /-- Art. 15(3), second sentence: particularly difficult circumstances. -/
  particularlyDifficult : Bool := false
  deriving DecidableEq, Repr

/-- Art. 15: the position of a family member as to an autonomous residence permit. -/
inductive Autonomy where
  /-- Art. 15(1) or 15(3), second sentence: a right, upon application. -/
  | entitled
  /-- Art. 15(2), 15(3), first sentence: at the Member State's discretion. -/
  | discretionary
  /-- No provision applies. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 15. The spouse or unmarried partner, and a child who has reached majority, are
    entitled after the national period (at most five years); the spouse's or partner's right
    may be limited to a breakdown. Adult children and ascendants of Art. 4(2), and persons
    bereaved or separated, may be granted a permit; particularly difficult circumstances give a
    right. -/
def autonomy (law : NationalLaw) (m : Member) (f : AutonomyFacts) : Autonomy :=
  let partnerLike := m.relation == .spouse || m.relation == .partner
  let adultChild := m.relation.isChild && m.age ≥ law.ageOfMajority
  if f.particularlyDifficult then .entitled
  else if !f.otherPermit && f.residenceMonths ≥ law.autonomousPermitMonths &&
      ((partnerLike && (!law.autonomousOnlyOnBreakdown || f.breakdown)) || adultChild) then
    .entitled
  else if m.relation == .ascendant || m.relation == .adultChild || adultChild ||
      f.bereavementOrSeparation then .discretionary
  else .none

/-- Grounds for withdrawing or refusing to renew a family member's permit (Arts. 6 and 16). -/
inductive WithdrawalGround where
  /-- Art. 6(2). -/
  | publicPolicyOrSecurity
  /-- Art. 6(2): public health, not illness arising after issue. -/
  | publicHealth
  /-- Art. 6(3): illness or disability suffered after the issue of the permit. -/
  | illnessAfterIssue
  /-- Art. 16(1)(a): conditions no longer satisfied. -/
  | conditionsNoLongerMet
  /-- Art. 16(1)(b). -/
  | noRealRelationship
  /-- Art. 16(1)(c). -/
  | otherRelationship
  /-- Art. 16(2)(a). -/
  | fraud
  /-- Art. 16(2)(b). -/
  | convenience
  /-- Art. 16(3): the sponsor's residence has come to an end. -/
  | sponsorResidenceEnded
  deriving DecidableEq, Repr

/-- Arts. 6(2), 6(3) and 16: the Member State may withdraw or refuse to renew the permit on this
    ground alone. `autonomous`: the family member enjoys an autonomous right under Art. 15. -/
def mayWithdraw (autonomous : Bool) : WithdrawalGround → Bool
  | .illnessAfterIssue => false
  | .sponsorResidenceEnded => !autonomous
  | _ => true

/-- Art. 16(1)(a), second subparagraph: on renewal, the contributions of the family members to
    the household income are taken into account. -/
def renewalResourcesOk (law : NationalLaw) (sponsorIncome contributions : Nat)
    (individuallySufficient : Bool) : Bool :=
  resourcesOk law { lodged := ⟨2000, 1, 1⟩, monthlyIncome := sponsorIncome + contributions,
                    individuallySufficient := individuallySufficient }

/-! ## Theorems -/

/-- Art. 4(5): a minimum spouse age above 21 is never compliant. -/
theorem minSpouseAge_le_of_compliant {law : NationalLaw} (h : law.compliant = true) :
    law.minSpouseAge ≤ 21 := by
  simp only [NationalLaw.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.1.1.1.1.1.1.1.1

/-- Art. 4(5), contrapositive form. -/
theorem not_compliant_of_minSpouseAge {law : NationalLaw} (h : 21 < law.minSpouseAge) :
    law.compliant = false := by
  cases hc : law.compliant
  · rfl
  · have := minSpouseAge_le_of_compliant hc; omega

/-- Art. 8: compliance of the national law implies compliance of its waiting period. -/
theorem waitingCompliant_of_compliant {law : NationalLaw} (h : law.compliant = true) :
    law.waitingCompliant = true := by
  simp only [NationalLaw.compliant, Bool.and_eq_true] at h
  exact h.1.1.1.1.1.1.1.1.1.1.2

/-- Art. 8: a waiting period above two years is compliant only if the second-paragraph
    derogation (reception capacity legislation in force on the date of adoption) applies. -/
theorem derogation_of_waiting_gt_24 {law : NationalLaw} (h : law.waitingCompliant = true)
    (hw : 24 < law.waitingPeriod) : law.derogationApplies = true := by
  simp only [NationalLaw.waitingCompliant, NationalLaw.waitingPeriod, Bool.or_eq_true,
    Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h hw
  rcases h with ⟨h1, h2⟩ | ⟨⟨h1, _⟩, _⟩
  · omega
  · exact h1

/-- Art. 8: a waiting period above three years is never compliant. -/
theorem waiting_le_36 {law : NationalLaw} (h : law.waitingCompliant = true) :
    law.waitingPeriod ≤ 36 := by
  simp only [NationalLaw.waitingCompliant, NationalLaw.waitingPeriod, Bool.or_eq_true,
    Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 8: the same two bounds, for a compliant national law. -/
theorem compliant_waiting {law : NationalLaw} (h : law.compliant = true) :
    law.waitingPeriod ≤ 36 ∧ (24 < law.waitingPeriod → law.derogationApplies = true) :=
  ⟨waiting_le_36 (waitingCompliant_of_compliant h),
   derogation_of_waiting_gt_24 (waitingCompliant_of_compliant h)⟩

/-- Art. 8, second paragraph: legislation adopted after 22 September 2003 cannot use the
    derogation, so its waiting period is at most two years. -/
theorem waiting_le_24_of_late_law {law : NationalLaw} (d : Date)
    (hs : law.receptionCapacitySince = some d) (hd : adoptionDate < d)
    (h : law.waitingCompliant = true) : law.waitingPeriod ≤ 24 := by
  have hder : law.derogationApplies = false := by
    simp only [NationalLaw.derogationApplies, hs, decide_eq_false_iff_not]
    show ¬ d.toDays ≤ adoptionDate.toDays
    exact Nat.not_le.mpr hd
  cases hw : decide (law.waitingPeriod ≤ 24)
  · have h1 : 24 < law.waitingPeriod := by simp at hw; omega
    rw [derogation_of_waiting_gt_24 h h1] at hder; cases hder
  · simpa using hw

/-- Non-vacuity (Arts. 4, 8, 14 and 15): a national law using every restrictive option to the
    limit is compliant (minimum age 21, three-year derogation, over-12 and under-15 rules in
    force before the implementation date, 12-month labour-market test, five-year autonomy). -/
theorem compliant_maximal :
    ({ minSpouseAge := 21, receptionWaitingMonths := 36,
       receptionCapacitySince := some ⟨1997, 1, 1⟩, over12Integration := some ⟨2005, 1, 1⟩,
       under15Rule := some ⟨2001, 1, 1⟩, labourMarketTestMonths := 12,
       requiresResources := true, referenceIncome := 150000 } : NationalLaw).compliant = true := by
  decide

/-- Art. 4(5): one more year of minimum age than 21 breaks compliance (witness). -/
theorem not_compliant_22 : ({ minSpouseAge := 22 } : NationalLaw).compliant = false :=
  not_compliant_of_minSpouseAge (by decide)

/-- Art. 3(2)(c): a sponsor with subsidiary protection is never within the Directive. -/
theorem subsidiary_out_of_scope (hol : List Date) (law : NationalLaw) (s : Sponsor) (m : Member)
    (a : Application) (h : s.protection = .subsidiaryProtection) :
    assess hol law s m a = .outOfScope := by
  simp [assess, inScope, h, Protection.excluded]

/-- Art. 3(3): the family of a Union citizen is never within the Directive. -/
theorem unionCitizen_out_of_scope (hol : List Date) (law : NationalLaw) (s : Sponsor)
    (m : Member) (a : Application) (h : s.unionCitizen = true) :
    assess hol law s m a = .outOfScope := by
  simp [assess, inScope, h]

/-- Art. 4(4): a further spouse, where the sponsor already has a spouse living with him in the
    territory, is never admitted. -/
theorem further_spouse_never (hol : List Date) (law : NationalLaw) (s : Sponsor) (m : Member)
    (a : Application) (hs : s.spouseAlreadyResident = true) (hm : m.relation = .spouse) :
    assess hol law s m a ≠ .authorised := by
  unfold assess
  by_cases hi : inScope s = true
  · simp [hi, familyMember, hm, hs]
  · simp [hi]

/-- Art. 12(1): a refugee's Art. 4(1) family member applying within three months of the grant
    of refugee status, without special links to a third country, is not subject to Art. 7. -/
theorem refugee_within_three_months_no_art7 (hol : List Date) (law : NationalLaw) (s : Sponsor)
    (m : Member) (a : Application) (hr : refugeeChapter law s m = true)
    (hc : m.relation.isCore = true) (hl : a.thirdCountryLinks = false)
    (ht : withinThreeMonths hol s a = true) : art7Applies hol law s m a = false := by
  simp [art7Applies, hr, hc, hl, ht]

/-- Art. 12(1): in that case no Art. 7(1) condition can be the ground of refusal. -/
theorem refugee_within_three_months_not_refused_art7 (hol : List Date) (law : NationalLaw)
    (s : Sponsor) (m : Member) (a : Application) (hr : refugeeChapter law s m = true)
    (hc : m.relation.isCore = true) (hl : a.thirdCountryLinks = false)
    (ht : withinThreeMonths hol s a = true) :
    assess hol law s m a ≠ .refused .accommodation ∧
    assess hol law s m a ≠ .refused .insurance ∧
    assess hol law s m a ≠ .refused .resources := by
  have h7 := refugee_within_three_months_no_art7 hol law s m a hr hc hl ht
  have hne : ∀ g ∈ [Ground.accommodation, .insurance, .resources],
      firstFailure (failures hol law s m a) ≠ some g := by
    intro g hg h
    have hm := mem_of_firstFailure h
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hg
    rcases hg with rfl | rfl | rfl <;> simp [failures, h7] at hm
  have key : ∀ g ∈ [Ground.accommodation, .insurance, .resources],
      assess hol law s m a ≠ .refused g := by
    intro g hg heq
    unfold assess at heq
    split at heq
    · cases heq
    split at heq
    · cases heq
    split at heq
    · cases heq
    split at heq
    next g' hg' =>
      cases heq
      exact hne g hg hg'
    next => cases heq
  exact ⟨key _ (by simp), key _ (by simp), key _ (by simp)⟩

/-- Art. 12(2): no waiting period is required of a refugee. -/
theorem refugee_no_waiting (law : NationalLaw) (s : Sponsor) (m : Member) (a : Application)
    (hr : refugeeChapter law s m = true) : waitingSatisfied law s m a = true := by
  simp [waitingSatisfied, hr]

/-- Art. 11(2): a refugee's family member with other evidence is never rejected for lack of
    documentary evidence. -/
theorem refugee_other_evidence (law : NationalLaw) (s : Sponsor) (m : Member) (a : Application)
    (hr : refugeeChapter law s m = true) (he : a.otherEvidence = true) :
    evidenceOk law s m a = true := by
  simp [evidenceOk, hr, he]

/-- Art. 6(3): illness or disability arising after the issue of the permit is never alone a
    ground to refuse renewal. -/
theorem illness_never_ground (autonomous : Bool) :
    mayWithdraw autonomous .illnessAfterIssue = false :=
  rfl

/-- Art. 16(3): a family member with an autonomous right keeps the permit when the sponsor's
    residence ends. -/
theorem autonomous_survives_sponsor : mayWithdraw true .sponsorResidenceEnded = false := rfl

/-- Art. 7(1)(c), Chakroun: more income never makes the resources insufficient. -/
theorem resourcesOk_mono (law : NationalLaw) (a : Application) (x : Nat)
    (h : resourcesOk law a = true) :
    resourcesOk law { a with monthlyIncome := a.monthlyIncome + x } = true := by
  simp only [resourcesOk, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | h
  · exact Or.inl (by omega)
  · exact Or.inr h

/-- Art. 16(1)(a): counting the family's contributions never hurts on renewal. -/
theorem renewal_contributions_help (law : NationalLaw) (i c : Nat) (b : Bool)
    (h : renewalResourcesOk law i 0 b = true) : renewalResourcesOk law i c b = true := by
  simp only [renewalResourcesOk, resourcesOk, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | h
  · exact Or.inl (by omega)
  · exact Or.inr h

/-- Art. 5(4): an earlier lodging date never gives a later deadline (Reg 1182/71). -/
theorem decisionDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : decisionDeadline hol a ≤ decisionDeadline hol b :=
  periodEnd_mono ha hb h hol (.months 9)

/-- Art. 15(1): under a compliant law, a spouse resident for five years, without another permit
    and where the law does not limit the right to a breakdown, is entitled. -/
theorem spouse_autonomous_after_five_years (law : NationalLaw) (m : Member) (f : AutonomyFacts)
    (h : law.compliant = true) (hm : m.relation = .spouse) (ho : f.otherPermit = false)
    (hr : f.residenceMonths ≥ 60) (hb : law.autonomousOnlyOnBreakdown = false) :
    autonomy law m f = .entitled := by
  have h60 : law.autonomousPermitMonths ≤ 60 := by
    simp only [NationalLaw.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.1.2
  have hle : law.autonomousPermitMonths ≤ f.residenceMonths := by omega
  unfold autonomy
  by_cases hp : f.particularlyDifficult = true
  · simp [hp]
  · simp [hp, ho, hm, hb, hle]

/-! ## Counterexamples -/

/-- Art. 4(6): a minor child of the core family is not always reunified as family member: under
    a compliant law with the under-15 rule, a 15-year-old is admitted on other grounds only. -/
theorem core_child_not_reunified :
    assess [] { under15Rule := some ⟨2000, 1, 1⟩ } {} { relation := .childOfBoth, age := 15 }
      { lodged := ⟨2026, 3, 2⟩ } = .otherGrounds ∧
    ({ under15Rule := some ⟨2000, 1, 1⟩ } : NationalLaw).compliant = true := by
  decide

/-- Art. 12(1): the three-month privilege covers only the Art. 4(1) family. A refugee's
    dependent parent, admitted under Art. 4(2)(a), applying one week after the grant, may still
    be refused for insufficient resources. -/
theorem refugee_parent_art7 :
    assess [] { admitsAscendants := true, requiresResources := true, referenceIncome := 200000 }
      { protection := .refugee, refugeeGrant := ⟨2026, 3, 2⟩ }
      { relation := .ascendant, age := 60 }
      { lodged := ⟨2026, 3, 9⟩, monthlyIncome := 120000 } = .refused .resources := by
  decide

/-- Art. 12(1), third subparagraph: the spouse of a refugee applying four months after the grant
    may be required to meet Art. 7(1). -/
theorem refugee_late_application_art7 :
    assess [] { requiresResources := true, referenceIncome := 200000 }
      { protection := .refugee, refugeeGrant := ⟨2026, 1, 5⟩ }
      { relation := .spouse, age := 28 }
      { lodged := ⟨2026, 5, 6⟩, monthlyIncome := 120000 } = .refused .resources := by
  decide

/-- Art. 5(4): the extension in exceptional circumstances has no upper limit in the Directive,
    so a decision notified five years later is still "in time" once extended. -/
theorem extension_unbounded :
    decisionInTime [] ⟨2026, 1, 5⟩ ⟨2031, 1, 5⟩ true = true ∧
    decisionInTime [] ⟨2026, 1, 5⟩ ⟨2031, 1, 5⟩ false = false := by
  decide

/-- Chakroun, C-578/08, para. 48: under an absolute income floor (precluded) the application is
    refused although the individual examination finds the resources sufficient; under a
    reference amount it is accepted. -/
theorem chakroun_floor_differs :
    resourcesOk { referenceIncome := 200000, absoluteIncomeFloor := true }
      { lodged := ⟨2026, 1, 5⟩, monthlyIncome := 180000, individuallySufficient := true } =
      false ∧
    resourcesOk { referenceIncome := 200000 }
      { lodged := ⟨2026, 1, 5⟩, monthlyIncome := 180000, individuallySufficient := true } =
      true := by
  decide

/-- Art. 15(1), second subparagraph: the natural rule "five years give the spouse an autonomous
    permit" fails where the Member State limits it to a breakdown of the relationship. -/
theorem spouse_not_autonomous_without_breakdown :
    autonomy { autonomousOnlyOnBreakdown := true } { relation := .spouse, age := 35 }
      { residenceMonths := 72 } = .none ∧
    ({ autonomousOnlyOnBreakdown := true } : NationalLaw).compliant = true := by
  decide

/-- Art. 4(1), last subparagraph, and Art. 10(1): a 13-year-old arriving alone who fails the
    integration condition is refused for an ordinary sponsor but not for a refugee. -/
theorem over12_refugee_exempt :
    assess [] { over12Integration := some ⟨2004, 1, 1⟩ } {}
      { relation := .childOfBoth, age := 13, arrivesIndependently := true,
        meetsIntegrationCondition := false } { lodged := ⟨2026, 3, 2⟩ } =
      .refused .integrationCondition ∧
    assess [] { over12Integration := some ⟨2004, 1, 1⟩ }
      { protection := .refugee, refugeeGrant := ⟨2026, 2, 2⟩ }
      { relation := .childOfBoth, age := 13, arrivesIndependently := true,
        meetsIntegrationCondition := false } { lodged := ⟨2026, 3, 2⟩ } = .authorised := by
  decide

/-- Art. 22 of 32003L0086: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art22Addressees : List String := ["Member States"]

/-! ## Purpose, individual assessment and legal challenge (Arts. 1, 17 and 18) -/

/-- Art. 1: the Directive determines the conditions for the exercise of the right to family
    reunification by third-country nationals residing lawfully in a Member State. -/
def withinPurpose (sponsorThirdCountryNational residesLawfully : Bool) : Bool :=
  sponsorThirdCountryNational && residesLawfully

/-- Arts. 17 and 18: the adverse decisions concerned. -/
inductive AdverseDecision where
  | rejection | withdrawal | nonRenewal | removal
  deriving DecidableEq, Repr

/-- Art. 17: the factors the Member State must take into due account in an adverse decision. -/
structure Art17Assessment where
  natureAndSolidityOfRelationships : Bool
  durationOfResidence : Bool
  tiesWithCountryOfOrigin : Bool
  deriving DecidableEq, Repr

/-- Art. 17 (C-540/03 Parliament v Council, C-578/08 Chakroun): every factor is weighed in the
    individual examination; an automatic decision without them is unlawful. -/
def Art17Assessment.dueAccount (a : Art17Assessment) : Bool :=
  a.natureAndSolidityOfRelationships && a.durationOfResidence && a.tiesWithCountryOfOrigin

/-- Art. 17: an adverse decision is lawful only after that individual examination, whatever the
    ground under Arts. 6, 7, 16. -/
def adverseDecisionLawful (_d : AdverseDecision) (groundMet : Bool) (a : Art17Assessment) :
    Bool :=
  groundMet && a.dueAccount

/-- Art. 18: the sponsor or the family members may challenge any of the four adverse
    decisions; procedure and competence are for the Member State. -/
def mayChallenge (_d : AdverseDecision) (isSponsorOrFamilyMember : Bool) : Bool :=
  isSponsorOrFamilyMember

/-- Art. 18: no adverse decision is excluded from legal challenge. -/
theorem every_decision_challengeable (d : AdverseDecision) : mayChallenge d true = true := rfl

/-- Art. 17: a ground for refusal is never enough on its own. -/
theorem ground_not_enough (d : AdverseDecision) (a : Art17Assessment)
    (h : a.durationOfResidence = false) : adverseDecisionLawful d true a = false := by
  simp [adverseDecisionLawful, Art17Assessment.dueAccount, h]

end EuLaw.Migration.FamilyReunification
