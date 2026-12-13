import EuLawLean.Climate.ETS2
import EuLawLean.Climate.EffortSharing
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2023/955: the Social Climate Fund

Regulation (EU) 2023/955 of the European Parliament and of the Council of 10 May 2023
establishing a Social Climate Fund and amending Regulation (EU) 2021/1060 (OJ L 130, 16.5.2023,
p. 1), ELI http://data.europa.eu/eli/reg/2023/955/oj.

Version used: consolidated text 02023R0955-20240630, which incorporates the only amending act
recorded by CELLAR, Directive (EU) 2023/1791 (M1, energy efficiency recast; it changes the
reference in the definition of energy poverty, Art. 2, point (1)). No later amendment is recorded.
Pending proposals were not checked against their text; none is modelled.

The Fund is financed by ETS2 allowances (Chapter IVa of Directive 2003/87/EC, modelled in
`EuLaw.Climate.ETS2`): Art. 10(1) refers to Arts. 10a(8b), 30d(3) and 30d(4) of the Directive.

## Checked figures and rules

* Art. 1: the Fund runs "for the period from 2026 to 2032".
* Art. 2, point (9): micro-enterprise: fewer than 10 persons and annual turnover or annual balance
  sheet not exceeding EUR 2 million.
* Art. 4(1), (3), (4): each Member State submits a Plan; it may include temporary direct income
  support (4(3)) and shall include measures and investments for buildings (4(4)(a)) and for
  zero- and low-emission mobility (4(4)(b)).
* Art. 5(1): the Plan is submitted after a public consultation.
* Art. 6(1): the seventeen elements (a) to (q) of a Plan; (h): measures and investments are to
  be completed by 31 July 2032.
* Art. 7(2): payments are conditional on milestones and targets, covering in particular the five
  areas (a) to (e).
* Art. 8(1): seven categories (a) to (g) of eligible measures and investments "with lasting
  impacts" which "principally target" vulnerable households, micro-enterprises or transport
  users. Art. 8(2): temporary direct income support is allowed only if the Plan contains
  Art. 8(1) measures aimed at the same recipients, is temporary and decreasing, and costs "not
  more than 37,5 %" of the estimated total costs. Art. 8(3): technical assistance "up to 2,5 %".
* Art. 10(1): a maximum of EUR 65 000 000 000 for 1 January 2026 to 31 December 2032 in current
  prices; EUR 54 600 000 000 where ETS2 "is postponed until 2028 pursuant to Article 30k".
  Annual amounts are capped by Art. 30d(4), fourth or fifth subparagraph, of the Directive (an
  input here: those figures are not read in this run).
* Art. 11(2): transfer of "up to 15 %" of the maximum annual financial allocation to shared
  management funds. Art. 11(4): technical support and InvestEU compartment costs "shall not
  exceed 4 %" of the maximum financial allocation.
* Art. 14: maximum financial allocation per Member State by Annexes I and II; a Member State may
  request up to it.
* Art. 15: the Member States "shall contribute at least to 25 %" of the estimated total costs.
* Art. 16(1): Commission observations or requests within two months of submission.
* Art. 17(1): Commission decision no later than five months from submission. Art. 17(3): the
  allocation is the Annex II maximum if total costs minus national contribution reach it,
  otherwise total costs minus national contribution; nothing if the Plan does not comply
  satisfactorily with Art. 16(3).
* Art. 18(3), (4): decision on an amended Plan within three months; observations within three
  months. Art. 18(5): assessment by 15 March 2029. Art. 18(6): changes of "less than 5 %" of a
  target are notified only.
* Art. 19(1): the agreement is concluded at the earliest one year before the year auctions start
  under Chapter IVa, two years where Art. 10(1), third subparagraph, applies.
* Art. 20(1): payment requests by 31 July or by 31 December, once or twice a year. Art. 20(3):
  decision "not earlier than two months and not later than three months" after that deadline.
  Art. 20(4): suspension of the part proportional to the unachieved milestones and targets;
  observations within one month. Art. 20(6): proportionate reduction after nine months;
  observations within two months. Art. 20(7): termination where no tangible progress within
  15 months of the agreement. Art. 20(8): all payments by 31 December 2033. Art. 20(9): pro rata
  payment where the assigned revenue is insufficient.
* Art. 21(2), second subparagraph: subcontractor data only for the first level, where recorded
  for the contractor, above EUR 50 000, and only above the Directive 2014/24/EU thresholds.
* Art. 23(1): recipient data are not published for temporary direct income support.
* Art. 27(3): ex post evaluation by 31 December 2033.
* Art. 29: in force on the twentieth day following publication (16 May 2023), so 5 June 2023;
  applies from 30 June 2024.

## Annex II

The shares (in hundredths of a percent) and both columns of maximum financial allocations are
transcribed verbatim. Each column adds up exactly to the Art. 10(1) amount
(`annexII_total`), but the published shares add up to 99.99 %, not 100 % (`shares_total`), a
rounding effect. Malta sits exactly on the Annex I floor of 0.07 % of the maximum amount in both
columns (`malta_floor`). The second column is 84 % of the first (54.6 / 65), rounded to the euro
either way (`postponed_close`), not consistently down or to nearest.

