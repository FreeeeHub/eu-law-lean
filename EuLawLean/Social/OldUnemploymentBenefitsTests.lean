import EuLawLean.Social.OldUnemploymentBenefits

/-!
# Tests: unemployment benefits under Regulation (EEC) No 1408/71 (Arts. 67 to 71a)

Concrete cases checked at build time. The cases under 1408/71 are dated 2008 or 2009, before
1 May 2010. The comparisons with Regulation 883/2004 pass a claim date to the successor modules:
a date before 2 November 2028 selects the previous text of Title III, Chapter 6, a date from then
the text as amended by Regulation (EU) 2026/2359 (Art. 87b(6)). Qualifying periods, durations,
wages and amounts are illustrative, not actual national figures.
-/

namespace EuLaw.Social.OldUnemploymentBenefitsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.UnemploymentBenefits
open EuLaw.Social.OldUnemploymentBenefits

def in2009 : Date := ⟨2009, 3, 1⟩
def today : Date := ⟨2026, 12, 12⟩
def in2029 : Date := ⟨2029, 3, 1⟩

/-! ## When the Chapter applies -/

-- Between Member States, Chapter 6 governs claims until 30 April 2010; with Switzerland until
-- 31 March 2012.
#guard governs .union in2009
#guard !governs .union ⟨2010, 5, 1⟩
#guard governs .swiss ⟨2011, 6, 1⟩
#guard !governs .swiss ⟨2012, 4, 1⟩

/-! ## Unemployed persons who resided in another Member State (Arts. 71 and 71a) -/

/-- A frontier worker living in Belgium, last employed in the Netherlands, wholly unemployed. -/
def frontier : Unemployed71 :=
  { residence := .BE, competent := .NL, kind := .wholly, frontierWorker := true }

-- Art. 71(1)(a)(ii): Belgium pays, at its own expense; Art. 67(3) does not apply to the claim.
#guard provision71 frontier == .aII
#guard state71 frontier == .BE
#guard art67Exception frontier
-- Art. 71(1)(a)(i): partially unemployed, the Netherlands pays, and no claim in Belgium (para. 2).
#guard state71 { frontier with kind := .partially } == .NL
#guard barredInResidence { frontier with kind := .partially }
#guard !barredInResidence frontier
-- Previous Art. 65 of 883/2004: Belgium pays too, but the Netherlands reimburses three months,
-- five with twelve months of activity there in the last 24 (Art. 65(6) and (7)).
#guard unemploymentState (toPerson frontier today) == .BE
#guard reimbursementMonths (toPerson frontier today) == 3
#guard reimbursementMonths { toPerson frontier today with monthsInLast24 := 12 } == 5

/-- Case 1/85 Miethe: the same worker kept personal and business links in the Netherlands and
    stays available to the Dutch employment services. -/
def miethe : Unemployed71 :=
  { frontier with atypicalLinks := true, availableIn := .competentState }

-- Art. 71(1)(b)(i): the Netherlands pays; Art. 71(2): no claim in Belgium.
#guard provision71 miethe == .bI
#guard state71 miethe == .NL
#guard barredInResidence miethe
-- Case C-443/11 Jeltes: under the previous Art. 65 of 883/2004, Belgium pays.
#guard unemploymentState (toPerson miethe today) == .BE
-- New Art. 65(2)(c), claimed in 2029: with 30 uninterrupted weeks in the Netherlands, the
-- Netherlands pays again; with 10 weeks, Belgium.
#guard unemploymentState { toPerson miethe in2029 with uninterruptedWeeks := 30 } == .NL
#guard unemploymentState { toPerson miethe in2029 with uninterruptedWeeks := 10 } == .BE
-- An atypical frontier worker who registers in Belgium falls under Art. 71(1)(b)(ii): Belgium.
#guard state71 { miethe with availableIn := .residenceState } == .BE

/-- A worker other than a frontier worker: resided in Portugal, worked in France for months
    without returning weekly. -/
