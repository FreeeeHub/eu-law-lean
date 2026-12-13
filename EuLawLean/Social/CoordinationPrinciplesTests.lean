import EuLawLean.Social.CoordinationPrinciples

/-!
# Tests: general principles, voluntary insurance, pre-retirement and transitional rules of
Regulation (EC) No 883/2004

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; periods are in months. The national rules used (a reduction of a pension
paid abroad, a residence condition for voluntary insurance, a minimum benefit) are invented to
show the effect of the Regulation and are not taken from any legislation.
-/

namespace EuLaw.Social.CoordinationPrinciplesTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.CoordinationPrinciples

/-! ## Art. 2: persons covered -/

-- A French national who worked in France and retired to Morocco.
def frenchInMorocco : Person :=
  { status := .national .FR, residence := .thirdCountry, subjectToLegislation := true }
-- Covered under the default reading; not if residence also qualified nationals.
#guard coveredInOwnRight .statelessAndRefugees frenchInMorocco
#guard !coveredInOwnRight .everyone frenchInMorocco

-- A stateless person living and working in Germany is covered; the same person living outside
-- the Member States is not.
def statelessInGermany : Person :=
  { status := .stateless, residence := .memberState .DE, subjectToLegislation := true }
#guard coveredInOwnRight .statelessAndRefugees statelessInGermany
#guard !coveredInOwnRight .statelessAndRefugees
  { statelessInGermany with residence := .thirdCountry }

-- A Moroccan national who worked in Belgium and died there: not covered himself (Regulation
-- 1231/2010 is not modelled), but his widow, a Belgian national living in Belgium, is covered as
-- a survivor (Art. 2(2)).
def moroccanWorker : Person :=
  { status := .thirdCountryNational, residence := .memberState .BE, subjectToLegislation := true }
def belgianWidow : Person :=
  { status := .national .BE, residence := .memberState .BE, subjectToLegislation := false }
#guard !coveredInOwnRight .statelessAndRefugees moroccanWorker
#guard coveredAsSurvivor .statelessAndRefugees moroccanWorker belgianWidow
-- His Moroccan widow is not covered by Art. 2.
#guard !coveredAsSurvivor .statelessAndRefugees moroccanWorker
  { belgianWidow with status := .thirdCountryNational }
-- The Moroccan child of the French pensioner is covered as a member of the family.
#guard coveredAsFamilyMember .statelessAndRefugees frenchInMorocco

/-! ## Art. 3: matters covered -/

def today : Date := ⟨2026, 12, 12⟩
def in2029 : Date := ⟨2029, 3, 1⟩

def oldAgePension : NationalBenefit := { branch := some .oldAge }
def survivorsPension : NationalBenefit := { branch := some .survivors, contributory := false }
def socialAssistance : NationalBenefit := { branch := none, assistance := true }
-- A minimum income for older persons with the three features of Art. 70(2) (illustrative).
def minimumIncomeSNCB : NationalBenefit :=
  { branch := some .oldAge, contributory := false, assistance := true, sncbPurpose := true,
    sncbFinancing := true, listedInAnnexX := true }
def careAllowance : NationalBenefit := { branch := some .longTermCare }
def warVictims : NationalBenefit := { branch := some .invalidity, stateLiability := true }

#guard materiallyCovered today oldAgePension
#guard materiallyCovered today survivorsPension
#guard !materiallyCovered today socialAssistance
#guard materiallyCovered today minimumIncomeSNCB
#guard !materiallyCovered today warVictims
-- A long-term care allowance: covered in 2026 only if classified as a sickness benefit; covered
-- as such from 2 November 2028.
#guard !materiallyCovered today careAllowance
#guard materiallyCovered today { careAllowance with ltcAsSickness := true }
#guard materiallyCovered in2029 careAllowance
#guard materiallyCovered ⟨2028, 11, 2⟩ careAllowance
#guard !materiallyCovered ⟨2028, 11, 1⟩ careAllowance

/-! ## Art. 4: equality of treatment -/

-- A French rule granting a supplement to French nationals only: an Italian, a stateless person
-- or a refugee covered by the Regulation must receive it too.
#guard art4Breach true (ownNationalsOnly .FR) (.national .IT)
#guard art4Breach true (ownNationalsOnly .FR) .stateless
#guard !art4Breach true (ownNationalsOnly .FR) (.national .FR)
-- No breach towards a person the Regulation does not cover.
#guard !art4Breach false (ownNationalsOnly .FR) .thirdCountryNational