## Corrections to the brief

* "Submission by 30 June 2025 (Arts. 4-6)": the consolidated text read has no submission date in
  Arts. 4 to 6 or elsewhere; Art. 4(1) only says that each Member State "shall submit" its Plan
  (Art. 17(1) counts five months from that submission). The submission date is an input here.
* "Financed by ETS2 allowances": Art. 10(1) also cites Art. 10a(8b) of the Directive (allowances
  from the existing ETS), not only Chapter IVa.
* "Milestones and payments (Art. 20)": also Art. 7(2) (payment conditional on milestones).

## Assumptions

* Amounts are euro cents and rates are tested exactly in integers.
* The Art. 10(1) price-triggered derogation refers specifically to a postponement under
  Art. 30k of Directive 2003/87/EC. [Commission notice C/2026/3901](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52026XC03901)
  found that neither price condition was met. Regulation 2026/667, Art. 2, separately applies
  the dates in Art. 30k(2)(a) to (e). On that reading the ordinary financial ceiling applies.
  The Commission's [COM(2026) 596, sec. 4.6](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52026DC0596)
  reports EUR 86.7 billion including minimum national co-financing, consistent with EUR 65
  billion from the Fund. The lower ceiling remains available for the statutory counterfactual.
* Deadlines of the Commission and the Member States counted "from" an event (Arts. 16(1), 17(1),
  18(3), 18(4), 20(4), 20(6)) use Regulation 1182/71 (`Reg1182_71.periodEndDate`, holidays as a
  parameter). The window of Art. 20(3) runs from the request deadline plus two months
  (`Date.addMonths`) to the 1182/71 end of three months. Art. 20(6) and (7) trigger on the day
  the nine or fifteen months have run (`Date.addMonths`).
* Art. 20(4): "proportional to the unachieved target or milestone" is read as the share of the
  unachieved weight in the total weight of the milestones and targets of the request (inputs),
  rounded down.
* Art. 20(9): each Member State gets its request times the available amount divided by the total
  of the requests, rounded down.
* Art. 18(6): "an increase or decrease of less than 5 % of a target" is measured against the
  target as set; a zero target has no minor adjustment.
* Qualitative conditions (lasting impact, principal targeting, consultation, temporary and
  decreasing support, Art. 16(3) assessment) are Boolean inputs.

Not modelled: Annex I formula (only its 0.07 % floor, checked on Annex II), the Art. 30d(4)
annual amounts, Art. 16(3) criteria (an input), Arts. 21 (other than (2) second subparagraph),
22, 24 to 26, 28 (amendment of Regulation 2021/1060), Annexes III to V.
-/

namespace EuLaw.Climate.SocialClimateFund

open EuLaw.Time
open EuLaw.Climate.EffortSharing (MemberState allStates)

/-! ## Period, entry into force (Arts. 1, 10(1), 29) -/

/-- Art. 1: first year of the Fund. -/
def firstYear : Nat := 2026

/-- Art. 1: last year of the Fund. -/
def lastYear : Nat := 2032

/-- Art. 1: whether year `y` is in the period of the Fund. -/
def inPeriod (y : Nat) : Bool := decide (firstYear ≤ y ∧ y ≤ lastYear)

/-- Art. 10(1): first day of the period of the maximum amount. -/
def fundStart : Date := ⟨2026, 1, 1⟩

/-- Art. 10(1): last day of the period of the maximum amount. -/
def fundEnd : Date := ⟨2032, 12, 31⟩

/-- Art. 29: publication in the Official Journal (OJ L 130, 16.5.2023). -/
def published : Date := ⟨2023, 5, 16⟩

/-- Art. 29, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 29, second paragraph: date of application. -/
def applicationDate : Date := ⟨2024, 6, 30⟩

/-- Art. 29: the Regulation entered into force on 5 June 2023. -/
theorem inForce_eq : inForce = ⟨2023, 6, 5⟩ := by decide

/-- Art. 29: entry into force precedes application, which precedes the Fund period. -/
theorem inForce_before_application : inForce < applicationDate ∧ applicationDate < fundStart := by
  decide

/-- Art. 1: the period has seven years. -/
theorem period_years : lastYear + 1 - firstYear = 7 ∧ inPeriod 2026 = true ∧
    inPeriod 2032 = true ∧ inPeriod 2033 = false ∧ inPeriod 2025 = false := by decide

/-! ## Resources (Art. 10) -/

/-- Art. 10(1): the two scenarios, first and second subparagraphs (`base`) or third
    subparagraph, ETS2 postponed until 2028 under Art. 30k of Directive 2003/87/EC
    (`postponed`). -/
inductive Scenario where
  | base
  | postponed
  deriving DecidableEq, Repr

/-- Art. 10(1): the maximum amount of the Fund, in euro cents. -/
def maxAmount : Scenario → Nat
  | .base => ETS2.socialClimateFundMaxFor false * 100
  | .postponed => ETS2.socialClimateFundMaxFor true * 100

