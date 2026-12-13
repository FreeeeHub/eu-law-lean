import EuLawLean.Programmes.BMVI

/-!
# Internal Security Fund (ISF): Regulation (EU) 2021/1149

Regulation (EU) 2021/1149 of the European Parliament and of the Council of 7 July 2021
establishing the Internal Security Fund, OJ L 251, 15.7.2021, p. 94,
ELI <http://data.europa.eu/eli/reg/2021/1149/oj>, CELEX 32021R1149.

## Version used

Original text 32021R1149 (CELLAR). CELLAR records one consolidated version, 02021R1149-20210715,
identical to the original, and no amending act. Whether later acts reallocate money to or from
the Fund without amending its text was not checked. Pending proposals were not checked; none is
modelled. No judgment of the Court of Justice was searched for; none is cited.

Amounts are in euro cents, rates in basis points. The Fund shares many rules, word for word, with
the Border Management and Visa Instrument, Regulation 2021/1148 (`EuLaw.Programmes.BMVI`), whose
definitions are reused where the text is the same; the rules that differ are restated here.

## Checked figures and rules

* Arts. 1 and 35: the Fund runs from 1 January 2021 to 31 December 2027; entry into force on the
  day of publication (15 July 2021), application from 1 January 2021.
* Art. 3(2): three specific objectives: (a) exchange of information, (b) cross-border
  cooperation, (c) capabilities to prevent and combat crime.
* Art. 5(4): equipment and ICT systems may be used in the BMVI area at most 30 % of the period of
  use. Art. 5(5): five kinds of ineligible action; only the first (public order at national level)
  may be eligible in an emergency situation.
* Art. 7(1): envelope EUR 1 931 000 000 in current prices; Art. 7(2): EUR 1 352 000 000 for the
  programmes and EUR 579 000 000 for the thematic facility (`budget_split`). Art. 7(3): technical
  assistance at the initiative of the Commission up to 0,84 % (EUR 16 220 400). Art. 7(4):
  transfers of up to 5 % from funds under Regulation 2021/1060 (reused from `BMVI`).
* Art. 8(1): three components of the thematic facility, all within Annex II priorities.
* Art. 10(1): EUR 1 127 000 000 under Annex I and EUR 225 000 000 for the mid-term adjustment.
* Art. 11: pre-financing instalments 4 %, 3 %, then 5 % from 2023 to 2026, as in the BMVI
  (reused).
* Art. 12: maximum Union contribution 75 %; 90 % for specific actions and Annex IV actions; 100 %
  for operating support, emergency assistance and technical assistance of the Member States;
  Art. 12(8): total or public base (reused `BMVI.RateBase`).
* Art. 13(2) and (3): at least 10 % of the Art. 10(1) resources to each of objectives (a) and
  (b), unless a detailed explanation is given. Art. 13(7): at most 35 % for equipment, means of
  transport and security-relevant facilities, unless duly justified.
* Art. 14: mid-term allocation in 2024, effective 1 January 2025; exclusion where at least 10 %
  of the initial allocation is not covered by payment applications (reused).
* Art. 16(1): operating support up to 20 % of the programme allocation; Annex VII: maintenance or
  staff costs, per objective.
* Art. 17: international organisations (same rules as BMVI Art. 18, reused).
* Art. 19: eligible entities (same rules as BMVI Art. 20, reused).
* Art. 22: technical assistance at the initiative of the Commission at 100 %.
* Art. 25(3): pre-financing for emergency assistance up to 95 %; Art. 25(5): costs from
  1 January 2021; Art. 25(6): urgent financing decisions in force at most 18 months.
* Art. 26: cumulative financing and Seal of Excellence (reused).
* Art. 27(3): milestones for 2024, targets for 2029. Art. 29(1): mid-term evaluation by
  31 December 2024.
* Art. 30(1) and (3): annual performance reports by 15 February from 2023 to 2031, observations
  within two months (reused).
* Arts. 32 and 33: delegation until 31 December 2027, objection period two months plus two;
  examination procedure without opinion means no adoption (reused).
