import EuLawLean.Social.SocialSecurity

/-!
# Tests: coordination of social security systems (Regulations 883/2004 and 987/2009)

Concrete cases checked at build time. Unless stated otherwise the date is 10 December 2026, when
the posting and unemployment provisions of Regulation (EU) 2026/2359 do not yet apply. Amounts in
the pension cases are illustrative monthly amounts in euros, not actual national figures.
-/

namespace EuLaw.Social.SocialSecurityTests

open EuLaw.Time EuLaw.Social.SocialSecurity

def today : Date := ⟨2026, 12, 10⟩
def in2029 : Date := ⟨2029, 3, 1⟩

/-! ## Versions -/

#guard versionOn today == .current
#guard versionOn ⟨2028, 11, 1⟩ == .current
#guard versionOn ⟨2028, 11, 2⟩ == .reformed

-- `dedup` keeps the last occurrence of each Member State (`AccidentsProcedure` relies on it).
#guard dedup [.FR, .DE, .FR] == [.DE, .FR]

/-! ## Art. 13(1): French resident, 30 % in France and 70 % in Germany, German employer -/

def frenchResident : Situation :=
  { date := today, residence := .FR,
    employments := [{ state := .FR, employerSeat := .DE, timeShare := 30, payShare := 30 },
                    { state := .DE, employerSeat := .DE, timeShare := 70, payShare := 70 }] }

-- 30 % of working time in France reaches the 25 % indicator: French legislation.
#guard applicableLegislation frenchResident == .FR

/-- 20 % in France: no substantial part in the State of residence, so the employer's seat. -/
def frenchResident20 : Situation :=
  { frenchResident with
    employments := [{ state := .FR, employerSeat := .DE, timeShare := 20, payShare := 20 },
                    { state := .DE, employerSeat := .DE, timeShare := 80, payShare := 80 }] }

#guard applicableLegislation frenchResident20 == .DE
-- 24 % / 25 %: the threshold is reached exactly at 25 %.
#guard art13_1 .FR [{ state := .FR, employerSeat := .DE, timeShare := 24, payShare := 24 },
                    { state := .DE, employerSeat := .DE, timeShare := 76, payShare := 76 }] == .DE
#guard art13_1 .FR [{ state := .FR, employerSeat := .DE, timeShare := 25, payShare := 25 },
                    { state := .DE, employerSeat := .DE, timeShare := 75, payShare := 75 }] == .FR
-- 20 % of working time but 30 % of remuneration: either indicator suffices (assumption).
#guard art13_1 .FR [{ state := .FR, employerSeat := .DE, timeShare := 20, payShare := 30 },
                    { state := .DE, employerSeat := .DE, timeShare := 80, payShare := 70 }] == .FR

/-! ## Telework Framework Agreement -/

/-- The French 30 % is telework from home, and employer and employee make a request. -/
def frenchTeleworker : Situation :=
  { frenchResident with
    employments := [{ state := .FR, employerSeat := .DE, timeShare := 30, payShare := 30,
                      telework := true },
                    { state := .DE, employerSeat := .DE, timeShare := 70, payShare := 70 }],
    teleworkRequest := true }

#guard applicableLegislation frenchTeleworker == .DE
-- Without the request, Art. 13(1)(a) applies.
#guard applicableLegislation { frenchTeleworker with teleworkRequest := false } == .FR
-- 50 % telework is not "less than 50 %".
#guard applicableLegislation
  { frenchTeleworker with
    employments := [{ state := .FR, employerSeat := .DE, timeShare := 50, payShare := 50,
                      telework := true },
                    { state := .DE, employerSeat := .DE, timeShare := 50, payShare := 50 }] }
  == .FR
-- 49 % telework: the employer's State.
#guard applicableLegislation
  { frenchTeleworker with
    employments := [{ state := .FR, employerSeat := .DE, timeShare := 49, payShare := 49,
                      telework := true },
                    { state := .DE, employerSeat := .DE, timeShare := 51, payShare := 51 }] }
  == .DE
-- Greece has not signed the Framework Agreement: Greek legislation stays applicable.
#guard applicableLegislation { frenchTeleworker with
    residence := .EL,
    employments := [{ state := .EL, employerSeat := .DE, timeShare := 30, payShare := 30,
                      telework := true },
                    { state := .DE, employerSeat := .DE, timeShare := 70, payShare := 70 }] }
  == .EL
-- Estonia applies the agreement only from 1 February 2026.
#guard teleworkSignatory .EE ⟨2026, 1, 31⟩ == false
#guard teleworkSignatory .EE today
#guard teleworkSignatories.length == 23