/-- Art. 10(1), third subparagraph: select the lower ceiling only for the Art. 30k(1)
    price-triggered postponement. -/
def scenarioOf (art30kPriceTriggerMet : Bool) : Scenario :=
  if art30kPriceTriggerMet then .postponed else .base

/-- Art. 10(1): Commission notice C/2026/3901 records that the Art. 30k(1) trigger was absent. -/
def current : Scenario := scenarioOf ETS2.art30kPriceTriggerMet

/-- Art. 10(1): the ordinary financing scenario applies under the published price findings. -/
theorem current_base : current = .base := by decide

/-- Art. 10(1) and Art. 30d(4) of Directive 2003/87/EC: ceilings in the two acts agree
    under either outcome of the statutory price test, after conversion to cents. -/
theorem maxAmount_scenarioOf (priceTriggerMet : Bool) :
    maxAmount (scenarioOf priceTriggerMet) = ETS2.socialClimateFundMaxFor priceTriggerMet * 100 := by
  cases priceTriggerMet <;> rfl

/-- Art. 10(1) and Art. 30d(4) of Directive 2003/87/EC: the applicable ceiling in cents. -/
theorem maxAmount_current : maxAmount current = ETS2.socialClimateFundMax * 100 := by decide

/-- Art. 10(1): the postponed amount is exactly 84 % of the base amount. -/
theorem postponed_eighty_four_percent :
    maxAmount .postponed * 100 = maxAmount .base * 84 := by decide

/-- Art. 10(1): the postponement lowers the maximum amount. -/
theorem postponed_lt_base : maxAmount .postponed < maxAmount .base := by decide

/-- Sum of a list of amounts (helper for Arts. 10, 14 and 20). -/
def sumList : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumList xs

/-- Art. 10(1), second and third subparagraphs: annual amounts within the maximum amount and
    within the annual caps of Art. 30d(4) of Directive 2003/87/EC (given as `caps`, one per year
    of `annual`). -/
def annualAmountsOk (s : Scenario) (annual caps : List Nat) : Bool :=
  decide (sumList annual ≤ maxAmount s) && annual.length == caps.length &&
    (annual.zip caps).all (fun p => decide (p.1 ≤ p.2))

/-! ## Maximum financial allocation (Art. 14, Annexes I and II) -/

/-- Annex II: share of each Member State, in hundredths of a percent ("Share as % of total"). -/
def share : MemberState → Nat
  | .BE => 255 | .BG => 385 | .CZ => 240 | .DK => 50 | .DE => 818 | .EE => 29 | .IE => 102
  | .EL => 552 | .ES => 1052 | .FR => 1119 | .HR => 194 | .IT => 1081 | .CY => 20 | .LV => 71
  | .LT => 102 | .LU => 10 | .HU => 433 | .MT => 7 | .NL => 111 | .AT => 89 | .PL => 1760
  | .PT => 188 | .RO => 925 | .SI => 55 | .SK => 235 | .FI => 54 | .SE => 62

/-- Annex II, column under Art. 10(1), first and second subparagraphs: maximum financial
    allocation 2026-2032 in EUR, current prices. -/
def allocationBaseEur : MemberState → Nat
  | .BE => 1659606425 | .BG => 2499490282 | .CZ => 1562617717 | .DK => 324991338
  | .DE => 5317778511 | .EE => 186244570 | .IE => 663390868 | .EL => 3586843608
  | .ES => 6837784631 | .FR => 7276283944 | .HR => 1263071899 | .IT => 7023970924
  | .CY => 131205466 | .LV => 463676528 | .LT => 664171367 | .LU => 66102592
  | .HU => 2815968174 | .MT => 45500000 | .NL => 720463632 | .AT => 578936189
  | .PL => 11439026446 | .PT => 1223154017 | .RO => 6012677290 | .SI => 357971733
  | .SK => 1530553074 | .FI => 348132328 | .SE => 400386447

/-- Annex II, column under Art. 10(1), third subparagraph: maximum financial allocation in EUR
    where ETS2 is postponed until 2028. -/
def allocationPostponedEur : MemberState → Nat
  | .BE => 1394069397 | .BG => 2099571836 | .CZ => 1312598882 | .DK => 272992724
  | .DE => 4466933949 | .EE => 156445439 | .IE => 557248329 | .EL => 3012948631
  | .ES => 5743739090 | .FR => 6112078513 | .HR => 1060980395 | .IT => 5900135577
  | .CY => 110212591 | .LV => 389488284 | .LT => 557903948 | .LU => 55526177
  | .HU => 2365413267 | .MT => 38220000 | .NL => 605189451 | .AT => 486306399
  | .PL => 9608782215 | .PT => 1027449374 | .RO => 5050648923 | .SI => 300696256
  | .SK => 1285664582 | .FI => 292431155 | .SE => 336324616

/-- Art. 14(1) and Annex II: maximum financial allocation of Member State `m`, in euro cents. -/
def maxAllocation (s : Scenario) (m : MemberState) : Nat :=
  match s with
  | .base => allocationBaseEur m * 100
  | .postponed => allocationPostponedEur m * 100