* Art. 34(4): continuation of phased ISF Police projects with a total cost above EUR 500 000.
* Annex I: EUR 8 000 000 fixed per participating Member State; the rest 45 % in inverse
  proportion to GDP per inhabitant in PPS, 40 % in proportion to population, 15 % to territory;
  data for 2019 (initial) and 2023 (mid-term).
* Annex IV: five actions eligible for the 90 % rate.
* Recitals 66 and 67: Denmark does not take part; Ireland does.

## Assumptions

1. Annex I point (2): the remaining resources are the Art. 10(1)(a) amount minus the fixed
   amounts of the participating Member States. For the mid-term review (Art. 14(1)), the whole
   Art. 10(1)(b) amount is distributed by the criteria of point (2) among the eligible Member
   States.
2. Annex I point (2)(a): "in inverse proportion" is modelled as a share proportional to
   `invScale / gdp`, rounded down; a Member State with a GDP figure of zero receives nothing from
   that pot.
3. Divisions round down to the cent.

Not modelled: the qualitative provisions of Arts. 2, 4, 5(1) to (3), 6, 8(2) to (8), 9, 13(1),
(4) to (6) and (8) to (12), 15, 18, 20, 21, 23, 24, 28, 31; Annexes II, III, V, VI and VIII.
-/

namespace EuLaw.Programmes.ISF

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 1 and 35) -/

/-- Art. 35: publication in the Official Journal, OJ L 251, 15.7.2021, p. 94. -/
def published : Date := ⟨2021, 7, 15⟩

/-- Art. 35, first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 1(1) and (2)(c), Art. 35, second paragraph: the period of the Fund, from 1 January 2021
    to 31 December 2027, the same as the BMVI's (Art. 1 of Regulation 2021/1148). -/
def inPeriod (d : Date) : Bool := BMVI.inPeriod d

/-- Art. 35: entry into force on 15 July 2021, after the start of application. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 7, 15⟩ ∧ BMVI.periodStart < entryIntoForce := by
  decide

/-- Recitals 66 and 67: Denmark does not take part; every other Member State, Ireland included,
    does. -/
def participates (m : MemberState) : Bool := m != .denmark

/-- Recitals 66 and 67: the participating Member States. -/
def participants : List MemberState := Institutions.allStates.filter participates

/-- Recitals 66 and 67: 26 participating Member States. -/
theorem participants_length : participants.length = 26 := by decide

/-! ## Objectives (Art. 3) -/

/-- Art. 3(2)(a) to (c): the specific objectives. -/
inductive Objective where
  /-- Art. 3(2)(a): exchange of information. -/
  | information
  /-- Art. 3(2)(b): cross-border cooperation. -/
  | cooperation
  /-- Art. 3(2)(c): capabilities to prevent and combat crime and manage incidents. -/
  | capabilities
  deriving DecidableEq, Repr

/-! ## Scope of support (Art. 5) -/

/-- Art. 5(5)(a) to (e): the ineligible kinds of action. -/
inductive Excluded where
  /-- Art. 5(5)(a): maintenance of public order at national level only. -/
  | publicOrder
  /-- Art. 5(5)(b): military or defence purpose. -/
  | military
  /-- Art. 5(5)(c): equipment whose primary purpose is customs control. -/
  | customsEquipment
  /-- Art. 5(5)(d): coercive equipment, except for training. -/
  | coerciveEquipment
  /-- Art. 5(5)(e): informant rewards and flash money outside an EMPACT operational action. -/
  | flashMoneyOutsideEmpact
  deriving DecidableEq, Repr

/-- Art. 5(5): an action falling under the listed kinds is ineligible; by way of derogation, an
    action under point (a) may be eligible in an emergency situation (Art. 2(12)). -/
def eligible (kinds : List Excluded) (emergency : Bool) : Bool :=
  kinds.all fun k => emergency && k == .publicOrder

/-- Art. 5(5), second subparagraph: the emergency derogation covers only point (a). -/
theorem military_never (ks : List Excluded) (e : Bool) (h : Excluded.military ∈ ks) :
    eligible ks e = false := by
  simp only [eligible, List.all_eq_false]
  exact ⟨.military, h, by cases e <;> decide⟩

/-- Art. 5(4), second subparagraph: use in the BMVI area of at most 30 % of the total period of
    use of the equipment. -/