/-! ## Art. 5(a): benefits and income -/

-- Spain is competent. A Portuguese old-age pension of 400 (net 360), and the same pension
-- acquired by voluntary insurance.
def portuguesePension : Receipt := { origin := .memberState .PT, gross := 400, net := 360 }
def portugueseVoluntary : Receipt := { portuguesePension with voluntary := true }
def spanishRule : PensionCoordination.OverlapRule := { countsForeign := true }

-- For other legal effects (for example a means test), the Portuguese pension counts like a
-- Spanish one.
#guard effectApplies .ES .other spanishRule portuguesePension
#guard effectApplies .ES .other spanishRule portugueseVoluntary
-- For a Spanish rule to prevent overlapping of pensions: the compulsory pension counts (gross,
-- Art. 53(3)(b)), the voluntary one never (Art. 53(3)(c)).
#guard effectApplies .ES .pensionOverlapRule spanishRule portuguesePension
#guard PensionCoordination.taken spanishRule portuguesePension.item == 400
#guard !effectApplies .ES .pensionOverlapRule spanishRule portugueseVoluntary
#guard PensionCoordination.taken spanishRule portugueseVoluntary.item == 0
-- A rule that does not provide for foreign benefits takes none (Art. 53(3)(a)).
#guard !effectApplies .ES .pensionOverlapRule { countsForeign := false } portuguesePension
-- A pension from a third country: Art. 5 requires nothing.
#guard !effectApplies .ES .other spanishRule { portuguesePension with origin := .thirdCountry }
-- Income earned in Germany counts for a Spanish means test.
#guard effectApplies .ES .other spanishRule
  { origin := .memberState .DE, isIncome := true, equivalent := false, gross := 900, net := 700 }

/-! ## Art. 5(b): facts and events -/

-- A child born in Italy counts in France as if born in France; a period of insurance in Italy
-- does not go through Art. 5(b) but through aggregation (recital 10).
#guard factAssimilated ⟨.factOrEvent, .memberState .IT⟩
#guard !factAssimilated ⟨.period, .memberState .IT⟩
#guard !factAssimilated ⟨.factOrEvent, .thirdCountry⟩

/-! ## Art. 7: waiving of residence rules -/

-- An illustrative national rule: a French old-age pension of 1000, reduced to 800 if the
-- pensioner resides outside France, and by a further 50 for each member of the family living
-- outside France.
def frenchRule : Residences → Nat
  | ⟨.memberState .FR, fam⟩ => 1000 - 50 * (fam.filter (· != .memberState .FR)).length
  | ⟨_, fam⟩ => 800 - 50 * (fam.filter (· != .memberState .FR)).length

def frenchPension : ExportCase := { benefit := oldAgePension, institution := .FR }

#guard art7Applies today frenchPension
-- In Portugal the pension is paid in full; with a spouse living in Spain, still in full.
#guard amountPayable today frenchPension frenchRule ⟨.memberState .PT, []⟩ == 1000
#guard amountPayable today frenchPension frenchRule ⟨.memberState .PT, [.memberState .ES]⟩ == 1000
-- In Morocco, Art. 7 does not apply: the national rule gives 800.
#guard amountPayable today frenchPension frenchRule ⟨.thirdCountry, []⟩ == 800
-- In Portugal with a spouse in Morocco: the residence in Portugal is waived, not the residence of
-- the spouse in a third country.
#guard amountPayable today frenchPension frenchRule ⟨.memberState .PT, [.thirdCountry]⟩ == 950

-- A special non-contributory cash benefit is not exported (Art. 70(3)): the national rule
-- applies, and under Art. 70(4) it is provided only to residents of France, by the French
-- institution (illustrative amount 600).
def frenchSNCB : ExportCase := { benefit := minimumIncomeSNCB, institution := .FR }
def sncbRule : Residences → Nat
  | ⟨.memberState .FR, _⟩ => 600
  | _ => 0