/-- Annex II: total over the 27 Member States. -/
def total (f : MemberState → Nat) : Nat := sumList (allStates.map f)

/-- Annex II, line EU27: each column adds up exactly to the Art. 10(1) maximum amount. -/
theorem annexII_total (s : Scenario) : total (maxAllocation s) = maxAmount s := by
  cases s <;> decide

/-- Annex II: the published shares add up to 99.99 %, not 100 % (rounding of the shares). -/
theorem shares_total : total share = 9999 := by decide

/-- Annex II: each published share is the base allocation as a share of EUR 65 billion,
    rounded to the nearest hundredth of a percent. -/
theorem share_rounded (m : MemberState) :
    share m * 65000000000 ≤ allocationBaseEur m * 10000 + 32500000000 ∧
    allocationBaseEur m * 10000 ≤ share m * 65000000000 + 32500000000 := by
  cases m <;> decide

/-- Annex I: no share below 0.07 % of the maximum amount; Annex II respects that floor. -/
theorem floor_respected (s : Scenario) (m : MemberState) :
    7 * maxAmount s ≤ maxAllocation s m * 10000 := by
  cases s <;> cases m <;> decide

/-- Annex I, II: Malta's allocation is exactly the 0.07 % floor in both columns. -/
theorem malta_floor (s : Scenario) : maxAllocation s .MT * 10000 = 7 * maxAmount s := by
  cases s <;> decide

/-- Annex II: the postponed column is 84 % of the base column, rounded to the euro (down or
    up). -/
theorem postponed_close (m : MemberState) :
    allocationBaseEur m * 84 / 100 ≤ allocationPostponedEur m ∧
    allocationPostponedEur m ≤ allocationBaseEur m * 84 / 100 + 1 := by
  cases m <;> decide

/-- Annex II: the postponement lowers every Member State's maximum allocation. -/
theorem postponed_lower (m : MemberState) :
    maxAllocation .postponed m < maxAllocation .base m := by
  cases m <;> decide

/-- Annex II: Poland has the largest maximum allocation in both columns. -/
theorem poland_largest (s : Scenario) (m : MemberState) :
    maxAllocation s m ≤ maxAllocation s .PL := by
  cases s <;> cases m <;> decide

/-- Art. 14(2): a Member State may request up to its maximum financial allocation. -/
def requestOk (s : Scenario) (m : MemberState) (request : Nat) : Bool :=
  decide (request ≤ maxAllocation s m)

/-! ## Definitions and eligible measures (Arts. 2, 7, 8) -/

/-- Art. 2, point (9): a micro-enterprise employs fewer than 10 persons and has an annual
    turnover or annual balance sheet not exceeding EUR 2 million (amounts in cents). -/
def isMicroEnterprise (staff turnover balanceSheet : Nat) : Bool :=
  decide (staff < 10) && (decide (turnover ≤ 200000000) || decide (balanceSheet ≤ 200000000))

/-- Art. 7(2): areas the milestones and targets shall cover in particular, points (a) to (e). -/
inductive MilestoneArea where
  | energyEfficiency
  | buildingRenovation
  | zeroLowEmissionMobility
  | ghgReductions
  | vulnerabilityReduction
  deriving DecidableEq, Repr

/-- Art. 8(1): categories of eligible measures and investments, points (a) to (g). -/
inductive MeasureCategory where
  /-- Art. 8(1)(a). -/
  | buildingRenovation
  /-- Art. 8(1)(b). -/
  | affordableHousing
  /-- Art. 8(1)(c). -/
  | heatingCoolingDecarbonisation
  /-- Art. 8(1)(d). -/
  | informationAdvice
  /-- Art. 8(1)(e). -/
  | supportEntities
  /-- Art. 8(1)(f). -/
  | zeroLowEmissionVehicles
  /-- Art. 8(1)(g). -/
  | publicTransportMobility
  deriving DecidableEq, Repr

/-- Art. 4(4): whether a category is in the buildings strand ((a)) or the mobility strand
    ((b)); information and advice (Art. 8(1)(d)) and entity support ((e)) serve both. -/
def MeasureCategory.buildings : MeasureCategory → Bool
  | .buildingRenovation | .affordableHousing | .heatingCoolingDecarbonisation
  | .informationAdvice | .supportEntities => true
  | _ => false

/-- Art. 4(4)(b): whether a category serves zero- and low-emission mobility and transport. -/
def MeasureCategory.mobility : MeasureCategory → Bool
  | .zeroLowEmissionVehicles | .publicTransportMobility | .informationAdvice
  | .supportEntities => true
  | _ => false

/-- A measure or investment proposed for the Plan (Art. 8(1)). -/
structure Measure where
  /-- Art. 8(1): the category (a) to (g). -/
  category : MeasureCategory
  /-- Art. 8(1): the measure has lasting impacts. -/
  lastingImpact : Bool
  /-- Art. 8(1), Art. 9(1): it principally targets (or ultimately benefits) vulnerable
      households, micro-enterprises or transport users. -/
  principallyVulnerable : Bool
  /-- Art. 7(3): it complies with the "do no significant harm" principle. -/
  dnsh : Bool
  deriving Repr