def complementaryUseOk (totalUse complementaryUse : Nat) : Bool :=
  decide (100 * complementaryUse ≤ 30 * totalUse)

/-! ## Budget (Arts. 7 and 10) -/

/-- Art. 7(1): financial envelope, EUR 1 931 000 000 in current prices. -/
def envelope : Nat := 193100000000

/-- Art. 7(2)(a): amount for the Member States' programmes, EUR 1 352 000 000. -/
def programmesAmount : Nat := 135200000000

/-- Art. 7(2)(b): amount for the thematic facility, EUR 579 000 000. -/
def thematicAmount : Nat := 57900000000

/-- Art. 7(2): the programmes and the thematic facility add up to the envelope. -/
theorem budget_split : programmesAmount + thematicAmount = envelope := by decide

/-- Art. 7(3): technical assistance at the initiative of the Commission, at most 0,84 %. -/
def technicalAssistanceBp : Nat := 84

/-- Art. 7(3): whether an amount of technical assistance stays within 0,84 % of the envelope. -/
def technicalAssistanceOk (amount : Nat) : Bool :=
  amount * 10000 ≤ envelope * technicalAssistanceBp

/-- Art. 7(3): the cap is EUR 16 220 400. -/
theorem technicalAssistance_cap :
    technicalAssistanceOk 1622040000 = true ∧ technicalAssistanceOk 1622040001 = false := by
  decide

/-- Art. 7(3): the ISF technical assistance share (0,84 %) is higher than the BMVI's (0,52 %,
    Art. 7(5) of Regulation 2021/1148), but the amount in euro is lower. -/
theorem technicalAssistance_vs_bmvi :
    BMVI.technicalAssistanceBp < technicalAssistanceBp ∧
      envelope * technicalAssistanceBp < BMVI.envelope * BMVI.technicalAssistanceBp := by decide

/-- Art. 7(4): a transfer from a fund under Regulation 2021/1060 of at most 5 % of the initial
    allocation (same rule as BMVI Art. 7(7), reused). -/
def transferInOk (source : Regional.CPR2021.Fund) (initial transferred : Nat) : Bool :=
  BMVI.transferInOk source initial transferred

/-- Art. 7(4): the ISF is one of the home affairs funds of Regulation 2021/1060. -/
theorem isf_homeAffairs : Regional.CPR2021.Fund.isf.homeAffairs = true := by decide

/-- Art. 10(1)(a): amount allocated in accordance with Annex I, EUR 1 127 000 000. -/
def annexIAmount : Nat := 112700000000

/-- Art. 10(1)(b): amount for the mid-term adjustment of Art. 14(1), EUR 225 000 000. -/
def midTermAmount : Nat := 22500000000

/-- Art. 10(1): the two parts add up to the programmes' amount of Art. 7(2)(a). -/
theorem programmes_split : annexIAmount + midTermAmount = programmesAmount := by decide

/-- Art. 10(2): the thematic facility after adding the unallocated part of the mid-term amount. -/
def thematicAfterMidTerm (allocatedMidTerm : Nat) : Nat :=
  thematicAmount + (midTermAmount - allocatedMidTerm)

/-! ## Thematic facility (Art. 8) -/

/-- Art. 8(1), second subparagraph: the components of the thematic facility. -/
inductive Component where
  /-- Art. 8(1)(a) and Art. 15: specific actions. -/
  | specificActions
  /-- Art. 8(1)(b) and Art. 20: Union actions. -/
  | unionActions
  /-- Art. 8(1)(c) and Art. 25: emergency assistance. -/
  | emergencyAssistance
  deriving DecidableEq, Repr

/-- Art. 8(4) and (5): a project put in doubt by a reasoned opinion under Art. 258 TFEU is not
    selected (same rule as BMVI Art. 8(4) and (5), reused). -/
def selectable (affectedByReasonedOpinion : Bool) : Bool := BMVI.selectable affectedByReasonedOpinion

/-! ## Pre-financing (Art. 11) -/

/-- Art. 11(1) and (2): pre-financing paid by the end of year `y` for a programme adopted in year
    `a`, in basis points; the schedule is the BMVI's (Art. 11 of Regulation 2021/1148), reused. -/
