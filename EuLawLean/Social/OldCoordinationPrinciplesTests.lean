import EuLawLean.Social.OldCoordinationPrinciples

/-!
# Tests: general provisions of Regulation (EEC) No 1408/71 (Arts. 1 to 12)

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; periods are in months. The national rules (residence conditions,
minimum periods, reference periods) stand for conditions of national law and are not taken
from any legislation. The date on which 1408/71 replaced the Franco-German convention used for
Thévenon is illustrative: the judgment says only that the worker moved after that date.
-/

namespace EuLaw.Social.OldCoordinationPrinciplesTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.OldCoordinationPrinciples
open EuLaw.Social.CoordinationPrinciples (Person Place NationalBenefit Residences Receipt
  ResidenceReading)

/-! ## Art. 1(a): employed and self-employed persons -/

-- A salaried employee compulsorily insured under the general scheme for employed persons.
#guard Insurance.qualifies { scheme := .occupational, mode := .compulsory }
-- Optional continued insurance under the same scheme after the end of the employment.
#guard Insurance.qualifies { scheme := .occupational, mode := .optionalContinued }
-- Compulsory insurance under a scheme for all residents: only through the administration or
-- financing of the scheme, or through Annex I.
#guard !Insurance.qualifies { scheme := .residents, mode := .compulsory }
#guard Insurance.qualifies { scheme := .residents, mode := .compulsory, annexI := true }
-- Voluntary insurance under a residents' scheme: only with an activity or a previous
-- compulsory insurance for the same contingency in that Member State.
#guard !Insurance.qualifies { scheme := .residents, mode := .voluntary }
#guard Insurance.qualifies
  { scheme := .residents, mode := .voluntary, previouslyCompulsory := true }
-- A person with several insurances qualifies through any of them.
#guard employedOrSelfEmployed
  [{ scheme := .residents, mode := .voluntary }, { scheme := .occupational, mode := .compulsory }]

/-! ## Art. 1(b), (c) and (ca): frontier and seasonal workers, students -/

-- Works in Luxembourg, lives in France, returns home every day.
def luxWorker : CoordinationDefinitions.CrossBorderWorker := ⟨.LU, .FR, 5⟩
#guard FrontierFacts.frontier ⟨luxWorker, none⟩
-- Posted by the Luxembourg employer to Poland, unable to come home: still a frontier worker in
-- the third month of the posting, no longer in the fifth; Art. 1(f) of 883/2004 has no such rule.
def postedLuxWorker : CoordinationDefinitions.CrossBorderWorker := ⟨.LU, .FR, 0⟩
#guard FrontierFacts.frontier ⟨postedLuxWorker, some 3⟩
#guard FrontierFacts.frontier ⟨postedLuxWorker, some 4⟩
#guard !FrontierFacts.frontier ⟨postedLuxWorker, some 5⟩
#guard !postedLuxWorker.frontier

-- A Portuguese resident picking grapes in France for three months for a French employer.
def grapePicker : SeasonalFacts := ⟨true, .PT, .FR, true, true, 3, true⟩
#guard grapePicker.seasonal
-- Nine months is no longer seasonal work, nor is work in the State of residence.
#guard !SeasonalFacts.seasonal { grapePicker with months := 9 }
#guard !SeasonalFacts.seasonal { grapePicker with workState := .PT }

-- A student insured under the scheme for students, not working.
#guard StudentFacts.student ⟨false, false, true, true⟩
#guard !StudentFacts.student ⟨true, false, true, true⟩

/-! ## Art. 1(f) and (g): members of the family and survivors -/

-- Benefits in kind during a stay (Art. 22(1)(a)): the State of residence of the member of the
-- family decides who is a member; otherwise the State providing the benefits.
#guard familyLawState .DE .FR true == .FR
#guard familyLawState .DE .FR false == .DE

-- A dependent child of age, under a legislation that does not distinguish the members of the
-- family. With an Annex I entry naming only the spouse and minor children: not a member under
-- 1408/71, a member under the default of 883/2004.
def adultChild : CoordinationDefinitions.FamilyCandidate :=
  { relation := .dependentAdultChild, lawDistinguishes := false }