/-- Art. 8(1) and Art. 7(3): the measure may be included in the estimated total costs. -/
def Measure.eligible (x : Measure) : Bool :=
  x.lastingImpact && x.principallyVulnerable && x.dnsh

/-! ## Social Climate Plans (Arts. 4 to 6, 8, 11, 15) -/

/-- Art. 6(1): the elements (a) to (q) of a Plan. -/
inductive PlanElement where
  | a | b | c | d | e | f | g | h | i | j | k | l | m | n | o | p | q
  deriving DecidableEq, Repr

/-- Art. 6(1): the seventeen elements. -/
def allElements : List PlanElement :=
  [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m, .n, .o, .p, .q]

/-- Art. 6(1): elements required only "where relevant" or "where applicable" ((b), (i), (p),
    (q)) or where the Plan has Art. 4(3) income support ((g)). -/
def PlanElement.conditional : PlanElement → Bool
  | .b | .g | .i | .p | .q => true
  | _ => false

/-- Art. 6(1): the Plan contains every unconditional element, and every conditional element that
    applies. -/
def contentComplete (present applies : PlanElement → Bool) : Bool :=
  allElements.all (fun x => !(!x.conditional || applies x) || present x)

/-- Art. 6(1)(h): measures and investments are to be completed by 31 July 2032. -/
def completionDeadline : Date := ⟨2032, 7, 31⟩

/-- The figures and conditions of a Plan relevant to Arts. 4, 5, 6, 8, 11 and 15; amounts in
    euro cents. -/
structure Plan where
  /-- Art. 6(1)(j): estimated total costs of the Plan. -/
  totalCosts : Nat
  /-- Art. 6(1)(k), Art. 15: national contribution. -/
  nationalContribution : Nat
  /-- Art. 4(3), Art. 8(2): costs of temporary direct income support. -/
  incomeSupport : Nat := 0
  /-- Art. 8(3): costs of technical assistance. -/
  technicalAssistance : Nat := 0
  /-- Art. 11(4): additional technical support (Reg 2021/240) and InvestEU compartment. -/
  tsiInvestEU : Nat := 0
  /-- Art. 11(2): yearly transfer requested to shared management funds. -/
  transferPerYear : Nat := 0
  /-- Art. 4(4)(a): the Plan has buildings measures and investments. -/
  buildingsMeasures : Bool := true
  /-- Art. 4(4)(b): the Plan has mobility and transport measures and investments. -/
  mobilityMeasures : Bool := true
  /-- Art. 8(2): the Plan has Art. 8(1) measures aimed at the recipients of income support. -/
  measuresForSupported : Bool := true
  /-- Art. 8(2): the income support is temporary and decreases over time. -/
  supportTemporaryDecreasing : Bool := true
  /-- Art. 5(1): the public consultation was held. -/
  consulted : Bool := true
  /-- Art. 6(1)(h): envisaged completion of the last measure or investment. -/
  completion : Date := ⟨2032, 6, 30⟩
  deriving Repr

/-- Art. 8(2): income support of at most 37.5 % of the estimated total costs, only with
    Art. 8(1) measures for the same recipients, temporary and decreasing. -/
def incomeSupportOk (p : Plan) : Bool :=
  decide (p.incomeSupport * 1000 ≤ p.totalCosts * 375) &&
    (p.incomeSupport == 0 || (p.measuresForSupported && p.supportTemporaryDecreasing))

/-- Art. 8(3): technical assistance up to 2.5 % of the estimated total costs. -/
def technicalAssistanceOk (p : Plan) : Bool :=
  decide (p.technicalAssistance * 1000 ≤ p.totalCosts * 25)

/-- Art. 15: national contribution of at least 25 % of the estimated total costs. -/
def nationalContributionOk (p : Plan) : Bool :=
  decide (p.totalCosts * 25 ≤ p.nationalContribution * 100)

/-- Art. 11(4): additional technical support and InvestEU costs of at most 4 % of the maximum
    financial allocation. -/
def tsiInvestEUOk (s : Scenario) (m : MemberState) (p : Plan) : Bool :=
  decide (p.tsiInvestEU * 100 ≤ maxAllocation s m * 4)

/-- Art. 11(2): yearly transfer to shared management of up to 15 % of the maximum annual
    financial allocation `annualMax` (an input). -/
def transferOk (annualMax : Nat) (p : Plan) : Bool :=
  decide (p.transferPerYear * 100 ≤ annualMax * 15)

/-- Arts. 4(4), 5(1), 6(1)(h), 8(2), 8(3), 11(2), 11(4) and 15: the quantitative and formal
    conditions of a Plan. -/
def planOk (s : Scenario) (m : MemberState) (annualMax : Nat) (p : Plan) : Bool :=
  p.buildingsMeasures && p.mobilityMeasures && p.consulted &&
    decide (p.completion ≤ completionDeadline) && incomeSupportOk p &&
    technicalAssistanceOk p && nationalContributionOk p && tsiInvestEUOk s m p &&
    transferOk annualMax p

