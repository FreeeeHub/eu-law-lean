import EuLawLean.Social.UnemploymentBenefits

/-!
# Tests: unemployment benefits under Regulation (EC) No 883/2004 (Arts. 60a to 64a)

Concrete cases checked at build time. Claims dated before 2 November 2028 follow the previous
text of Title III, Chapter 6, claims dated from then the text as amended by Regulation (EU)
2026/2359 (Art. 87b(6)). Qualifying periods, entitlement durations and salaries are illustrative,
not actual national figures.
-/

namespace EuLaw.Social.UnemploymentBenefitsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.UnemploymentBenefits

def today : Date := ⟨2026, 12, 12⟩
def in2029 : Date := ⟨2029, 3, 1⟩

/-! ## Version: the date of the claim (Art. 87b(6), Art. 91) -/

#guard chapterVersion today == .current
#guard chapterVersion ⟨2028, 11, 1⟩ == .current
#guard chapterVersion ⟨2028, 11, 2⟩ == .reformed
-- A person last employed in Luxembourg claims in March 2029. Reading used: the new Art. 64
-- applies, six months of export; under the other reading of Art. 87b(6), the previous
-- Arts. 61 to 64 still apply until 2 November 2031, three months.
#guard exportMonths in2029 12 == 6
#guard chapterVersionLuxembourgBlock true false in2029 == .current
#guard chapterVersionLuxembourgBlock true false ⟨2031, 11, 3⟩ == .reformed
#guard chapterVersionLuxembourgBlock true true ⟨2031, 11, 3⟩ == .current

/-! ## Aggregation and competence (Arts. 60a and 61) -/

/-- Ten years of employment in Spain, then three weeks (no whole month) in France; the claim is
    made in France, whose legislation requires twelve months of employment. -/
def shortLastJob : Claim :=
  { claimDate := today, claimedIn := .FR, required := .employment, qualifyingMonths := 12,
    career := [{ state := .FR, kind := .employment, months := 0 },
               { state := .ES, kind := .employment, months := 120 }] }

-- Previous Art. 61(2): the most recent period is French, so France aggregates and the person is
-- entitled there.
#guard competentState shortLastJob == .FR
#guard aggregationAllowed shortLastJob
#guard entitled shortLastJob
-- New Art. 61(2): less than one month in France, at least one in Spain: Spain is competent, and
-- entitled under Spanish periods alone.
def shortLastJob2029 : Claim := { shortLastJob with claimDate := in2029 }
#guard art61 shortLastJob2029 == (.para2, .ES)
#guard competentState shortLastJob2029 == .ES
#guard entitled shortLastJob2029
-- New Art. 61(3): less than one month in Spain as well: France is competent and aggregates.
def twoShortJobs : Claim :=
  { shortLastJob2029 with
    career := [{ state := .FR, kind := .employment, months := 0 },
               { state := .ES, kind := .employment, months := 0 },
               { state := .PT, kind := .employment, months := 60 }] }
#guard art61 twoShortJobs == (.para3, .FR)
#guard entitled twoShortJobs
-- Art. 65(2), (3) and (5) cases are outside Art. 61(1): the State designated by Art. 65 stays.
#guard art61 { shortLastJob2029 with art65Case := true } == (.art65, .FR)

/-- Two years in Germany, then six months in Austria; the claim is made in Austria. -/
def germanyAustria : Claim :=
  { claimDate := today, claimedIn := .AT, required := .employment, qualifyingMonths := 12,
    career := [{ state := .AT, kind := .employment, months := 6 },
               { state := .DE, kind := .employment, months := 24 }] }

-- Both texts: Austria aggregates the German periods (6 + 24 months).
#guard ownMonths .AT germanyAustria.career == 6
#guard aggregatedMonths .current .AT .employment germanyAustria.career == 30
#guard entitled germanyAustria
#guard art61 { germanyAustria with claimDate := in2029 } == (.para1, .AT)
#guard entitled { germanyAustria with claimDate := in2029 }
-- Previous Art. 61(2): a claim made in Germany, whose periods are not the most recent, gets no
-- aggregation; 24 German months are enough for 12, not for 30.
#guard !aggregationAllowed { germanyAustria with claimedIn := .DE }
#guard entitled { germanyAustria with claimedIn := .DE }
#guard !entitled { germanyAustria with claimedIn := .DE, qualifyingMonths := 30 }