def annexISpouseMinors (r : CoordinationDefinitions.Relation) : Bool :=
  r == .spouse || r == .minorChild
#guard !member adultChild annexISpouseMinors false
#guard adultChild.member
-- For a benefit for disabled persons granted to all nationals, the spouse is a member even if
-- the legislation does not designate him or her.
#guard member { relation := .spouse } annexISpouseMinors true
#guard !member { relation := .spouse } annexISpouseMinors false

-- A widow who lived apart but was mainly dependent on the deceased.
#guard SurvivorFacts.survivor
  { designated := true, sameRoofRequired := true, mainlyDependent := true }
#guard !SurvivorFacts.survivor { designated := true, sameRoofRequired := true }

/-! ## Art. 1(j), (k), (r) and (u): legislation, conventions, periods, family benefits -/

-- A collective agreement on supplementary pensions, made compulsory by ministerial order but run
-- by a separate body: not legislation under 1408/71, even if declared; under 883/2004 it would
-- be, once declared.
#guard !isLegislation true false (.industrial false false true)
#guard CoordinationDefinitions.isLegislation .declarationForBoth true (.contractual false true)
-- An agreement putting into effect a compulsory insurance, once declared.
#guard isLegislation true false (.industrial true false false)
#guard !isLegislation false false (.industrial true false false)
-- A scheme to which Regulation No 3 applied stays within the Regulation.
#guard isLegislation false true (.industrial false false false)
-- A special scheme for self-employed persons listed in Annex II.
#guard !isLegislation true true .annexIISelfEmployed

-- The German-Danish convention of 1953: bilateral, two Member States. An ILO convention:
-- multilateral, with other States. A convention between Germany and Turkey: not within Art. 1(k).
#guard Convention.isSocialSecurityConvention ⟨2, 0, false⟩
#guard Convention.isSocialSecurityConvention ⟨20, 100, true⟩
#guard !Convention.isSocialSecurityConvention ⟨1, 1, false⟩

-- A period under a special scheme for civil servants counts as a period of insurance.
#guard insurancePeriod false ⟨true, true⟩
#guard !insurancePeriod false ⟨false, true⟩

-- An advance of maintenance payments meeting family expenses is a family benefit; a special
-- childbirth allowance of Annex II is not.
#guard FamilyBenefitFacts.familyBenefit ⟨true, false⟩
#guard !FamilyBenefitFacts.familyBenefit ⟨true, true⟩
#guard AllowanceFacts.familyAllowance ⟨true, true, true⟩

/-! ## Art. 2: persons covered -/

-- An Italian living in Belgium, insured there.
def italianInBelgium : Person := ⟨.national .IT, .memberState .BE, true⟩
def employed : SelfEmployedExtension.Occupation := ⟨true, true⟩
def inactive : SelfEmployedExtension.Occupation := ⟨false, false⟩
def in2005 : Date := ⟨2005, 6, 1⟩
def r : ResidenceReading := .statelessAndRefugees

-- As an employed person: covered by both Regulations.
#guard coveredInOwnRight r in2005 italianInBelgium ⟨employed, false⟩
#guard CoordinationPrinciples.coveredInOwnRight r italianInBelgium
-- Insured only as a resident, never employed, self-employed or a student: covered by 883/2004
-- only, and so are the members of the family.
#guard !coveredInOwnRight r in2005 italianInBelgium ⟨inactive, false⟩
#guard !coveredAsFamilyMember r in2005 italianInBelgium ⟨inactive, false⟩
#guard CoordinationPrinciples.coveredAsFamilyMember r italianInBelgium
-- As a student: covered.
#guard coveredInOwnRight r in2005 italianInBelgium ⟨inactive, true⟩
-- A self-employed person outside the original definition in 1980, before Regulation 1390/81.
def selfEmployed : SelfEmployedExtension.Occupation := ⟨false, true⟩
#guard !coveredInOwnRight r ⟨1980, 1, 1⟩ italianInBelgium ⟨selfEmployed, false⟩
#guard coveredInOwnRight r in2005 italianInBelgium ⟨selfEmployed, false⟩
-- A Turkish worker in Germany: not covered by 1408/71 itself, as under 883/2004.
def turkishWorker : Person := ⟨.thirdCountryNational, .memberState .DE, true⟩
#guard !coveredInOwnRight r in2005 turkishWorker ⟨employed, false⟩
-- His widow, a German national living in Germany, is covered as a survivor (Art. 2(2)).
def germanWidow : Person := ⟨.national .DE, .memberState .DE, false⟩
#guard coveredAsSurvivor r in2005 turkishWorker ⟨employed, false⟩ germanWidow
-- A refugee working in France: covered while residing in a Member State.
#guard coveredInOwnRight r in2005 ⟨.refugee, .memberState .FR, true⟩ ⟨employed, false⟩
#guard !coveredInOwnRight r in2005 ⟨.refugee, .thirdCountry, true⟩ ⟨employed, false⟩