/-- Art. 8(2): an income support share above 37.5 % is never allowed. -/
theorem incomeSupport_cap (p : Plan) (h : p.totalCosts * 375 < p.incomeSupport * 1000) :
    incomeSupportOk p = false := by
  unfold incomeSupportOk
  have : decide (p.incomeSupport * 1000 ≤ p.totalCosts * 375) = false := by
    simp only [decide_eq_false_iff_not]; omega
  rw [this]; rfl

/-- Art. 8(2): no income support at all without Art. 8(1) measures for the same recipients. -/
theorem incomeSupport_needs_measures (p : Plan) (h1 : 0 < p.incomeSupport)
    (h2 : p.measuresForSupported = false) : incomeSupportOk p = false := by
  unfold incomeSupportOk
  have : (p.incomeSupport == 0) = false := by simp only [beq_eq_false_iff_ne]; omega
  rw [this, h2]; simp

/-! ## Commission assessment and decision (Arts. 16 to 18) -/

/-- Art. 17(3): the part of the estimated total costs not covered by the national
    contribution. -/
def fundShare (p : Plan) : Nat := p.totalCosts - p.nationalContribution

/-- Art. 17(3)(a), (b), (d): the financial allocation set in the decision; `satisfactory` is
    the Art. 16(3) assessment. -/
def allocated (s : Scenario) (m : MemberState) (satisfactory : Bool) (p : Plan) : Nat :=
  if satisfactory then min (maxAllocation s m) (fundShare p) else 0

/-- Art. 17(3), Art. 14: the allocation never exceeds the maximum financial allocation. -/
theorem allocated_le_max (s : Scenario) (m : MemberState) (sat : Bool) (p : Plan) :
    allocated s m sat p ≤ maxAllocation s m := by
  unfold allocated
  split <;> omega

/-- Art. 17(3)(d): an unsatisfactory Plan gets nothing. -/
theorem allocated_unsatisfactory (s : Scenario) (m : MemberState) (p : Plan) :
    allocated s m false p = 0 := rfl

/-- Art. 17(3)(a): costs minus national contribution at or above the maximum give the full
    maximum. -/
theorem allocated_full (s : Scenario) (m : MemberState) (p : Plan)
    (h : maxAllocation s m ≤ fundShare p) : allocated s m true p = maxAllocation s m := by
  unfold allocated
  simp only [ite_true]
  omega

/-- Art. 17(3)(b): below the maximum, the allocation is costs minus national contribution. -/
theorem allocated_partial (s : Scenario) (m : MemberState) (p : Plan)
    (h : fundShare p < maxAllocation s m) : allocated s m true p = fundShare p := by
  unfold allocated
  simp only [ite_true]
  omega

/-- Arts. 15 and 17(3): with the minimum 25 % national contribution respected, the Fund
    covers at most 75 % of the estimated total costs. -/
theorem allocated_le_three_quarters (s : Scenario) (m : MemberState) (sat : Bool) (p : Plan)
    (h : nationalContributionOk p = true) : allocated s m sat p * 100 ≤ p.totalCosts * 75 := by
  unfold nationalContributionOk at h
  have h' := of_decide_eq_true h
  unfold allocated fundShare
  split <;> omega

/-- Arts. 15 and 17(3)(a): obtaining the full maximum allocation needs estimated total costs of
    at least four thirds of it. -/
theorem full_needs_costs (s : Scenario) (m : MemberState) (p : Plan)
    (h : nationalContributionOk p = true) (hf : allocated s m true p = maxAllocation s m) :
    maxAllocation s m * 100 ≤ p.totalCosts * 75 := by
  have := allocated_le_three_quarters s m true p h
  omega

/-- Art. 17(3): higher estimated total costs (same national contribution) never lower the
    allocation. -/
theorem allocated_mono_costs (s : Scenario) (m : MemberState) (sat : Bool) (p q : Plan)
    (hc : p.totalCosts ≤ q.totalCosts) (hn : p.nationalContribution = q.nationalContribution) :
    allocated s m sat p ≤ allocated s m sat q := by
  unfold allocated fundShare
  split <;> omega

/-- Art. 16(1): end of the two months for Commission observations or requests. -/
def observationsDeadline (hol : List Date) (submitted : Date) : Date :=
  Reg1182_71.periodEndDate hol submitted (.months 2)

/-- Art. 17(1): end of the five months for the Commission decision on a Plan. -/
def decisionDeadline (hol : List Date) (submitted : Date) : Date :=
  Reg1182_71.periodEndDate hol submitted (.months 5)

/-- Art. 18(3): end of the three months for the decision on an amended Plan. -/
def amendedDecisionDeadline (hol : List Date) (submitted : Date) : Date :=
  Reg1182_71.periodEndDate hol submitted (.months 3)

/-- Art. 18(4): end of the three months for the Member State's observations on a negative
    assessment of an amended Plan. -/
def amendedObservationsDeadline (hol : List Date) (communicated : Date) : Date :=
  Reg1182_71.periodEndDate hol communicated (.months 3)