/-! ## Art. 13(1)(b): several employers -/

/-- Belgian resident: 10 % for a Belgian employer in Belgium, 90 % for a Dutch employer in the
    Netherlands: seats in two States, one of which is the State of residence, (iii). -/
def belgianTwoEmployers : Situation :=
  { date := today, residence := .BE,
    employments := [{ state := .BE, employerSeat := .BE, timeShare := 10, payShare := 10 },
                    { state := .NL, employerSeat := .NL, timeShare := 90, payShare := 90 }] }

#guard applicableLegislation belgianTwoEmployers == .NL

-- (iv): seats in Luxembourg and Germany, residence in Belgium without substantial activity.
#guard applicableLegislation
  { belgianTwoEmployers with
    employments := [{ state := .LU, employerSeat := .LU, timeShare := 50, payShare := 50 },
                    { state := .DE, employerSeat := .DE, timeShare := 50, payShare := 50 }] }
  == .BE
-- (ii): Austrian resident, two employers both seated in Germany, work in Germany and Italy.
#guard applicableLegislation
  { date := today, residence := .AT,
    employments := [{ state := .DE, employerSeat := .DE, timeShare := 60, payShare := 60 },
                    { state := .IT, employerSeat := .DE, timeShare := 40, payShare := 40 }] }
  == .DE

/-! ## Arts. 11(3), 13(2) to (4) -/

-- Art. 11(3)(a): one State of activity, whatever the employer's seat or the residence.
#guard applicableLegislation
  { date := today, residence := .FR,
    employments := [{ state := .LU, employerSeat := .BE, timeShare := 100, payShare := 100 }] }
  == .LU
-- Art. 11(3)(e): no activity: residence.
#guard applicableLegislation { date := today, residence := .PT } == .PT
-- Art. 13(4): a French civil servant also employed in Belgium.
#guard applicableLegislation
  { date := today, residence := .BE, civilServant := some .FR,
    employments := [{ state := .BE, employerSeat := .BE, timeShare := 20, payShare := 20 }] }
  == .FR
-- Art. 13(3): employed in Germany, self-employed in France, resident in France.
#guard applicableLegislation
  { date := today, residence := .FR,
    employments := [{ state := .DE, employerSeat := .DE, timeShare := 70, payShare := 70 }],
    selfEmployments := [{ state := .FR, share := 30 }] }
  == .DE
-- Art. 13(2): self-employed in France (20 %), Spain (50 %) and Italy (30 %), resident in France.
def selfEmployed : Situation :=
  { date := today, residence := .FR,
    selfEmployments := [{ state := .FR, share := 20 }, { state := .ES, share := 50 },
                        { state := .IT, share := 30 }] }

#guard applicableLegislation selfEmployed == .ES
#guard applicableLegislation { selfEmployed with centreOfInterest := some .IT } == .IT
#guard applicableLegislation
  { selfEmployed with selfEmployments := [{ state := .FR, share := 30 },
      { state := .ES, share := 40 }, { state := .IT, share := 30 }] } == .FR
-- Art. 16(1): an individual agreement prevails.
#guard applicableLegislation { frenchResident with art16Agreement := some .DE } == .DE

/-! ## Art. 12: postings -/

/-- A Polish employer posts a worker to Germany for 18 months. -/
def posted : Posting := { sending := .PL, host := .DE, anticipatedMonths := 18 }

def postedWorker : Situation :=
  { date := today, residence := .PL, posting := some posted }

#guard applicableLegislation postedWorker == .PL
-- 24 months is the maximum; 25 or 30 months: German legislation from the start.
#guard applicableLegislation { postedWorker with
  posting := some { posted with anticipatedMonths := 24 } } == .PL
#guard applicableLegislation { postedWorker with
  posting := some { posted with anticipatedMonths := 30 } } == .DE
-- An employer with purely internal management activities in Poland (letter-box company).
#guard applicableLegislation { postedWorker with
  posting := some { posted with normallyActive := false } } == .DE

-- Replacing a posted worker: excluded under the current text.
def replacement : Posting := { posted with replacing := true, replacedMonths := 6 }
#guard applicableLegislation { postedWorker with posting := some replacement } == .DE
-- From 2 November 2028 (new Art. 12(3)): allowed if the total does not exceed 24 months.
#guard applicableLegislation { postedWorker with date := in2029, posting := some replacement }
  == .PL
#guard applicableLegislation { postedWorker with
    date := in2029,
    posting := some { replacement with replacedMonths := 10 } } == .DE