#guard !art7Applies today frenchSNCB
#guard amountPayable today frenchSNCB sncbRule ⟨.memberState .FR, []⟩ == 600
#guard amountPayable today frenchSNCB sncbRule ⟨.memberState .PT, []⟩ == 0
-- Listed in Annex X but partly financed by contributions, so neither a special non-contributory
-- cash benefit nor social assistance: exported.
def contributoryListed : NationalBenefit :=
  { minimumIncomeSNCB with sncbFinancing := false, assistance := false, contributory := true }
#guard art7Applies today { frenchSNCB with benefit := contributoryListed }

-- A pre-retirement benefit is exported (recital 33).
#guard art7Applies today { benefit := { branch := some .preRetirement }, institution := .BE }

-- Unemployment benefits: only in the cases of Art. 63, within their limits, and with the cases
-- of the version applicable to the date of the claim.
def unemploymentBE : ExportCase :=
  { benefit := { branch := some .unemployment }, institution := .BE, unemploymentCase := .art64,
    claimDate := today }
#guard art7Applies today unemploymentBE
#guard !art7Applies today { unemploymentBE with withinLimits := false }
#guard !art7Applies today { unemploymentBE with unemploymentCase := .outside }
#guard art7Applies today { unemploymentBE with unemploymentCase := .art65a }
#guard !art7Applies in2029 { unemploymentBE with unemploymentCase := .art65a, claimDate := in2029 }
#guard art7Applies in2029 { unemploymentBE with unemploymentCase := .art64a, claimDate := in2029 }

-- Art. 58: a pensioner whose total pensions (300 from Italy, 200 from Spain) are below an
-- illustrative Italian minimum of 700 receives a supplement of 200 from Italy while residing
-- there, and none from Italy after moving to Spain.
def pensions : List (MemberState × Nat) := [(.IT, 300), (.ES, 200)]
#guard supplementFrom .IT .IT (some 700) pensions == 200
#guard supplementFrom .IT .ES (some 700) pensions == 0

/-! ## Arts. 8 and 9 -/

-- A more favourable provision of a bilateral convention, not included in Annex II: replaced.
#guard !conventionApplies { moreFavourable := true } true
#guard keepable { moreFavourable := true }
-- Included in Annex II for certain persons only.
#guard conventionApplies { moreFavourable := true, listedInAnnexII := true } false
def restrictedProvision : ConventionProvision :=
  { moreFavourable := true, listedInAnnexII := true, restrictedPersons := true }
#guard conventionApplies restrictedProvision true
#guard !conventionApplies restrictedProvision false

-- The lack of an insurance system under Art. 65a(1) is listed in Art. 9(1) only until
-- 1 November 2028 (the new Art. 65(3) still refers to a notification "pursuant to Article 9"
-- about self-employed persons, which is not modelled).
#guard notificationInOrder today ⟨[.legislationAndSchemes, .noInsuranceSystem65a], true⟩
#guard !notificationInOrder in2029 ⟨[.legislationAndSchemes, .noInsuranceSystem65a], true⟩
#guard notificationInOrder in2029 ⟨[.legislationAndSchemes, .minimumBenefits], true⟩
#guard !notificationInOrder in2029 ⟨[.legislationAndSchemes], false⟩
#guard notificationDue 2025 2026

/-! ## Art. 10: prevention of overlapping -/

-- Months counted from January 2000. Old-age rights of person 1: France on 2000 to 2014,
-- Germany on 2015 to 2029; a survivor's pension from Belgium on the periods of person 2.
def oldAgeFR : Right :=
  { state := .FR, branch := .oldAge, insured := 1, fromMonth := 0, toMonth := 180,
    compulsory := true, byRegulation := true }
def oldAgeDE : Right :=
  { state := .DE, branch := .oldAge, insured := 1, fromMonth := 180, toMonth := 360,
    compulsory := true, byRegulation := true }
def survivorBE : Right :=
  { state := .BE, branch := .survivors, insured := 2, fromMonth := 0, toMonth := 300,
    compulsory := true, byRegulation := true }
#guard !overlapBarred oldAgeFR oldAgeDE
#guard !overlapBarred oldAgeFR survivorBE
-- Unemployment benefits from two States for the same months of compulsory insurance.
def unemploymentFR : Right :=
  { state := .FR, branch := .unemployment, insured := 1, fromMonth := 300, toMonth := 324,
    compulsory := true, byRegulation := true }