/-! ## Art. 3: equality of treatment -/

-- A French supplement reserved to French nationals: a breach as regards a covered Italian
-- employed person, not as regards the inactive Italian under 1408/71 (but under 883/2004).
def frenchOnly : CoordinationPrinciples.Provision := CoordinationPrinciples.ownNationalsOnly .FR
#guard art3Breach (coveredInOwnRight r in2005 italianInBelgium ⟨employed, false⟩)
  .benefitOrObligation frenchOnly (.national .IT)
#guard !art3Breach (coveredInOwnRight r in2005 italianInBelgium ⟨inactive, false⟩)
  .benefitOrObligation frenchOnly (.national .IT)
#guard CoordinationPrinciples.art4Breach
  (CoordinationPrinciples.coveredInOwnRight r italianInBelgium) frenchOnly (.national .IT)
-- Elections to the board of a French fund are protected, eligibility to it is not.
#guard art3Breach true .electionToOrgans frenchOnly (.national .IT)
#guard !art3Breach true .eligibilityToOrgans frenchOnly (.national .IT)

-- Art. 3(3): a provision listed in Annex III, part A, applies to every covered person, unless
-- part B restricts it to the persons within the convention.
#guard art3_3Applies true true false false
#guard !art3_3Applies true true true false
#guard art3_3Applies true true true true
#guard !art3_3Applies true false false true

/-! ## Annex III -/

-- Germany-France (part A): provisions kept; Germany-Denmark and France-Italy: no entry.
#guard pairListed annexIIIA .FR .DE
#guard !pairListed annexIIIA .DE .DK
#guard !pairListed annexIIIA .FR .IT
-- Austria-Hungary is in part B, in either order.
#guard pairListed annexIIIB .AT .HU
#guard !pairListed annexIIIB .DE .FR
#guard annexIIIA.length == 32
#guard annexIIIB.length == 11
-- Germany-Austria, unemployment of frontier workers: a frontier worker since 2003 who became
-- unemployed in 2009 keeps the convention rule; one who started in 2006 does not.
#guard germanyAustriaKept ⟨2003, 3, 1⟩ ⟨2009, 6, 1⟩
#guard !germanyAustriaKept ⟨2006, 3, 1⟩ ⟨2009, 6, 1⟩
#guard !germanyAustriaKept ⟨2003, 3, 1⟩ ⟨2011, 1, 1⟩

/-! ## Art. 4: matters covered -/

def benefitOf (b : CoordinationPrinciples.SecurityBranch) : Benefit := { base := { branch := b } }
def oldAgePension : Benefit := { base := { branch := some .oldAge } }
def socialAssistance : Benefit := { base := { branch := none, assistance := true } }
def warPension : Benefit :=
  { base := { branch := some .invalidity, stateLiability := true }, warVictims := true }
-- A hypothetical invalidity pension for victims of crime (its classification is an input).
def crimeVictimsPension : Benefit :=
  { base := { branch := some .invalidity, stateLiability := true } }
def preRetirement : Benefit := { base := { branch := some .preRetirement } }
def minimumIncomeSNCB : Benefit :=
  { base := { branch := some .oldAge, contributory := false, sncbPurpose := true,
              sncbFinancing := true },
    listedInAnnexIIa := true }