/-- Art. 60a: the German months did not count for unemployment benefits under German law (for
    example because the activity was not covered by its unemployment scheme). -/
def uncovered : Claim :=
  { germanyAustria with
    career := [{ state := .AT, kind := .employment, months := 6 },
               { state := .DE, kind := .employment, months := 24,
                 countsForUnemployment := false }] }

-- Previous Art. 61(1) still aggregates them; the new Art. 60a does not.
#guard aggregatedMonths .current .AT .employment uncovered.career == 30
#guard aggregatedMonths .reformed .AT .employment uncovered.career == 6
#guard entitled uncovered
#guard !entitled { uncovered with claimDate := in2029 }

-- Previous Art. 61(1), second subparagraph: a legislation that requires periods of insurance
-- counts a foreign period of employment only if it would have been a period of insurance.
def insuranceRequired : Claim :=
  { germanyAustria with
    required := .insurance
    career := [{ state := .AT, kind := .insurance, months := 6 },
               { state := .DE, kind := .employment, months := 24 }] }
#guard aggregatedMonths .current .AT .insurance insuranceRequired.career == 6
#guard aggregatedMonths .current .AT .insurance
  [{ state := .AT, kind := .insurance, months := 6 },
   { state := .DE, kind := .employment, months := 24, insuranceEquivalent := true }] == 30
#guard aggregatedMonths .reformed .AT .insurance insuranceRequired.career == 30

/-! ## Calculation of benefits (Art. 62) -/

/-- Two months in France at 3 000 euros, after ten months in Germany at 4 000 euros, most recent
    first. -/
def frenchMonths : List PayMonth :=
  List.replicate 2 { state := .FR, pay := 3000 } ++ List.replicate 10 { state := .DE, pay := 4000 }

/-- A person living and last working in France. -/
def frenchWorker : UnemployedPerson :=
  { date := today, residence := .FR, competent := .FR, kind := .wholly, frontierWorker := false }

-- Art. 62(1) and (2): France takes only the two French months, although its (illustrative)
-- twelve-month reference period covers ten German months.
#guard basisSalaries frenchWorker 12 frenchMonths == [3000, 3000]
#guard averagePay (basisSalaries frenchWorker 12 frenchMonths) == 3000
-- Only the last activity: earlier French months, before the German ones, are not added.
#guard art62Salaries .FR 12 (frenchMonths ++ [{ state := .FR, pay := 9000 }]) == [3000, 3000]

/-- A frontier worker living in Belgium, last employed in the Netherlands. -/
def frontier : UnemployedPerson :=
  { date := today, residence := .BE, competent := .NL, kind := .wholly,
    frontierWorker := true, uninterruptedWeeks := 30 }

def frontierMonths : List PayMonth :=
  List.replicate 6 { state := .NL, pay := 3500 } ++ List.replicate 6 { state := .BE, pay := 2800 }

-- Art. 62(3): Belgium pays (Art. 65(5)(a), previous text) on the Dutch salary.
#guard art62_3 frontier
#guard basisSalaries frontier 12 frontierMonths == List.replicate 6 3500
-- Claimed in 2029 with 30 weeks in the Netherlands: the Netherlands pays, on its own salaries.
#guard !art62_3 { frontier with date := in2029, claimDate := in2029 }
#guard basisSalaries { frontier with date := in2029, claimDate := in2029 } 12 frontierMonths
  == List.replicate 6 3500

/-! ## Waiving of residence rules (Art. 63) -/

#guard residenceRulesWaived .current .art65a
#guard !residenceRulesWaived .current .art64a
#guard residenceRulesWaived .reformed .art64a
#guard !residenceRulesWaived .reformed .art65a