def cumulativePrefinancingBp (a y : Nat) : Nat := BMVI.cumulativePrefinancingBp a y

/-- Art. 11(1): the six instalments add up to 27 %. -/
theorem prefinancing_total : cumulativePrefinancingBp 2021 2026 = 2700 := by decide

/-! ## Co-financing (Art. 12) -/

/-- Art. 12(1) to (6): types of action for the maximum Union contribution. -/
inductive ActionType where
  /-- Art. 12(1): any other project. -/
  | standard
  /-- Art. 12(2): projects under specific actions. -/
  | specificAction
  /-- Art. 12(3) and Annex IV. -/
  | annexIV
  /-- Art. 12(4): operating support. -/
  | operatingSupport
  /-- Art. 12(5) and Art. 25: emergency assistance. -/
  | emergency
  /-- Art. 12(6): technical assistance at the initiative of Member States. -/
  | memberStateTA
  deriving DecidableEq, Repr

/-- Art. 12(1) to (6): maximum Union contribution, in basis points of eligible expenditure. -/
def maxRateBp : ActionType → Nat
  | .standard => 7500
  | .specificAction | .annexIV => 9000
  | _ => 10000

/-- Art. 12: a Union contribution within the maximum rate of the base (Art. 12(8), reused
    `BMVI.RateBase`). -/
def contributionOk (t : ActionType) (b : BMVI.RateBase) (publicPart privatePart contribution : Nat) :
    Bool :=
  contribution * 10000 ≤ b.amount publicPart privatePart * maxRateBp t

/-- Art. 12: every rate is at least 75 % and at most 100 %. -/
theorem maxRate_bounds (t : ActionType) : 7500 ≤ maxRateBp t ∧ maxRateBp t ≤ 10000 := by
  cases t <;> decide

/-- Annex IV, points (1) to (5): the actions eligible for the 90 % rate of Art. 12(3). -/
inductive AnnexIVAction where
  /-- Annex IV (1): preventing and countering radicalisation. -/
  | radicalisation
  /-- Annex IV (2): interoperability of EU information systems and national ICT systems. -/
  | interoperability
  /-- Annex IV (3): EU policy cycle/EMPACT operational actions. -/
  | empact
  /-- Annex IV (4): cybercrime, in particular child sexual exploitation online. -/
  | cybercrime
  /-- Annex IV (5): security and resilience of critical infrastructure. -/
  | criticalInfrastructure
  deriving DecidableEq, Repr

/-- Art. 12(1) and (3): the rate of a project is 90 % if it is an Annex IV action, 75 %
    otherwise (absent a higher rate under Art. 12(2), (4) to (6)). -/
def projectRateBp (annexIV : Option AnnexIVAction) : Nat :=
  maxRateBp (if annexIV.isSome then .annexIV else .standard)

/-! ## Member States' programmes (Art. 13) -/

/-- Art. 13(2): minimum share for each of objectives (a) and (b), 10 %. -/
def objectiveMinimumBp : Nat := 1000

/-- Art. 13(2) and (3): at least 10 % of the Art. 10(1) resources to each of the objectives of
    Art. 3(2)(a) and (b); a lower share needs a detailed explanation in the programme. -/
def objectiveSharesOk (resources information cooperation : Nat)
    (explainedInformation explainedCooperation : Bool) : Bool :=
  (explainedInformation || decide (resources * objectiveMinimumBp ≤ information * 10000)) &&
    (explainedCooperation || decide (resources * objectiveMinimumBp ≤ cooperation * 10000))

/-- Art. 13(7): the ceiling for equipment, means of transport and security-relevant facilities,
    35 %. -/
def equipmentCeilingBp : Nat := 3500

/-- Art. 13(7): equipment spending within 35 % of the allocation, unless duly justified. -/
def equipmentOk (allocation equipment : Nat) (dulyJustified : Bool) : Bool :=
  dulyJustified || decide (equipment * 10000 ≤ allocation * equipmentCeilingBp)

/-- Art. 13(7): without justification, 36 % is too much. -/
theorem equipment_36 : equipmentOk 100 36 false = false ∧ equipmentOk 100 35 false = true := by
  decide