-- An Austrian care allowance listed in Annex IIa but financed by sickness insurance
-- contributions (Jauch), classified as a sickness benefit.
def careAllowance : Benefit :=
  { base := { branch := some .longTermCare, ltcAsSickness := true, sncbPurpose := true },
    listedInAnnexIIa := true }

#guard materiallyCovered oldAgePension
#guard !materiallyCovered socialAssistance
#guard !materiallyCovered warPension
-- A pension for victims of crime: covered by 1408/71, excluded by Art. 3(5)(b) of 883/2004.
#guard materiallyCovered crimeVictimsPension
#guard !CoordinationPrinciples.materiallyCovered in2005 crimeVictimsPension.base
-- A pre-retirement benefit: not a branch of Art. 4(1).
#guard !materiallyCovered preRetirement
#guard CoordinationPrinciples.materiallyCovered in2005 preRetirement.base
#guard minimumIncomeSNCB.isSNCB && materiallyCovered minimumIncomeSNCB
#guard !careAllowance.isSNCB && materiallyCovered careAllowance
-- Art. 4(2b): a benefit valid only in part of the territory is outside the Regulation.
#guard !materiallyCovered { minimumIncomeSNCB with partOfTerritory := true }

/-! ## Art. 5: declarations -/

#guard Declaration.successor .specialNonContributory == some .legislationAndSchemes
#guard Declaration.successor .pensionersChildrenAndOrphans == none

/-! ## Arts. 6 to 8: conventions -/

-- The German-Danish convention, for a covered person: replaced, unless kept.
#guard art6Replaces ⟨2, 0, false⟩ true false false
#guard !art6Replaces ⟨2, 0, false⟩ true false true
-- Not replaced for a person outside the Regulation.
#guard !art6Replaces ⟨2, 0, false⟩ false false false
-- A multilateral convention with Switzerland, where a Swiss institution takes part.
#guard !art6Replaces ⟨3, 1, true⟩ true true false
#guard art6Replaces ⟨3, 1, true⟩ true false false

-- Rönfeldt: insured in Germany from 1941 and in Denmark from 1957; the convention was replaced
-- on 1 April 1973 (para. 14). With an illustrative German pension of 900 under the Regulation
-- and 1100 under the convention, he keeps 1100.
#guard movedBefore ⟨1973, 4, 1⟩ (some ⟨1941, 1, 1⟩) (some ⟨1957, 1, 1⟩)
#guard ronfeldtAmount (movedBefore ⟨1973, 4, 1⟩ (some ⟨1941, 1, 1⟩) (some ⟨1957, 1, 1⟩))
  900 1100 == 1100
-- Thévenon: insured in France from 1964 and in Germany from 1977, after the replacement (date
-- illustrative): the Regulation amount, however favourable the convention.
#guard !movedBefore ⟨1972, 10, 1⟩ (some ⟨1964, 1, 1⟩) (some ⟨1977, 1, 1⟩)
#guard ronfeldtAmount (movedBefore ⟨1972, 10, 1⟩ (some ⟨1964, 1, 1⟩) (some ⟨1977, 1, 1⟩))
  700 1000 == 700

-- Art. 7: the Rhine boatmen agreements and the Germany-France provisions of Annex III are kept;
-- a provision of a Franco-Italian convention is not.
#guard art7Keeps .rhineBoatmen
#guard art7Keeps (.convention .DE .FR true)
#guard !art7Keeps (.convention .FR .IT true)
-- Art. 8: a new convention based on the principles of the Regulation, notified.
#guard NewConvention.inOrder ⟨true, true⟩
#guard !NewConvention.inOrder ⟨true, false⟩

/-! ## Art. 9: voluntary insurance -/

-- A residence condition of the German voluntary scheme: met by a person living in Spain who once
-- worked in Germany, not by one who never did.
#guard art9Admission .residence .ES .DE true none []
#guard !art9Admission .residence .ES .DE false none []
-- A condition of 60 months of insurance: met with 24 months in Germany and 40 in Spain.
#guard art9Admission (.minimumPeriods 60) .ES .DE false none [24, 40]
-- A condition of last activity in Germany: not met by a person who last worked in Spain.
#guard !art9Admission .previousActivity .ES .DE true (some .ES) []