#guard overlapBarred unemploymentFR { unemploymentFR with state := .LU }
-- The same months insured voluntarily in Luxembourg: outside Art. 10.
#guard !overlapBarred unemploymentFR { unemploymentFR with state := .LU, compulsory := false }
-- Two old-age pensions on the same months of compulsory insurance completed under Belgian and
-- French legislation (coinciding periods, 2010 to 2014): flagged by Art. 10, and Art. 12(3) to
-- (5) of Regulation 987/2009 give no rule for two compulsory periods. The model leaves open
-- whether the pensions chapter is "otherwise specified" here.
#guard overlapBarred { oldAgeFR with fromMonth := 120, toMonth := 180 }
  { oldAgeFR with state := .BE, fromMonth := 120, toMonth := 180 }
#guard PensionProcedure.takenIntoAccountBy ⟨.FR, .compulsory⟩ ⟨.BE, .compulsory⟩ ⟨none, none⟩
  == none

/-! ## Art. 14: voluntary insurance -/

-- A French national who worked in France for ten years, now employed in Germany and
-- compulsorily insured there, wants to join the French voluntary old-age insurance.
def employedInGermany : Situation :=
  { date := today, residence := .DE,
    employments := [{ state := .DE, employerSeat := .DE, timeShare := 100, payShare := 100 }] }
def frenchVoluntary : VoluntaryClaim :=
  { situation := employedInGermany, scheme := .FR, branch := .oldAge,
    compulsorilyInsured := true, activityStates := [.FR, .DE], lastActivity := some .DE,
    overlapAllowed := true }
#guard applicableLegislation employedInGermany == .DE
#guard mayJoin frenchVoluntary
-- Not if French legislation does not allow the overlapping, or if the person never worked in
-- France, or for sickness insurance (Art. 14(2)).
#guard !mayJoin { frenchVoluntary with overlapAllowed := false }
#guard !mayJoin { frenchVoluntary with activityStates := [.DE] }
#guard !mayJoin { frenchVoluntary with branch := .sickness }
-- A residence condition: the former worker in France residing in Germany satisfies it
-- (Art. 14(4) with Art. 5(b)); a person who never worked in France does not.
#guard mayJoin { frenchVoluntary with condition := .residence }
#guard !admissionMet { frenchVoluntary with condition := .residence, activityStates := [.DE] }
-- A minimum of 60 months: met by aggregation with 24 months in France and 48 in Germany.
#guard admissionMet
  { frenchVoluntary with
    condition := .minimumPeriods 60, activityStates := [.DE], periods := [24, 48] }
-- A person no longer compulsorily insured anywhere, already in the Belgian voluntary scheme for
-- old age, may not also join the French one.
#guard !mayJoin
  { frenchVoluntary with compulsorilyInsured := false, otherVoluntaryScheme := some .BE }
#guard mayJoin { frenchVoluntary with compulsorilyInsured := false, otherVoluntaryScheme := none }
-- Only a voluntary scheme exists in the branch in Germany: Title II decides (German legislation
-- applies), so the German scheme, not the French one.
#guard mayJoin
  { frenchVoluntary with scheme := .DE, onlyVoluntaryScheme := true, compulsorilyInsured := false }
#guard !mayJoin { frenchVoluntary with onlyVoluntaryScheme := true }

/-! ## Art. 66: pre-retirement benefits -/

-- A benefit from age 60 for workers who stopped working, until the old-age pension.
def preRetirementBenefit : CashBenefitFeatures :=
  { fromSpecifiedAge := true, afterReducedActivity := true, untilPensionAge := true,
    beforeNormalAge := true, continuesAsOldAge := false }
#guard preRetirementBenefit.isPreRetirement
-- A benefit that continues as an old-age pension is an early old-age benefit.
#guard !({ preRetirementBenefit with continuesAsOldAge := true }).isPreRetirement
#guard ({ preRetirementBenefit with continuesAsOldAge := true }).isEarlyOldAge
-- Conditional on availability to the employment services: an unemployment-type benefit.
#guard !({ preRetirementBenefit with availabilityRequired := true }).isPreRetirement
-- 10 years of insurance required; 8 in Belgium, 15 in the Netherlands: no aggregation.
#guard !preRetirementQualifies .literal .insurance 120 96 180
#guard preRetirementQualifies .literal .insurance 120 132 0

/-! ## Art. 87: transitional provisions -/

def may2010 : Date := generalApplication