/-! ## Mid-term review (Art. 14) -/

/-- Art. 14(1): the mid-term allocation is made in 2024, effective as of 1 January 2025 (same as
    BMVI Art. 14(1)). -/
def midTermEffective : Date := BMVI.midTermEffective

/-- Art. 14(2): eligibility for the mid-term amount (literal reading, same wording as BMVI
    Art. 14(2), reused with its alternative reading `BMVI.midTermEligibleMinCoverage`). -/
def midTermEligible (initial covered : Nat) : Bool := BMVI.midTermEligible initial covered

/-- Annex I, second paragraph: the reference year of the data, 2019 for the initial allocation and
    2023 for the mid-term review. -/
def referenceYear (midTerm : Bool) : Nat := if midTerm then 2023 else 2019

/-! ## Specific actions and operating support (Arts. 15 and 16, Annex VII) -/

/-- Art. 15(2): specific-action funding used for another action only if justified and approved
    (same rule as BMVI Art. 15(2), reused); Art. 25(3) applies the same rule to emergency
    assistance. -/
def specificFundingReuseOk (otherAction justifiedAndApproved : Bool) : Bool :=
  BMVI.specificFundingReuseOk otherAction justifiedAndApproved

/-- Art. 16(1): operating support up to 20 % of the programme allocation. -/
def operatingSupportBp : Nat := 2000

/-- Art. 16(1): whether the operating support stays within 20 % of the allocation. -/
def operatingSupportOk (allocation operating : Nat) : Bool :=
  decide (operating * 10000 ≤ allocation * operatingSupportBp)

/-- Art. 16(1): the ISF cap (20 %) is lower than the BMVI's (33 %, Art. 16(1) of Regulation
    2021/1148): 30 % passes there and fails here. -/
theorem operatingSupport_vs_bmvi :
    operatingSupportOk 100 30 = false ∧ BMVI.operatingSupportOk .latvia 100 30 = true := by decide

/-- Annex VII: categories of operating cost. -/
inductive OpCost where
  /-- Annex VII point 1(a): maintenance of and helpdesk for security-relevant ICT systems. -/
  | ictMaintenance
  /-- Annex VII points 2(a) and 3(a): maintenance of technical equipment or means of transport
      for actions against cross-border serious and organised crime. -/
  | equipmentMaintenance
  /-- Annex VII points 1(b), 2(b) and 3(b): staff costs. -/
  | staff
  /-- Any other cost. -/
  | other
  deriving DecidableEq, Repr

/-- Annex VII points 1 to 4 and Art. 16(4): which costs operating support covers per objective;
    nothing that is ineligible under Art. 5(5). -/
def opCostEligible (o : Objective) (c : OpCost) (excludedUnderArt5 : Bool) : Bool :=
  !excludedUnderArt5 &&
    match o, c with
    | _, .staff => true
    | .information, .ictMaintenance => true
    | .cooperation, .equipmentMaintenance | .capabilities, .equipmentMaintenance => true
    | _, _ => false

/-- Annex VII point 4: an action excluded by Art. 5(5) is never covered. -/
theorem opCost_excluded (o : Objective) (c : OpCost) : opCostEligible o c true = false := rfl

/-! ## International organisations and eligible entities (Arts. 17 and 19) -/

/-- Art. 17(2) and (10): management verifications by the managing authority are required (same
    rules as BMVI Art. 18, reused). -/
def verificationsRequired (p : BMVI.IOProject) : Bool := p.verificationsRequired

/-- Art. 17(7): accounts by 15 October of each year. -/
def ioAccountsDeadline (y : Nat) : Date := BMVI.ioAccountsDeadline y

/-- Art. 19(1) to (3): eligible entities (same rules as BMVI Art. 20, reused). -/
def entityEligible (e : BMVI.Entity) (c : Option BMVI.Consortium) : Bool :=
  BMVI.entityEligible e c

/-! ## Technical assistance and emergency assistance (Arts. 22 and 25) -/

/-- Art. 22: technical assistance at the initiative of the Commission at 100 %. -/
def commissionTARateBp : Nat := 10000

/-- Art. 25(3): pre-financing for emergency assistance up to 95 % of the Union contribution. -/
def emergencyPrefinancingBp : Nat := 9500