/-! ## Art. 9a: prolongation of the reference period -/

-- An Austrian rule (illustrative): 12 months of insurance in the 24 months before the
-- contingency, the period being extended by periods of Austrian benefits and child-rearing.
def austrianRule : ReferenceRule := ⟨.AT, 24, 12, true, true⟩
-- Months of insurance within the last n months: 8 in the last 24, 14 in the last 36.
def insuredWithin (n : Nat) : Nat := if n ≤ 24 then 8 else 14
-- Twelve months of German sickness benefit extend the period to 36 months: the condition is met.
def germanSickness : ExtendingPeriod := ⟨.sickness, .memberState .DE, 12⟩
#guard austrianRule.extended [germanSickness] == 36
#guard austrianRule.met insuredWithin [germanSickness]
#guard !austrianRule.met insuredWithin []
-- Twelve months of child-rearing in Germany also extend it.
#guard austrianRule.met insuredWithin [⟨.childRearing, .memberState .DE, 12⟩]
-- Twelve months of a German survivors' pension do not: Art. 9a does not list it.
#guard !austrianRule.met insuredWithin [⟨.otherBenefit, .memberState .DE, 12⟩]
-- Without a national rule of extension, nothing extends.
#guard !ReferenceRule.met ⟨.AT, 24, 12, false, false⟩ insuredWithin [germanSickness]

/-! ## Art. 10: waiving of residence clauses -/

-- A French old-age pension of 1000 for a pensioner living in France, 800 abroad (residence
-- clause, illustrative). Under Art. 10 the pensioner living in Spain receives 1000.
def frenchPension : ExportCase := { benefit := oldAgePension, institution := .FR }
def frenchRule (res : Residences) : Nat :=
  if res.beneficiary == .memberState .FR then 1000 else 800
#guard amountPayable frenchPension frenchRule ⟨.memberState .ES, []⟩ == 1000
-- Residence in a third country is outside Art. 10.
#guard amountPayable frenchPension frenchRule ⟨.thirdCountry, []⟩ == 800

-- A spouse's supplement of 200 paid only while the spouse lives in France (illustrative).
-- Art. 10 alone waives only the pensioner's residence; Art. 47(3) counts the spouse living in
-- Spain as living in France, so 1408/71 and Art. 7 of 883/2004 both give 1200.
def familyRule (res : Residences) : Nat :=
  if res.family.all (· == .memberState .FR) then 1200 else 1000
def spainFamily : Residences := ⟨.memberState .ES, [.memberState .ES]⟩
#guard amountPayable frenchPension familyRule spainFamily == 1000
#guard amountWithFamilyRule frenchPension familyRule spainFamily == 1200
#guard CoordinationPrinciples.amountPayable in2005 (frenchPension.as883 in2005) familyRule
  spainFamily == 1200
-- Between France and Spain, 1408/71 governs on 30 April 2010, 883/2004 on 1 May 2010: same
-- amount. A spouse in Morocco is outside both.
#guard amountUnder .union ⟨2010, 4, 30⟩ frenchPension familyRule spainFamily == 1200
#guard amountUnder .union ⟨2010, 5, 1⟩ frenchPension familyRule spainFamily == 1200
#guard amountUnder .union ⟨2010, 4, 30⟩ frenchPension familyRule
  ⟨.memberState .ES, [.thirdCountry]⟩ == 1000
-- A death grant: Art. 10 applies, and no rule of Title III on the members of the family.
#guard !familyRuleApplies { benefit := benefitOf .deathGrant, institution := .FR }