/-- Art. 18(5): the Member State's assessment of the appropriateness of its Plan. -/
def appropriatenessDeadline : Date := ⟨2029, 3, 15⟩

/-- Art. 18(6): a change to a target is a minor adjustment (notified only) if it is an
    increase or decrease of less than 5 % of the target. -/
def minorAdjustment (target newTarget : Nat) : Bool :=
  decide ((newTarget - target) * 100 < target * 5 ∧ (target - newTarget) * 100 < target * 5)

/-- Helper for Arts. 16 to 20: a Regulation 1182/71 period ends on or after the end of the
    calendar period. -/
theorem periodEndDate_after (hol : List Date) (d : Date) (hd : d.Valid) (n : Nat) :
    d ≤ Reg1182_71.periodEndDate hol d (.months n) := by
  show d.toDays ≤ (Date.ofDays (Reg1182_71.periodEnd hol d (.months n))).toDays
  rw [(Date.ofDays_spec _).2]
  have h1 := Reg1182_71.lastDay_le_periodEnd hol d (.months n)
  have h2 := Date.toDays_le_addMonths hd n
  simp only [Reg1182_71.Period.lastDay] at h1
  omega

/-- Art. 17(1): the decision deadline falls after the submission. -/
theorem submitted_le_decision (hol : List Date) (d : Date) (hd : d.Valid) :
    d ≤ decisionDeadline hol d :=
  periodEndDate_after hol d hd 5

/-- Art. 18(6): a zero target has no minor adjustment (assumption in the module docstring). -/
theorem minorAdjustment_zero (x : Nat) : minorAdjustment 0 x = false := by
  simp [minorAdjustment]

/-- Art. 18(6): a 5 % change is not minor. -/
theorem minorAdjustment_five_percent (t : Nat) : minorAdjustment (20 * t) (21 * t) = false := by
  simp only [minorAdjustment, decide_eq_false_iff_not]
  omega

/-! ## Commitment and payments (Arts. 19, 20) -/

/-- Art. 19(1): earliest year of the agreement, given the first year of ETS2 auctions; two
    years earlier where Art. 10(1), third subparagraph, applies. -/
def earliestAgreementYear (s : Scenario) (firstAuctionYear : Nat) : Nat :=
  match s with
  | .base => firstAuctionYear - 1
  | .postponed => firstAuctionYear - 2

/-- Art. 19(1): under the ordinary financing scenario an agreement may be concluded after
    a positive Art. 17 decision from the year before early auctions start, hence from 2026. -/
theorem earliestAgreement_current :
    earliestAgreementYear current ETS2.firstAuctionYear = 2026 := by decide

/-- Art. 20(1): the two payment request rounds. -/
inductive Round where
  | july
  | december
  deriving DecidableEq, Repr

/-- Art. 20(1): deadline of a payment request round in year `y`. -/
def requestDeadline (y : Nat) : Round → Date
  | .july => ⟨y, 7, 31⟩
  | .december => ⟨y, 12, 31⟩

/-- Art. 20(3): first day on which the payment decision may be adopted (two months after the
    request deadline). -/
def decisionWindowStart (y : Nat) (r : Round) : Date := (requestDeadline y r).addMonths 2

/-- Art. 20(3): last day for the payment decision (three months after the request deadline). -/
def decisionWindowEnd (hol : List Date) (y : Nat) (r : Round) : Date :=
  Reg1182_71.periodEndDate hol (requestDeadline y r) (.months 3)

/-- Art. 20(3): a payment decision on day `d` respects the window. -/
def decisionTimely (hol : List Date) (y : Nat) (r : Round) (d : Date) : Bool :=
  decide (decisionWindowStart y r ≤ d) && decide (d ≤ decisionWindowEnd hol y r)

/-- Art. 20(4): suspended part of the allocation `amount`, proportional to the weight
    `unachieved` of unachieved milestones and targets in their total weight `weight`. -/
def suspendedAmount (amount unachieved weight : Nat) : Nat := amount * unachieved / weight

/-- Art. 20(4): the Member State's observations within one month of the assessment. -/
def suspensionObservationsDeadline (hol : List Date) (communicated : Date) : Date :=
  Reg1182_71.periodEndDate hol communicated (.months 1)

/-- Art. 20(6): the Commission reduces the allocation where the milestones and targets are not
    achieved nine months after the suspension. -/
def reductionDue (suspension today : Date) (achieved : Bool) : Bool :=
  !achieved && decide (suspension.addMonths 9 ≤ today)

/-- Art. 20(6): the Member State's observations within two months of the conclusions. -/
def reductionObservationsDeadline (hol : List Date) (communicated : Date) : Date :=
  Reg1182_71.periodEndDate hol communicated (.months 2)

/-- Art. 20(7): the agreements are terminated where no tangible progress was made within
    15 months of their conclusion. -/
def terminationDue (agreement today : Date) (tangibleProgress : Bool) : Bool :=
  !tangibleProgress && decide (agreement.addMonths 15 ≤ today)

/-- Art. 20(8): all payments are made by 31 December 2033. -/
def paymentDeadline : Date := ⟨2033, 12, 31⟩