def seasonalPT : Unemployed71 :=
  { residence := .PT, competent := .FR, kind := .wholly, frontierWorker := false }

-- Art. 71(1)(b): he chooses; available in France, France pays; back in Portugal, Portugal pays.
#guard state71 { seasonalPT with availableIn := .competentState } == .FR
#guard state71 seasonalPT == .PT
-- Previous Art. 65(2) of 883/2004: the same choice, through returning or not.
#guard unemploymentState (toPerson { seasonalPT with availableIn := .competentState } today) == .FR
#guard unemploymentState (toPerson seasonalPT today) == .PT

-- Art. 71a(2): a civil servant living in Belgium and working in the Netherlands is paid by the
-- Netherlands, wholly or partially unemployed.
#guard state71 { frontier with civilServant := true } == .NL
#guard !art67Exception { frontier with civilServant := true }

-- Art. 87(8) of 883/2004 (Jeltes, point 3): the Miethe worker paid by the Netherlands on
-- 1 May 2010 keeps Dutch benefits while the situation is unchanged, until 30 April 2020 at most,
-- unless a request to switch has taken effect.
#guard mietheTransition true none ⟨2015, 1, 1⟩
#guard !mietheTransition true none ⟨2020, 5, 1⟩
#guard !mietheTransition false none ⟨2015, 1, 1⟩
#guard !mietheTransition true (some ⟨2012, 1, 1⟩) ⟨2015, 1, 1⟩

/-! ## Aggregation of periods (Art. 67) -/

/-- A claim in Germany, whose (illustrative) legislation requires twelve months of employment:
    two months of employment in Germany, most recent, after two years as a self-employed person
    in Austria. -/
def afterSelfEmployment : Claim67 :=
  { claimedIn := .DE, required := .employment, qualifyingMonths := 12,
    career := [{ spell := { state := .DE, kind := .employment, months := 2 } },
               { spell := { state := .AT, kind := .selfEmployment, months := 24 },
                 asEmployed := false }] }

-- Art. 67(2): the Austrian self-employment does not count: two months, not entitled. The
-- previous Art. 61(1) of 883/2004 counts it: 26 months, entitled.
#guard lastCondition67 afterSelfEmployment
#guard aggregated67 .DE .employment afterSelfEmployment.career == 2
#guard !entitled67 afterSelfEmployment
#guard aggregatedMonths .current .DE .employment (toClaim afterSelfEmployment today).career == 26
#guard entitled (toClaim afterSelfEmployment today)

/-- The same person, with two years of employment in Austria. -/
def afterEmployment : Claim67 :=
  { afterSelfEmployment with
    career := [{ spell := { state := .DE, kind := .employment, months := 2 } },
               { spell := { state := .AT, kind := .employment, months := 24 } }] }

#guard aggregated67 .DE .employment afterEmployment.career == 26
#guard entitled67 afterEmployment
-- Art. 67(3): if the most recent period was completed in Austria, no aggregation in Germany.
#guard !entitled67 { afterEmployment with career := afterEmployment.career.reverse }
#guard !entitled (toClaim { afterEmployment with career := afterEmployment.career.reverse } today)

-- Art. 67(1): Austria requires periods of insurance; German employment counts only if it would
-- have been insurance under Austrian legislation, and Austrian-type insurance completed as a
-- self-employed person not at all.
#guard aggregated67 .AT .insurance
  [{ spell := { state := .DE, kind := .employment, months := 24 } }] == 0
#guard aggregated67 .AT .insurance
  [{ spell := { state := .DE, kind := .employment, months := 24, insuranceEquivalent := true } }]
  == 24
#guard aggregated67 .AT .insurance
  [{ spell := { state := .DE, kind := .insurance, months := 24 }, asEmployed := false }] == 0

/-- Art. 67(3): the frontier worker of Art. 71(1)(a)(ii) claims in Belgium after two years in
    the Netherlands only; the condition of the last period does not apply. -/