-- Recruited for the posting after two months of Polish insurance: enough under the current
-- text (Practical Guide: one month), not under the new Art. 14(1) of 987/2009 (three months).
def recruited : Posting := { posted with recruitedForPosting := true, priorMonths := 2 }
#guard applicableLegislation { postedWorker with posting := some recruited } == .PL
#guard applicableLegislation { postedWorker with date := in2029, posting := some recruited }
  == .DE
-- Art. 87b(4), third subparagraph: the same worker sent on 1 September 2028 stays under the old
-- Art. 12 in 2029, so Polish legislation still applies; sent on 2 November 2028, the new one.
#guard applicableLegislation { postedWorker with
    date := in2029, posting := some { recruited with sentOn := some ⟨2028, 9, 1⟩ } } == .PL
#guard applicableLegislation { postedWorker with
    date := in2029, posting := some { recruited with sentOn := some ⟨2028, 11, 2⟩ } } == .DE
-- A replacement sent on 1 September 2028 does not benefit from the new Art. 12(3) in 2029.
#guard applicableLegislation { postedWorker with
    date := in2029, posting := some { replacement with sentOn := some ⟨2028, 9, 1⟩ } } == .DE

-- New Art. 14(1a) of 987/2009: after a 20-month posting, a new 6-month posting to Germany
-- needs a two-month interruption.
def again : Posting := { posted with anticipatedMonths := 6, previousRunMonths := 20 }
#guard applicableLegislation { postedWorker with
    date := in2029,
    posting := some { again with gapMonths := 1 } } == .DE
#guard applicableLegislation { postedWorker with
    date := in2029,
    posting := some { again with gapMonths := 2 } } == .PL
-- The current text has no such rule.
#guard applicableLegislation { postedWorker with posting := some { again with gapMonths := 1 } }
  == .PL

-- Self-employed (Art. 12(2)): from 2028, three months of prior activity are required.
def selfPosting : Posting :=
  { sending := .IT, host := .AT, selfEmployed := true,
    anticipatedMonths := 12, priorMonths := 2 }
#guard postingQualifies .current selfPosting
#guard !postingQualifies .reformed selfPosting
#guard postingQualifies .reformed { selfPosting with priorMonths := 3 }

/-! ## Art. 13(4a), new: work while receiving another State's unemployment benefits -/

def workingUnemployed : Situation :=
  { date := today, residence := .AT, unemploymentBenefitFrom := some .DE,
    employments := [{ state := .AT, employerSeat := .AT, timeShare := 100, payShare := 100 }] }

#guard applicableLegislation workingUnemployed == .AT
#guard applicableLegislation { workingUnemployed with date := in2029 } == .DE

/-! ## Pensions: 20 years in Italy and 15 years in Spain -/

def italy : PensionClaim :=
  { state := .IT, periods := 240, independent := some 760, theoretical := 1400 }
def spain : PensionClaim :=
  { state := .ES, periods := 180, independent := some 500, theoretical := 1200 }

#guard aggregated [italy, spain] == 420
-- Italy: 1400 * 240 / 420 = 800 > 760 (independent): 800.
#guard proRata 1400 240 420 == 800
#guard award italy 420 == 800
-- Spain: 1200 * 180 / 420 = 514.28..., rounded down to 514 > 500: 514.
#guard proRata 1200 180 420 == 514
#guard award spain 420 == 514
#guard awards [italy, spain] == [(.IT, 800), (.ES, 514)]
-- Same theoretical amount 1000: shares 571 + 428 = 999, one euro of rounding lost.
#guard proRata 1000 240 420 + proRata 1000 180 420 == 999

-- Art. 57: 8 months in Austria give no Austrian benefit (para. 1). The other institutions take
-- them into account for the theoretical amount only (para. 2: "for the purposes of Article
-- 52(1)(b)(i)"; the theoretical amounts here are inputs), not in the ratio of Art. 52(1)(b)(ii):
-- Italy 1400 * 240 / 420 = 800, Spain 1200 * 180 / 420 = 514, as without Austria; with the 8
-- months in the ratio they would get 785 and 504.
def austria : PensionClaim :=
  { state := .AT, periods := 8, independent := none, theoretical := 1300 }
#guard aggregated [italy, spain, austria] == 428
#guard ratioTotal [italy, spain, austria] == 420
#guard awards [italy, spain, austria] == [(.IT, 800), (.ES, 514), (.AT, 0)]
-- Art. 57(3): only short periods everywhere: the last State pays its theoretical amount.
#guard awards [{ state := .FR, periods := 6, independent := none, theoretical := 90 },
               { state := .BE, periods := 10, independent := none, theoretical := 120 }]
  == [(.FR, 0), (.BE, 120)]