/-- Art. 25(5): costs incurred before the application are covered, but not before 1 January 2021
    (reused). -/
def emergencyCostEligibleInTime (incurred application : Date) : Bool :=
  BMVI.emergencyCostEligibleInTime incurred application

/-- Art. 25(6): an immediately applicable financing decision is in force at most 18 months
    (reused). -/
def emergencyDecisionInForce (adopted d : Date) : Bool := BMVI.emergencyDecisionInForce adopted d

/-- Art. 26(1): cumulative financing (reused). -/
def cumulativeOk (eligibleCosts : Nat) (cs : List CERV.Contribution) : Bool :=
  BMVI.cumulativeOk eligibleCosts cs

/-! ## Monitoring, evaluation and reporting (Arts. 27, 29 and 30) -/

/-- Art. 27(3): milestones for 2024, targets for 2029, cumulative. -/
def milestoneAndTargetYears : Nat × Nat := (2024, 2029)

/-- Art. 29(1): mid-term evaluation by 31 December 2024. -/
def midTermEvaluationDeadline : Date := ⟨2024, 12, 31⟩

/-- Art. 30(1): an annual performance report is due by 15 February of each year from 2023 to 2031
    (same as BMVI Art. 29(1), reused). -/
def aprDeadline (y : Nat) : Option Date := if BMVI.aprDue y then some (BMVI.aprDeadline y) else none

/-- Art. 30(3): the report is deemed accepted without observations within two months (reused). -/
def deemedAccepted (hol : List Date) (received : Date) (observed : Option Date) : Bool :=
  BMVI.deemedAccepted hol received observed

/-! ## Delegated and implementing acts (Arts. 32 and 33) -/

/-- Art. 32(2): the delegation runs until 31 December 2027. -/
def delegationEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 32(6): two months for objections, extendable by two (reused). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  BMVI.objectionEnd hol notified extended

/-- Art. 33(1) to (4): the committee is the Committee for the Home Affairs Funds of Art. 32 of
    Regulation 2021/1148; under the examination procedure no opinion means no adoption (reused). -/
def mayAdoptWithoutOpinion (p : BMVI.Procedure) : Bool := BMVI.mayAdoptWithoutOpinion p

/-! ## Transitional provisions (Art. 34) -/

/-- Art. 34(4): a phased ISF Police project may continue; the conditions are those of BMVI
    Art. 33(4), but the cost threshold is EUR 500 000. -/
def phasedMayContinue (p : BMVI.PhasedProject) : Bool :=
  p.twoPhases && decide (50000000 < p.totalCost) && p.paymentsSplit && p.secondPhaseEligible &&
    p.commitment && p.sharedManagement

/-- Art. 34(4)(b): a project of EUR 1 000 000 qualifies here but not under the BMVI threshold of
    EUR 2 500 000. -/
theorem phased_lower_threshold :
    phasedMayContinue ⟨true, 100000000, true, true, true, true⟩ = true ∧
      BMVI.PhasedProject.mayContinue ⟨true, 100000000, true, true, true, true⟩ = false := by
  decide

/-! ## Allocation key (Annex I) -/

/-- Annex I point (1): one-time fixed amount of EUR 8 000 000 per Member State. -/
def fixedAmount : Nat := 800000000

/-- Annex I point (2)(a) to (c): the three criteria pots, in basis points. -/
def gdpBp : Nat := 4500

/-- Annex I point (2)(b): population, 40 %. -/
def populationBp : Nat := 4000

/-- Annex I point (2)(c): territory, 15 %. -/
def territoryBp : Nat := 1500

/-- Annex I point (2): the three pots add up to 100 %. -/
theorem pots_sum : gdpBp + populationBp + territoryBp = 10000 := by decide

/-- Annex I point (2): a Member State's statistical data (Eurostat, reference year 2019 or 2023). -/
structure Data where
  /-- Annex I point (2)(a): GDP per inhabitant in purchasing power standards. -/
  gdpPerHeadPps : Nat
  /-- Annex I point (2)(b): population. -/
  population : Nat
  /-- Annex I point (2)(c): territory, in square kilometres. -/
  territory : Nat
  deriving DecidableEq, Repr