def frontierClaim : Claim67 :=
  { claimedIn := .BE, required := .employment, qualifyingMonths := 12, art71 := some frontier,
    career := [{ spell := { state := .NL, kind := .employment, months := 24 } }] }

#guard lastCondition67 frontierClaim
#guard entitled67 frontierClaim
#guard !entitled67 { frontierClaim with art71 := none }
#guard !entitled67 { frontierClaim with art71 := some { frontier with civilServant := true } }
-- A claim made in the Netherlands, the competent State, gets no exception (there the condition
-- is met anyway, the last period being Dutch).
#guard exception67 frontierClaim
#guard !exception67 { frontierClaim with claimedIn := .NL }

-- Art. 67(4): an illustrative duration of half the months of employment, at most 24 months.
#guard duration67 (fun n => min 24 (n / 2)) afterEmployment == 13
#guard duration67 (fun n => min 24 (n / 2))
  { afterEmployment with career := afterEmployment.career.reverse } == 1

/-! ## Calculation of benefits (Art. 68) -/

def frontierMonths : List PayMonth :=
  List.replicate 6 { state := .NL, pay := 3500 } ++ List.replicate 6 { state := .BE, pay := 2800 }

-- Art. 68(1) and Fellinger: Belgium pays the frontier worker, who never worked there, on the
-- Dutch wages, as under the previous Art. 62(3) of 883/2004. The letter of Art. 68(1) alone
-- would give the normal Belgian wage for a similar job (an illustrative 2 600 euros).
#guard basis71 frontier 12 frontierMonths 0 2600 == .lastWages (List.replicate 6 3500)
#guard basisSalaries (toPerson frontier today) 12 frontierMonths == List.replicate 6 3500
#guard basis68 .BE 12 frontierMonths 0 2600 == .normalWage 2600

def frenchMonths : List PayMonth := List.replicate 8 { state := .FR, pay := 2500 }

-- Art. 68(1): the Portuguese worker back in Portugal (Art. 71(1)(b)(ii)), not employed there:
-- the normal Portuguese wage for a similar job (an illustrative 1 100 euros). Under the previous
-- Art. 62(3) of 883/2004, the French wages.
#guard basis71 seasonalPT 12 frenchMonths 0 1100 == .normalWage 1100
#guard basisSalaries (toPerson seasonalPT today) 12 frenchMonths == List.replicate 8 2500
-- Available in France (Art. 71(1)(b)(i)) after 32 weeks of employment there: the French wages.
#guard basis71 { seasonalPT with availableIn := .competentState } 12 frenchMonths 32 1100
  == .lastWages (List.replicate 8 2500)
-- The Netherlands, for the partially unemployed frontier worker employed there for 26 weeks:
-- the Dutch wages only. Three weeks only: the normal wage.
#guard basis68 .NL 12 frontierMonths 26 3000 == .lastWages (List.replicate 6 3500)
#guard basis68 .NL 12 frontierMonths 3 3000 == .normalWage 3000

-- Art. 68(2): a person insured in France, with a spouse in France, a child in Portugal and a
-- child in Spain for whom the other parent receives Spanish unemployment benefits: two members.
#guard family68 .FR [{ residence := .FR }, { residence := .PT },
  { residence := .ES, countedForAnother := true }] == 2

/-! ## Unemployed persons going to another Member State (Arts. 69 and 70) -/

/-- Wholly unemployed in France, ten months of entitlement left, five weeks available in France,
    stops being available on 5 January 2009 and registers in Spain on 9 January. -/
def seeker : JobSearch69 :=
  { search := { claimDate := ⟨2008, 12, 1⟩, weeksAvailable := 5, ceased := ⟨2009, 1, 5⟩,
                registered := ⟨2009, 1, 9⟩, remainingMonths := 10 } }