-- A contingency in 2008 gives rights from 1 May 2010, one in 2011 from its date.
#guard rightsFrom may2010 ⟨2008, 3, 1⟩ == may2010
#guard rightsFrom may2010 ⟨2011, 7, 1⟩ == ⟨2011, 7, 1⟩
-- Periods before 1 May 2010 count (Art. 87(2)).
def career : List DatedPeriod :=
  [⟨.FR, ⟨1990, 9, 1⟩, 120⟩, ⟨.DE, ⟨2000, 9, 1⟩, 108⟩, ⟨.DE, ⟨2010, 5, 1⟩, 60⟩]
#guard countedMonths career == 288
#guard monthsFrom may2010 career == 60

-- 1 May 2010 is a Saturday; the two years end on Tuesday 1 May 2012, or on 2 May 2012 where
-- 1 May is a public holiday.
#guard may2010.weekday == .saturday
#guard requestDeadline [] may2010 == ⟨2012, 5, 1⟩
#guard requestDeadline [⟨2012, 5, 1⟩] may2010 == ⟨2012, 5, 2⟩

-- A pension suspended because the pensioner lived in another Member State, request on 1 May
-- 2012: resumed from 1 May 2010, no limitation.
def suspended : Request := { prior := .suspended, lodged := ⟨2012, 5, 1⟩ }
#guard effect [] may2010 suspended == some ⟨may2010, false⟩
-- The same request on 2 May 2012 is late, unless 1 May was a public holiday.
#guard effect [] may2010 { suspended with lodged := ⟨2012, 5, 2⟩ } ==
  some ⟨⟨2012, 5, 2⟩, true⟩
#guard effect [⟨2012, 5, 1⟩] may2010 { suspended with lodged := ⟨2012, 5, 2⟩ } ==
  some ⟨may2010, false⟩
-- A late request with a more favourable national rule going back to 1 January 2012.
#guard effect [] may2010
    { suspended with lodged := ⟨2013, 3, 15⟩, nationalEarlier := some ⟨2012, 1, 1⟩ } ==
  some ⟨⟨2012, 1, 1⟩, true⟩
-- Rights settled by a lump sum are not revived; a pension review is always open.
#guard effect [] may2010 { suspended with lumpSum := true } == none
#guard effect [] may2010 { prior := .pensionProvided, lumpSum := true, lodged := ⟨2011, 1, 1⟩ } ==
  some ⟨may2010, false⟩

-- Art. 87(8): the three months end on Sunday 1 August 2010, extended to Monday 2 August.
#guard request87_8Deadline [] may2010 == ⟨2010, 8, 2⟩
#guard request87_8From [] may2010 ⟨2010, 8, 2⟩ == may2010
#guard request87_8From [] may2010 ⟨2010, 8, 3⟩ == ⟨2010, 9, 1⟩
-- Legislation of Belgium under 1408/71, of Luxembourg under 883/2004: Belgium until 1 May 2020
-- at the latest; from 1 September 2010 after a late request; from a change of situation.
def t87_8 : Transition := transition87_8 [] may2010 .BE .LU none none
#guard t87_8.legislationOn ⟨2015, 1, 1⟩ == .BE
#guard t87_8.legislationOn ⟨2020, 5, 1⟩ == .BE
#guard t87_8.legislationOn ⟨2020, 5, 2⟩ == .LU
#guard (transition87_8 [] may2010 .BE .LU none (some ⟨2010, 8, 3⟩)).legislationOn ⟨2010, 8, 31⟩
  == .BE
#guard (transition87_8 [] may2010 .BE .LU none (some ⟨2010, 8, 3⟩)).legislationOn ⟨2010, 9, 1⟩
  == .LU
#guard (transition87_8 [] may2010 .BE .LU (some ⟨2013, 4, 1⟩) none).legislationOn ⟨2013, 4, 1⟩
  == .LU

-- Art. 87(10) and (10a).
#guard !luxembourgArt65Applies may2010 ⟨2012, 4, 30⟩ none
#guard luxembourgArt65Applies may2010 ⟨2012, 5, 1⟩ none
#guard luxembourgArt65Applies may2010 ⟨2011, 1, 1⟩ (some ⟨2011, 1, 1⟩)
#guard !annexIIIEntryCeased may2010 ⟨2014, 4, 30⟩ .ES
#guard annexIIIEntryCeased may2010 ⟨2014, 5, 1⟩ .ES
#guard !annexIIIEntryCeased may2010 ⟨2020, 1, 1⟩ .FR