/-! ## Unemployed persons going to another Member State (Art. 64) -/

/-- Claim made in December 2026 with ten months of entitlement left; five weeks available in the
    competent State; the person stops being available on 4 January 2027 and registers abroad
    on 8 January. -/
def seeker : JobSearch :=
  { claimDate := today, weeksAvailable := 5, ceased := ⟨2027, 1, 4⟩,
    registered := ⟨2027, 1, 8⟩, remainingMonths := 10 }

-- Previous text: three months, until 4 April 2027; benefits from 4 January.
#guard departureAllowed seeker
#guard benefitsFrom seeker == ⟨2027, 1, 4⟩
#guard retainedMonths seeker == 3
#guard retentionEnd seeker == ⟨2027, 4, 4⟩
#guard exportedMonths seeker == 3
-- Art. 64(1)(c): an extension of five months stops at six.
#guard retainedMonths { seeker with extensionMonths := 5, totalExtensionMonths := 5 } == 6
-- Art. 64(1)(b): registered after eleven days: benefits only from the registration.
#guard benefitsFrom { seeker with registered := ⟨2027, 1, 15⟩ } == ⟨2027, 1, 15⟩
#guard benefitsFrom { seeker with registered := ⟨2027, 1, 15⟩,
                                  registrationDelayExtended := true } == ⟨2027, 1, 4⟩
-- Art. 64(1)(a): three weeks only, without authorisation: no export.
#guard exportedMonths { seeker with weeksAvailable := 3 } == 0
#guard exportedMonths { seeker with weeksAvailable := 3, earlyDepartureAuthorised := true } == 3
-- Art. 64(2): return on the last day keeps the entitlement, the day after loses it.
#guard keepsEntitlement { seeker with returnDate := some ⟨2027, 4, 4⟩ }
#guard !keepsEntitlement { seeker with returnDate := some ⟨2027, 4, 5⟩ }
#guard keepsEntitlement { seeker with returnDate := some ⟨2027, 4, 5⟩, lateReturnAllowed := true }
#guard !keepsEntitlement seeker
-- Art. 64(3), previous text: two months already used since the last job leave one.
#guard retainedMonths { seeker with alreadyRetainedMonths := 2 } == 1

/-- The same person, with a claim made on 1 December 2028. -/
def seeker2028 : JobSearch :=
  { seeker with claimDate := ⟨2028, 12, 1⟩, ceased := ⟨2029, 1, 4⟩, registered := ⟨2029, 1, 8⟩ }

-- New text: six months, until 4 July 2029; extendable to the end of entitlement (ten months).
#guard retainedMonths seeker2028 == 6
#guard retentionEnd seeker2028 == ⟨2029, 7, 4⟩
#guard retainedMonths { seeker2028 with extensionMonths := 4, totalExtensionMonths := 4 } == 10
#guard retainedMonths { seeker2028 with remainingMonths := 4 } == 4
#guard retainedMonths { seeker2028 with alreadyRetainedMonths := 2 } == 4
-- Art. 87b(6): a claim made on 31 October 2028 keeps three months, even for a departure in 2029.
#guard retainedMonths { seeker2028 with claimDate := ⟨2028, 10, 31⟩ } == 3

/-! ## Art. 64a -/

-- Art. 64a(1): Spain, competent under Art. 61(2), pays six months to the person available to the
-- French employment services; nothing without that availability or under the previous text.
#guard art64a1Months shortLastJob2029 seeker2028 true == 6
#guard art64a1Months shortLastJob2029 seeker2028 false == 0
#guard art64a1Months shortLastJob seeker true == 0
#guard art64a1Months germanyAustria seeker2028 true == 0
-- Art. 64a(2): job search in a third State, with four weeks available in France first.
#guard art64a2Months shortLastJob2029 seeker2028 == 6
#guard art64a2Months shortLastJob2029 { seeker2028 with weeksAvailable := 2 } == 0

end EuLaw.Social.UnemploymentBenefitsTests