/-- Annex I point (2)(a), Assumption 2: the scale for the inverse of GDP per inhabitant. -/
def invScale : Nat := 1000000000000

/-- Annex I point (2)(a), Assumption 2: the inverse GDP figure. -/
def invGdp (g : Nat) : Nat := if g = 0 then 0 else invScale / g

/-- Annex I point (2)(a): a richer Member State never has a larger inverse GDP figure. -/
theorem invGdp_antitone {a b : Nat} (ha : 0 < a) (h : a ≤ b) : invGdp b ≤ invGdp a := by
  unfold invGdp
  have hb : b ≠ 0 := by omega
  simp only [Nat.pos_iff_ne_zero.mp ha, hb, ite_false]
  exact Nat.div_le_div_left h ha

/-- Annex I point (2): totals over the participating (or eligible) Member States. -/
def totals (ds : List Data) : Nat × Nat × Nat :=
  ((ds.map (fun d => invGdp d.gdpPerHeadPps)).sum, (ds.map Data.population).sum,
    (ds.map Data.territory).sum)

/-- Annex I point (2)(a) to (c): the part of the remaining resources `r` for a Member State with
    data `me`, given the data of all the participating Member States. -/
def criteriaAllocation (r : Nat) (me : Data) (all : List Data) : Nat :=
  BMVI.part (BMVI.share r gdpBp) (invGdp me.gdpPerHeadPps) (totals all).1 +
    BMVI.part (BMVI.share r populationBp) me.population (totals all).2.1 +
    BMVI.part (BMVI.share r territoryBp) me.territory (totals all).2.2

/-- Annex I point (2)(a): with population and territory equal, a richer Member State never
    receives more. -/
theorem richer_not_more (r : Nat) (all : List Data) {a b : Data} (ha : 0 < a.gdpPerHeadPps)
    (h : a.gdpPerHeadPps ≤ b.gdpPerHeadPps) (hp : a.population = b.population)
    (ht : a.territory = b.territory) :
    criteriaAllocation r b all ≤ criteriaAllocation r a all := by
  unfold criteriaAllocation
  rw [hp, ht]
  have := BMVI.part_mono (BMVI.share r gdpBp) (totals all).1 (invGdp_antitone ha h)
  omega

/-- Annex I point (2): a participating Member State never receives more than the remaining
    resources `r` from the three criteria. -/
theorem criteriaAllocation_le (r : Nat) {me : Data} {all : List Data} (h : me ∈ all) :
    criteriaAllocation r me all ≤ r := by
  unfold criteriaAllocation totals
  have h1 := BMVI.part_le (BMVI.share r gdpBp) _ _
    (CERV.le_sum_of_mem (List.mem_map_of_mem (f := fun d => invGdp d.gdpPerHeadPps) h))
  have h2 := BMVI.part_le (BMVI.share r populationBp) _ _
    (CERV.le_sum_of_mem (List.mem_map_of_mem (f := Data.population) h))
  have h3 := BMVI.part_le (BMVI.share r territoryBp) _ _
    (CERV.le_sum_of_mem (List.mem_map_of_mem (f := Data.territory) h))
  simp only [BMVI.share, gdpBp, populationBp, territoryBp] at h1 h2 h3 ⊢
  omega

/-- Annex I point (2): the remaining resources after the fixed amounts (Assumption 1). -/
def remaining (n : Nat) : Nat := annexIAmount - fixedAmount * n

/-- Annex I point (2): with the 26 participating Member States, EUR 919 000 000 remain for the
    criteria. -/
theorem remaining_26 : remaining participants.length = 91900000000 := by decide

/-- Annex I points (1) and (2): the initial allocation of a participating Member State. -/
def initialAllocation (me : Data) (all : List Data) : Nat :=
  fixedAmount + criteriaAllocation (remaining all.length) me all

/-- Art. 14(1) and Annex I point (2), Assumption 1: the mid-term allocation of an eligible Member
    State, from the 2023 data of the eligible Member States. -/
def midTermAllocation (me : Data) (eligibleData : List Data) : Nat :=
  criteriaAllocation midTermAmount me eligibleData

end EuLaw.Programmes.ISF