-- Art. 69(1): three months, until 5 April 2009, from 5 January (registered within seven days).
#guard retained69 seeker == 3
#guard exported69 seeker == 3
#guard end69 seeker == ⟨2009, 4, 5⟩
#guard benefitsFrom seeker.search == ⟨2009, 1, 5⟩
-- Previous Art. 64 of 883/2004 on the same facts: three months too, but extendable to six.
#guard retainedMonths seeker.search == 3
#guard retainedMonths { seeker.search with extensionMonths := 3, totalExtensionMonths := 3 } == 6
-- New Art. 64 (claim in 2029): six months.
#guard retainedMonths { seeker.search with claimDate := in2029 } == 6
-- Art. 69(1)(a): three weeks in France without authorisation: nothing.
#guard exported69 { seeker with search := { seeker.search with weeksAvailable := 3 } } == 0
-- Art. 69(1)(c): two months of entitlement left: two months.
#guard retained69 { seeker with search := { seeker.search with remainingMonths := 2 } } == 2
-- Art. 69(1)(c): a seasonal worker whose season ends a month and a half after he ceased to be
-- available (one whole month): one month, until 5 February 2009; a longer season changes nothing.
#guard retained69 { seeker with seasonMonths := some 1 } == 1
#guard exported69 { seeker with seasonMonths := some 1 } == 1
#guard end69 { seeker with seasonMonths := some 1 } == ⟨2009, 2, 5⟩
#guard retained69 { seeker with seasonMonths := some 5 } == 3

-- Art. 69(2): back on 5 April 2009, seven months left; on 6 April, nothing (Testa), unless the
-- time limit is extended; a more favourable national law does not help, unlike under Art. 64(2).
def back (d : Date) : JobSearch69 :=
  { seeker with search := { seeker.search with returnDate := some d } }
#guard keeps69 (back ⟨2009, 4, 5⟩)
#guard afterStay69 (back ⟨2009, 4, 5⟩) 3 == 7
#guard afterStay69 (back ⟨2009, 4, 6⟩) 3 == 0
#guard afterStay69 { back ⟨2009, 4, 6⟩ with
  search := { (back ⟨2009, 4, 6⟩).search with lateReturnAllowed := true } } 3 == 7
-- Back on 5 February 2009, after one month of benefits in Spain: nine months left.
#guard afterStay69 (back ⟨2009, 2, 5⟩) 1 == 9
#guard !keeps69 { back ⟨2009, 4, 6⟩ with
  search := { (back ⟨2009, 4, 6⟩).search with moreFavourableReturn := true } }
#guard keepsEntitlement { (back ⟨2009, 4, 6⟩).search with moreFavourableReturn := true }

-- Art. 69(3): after a first stay of one month, a second departure before any new employment
-- gives nothing; the previous Art. 64(3) of 883/2004 leaves two months of the total.
#guard exported69 { seeker with alreadyInvoked := true } == 0
#guard retainedMonths { seeker.search with alreadyRetainedMonths := 1 } == 2

-- Art. 70: Spain provides the benefits, France reimburses the actual expenditure or a lump sum;
-- with a waiver Spain bears the cost.
def stay : Stay70 := { competent := .FR, goneTo := .ES }
#guard provider70 stay == .ES
#guard bearer70 stay == .FR
#guard reimbursed70 stay 2400 == 2400
#guard reimbursed70 { stay with method := .lumpSum 2000 } 2400 == 2000
#guard bearer70 { stay with method := .waived } == .ES
#guard reimbursed70 { stay with method := .waived } 2400 == 0

-- Art. 71(1)(b)(ii): the Portuguese worker, already paid by France, goes back to Portugal:
-- three months under Art. 69 first, Portuguese benefits suspended meanwhile; none for a frontier
-- worker.
#guard suspended71 { seasonalPT with paidByCompetent := true } seeker == 3
#guard suspended71 seasonalPT seeker == 0
#guard suspended71 { frontier with paidByCompetent := true } seeker == 0

end EuLaw.Social.OldUnemploymentBenefitsTests