/-! ## Art. 87a: Regulation 465/2012 -/

#guard request87aFrom ⟨2012, 9, 29⟩ == ⟨2012, 6, 28⟩
#guard request87aFrom ⟨2012, 9, 30⟩ == ⟨2012, 10, 1⟩
#guard lastDay87a == ⟨2022, 6, 28⟩
#guard (transition87a .DE .NL none none).legislationOn ⟨2022, 6, 28⟩ == .DE
#guard (transition87a .DE .NL none none).legislationOn ⟨2022, 6, 29⟩ == .NL
#guard (transition87a .DE .NL none (some ⟨2012, 8, 1⟩)).legislationOn ⟨2012, 7, 1⟩ == .NL

/-! ## Art. 87b: Regulation 2026/2359 -/

-- Art. 87b(1) to (3): a contingency of 2027 gives rights under a provision applying from
-- 2 November 2028 from that date; periods completed before it count.
#guard rightsFrom reformDate ⟨2027, 6, 1⟩ == reformDate
#guard rightsFrom reformDate ⟨2029, 1, 15⟩ == ⟨2029, 1, 15⟩
#guard countedMonths career == 288
#guard monthsFrom reformDate career == 0
-- Requests until 2 January 2029 are deemed submitted on 2 November 2028.
#guard request87bFrom ⟨2029, 1, 2⟩ == reformDate
#guard request87bFrom ⟨2029, 1, 3⟩ == ⟨2029, 2, 1⟩
#guard (transition87b .FR .BE none none).legislationOn ⟨2036, 11, 2⟩ == .FR
#guard (transition87b .FR .BE none none).legislationOn ⟨2036, 11, 3⟩ == .BE
#guard (transition87b .FR .BE none (some ⟨2028, 12, 1⟩)).legislationOn reformDate == .BE

-- A posting from France to Germany that began on 1 September 2028, of an employee recruited for
-- it after two months under French legislation. Art. 87b(4), third subparagraph, keeps the old
-- Art. 12 (one month, as read in `SocialSecurity`) and France on 1 March 2029; without the date
-- of sending, `applicableLegislation` takes the date of the situation, so the new Art. 12 (three
-- months required) and Germany.
def recruitedPosting : Posting :=
  { sending := .FR, host := .DE, anticipatedMonths := 12, recruitedForPosting := true,
    priorMonths := 2 }
def postedIn2029 : Situation :=
  { date := in2029, residence := .FR, posting := some recruitedPosting }
#guard applicableLegislation postedIn2029 == .DE
#guard applicableLegislation
  { postedIn2029 with posting := some { recruitedPosting with sentOn := some ⟨2028, 9, 1⟩ } } == .FR
#guard postingKeepsSending ⟨2028, 9, 1⟩ recruitedPosting
#guard !postingKeepsSending ⟨2028, 11, 2⟩ recruitedPosting

-- Long-term care and family benefits: the old chapters for applications or births before
-- 2 November 2028.
#guard ltcVersion ⟨2028, 10, 15⟩ == .current
#guard ltcVersion ⟨2028, 11, 2⟩ == .reformed
#guard familyVersion ⟨2028, 11, 1⟩ == .current

-- Unemployment: a frontier worker who claimed on 1 October 2028 stays under the old Chapter 6 in
-- 2029; one who claimed in 2029 (by default `claimDate` is the date of the situation) gets the
-- new one.
def frontierWorker : UnemployedPerson :=
  { date := in2029, residence := .FR, competent := .BE, kind := .wholly, frontierWorker := true }
#guard art65Version frontierWorker == .reformed
#guard unemploymentVersion ⟨2028, 10, 1⟩ .BE false true == .current
-- Luxembourg: the old Art. 65 until 2 November 2031 (2033 if prolonged).
#guard unemploymentVersion ⟨2031, 11, 2⟩ .LU false true == .current
#guard unemploymentVersion ⟨2031, 11, 3⟩ .LU false true == .reformed
#guard unemploymentVersion ⟨2031, 11, 3⟩ .LU true true == .current
#guard unemploymentVersion ⟨2031, 11, 3⟩ .LU false false == .reformed

end EuLaw.Social.CoordinationPrinciplesTests