/-- Art. 20(8): a payment on day `d` is in time. -/
def paymentInTime (d : Date) : Bool := decide (d ≤ paymentDeadline)

/-- Art. 20(9): payment to one Member State in a round where `available` revenue is shared
    among requests totalling `totalRequests`. -/
def proRata (available totalRequests request : Nat) : Nat :=
  if totalRequests ≤ available then request else request * available / totalRequests

/-- Art. 20(9): payments of a round, one per request. -/
def proRataAll (available : Nat) (requests : List Nat) : List Nat :=
  requests.map (proRata available (sumList requests))

/-- Art. 27(3): the ex post evaluation report. -/
def expostDeadline : Date := ⟨2033, 12, 31⟩

/-- Arts. 6(1)(h), 10(1), 18(5), 20(8): the dates are in order. -/
theorem dates_in_order : appropriatenessDeadline < completionDeadline ∧
    completionDeadline < fundEnd ∧ fundEnd < paymentDeadline ∧
    paymentDeadline = expostDeadline := by decide

/-- Art. 20(4): the suspended part never exceeds the amount. -/
theorem suspended_le (amount unachieved weight : Nat) (h : unachieved ≤ weight) :
    suspendedAmount amount unachieved weight ≤ amount := by
  unfold suspendedAmount
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm weight amount]
  exact Nat.mul_le_mul_left amount h

/-- Art. 20(4): everything achieved means nothing suspended. -/
theorem suspended_zero (amount weight : Nat) : suspendedAmount amount 0 weight = 0 := by
  simp [suspendedAmount]

/-- Art. 20(9): no Member State gets more than it requested. -/
theorem proRata_le (available total request : Nat) :
    proRata available total request ≤ request := by
  unfold proRata
  split
  · exact Nat.le_refl _
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm total request]
    exact Nat.mul_le_mul_left request (by omega)

/-- Helper for Art. 20(9): summed rounded-down shares times the divisor stay below the
    product. -/
theorem sum_div_mul_le (a t : Nat) :
    ∀ rs : List Nat, sumList (rs.map (fun r => r * a / t)) * t ≤ sumList rs * a
  | [] => by simp [sumList]
  | r :: rs => by
    have ih := sum_div_mul_le a t rs
    have h1 := Nat.div_mul_le_self (r * a) t
    simp only [List.map, sumList, Nat.add_mul]
    omega

/-- Art. 20(9): when revenue is insufficient, the pro rata payments of a round never exceed it. -/
theorem proRataAll_le_available (available : Nat) (rs : List Nat)
    (h : available < sumList rs) : sumList (proRataAll available rs) ≤ available := by
  have hT : 0 < sumList rs := by omega
  have key := sum_div_mul_le available (sumList rs) rs
  have hmap : proRataAll available rs = rs.map (fun r => r * available / sumList rs) := by
    unfold proRataAll proRata
    have hn : ¬ sumList rs ≤ available := by omega
    simp only [hn, ite_false]
  rw [hmap]
  rw [Nat.mul_comm (sumList rs) available] at key
  exact Nat.le_of_mul_le_mul_right key hT

/-- Art. 20(9): when revenue suffices, every request is paid in full. -/
theorem proRataAll_full (available : Nat) (rs : List Nat) (h : sumList rs ≤ available) :
    proRataAll available rs = rs := by
  unfold proRataAll proRata
  simp only [h, ite_true, List.map_id']

/-! ## Transparency (Arts. 21, 23) -/

/-- Art. 21(2), second subparagraph: subcontractor data are required only above the Directive
    2014/24/EU thresholds, for the first level, where recorded for the contractor, and for
    sub-contracts above EUR 50 000 (in cents). -/
def subcontractorDataRequired (aboveThreshold firstLevel recordedForContractor : Bool)
    (subcontractValue : Nat) : Bool :=
  aboveThreshold && firstLevel && recordedForContractor && decide (5000000 < subcontractValue)

/-- Art. 23(1): recipient and contractor data (Art. 21(2)(d)(i), (ii)) are published unless
    Art. 38(3) of Regulation 2018/1046 applies or the support is temporary direct income
    support. -/
def recipientDataPublished (financialRegulationException incomeSupport : Bool) : Bool :=
  !financialRegulationException && !incomeSupport

/-- Art. 21(2): a sub-contract of exactly EUR 50 000 is below the data requirement. -/
theorem subcontract_50000 : subcontractorDataRequired true true true 5000000 = false := by decide

/-! ## Non-vacuity -/

/-- Witness for Arts. 8, 15, 17: a Polish Plan of EUR 13 billion with a 26 % national
    contribution. -/
def witness : Plan :=
  { totalCosts := 1300000000000, nationalContribution := 338000000000,
    incomeSupport := 390000000000, technicalAssistance := 20000000000 }

/-- Arts. 8, 11, 15, 17: the witness complies and receives its full maximum allocation in the
    postponed scenario. -/
theorem witness_ok : planOk .postponed .PL 0 witness = true ∧
    allocated .postponed .PL true witness = maxAllocation .postponed .PL := by decide

end EuLaw.Climate.SocialClimateFund