-- Art. 6: a 15-year (180-month) minimum is met with 120 months in Spain and 100 in France.
#guard qualifiesWithAggregation 180
  [{ state := .ES, periods := 120, independent := none, theoretical := 900 },
   { state := .FR, periods := 100, independent := none, theoretical := 1100 }]

/-! ## Unemployment -/

-- Art. 64(1)(c): three months of export for a claim submitted in December 2026 or in 2027, six
-- for a claim submitted from 2 November 2028 (Art. 91, third paragraph, point (2)(l)); the date
-- of 1 January 2027 in Art. 97 of 987/2009 concerns Art. 64 of that Regulation, not this one.
#guard exportMonths today 12 == 3
#guard exportMonths ⟨2027, 1, 1⟩ 12 == 3
#guard exportMonths ⟨2028, 11, 1⟩ 12 == 3
#guard exportMonths ⟨2028, 11, 2⟩ 12 == 6
#guard exportMonths ⟨2028, 11, 2⟩ 4 == 4
#guard exportMaxMonths today 12 == 6
#guard exportMaxMonths ⟨2027, 1, 1⟩ 12 == 6
#guard exportMaxMonths ⟨2028, 11, 2⟩ 12 == 12

/-- A frontier worker living in Belgium and working in the Netherlands becomes wholly
    unemployed. -/
def frontier : UnemployedPerson :=
  { date := today, residence := .BE, competent := .NL, kind := .wholly,
    frontierWorker := true, uninterruptedWeeks := 30, monthsInLast24 := 14 }

-- Current Art. 65(2) and (5): Belgium pays; the Netherlands reimburses five months.
#guard unemploymentState frontier == .BE
#guard reimbursementMonths frontier == 5
#guard reimbursementMonths { frontier with monthsInLast24 := 8 } == 3
-- Partial unemployment: the competent State.
#guard unemploymentState { frontier with kind := .partially } == .NL
-- Previous Art. 65a(1) and (2): a self-employed frontier worker whose State of residence
-- notified that no self-employed person can be covered by its unemployment scheme is paid by the
-- State of last activity, which reimburses nothing (Art. 65(6) concerns benefits paid by the
-- State of residence).
#guard unemploymentState { frontier with selfEmployedNoScheme := true } == .NL
#guard reimbursementMonths { frontier with selfEmployedNoScheme := true } == 0
-- Art. 65a applies to frontier workers only; another worker who returns to the State of
-- residence is still paid there (Art. 65(2) and (5)(a)).
#guard unemploymentState { frontier with selfEmployedNoScheme := true, frontierWorker := false }
  == .BE
-- Claimed from 2 November 2028: 30 uninterrupted weeks in the Netherlands, so the Netherlands
-- pays, and no reimbursement.
def frontier2029 : UnemployedPerson := { frontier with date := in2029, claimDate := in2029 }
#guard unemploymentState frontier2029 == .NL
#guard reimbursementMonths frontier2029 == 0
-- Art. 87b(6): benefits claimed on 31 October 2028 are still governed by the previous text in
-- 2029: Belgium pays and the Netherlands reimburses.
#guard unemploymentState { frontier2029 with claimDate := ⟨2028, 10, 31⟩ } == .BE
#guard reimbursementMonths { frontier2029 with claimDate := ⟨2028, 10, 31⟩ } == 5
-- Only 10 weeks: the State of residence, unless entitled in the Netherlands alone and chosen.
#guard unemploymentState { frontier2029 with uninterruptedWeeks := 10 } == .BE
#guard unemploymentState
  { frontier2029 with uninterruptedWeeks := 10, choosesCompetent := true } == .NL
-- Luxembourg transition: old Art. 65 for claims until 2 November 2031 (2033 if prolonged).
def luxFrontier : UnemployedPerson := { frontier with residence := .FR, competent := .LU }
#guard unemploymentState { luxFrontier with date := in2029, claimDate := in2029 } == .FR
#guard unemploymentState
  { luxFrontier with date := ⟨2031, 11, 3⟩, claimDate := ⟨2031, 11, 3⟩ } == .LU
#guard unemploymentState { luxFrontier with date := ⟨2031, 11, 3⟩, claimDate := ⟨2031, 11, 3⟩,
                                            luxembourgProlonged := true } == .FR

end EuLaw.Social.SocialSecurityTests