-- A sickness cash benefit, an accident daily allowance and a family benefit are not within
-- Art. 10 (Title III has its own rules); all are within Art. 7 of 883/2004.
def sicknessCash : ExportCase := { benefit := benefitOf .sickness, institution := .FR }
#guard !art10Applies sicknessCash
#guard CoordinationPrinciples.art7Applies in2005 (sicknessCash.as883 in2005)
#guard !art10Applies { benefit := benefitOf .accidentsAtWork, institution := .FR, pension := false }
#guard art10Applies { benefit := benefitOf .accidentsAtWork, institution := .FR }
#guard !art10Applies { benefit := benefitOf .family, institution := .FR }
-- A lump sum on the remarriage of a widow, and a death grant.
#guard art10Applies
  { benefit := benefitOf .survivors, institution := .FR, remarriageLumpSum := true }
#guard art10Applies { benefit := benefitOf .deathGrant, institution := .FR }
-- A special non-contributory benefit is not exported.
#guard !art10Applies { benefit := minimumIncomeSNCB, institution := .FR }
#guard amountPayable { benefit := minimumIncomeSNCB, institution := .FR } frenchRule
  ⟨.memberState .ES, []⟩ == 800

-- Art. 10(2): a reimbursement of contributions conditional on leaving compulsory insurance is not
-- due while the person is compulsorily insured in another Member State.
#guard !reimbursementConditionMet true true
#guard reimbursementConditionMet true false

/-! ## Art. 10a: special non-contributory benefits -/

-- Provided only by the State of residence.
#guard sncbProvidedBy minimumIncomeSNCB .ES .ES
#guard !sncbProvidedBy minimumIncomeSNCB .FR .ES
-- The Austrian care allowance of Jauch is not such a benefit.
#guard !sncbProvidedBy careAllowance .AT .AT
-- Ten years of residence required: 4 in France and 7 in Spain count, not 3 in Morocco.
#guard sncbPeriodsMet 120 [(.memberState .FR, 48), (.memberState .ES, 84)]
#guard !sncbPeriodsMet 120 [(.thirdCountry, 36), (.memberState .ES, 84)]
-- A supplement conditional on a pension: a German pension counts.
#guard supplementConditionMet [.memberState .DE]
#guard !supplementConditionMet [.thirdCountry]
-- A disability first diagnosed in Belgium counts as diagnosed in the State of the benefit.
#guard diagnosisConditionMet (.memberState .BE)

/-! ## Art. 11: revalorisation -/

-- A pro rata pension of 600 revalorised by 1.5 %: 609.
#guard revalorised 600 (.percentage 150) == some 609
#guard revalorised (proRata 1000 120 200) (.percentage 150) == some 609

/-! ## Art. 12: prevention of overlapping -/

-- Two old-age pensions of France and Germany awarded under Art. 46 on the same months of
-- compulsory insurance: not barred by Art. 12(1); flagged by Art. 10 of 883/2004 as modelled.
def frenchRight : CoordinationPrinciples.Right := ⟨.FR, .oldAge, 1, 0, 120, true, true⟩
def germanRight : CoordinationPrinciples.Right := ⟨.DE, .oldAge, 1, 60, 180, true, true⟩
#guard !overlapBarred frenchRight germanRight true
#guard CoordinationPrinciples.overlapBarred frenchRight germanRight
-- Two sickness benefits for the same period are barred.
#guard overlapBarred { frenchRight with branch := .sickness }
  { germanRight with branch := .sickness } false

-- Art. 12(2): a Belgian rule that does not reach foreign pensions is not applied to an Italian
-- pension; under Art. 5(a) of 883/2004 it would be, for purposes other than the pension rules.
def italianPension : Receipt := { origin := .memberState .IT, gross := 400, net := 360 }
#guard !art12_2Applies .BE false italianPension.origin
#guard art12_2Applies .BE true italianPension.origin
#guard CoordinationPrinciples.effectApplies .BE .other { countsForeign := false } italianPension
-- Art. 12(3): an activity in another Member State.
#guard activityInvocable (.memberState .DE)

-- Art. 12(4): a Netherlands invalidity pension of 1500 with a contribution of 300 to a German
-- occupational disease benefit: 1200.
#guard netherlandsInvalidity 1500 300 true == 1200
#guard netherlandsInvalidity 1500 300 false == 1500

end EuLaw.Social.OldCoordinationPrinciplesTests
