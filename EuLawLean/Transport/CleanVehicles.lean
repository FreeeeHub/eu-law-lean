import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Procurement.Thresholds
import EuLawLean.Procurement.Utilities
import EuLawLean.Transport.PublicServiceContracts
import EuLawLean.Climate.HeavyDutyCO2
import EuLawLean.Institutions.Comitology

/-!
# Directive 2009/33/EC: Clean Vehicles Directive

Source: Directive 2009/33/EC of the European Parliament and of the Council of 23 April 2009 on
the promotion of clean road transport vehicles in support of low-emission mobility,
OJ L 120, 15.5.2009, p. 5, ELI <http://data.europa.eu/eli/dir/2009/33/oj>, CELEX 32009L0033.

Version used: the consolidated text 02009L0033-20240520, retrieved from CELLAR on
11 December 2026. It includes Directive (EU) 2019/1161 (M1, OJ L 188, 12.7.2019, p. 116), which
replaced Articles 1 to 5 and 10, deleted Articles 6 and 7 and replaced the Annex, and Decision
(EU) 2024/1254 (M2, OJ L 2024/1254, 30.4.2024), which changed the reporting dates of Art. 10(2)
and (4). CELLAR records no later amending act.

## Checked figures and rules

* Art. 1: subject matter (not modelled beyond this note).
* Art. 2: Member States may exempt the vehicles of Art. 2(2)(d) and 2(3)(a), (b) of Regulation
  (EU) 2018/858 and points 5.2 to 5.5 and 5.7 of Part A of Annex I to it (an input flag).
* Art. 3(1): (a) purchase, lease, rent or hire-purchase contracts, (b) public service contracts
  under Regulation 1370/2007 for passenger road transport above a national threshold not
  exceeding the Art. 5(4) threshold of that Regulation, (c) the service contracts of Annex
  Table 1; (a) and (c) only in so far as Directives 2014/24 or 2014/25 oblige the authority or
  entity to apply their procedures. Only contracts whose call for competition was sent after
  2 August 2021, or, without a call, whose procedure commenced after that date.
* Art. 3(2): excluded are (a) the vehicles of Art. 2(2)(a), (b), (c) and 2(3)(c) of Regulation
  2018/858 and (b) M3 vehicles other than Class I and Class A (Regulation 661/2009).
* Art. 4(4)(a): light-duty clean vehicle (M1, M2, N1) under Annex Table 2: until 31 December 2025
  at most 50 g CO2/km and RDE values (PN, NOx, complete and urban trips) below 80 % of the
  limits; from 1 January 2026, 0 g CO2/km (RDE "n.a.").
* Art. 4(4)(b): heavy-duty clean vehicle (M3, N2, N3) using alternative fuels, excluding fuels
  from high ILUC-risk feedstock; liquid biofuels, synthetic and paraffinic fuels not blended with
  conventional fossil fuels.
* Art. 4(5): zero-emission heavy-duty vehicle: a clean vehicle of point 4(b) without an internal
  combustion engine, or whose engine emits less than 1 g CO2/kWh (Regulation 595/2009) or less
  than 1 g CO2/km (Regulation 715/2007).
* Art. 5(1): minimum percentages of clean vehicles in the aggregate of all Art. 3 contracts
  awarded from 2 August 2021 to 31 December 2025 (first reference period) and from
  1 January 2026 to 31 December 2030 (second). Art. 5(2): the award date counts.
  Art. 5(3): retrofitted vehicles count. Art. 5(4), (5): vehicles purchased, or to be used for
  the services. Art. 5(6): without new targets, the second-period targets continue over
  subsequent five-year periods. Art. 5(7): higher national targets are allowed.
* Annex Table 1: eight CPV codes. Table 3: light-duty targets, identical in both periods, from
  17,6 % (Bulgaria) to 38,5 %. Table 4: trucks (N2, N3) from 6 % to 10 % then 7 % to 15 %; buses
  (M3) from 24 % to 45 % then 33 % to 65 %. Footnote (*1): half of the bus target is to be met by
  zero-emission buses, one quarter in the first period where more than 80 % of the buses are
  double-deckers.
* Art. 9(3): written procedure terminated by the chair or at the request of a simple majority.
* Art. 10(1): information by 2 August 2022. Art. 10(2): reports by 18 April 2026 and every five
  years. Art. 10(4): Commission report by 18 April 2027 and every five years. Art. 10(5): review
  by 31 December 2027.
* Art. 11(1): original transposition date 4 December 2010; Directive 2019/1161 (Art. 2(1), as
  quoted in C-480/23, paragraph 4): 2 August 2021. Art. 12: entry into force on the
  20th day after publication (15 May 2009), so 4 June 2009.

There is no Table 5 in the Annex: the targets are in Tables 3 and 4, and the zero-emission bus
share is the footnote (*1) to Table 4. The consolidated text still carries a United Kingdom row;
it is transcribed (`Row.unitedKingdom`) but is not a Member State (`Row.isMemberState`). The
footnote mark (*) in the title of Table 4 has no footnote text in the consolidated version.

## Case law (operative part read on CELLAR in this run)

* C-480/23 Commission v Bulgaria (judgment of 20 March 2025): Bulgaria failed to fulfil its
  obligations under Art. 2(1) of Directive 2019/1161 by not adopting and notifying the
  transposition measures within the period of the reasoned opinion of 6 April 2022; lump sum
  EUR 1 593 000. It sets no rule modelled here beyond the transposition date.

Pending proposals were not checked against their text; none is modelled.

## Reuse

* `EuLaw.Procurement.thresholdsAt` and `EuLaw.Procurement.Utilities.utilThresholdsAt` decide
  whether Directives 2014/24 and 2014/25 apply (Art. 3(1)(a), (c)).
* `EuLaw.Transport.PublicServiceContracts.valueThreshold` gives the Art. 5(4) cap of Regulation
  1370/2007 (Art. 3(1)(b)).
* `EuLaw.Climate.HeavyDutyCO2.isZeroEmission` (Regulation 2019/1242, a different test per tkm or
  pkm) is compared with Art. 4(5).
* `EuLaw.Institutions.OfficialJournal.entryIntoForce` for Art. 12.

## Units

Percentages in basis points (38,5 % = 3850). CO2 of light-duty vehicles in g/km; engine CO2 of
heavy-duty vehicles in mg per kWh or per km. Amounts in euro cents (Regulation 1370/2007) or
euros (procurement thresholds, as in `EuLaw.Procurement`).

## Assumptions

1. Annex Table 2: the column (until 31 December 2025 or from 1 January 2026) is chosen by the
   date of award of the contract (Art. 5(2)).
2. Art. 4(4)(a): "maximum tail-pipe emission" is inclusive (at most 50 g CO2/km); "below a
   percentage" of the RDE limits is strict (declared value below 80 % of the limit), for every
   declared value supplied (PN and NOx, complete and urban trips).
3. Art. 4(4)(b): whether a fuel is an alternative fuel under Art. 2(1) and (2) of Directive
   2014/94, and whether it comes from high ILUC-risk feedstock under Art. 26 of Directive
   2018/2001, are inputs; those acts were not read in this run.
4. Art. 3(1)(b): the "applicable threshold value" of Art. 5(4) of Regulation 1370/2007 is read
   as the annual value figure for road services (EUR 1 000 000, or EUR 2 000 000 where the
   Member State uses the SME figure); the kilometre figure is not used. A contract is in scope
   when its average annual value strictly exceeds the national threshold ("in excess of").
5. Art. 3(1), last subparagraph: "after 2 August 2021" is strict; Art. 5(1) counts awards from
   2 August 2021 included.
6. Art. 5(1): a contract covering several classes contributes to each class separately; a
   target is met when clean x 10000 is at least target x total (no rounding); a class with no
   vehicle meets its target.
7. Footnote (*1) to Table 4: the zero-emission share is half (or one quarter) of the bus target,
   applied to the same total; zero-emission buses also count as clean buses.
8. Art. 5(6): the subsequent periods are 2031 to 2035, 2036 to 2040, and so on (period index
   k = 2, 3, ...), with the targets of the second period.
9. Art. 2: the optional exemptions are applied by the Member State as a whole (one flag).
-/

namespace EuLaw.Transport.CleanVehicles

open EuLaw.Time

/-! ## Dates (Arts. 3, 5, 10, 11, 12) -/

/-- Art. 12: publication in the Official Journal, OJ L 120, 15.5.2009. -/
def publication : Date := ⟨2009, 5, 15⟩

/-- Art. 12: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 12: the Directive entered into force on 4 June 2009. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2009, 6, 4⟩ := by decide

/-- Art. 11(1): original transposition deadline, 4 December 2010. -/
def transposition2009 : Date := ⟨2010, 12, 4⟩

/-- Art. 2(1) of Directive 2019/1161 (quoted in C-480/23): transposition by 2 August 2021. -/
def transposition2019 : Date := ⟨2021, 8, 2⟩

/-- Art. 3(1), last subparagraph: the reference date for the call for competition. -/
def scopeDate : Date := ⟨2021, 8, 2⟩

/-- Art. 5(1): start of the first reference period. -/
def firstStart : Date := ⟨2021, 8, 2⟩

/-- Art. 5(1): end of the first reference period. -/
def firstEnd : Date := ⟨2025, 12, 31⟩

/-- Art. 5(1), Annex Table 2: start of the second reference period and of the 0 g CO2/km
    threshold. -/
def secondStart : Date := ⟨2026, 1, 1⟩

/-- Art. 5(1): end of the second reference period. -/
def secondEnd : Date := ⟨2030, 12, 31⟩

/-- Art. 5(1), (2), (6): index of the reference period of an award date: 0 for the first,
    1 for the second, k + 1 for the k-th subsequent five-year period; `none` before
    2 August 2021. -/
def periodIndex (d : Date) : Option Nat :=
  if d < firstStart then none
  else if d ≤ firstEnd then some 0
  else some (1 + (d.year - 2026) / 5)

/-- Art. 5(1), (6): the boundaries of the reference periods. -/
theorem periodIndex_boundaries :
    periodIndex ⟨2021, 8, 1⟩ = none ∧ periodIndex ⟨2021, 8, 2⟩ = some 0 ∧
    periodIndex ⟨2025, 12, 31⟩ = some 0 ∧ periodIndex ⟨2026, 1, 1⟩ = some 1 ∧
    periodIndex ⟨2030, 12, 31⟩ = some 1 ∧ periodIndex ⟨2031, 1, 1⟩ = some 2 ∧
    periodIndex ⟨2035, 12, 31⟩ = some 2 ∧ periodIndex ⟨2036, 1, 1⟩ = some 3 := by
  decide

/-- Art. 10(1): information on implementation measures by 2 August 2022. -/
def infoDeadline : Date := ⟨2022, 8, 2⟩

/-- Art. 10(2) as amended by Decision 2024/1254: the n-th Member State report (n = 0 for
    18 April 2026), every five years. -/
def memberStateReportDue (n : Nat) : Date := ⟨2026 + 5 * n, 4, 18⟩

/-- Art. 10(4) as amended by Decision 2024/1254: the n-th Commission report (n = 0 for
    18 April 2027), every five years. -/
def commissionReportDue (n : Nat) : Date := ⟨2027 + 5 * n, 4, 18⟩

/-- Art. 10(5): review by 31 December 2027. -/
def reviewDeadline : Date := ⟨2027, 12, 31⟩

/-- Art. 10(2), (4): each Commission report comes one year after the matching Member State
    reports (calendar order by `Date.key`). -/
theorem memberState_before_commission (n : Nat) :
    (memberStateReportDue n).key < (commissionReportDue n).key := by
  simp only [memberStateReportDue, commissionReportDue, Date.key]
  omega

/-- Art. 10: the dates are in order: transposition of 2019/1161, information, first Member State
    report, first Commission report, review. -/
theorem art10_order :
    transposition2019 < infoDeadline ∧ infoDeadline < memberStateReportDue 0 ∧
    memberStateReportDue 0 < commissionReportDue 0 ∧ commissionReportDue 0 < reviewDeadline := by
  decide

/-! ## Vehicles (Arts. 3(2) and 4) -/

/-- Art. 4(3): the vehicle categories M and N of Regulation (EU) 2018/858. -/
inductive Category where
  | M1 | M2 | M3 | N1 | N2 | N3
  deriving DecidableEq, Repr

/-- Art. 4(4)(a), Annex Tables 3 and 4: the three target classes. -/
inductive VehicleClass where
  /-- Art. 4(4)(a), Table 3: M1, M2, N1. -/
  | lightDuty
  /-- Table 4: trucks, N2 and N3. -/
  | truck
  /-- Table 4: buses, M3. -/
  | bus
  deriving DecidableEq, Repr

/-- Art. 4(4)(a): light-duty categories M1, M2 and N1. -/
def Category.isLight : Category → Bool
  | .M1 | .M2 | .N1 => true
  | _ => false

/-- Annex Tables 3 and 4: the target class of a category. -/
def Category.cls : Category → VehicleClass
  | .M1 | .M2 | .N1 => .lightDuty
  | .N2 | .N3 => .truck
  | .M3 => .bus

/-- Art. 3(2)(b): classes of M3 vehicles under Art. 3 of Regulation 661/2009. -/
inductive BusClass where
  | classI | classII | classIII | classA | classB
  deriving DecidableEq, Repr

/-- Art. 4(4)(b): the energy source of a heavy-duty vehicle. Whether a source is an alternative
    fuel under Art. 2(1), (2) of Directive 2014/94 is an input (Assumption 3). -/
inductive Fuel where
  | electricity
  | hydrogen
  /-- Art. 4(4)(b), second sentence: liquid biofuels, not to be blended. -/
  | liquidBiofuel
  /-- Art. 4(4)(b), second sentence: synthetic and paraffinic fuels, not to be blended. -/
  | syntheticParaffinic
  /-- Another alternative fuel within Art. 2(1) of Directive 2014/94. -/
  | otherAlternative
  /-- A conventional fossil fuel. -/
  | conventional
  deriving DecidableEq, Repr

/-- Art. 4(4)(b): an alternative fuel. -/
def Fuel.isAlternative : Fuel → Bool
  | .conventional => false
  | _ => true

/-- Art. 4(4)(b), second sentence: fuels that must not be blended with conventional fossil
    fuels. -/
def Fuel.noBlending : Fuel → Bool
  | .liquidBiofuel | .syntheticParaffinic => true
  | _ => false

/-- Annex Table 2, note (1): one declared maximum RDE value (PN or NOx, complete or urban trip)
    and its applicable limit (note (2)), in the same unit. -/
structure RDEValue where
  declared : Nat
  limit : Nat
  deriving DecidableEq, Repr

/-- Arts. 2, 3(2), 4 and 5(3): the features of a vehicle relevant to the Directive. -/
structure Vehicle where
  category : Category
  /-- Art. 4(4)(a), Table 2: tail-pipe CO2 in g/km (light-duty). -/
  co2GPerKm : Nat := 0
  /-- Art. 4(4)(a), Table 2: declared RDE values (light-duty). -/
  rde : List RDEValue := []
  /-- Art. 4(4)(b): energy source (heavy-duty). -/
  fuel : Fuel := .conventional
  /-- Art. 4(4)(b): fuel produced from high ILUC-risk feedstock (Art. 26 of 2018/2001). -/
  highILUCRisk : Bool := false
  /-- Art. 4(4)(b): liquid biofuel or synthetic or paraffinic fuel blended with fossil fuel. -/
  blendedWithFossil : Bool := false
  /-- Art. 4(5): the vehicle has an internal combustion engine. -/
  hasICE : Bool := true
  /-- Art. 4(5): engine CO2 in mg/kWh under Regulation 595/2009, if measured. -/
  engineMgPerKWh : Option Nat := none
  /-- Art. 4(5): CO2 in mg/km under Regulation 715/2007, if measured. -/
  engineMgPerKm : Option Nat := none
  /-- Art. 3(2)(b): class of an M3 vehicle. -/
  busClass : BusClass := .classI
  /-- Annex Table 4, footnote (*1): double-decker bus. -/
  doubleDecker : Bool := false
  /-- Art. 3(2)(a): vehicle of Art. 2(2)(a), (b), (c) or 2(3)(c) of Regulation 2018/858. -/
  art3_2aExcluded : Bool := false
  /-- Art. 2: vehicle that a Member State may exempt. -/
  art2Exemptible : Bool := false
  /-- Art. 5(3): the vehicle meets the definition as a result of retrofitting. -/
  retrofitted : Bool := false
  deriving Repr

/-- Annex Table 2: CO2 ceiling in g/km, 50 until 31 December 2025, 0 from 1 January 2026. -/
def co2Limit (d : Date) : Nat := if d < secondStart then 50 else 0

/-- Annex Table 2: RDE ceiling in basis points of the limits, 80 % until 31 December 2025, not
    applicable from 1 January 2026. -/
def rdeLimitBp (d : Date) : Option Nat := if d < secondStart then some 8000 else none

/-- Art. 4(4)(a): one declared RDE value below `p` basis points of its limit (Assumption 2). -/
def rdeOk (p : Nat) (x : RDEValue) : Bool := decide (10000 * x.declared < p * x.limit)

/-- Art. 4(4)(a), Table 2: clean light-duty vehicle on the award date `d`. -/
def lightClean (d : Date) (v : Vehicle) : Bool :=
  v.category.isLight && decide (v.co2GPerKm ≤ co2Limit d) &&
    (match rdeLimitBp d with
     | none => true
     | some p => v.rde.all (rdeOk p))

/-- Art. 4(4)(b): clean heavy-duty vehicle (M3, N2, N3) using alternative fuels. -/
def heavyClean (v : Vehicle) : Bool :=
  !v.category.isLight && v.fuel.isAlternative && !v.highILUCRisk &&
    !(v.fuel.noBlending && v.blendedWithFossil)

/-- Art. 4(4): clean vehicle on the award date `d`. -/
def isClean (d : Date) (v : Vehicle) : Bool := lightClean d v || heavyClean v

/-- Art. 4(5): an optional measurement below 1 g, i.e. 1000 mg. -/
def belowOneGram : Option Nat → Bool
  | some m => decide (m < 1000)
  | none => false

/-- Art. 4(5): zero-emission heavy-duty vehicle. -/
def zeroEmissionHD (v : Vehicle) : Bool :=
  heavyClean v && (!v.hasICE || belowOneGram v.engineMgPerKWh || belowOneGram v.engineMgPerKm)

/-- Art. 4(5): a zero-emission heavy-duty vehicle is a clean vehicle of point 4(b). -/
theorem zeroEmission_heavyClean (v : Vehicle) (h : zeroEmissionHD v = true) :
    heavyClean v = true := by
  unfold zeroEmissionHD at h
  exact ((Bool.and_eq_true _ _).mp h).1

/-- Art. 4(4), (5): a zero-emission heavy-duty vehicle is clean on any date. -/
theorem zeroEmission_clean (d : Date) (v : Vehicle) (h : zeroEmissionHD v = true) :
    isClean d v = true := by
  simp [isClean, zeroEmission_heavyClean v h]

/-- Art. 4(4)(a), (b): the two limbs are exclusive (light-duty and heavy-duty categories). -/
theorem clean_limbs_exclusive (d : Date) (v : Vehicle) :
    (lightClean d v && heavyClean v) = false := by
  unfold lightClean heavyClean
  cases v.category.isLight <;> simp

/-- Art. 5(3): retrofitting does not change the assessment; a retrofitted vehicle meeting the
    definition counts like any other. -/
theorem retrofit_counts (d : Date) (v : Vehicle) :
    isClean d { v with retrofitted := true } = isClean d v := rfl

/-- Annex Table 2: the CO2 ceiling never rises over time. -/
theorem co2Limit_antitone {d e : Date} (h : d ≤ e) : co2Limit e ≤ co2Limit d := by
  unfold co2Limit
  by_cases h1 : e < secondStart
  · have h2 : d < secondStart :=
      show d.toDays < secondStart.toDays from
        Nat.lt_of_le_of_lt (show d.toDays ≤ e.toDays from h) (show e.toDays < secondStart.toDays from h1)
    simp [h1, h2]
  · by_cases h2 : d < secondStart <;> simp [h1, h2]

/-- Annex Table 2: from 1 January 2026, a clean light-duty vehicle emits 0 g CO2/km. -/
theorem lightClean_2026_zero (d : Date) (v : Vehicle) (hd : secondStart ≤ d)
    (h : lightClean d v = true) : v.co2GPerKm = 0 := by
  have hn : ¬ d < secondStart := fun hlt =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (show d.toDays < secondStart.toDays from hlt) hd)
  unfold lightClean co2Limit at h
  simp [hn] at h
  omega

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 3(1)(a): the contract forms. -/
inductive SupplyMode where
  | purchase | lease | rent | hirePurchase
  deriving DecidableEq, Repr

/-- Art. 3(1): the three kinds of contract. -/
inductive ContractKind where
  /-- Art. 3(1)(a): purchase, lease, rent or hire-purchase of vehicles. -/
  | supply (mode : SupplyMode)
  /-- Art. 3(1)(b): public service contract under Regulation 1370/2007. -/
  | publicService
  /-- Art. 3(1)(c): service contract, with its main CPV code. -/
  | service (cpv : String)
  deriving DecidableEq, Repr

/-- Annex Table 1: the CPV codes of the services of Art. 3(1)(c). -/
def table1 : List String :=
  ["60112000-6", "60130000-8", "60140000-1", "90511000-2", "60160000-7", "60161000-4",
   "64121100-1", "64121200-2"]

/-- Annex Table 1: eight codes. -/
theorem table1_length : table1.length = 8 := rfl

/-- Art. 3(1)(a), (c): whether Directive 2014/24 (classic sector) or 2014/25 (utilities) obliges
    the buyer to apply its procedures, from their thresholds (value in euros, net of VAT);
    `none` outside the years 2024 to 2027 for which thresholds are modelled. -/
def procurementObligation (utilities : Bool) (d : Date) (p : EuLaw.Procurement.Procurement)
    (valueEuro : Nat) : Option Bool :=
  if utilities then (EuLaw.Procurement.Utilities.utilThresholdsAt d).map (·.covered p valueEuro)
  else (EuLaw.Procurement.thresholdsAt d).map (·.covered p valueEuro)

/-- Arts. 2 and 3(1)(b): the choices made by a Member State. -/
structure NationalChoice where
  /-- Art. 2: the Member State exempts the vehicles it may exempt. -/
  exemptArt2 : Bool := false
  /-- Art. 3(1)(b): the national threshold for public service contracts, euro cents a year. -/
  pscThresholdCents : Nat := 0
  /-- Art. 3(1)(b), Assumption 4: the cap uses the SME figure of Art. 5(4) of 1370/2007. -/
  smeFigure : Bool := false
  deriving Repr

/-- Art. 3(1)(b): the national threshold does not exceed the Art. 5(4) value threshold of
    Regulation 1370/2007 for road services. -/
def NationalChoice.valid (ms : NationalChoice) : Bool :=
  decide (ms.pscThresholdCents ≤ PublicServiceContracts.valueThreshold false ms.smeFigure)

/-- Arts. 3 and 5: a contract with the vehicles it covers (number and type). -/
structure Contract where
  kind : ContractKind
  /-- Art. 3(1)(a), (c): Directive 2014/24 or 2014/25 obliges the buyer to apply its
      procedures (see `procurementObligation`). -/
  obligedToApplyProcurement : Bool := true
  /-- Art. 3(1)(b): the subject matter is passenger road transport services. -/
  passengerRoad : Bool := true
  /-- Art. 3(1)(b): average annual value, euro cents. -/
  annualValueCents : Nat := 0
  /-- Art. 3(1), last subparagraph: the date the call for competition was sent, if any. -/
  callForCompetition : Option Date := none
  /-- Art. 3(1), last subparagraph: the date the procedure commenced. -/
  procedureStart : Date
  /-- Art. 5(2): the date of award. -/
  award : Date
  /-- Art. 5(4), (5): vehicles purchased or to be used, as (number, vehicle type). -/
  fleet : List (Nat × Vehicle)
  deriving Repr

/-- Art. 3(1), last subparagraph: the call for competition, or else the start of the procedure. -/
def Contract.startDate (c : Contract) : Date := c.callForCompetition.getD c.procedureStart

/-- Art. 3(1), last subparagraph: started after 2 August 2021 (Assumption 5). -/
def Contract.dateInScope (c : Contract) : Bool := decide (scopeDate < c.startDate)

/-- Art. 3(1)(a) to (c): the kind of contract is covered. -/
def Contract.kindInScope (ms : NationalChoice) (c : Contract) : Bool :=
  match c.kind with
  | .supply _ => c.obligedToApplyProcurement
  | .publicService => c.passengerRoad && decide (ms.pscThresholdCents < c.annualValueCents)
  | .service cpv => table1.contains cpv && c.obligedToApplyProcurement

/-- Art. 3(1): the contract is covered by the Directive. -/
def Contract.inScope (ms : NationalChoice) (c : Contract) : Bool :=
  c.dateInScope && c.kindInScope ms

/-- Art. 3(2): the vehicle is not excluded. -/
def Vehicle.inScope (v : Vehicle) : Bool :=
  !v.art3_2aExcluded &&
    (v.category != .M3 || v.busClass == .classI || v.busClass == .classA)

/-- Arts. 2 and 3(2): the vehicle counts towards the targets. -/
def Vehicle.counted (ms : NationalChoice) (v : Vehicle) : Bool :=
  v.inScope && !(ms.exemptArt2 && v.art2Exemptible)

/-- Art. 3(1)(b): a public service contract for passenger road transport above the Art. 5(4)
    cap of Regulation 1370/2007 is covered whatever valid threshold the Member State chose. -/
theorem psc_above_cap_inScope (ms : NationalChoice) (hv : ms.valid = true) (c : Contract)
    (hk : c.kind = .publicService) (hp : c.passengerRoad = true)
    (hval : PublicServiceContracts.valueThreshold false ms.smeFigure < c.annualValueCents) :
    c.kindInScope ms = true := by
  simp only [NationalChoice.valid, decide_eq_true_eq] at hv
  simp only [Contract.kindInScope, hk, hp, Bool.true_and, decide_eq_true_eq]
  omega

/-- Art. 3(2)(b): coaches (Class II, III and B) are outside the Directive. -/
theorem coach_excluded (v : Vehicle) (hc : v.category = .M3)
    (hb : v.busClass = .classII ∨ v.busClass = .classIII ∨ v.busClass = .classB) :
    v.inScope = false := by
  unfold Vehicle.inScope
  rcases hb with h | h | h <;> simp [hc, h]

/-- Art. 3(1)(a): a procurement covered by Directive 2014/24 in 2025 is still covered at the same
    value in 2026 (thresholds of Delegated Regulation 2025/2152 are lower). -/
theorem obligation_2025_imp_2026 (p : EuLaw.Procurement.Procurement) (v : Nat)
    (h : procurementObligation false ⟨2025, 6, 1⟩ p v = some true) :
    procurementObligation false ⟨2026, 6, 1⟩ p v = some true := by
  simp only [procurementObligation, EuLaw.Procurement.thresholdsAt] at *
  simp only [Bool.false_eq_true, ↓reduceIte] at *
  simp at h
  simp [EuLaw.Procurement.covered_2024_imp_2026 p v h]

/-! ## Targets (Art. 5, Annex Tables 3 and 4) -/

/-- Annex Tables 3 and 4: the rows, in the order of the Annex. -/
inductive Row where
  | luxembourg | sweden | denmark | finland | germany | france | unitedKingdom | netherlands
  | austria | belgium | italy | ireland | spain | cyprus | malta | portugal | greece | slovenia
  | czechia | estonia | slovakia | lithuania | poland | croatia | hungary | latvia | romania
  | bulgaria
  deriving DecidableEq, Repr

/-- Annex Tables 3 and 4: every row but the United Kingdom is a Member State. -/
def Row.isMemberState : Row → Bool
  | .unitedKingdom => false
  | _ => true

/-- Annex Tables 3 and 4: all rows. -/
def Row.all : List Row :=
  [.luxembourg, .sweden, .denmark, .finland, .germany, .france, .unitedKingdom, .netherlands,
   .austria, .belgium, .italy, .ireland, .spain, .cyprus, .malta, .portugal, .greece, .slovenia,
   .czechia, .estonia, .slovakia, .lithuania, .poland, .croatia, .hungary, .latvia, .romania,
   .bulgaria]

/-- Annex Tables 3 and 4: 28 rows, 27 Member States. -/
theorem rows_count : Row.all.length = 28 ∧ (Row.all.filter Row.isMemberState).length = 27 := by
  decide

/-- Annex Table 3: light-duty targets in basis points (first period, second period). -/
def lightTable : Row → Nat × Nat
  | .luxembourg => (3850, 3850) | .sweden => (3850, 3850) | .denmark => (3740, 3740)
  | .finland => (3850, 3850) | .germany => (3850, 3850) | .france => (3740, 3740)
  | .unitedKingdom => (3850, 3850) | .netherlands => (3850, 3850) | .austria => (3850, 3850)
  | .belgium => (3850, 3850) | .italy => (3850, 3850) | .ireland => (3850, 3850)
  | .spain => (3630, 3630) | .cyprus => (3190, 3190) | .malta => (3850, 3850)
  | .portugal => (2970, 2970) | .greece => (2530, 2530) | .slovenia => (2200, 2200)
  | .czechia => (2970, 2970) | .estonia => (2310, 2310) | .slovakia => (2200, 2200)
  | .lithuania => (2090, 2090) | .poland => (2200, 2200) | .croatia => (1870, 1870)
  | .hungary => (2310, 2310) | .latvia => (2200, 2200) | .romania => (1870, 1870)
  | .bulgaria => (1760, 1760)

/-- Annex Table 4: truck (N2, N3) targets in basis points (first period, second period). -/
def truckTable : Row → Nat × Nat
  | .luxembourg => (1000, 1500) | .sweden => (1000, 1500) | .denmark => (1000, 1500)
  | .finland => (900, 1500) | .germany => (1000, 1500) | .france => (1000, 1500)
  | .unitedKingdom => (1000, 1500) | .netherlands => (1000, 1500) | .austria => (1000, 1500)
  | .belgium => (1000, 1500) | .italy => (1000, 1500) | .ireland => (1000, 1500)
  | .spain => (1000, 1400) | .cyprus => (1000, 1300) | .malta => (1000, 1500)
  | .portugal => (800, 1200) | .greece => (800, 1000) | .slovenia => (700, 900)
  | .czechia => (900, 1100) | .estonia => (700, 900) | .slovakia => (800, 900)
  | .lithuania => (800, 900) | .poland => (700, 900) | .croatia => (600, 700)
  | .hungary => (800, 900) | .latvia => (800, 900) | .romania => (600, 700)
  | .bulgaria => (700, 800)

/-- Annex Table 4: bus (M3) targets in basis points (first period, second period). -/
def busTable : Row → Nat × Nat
  | .luxembourg => (4500, 6500) | .sweden => (4500, 6500) | .denmark => (4500, 6500)
  | .finland => (4100, 5900) | .germany => (4500, 6500) | .france => (4300, 6100)
  | .unitedKingdom => (4500, 6500) | .netherlands => (4500, 6500) | .austria => (4500, 6500)
  | .belgium => (4500, 6500) | .italy => (4500, 6500) | .ireland => (4500, 6500)
  | .spain => (4500, 6500) | .cyprus => (4500, 6500) | .malta => (4500, 6500)
  | .portugal => (3500, 5100) | .greece => (3300, 4700) | .slovenia => (2800, 4000)
  | .czechia => (4100, 6000) | .estonia => (3100, 4300) | .slovakia => (3400, 4800)
  | .lithuania => (4200, 6000) | .poland => (3200, 4600) | .croatia => (2700, 3800)
  | .hungary => (3700, 5300) | .latvia => (3500, 5000) | .romania => (2400, 3300)
  | .bulgaria => (3400, 4800)

/-- Annex Tables 3 and 4: the table of a class. -/
def VehicleClass.table : VehicleClass → Row → Nat × Nat
  | .lightDuty => lightTable
  | .truck => truckTable
  | .bus => busTable

/-- Art. 5(1), (6): the target of a class for period k (0 first, 1 second, later periods keep
    the second-period figures). -/
def target (c : VehicleClass) (r : Row) (k : Nat) : Nat :=
  if k = 0 then (c.table r).1 else (c.table r).2

/-- Art. 5(6): without new targets, every subsequent period keeps the second-period targets. -/
theorem target_later (c : VehicleClass) (r : Row) (k : Nat) :
    target c r (k + 1) = target c r 1 := by
  simp [target]

/-- Art. 5, Annex Tables 3 and 4: the 2026 to 2030 targets are not lower than the 2021 to 2025
    targets, for every row and class. -/
theorem targets_not_lower (c : VehicleClass) (r : Row) : target c r 0 ≤ target c r 1 := by
  cases c <;> cases r <;> decide

/-- Art. 5(1), (6): no period after the first has a lower target than the first. -/
theorem targets_not_lower_any (c : VehicleClass) (r : Row) (k : Nat) :
    target c r 0 ≤ target c r k := by
  cases k with
  | zero => exact Nat.le_refl _
  | succ k => rw [target_later]; exact targets_not_lower c r

/-- Annex Table 3: the light-duty targets are the same in both periods. -/
theorem light_unchanged (r : Row) : target .lightDuty r 0 = target .lightDuty r 1 := by
  cases r <;> decide

/-- Annex Table 4: every truck target rises in the second period. -/
theorem truck_rises (r : Row) : target .truck r 0 < target .truck r 1 := by
  cases r <;> decide

/-- Annex Table 4: every bus target rises in the second period. -/
theorem bus_rises (r : Row) : target .bus r 0 < target .bus r 1 := by
  cases r <;> decide

/-- Annex Tables 3 and 4: the ranges of the targets. -/
theorem target_ranges (r : Row) :
    1760 ≤ target .lightDuty r 0 ∧ target .lightDuty r 0 ≤ 3850 ∧
    600 ≤ target .truck r 0 ∧ target .truck r 0 ≤ 1000 ∧
    700 ≤ target .truck r 1 ∧ target .truck r 1 ≤ 1500 ∧
    2400 ≤ target .bus r 0 ∧ target .bus r 0 ≤ 4500 ∧
    3300 ≤ target .bus r 1 ∧ target .bus r 1 ≤ 6500 := by
  cases r <;> decide

/-- Annex Tables 3 and 4: the bus target is the highest of the three in each period. -/
theorem bus_highest (r : Row) (k : Nat) :
    target .truck r k < target .bus r k ∧ target .lightDuty r k < target .bus r k := by
  cases k with
  | zero => cases r <;> decide
  | succ k => simp only [target_later]; cases r <;> decide

/-- Annex Table 4, footnote (*1): the zero-emission bus target for period k; one quarter instead of
    one half in the first period where more than 80 % of the buses are double-deckers. -/
def zeBusTarget (r : Row) (k : Nat) (doubleDeckerRelief : Bool) : Nat :=
  if k = 0 && doubleDeckerRelief then target .bus r k / 4 else target .bus r k / 2

/-- Annex Table 4, footnote (*1): the zero-emission target never exceeds the bus target. -/
theorem zeBus_le_bus (r : Row) (k : Nat) (b : Bool) : zeBusTarget r k b ≤ target .bus r k := by
  unfold zeBusTarget
  split <;> exact Nat.div_le_self _ _

/-- Annex Table 4, footnote (*1): the halves and quarters are exact in basis points (no rounding). -/
theorem zeBus_exact (r : Row) :
    target .bus r 0 % 4 = 0 ∧ target .bus r 1 % 2 = 0 := by
  cases r <;> decide

/-- Annex Table 4, footnote (*1): the double-decker relief only applies in the first period. -/
theorem zeBus_relief_first_only (r : Row) (k : Nat) (hk : k ≠ 0) :
    zeBusTarget r k true = zeBusTarget r k false := by
  simp [zeBusTarget, hk]

/-- Annex Table 4, footnote (*1): the zero-emission bus target never falls in the second period. -/
theorem zeBus_not_lower (r : Row) (b c : Bool) : zeBusTarget r 0 b ≤ zeBusTarget r 1 c := by
  cases b <;> cases c <;> cases r <;> decide

/-! ## Compliance (Art. 5(1) to (5)) -/

/-- Art. 5(1): counts of vehicles in the aggregate of contracts. -/
structure Tally where
  total : Nat := 0
  clean : Nat := 0
  zeroEmission : Nat := 0
  doubleDecker : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 5(1): aggregation of two tallies. -/
def Tally.add (a b : Tally) : Tally :=
  { total := a.total + b.total, clean := a.clean + b.clean,
    zeroEmission := a.zeroEmission + b.zeroEmission,
    doubleDecker := a.doubleDecker + b.doubleDecker }

/-- Art. 5(1), footnote (*1): `n` vehicles of one type (zero-emission vehicles count only if
    clean, which Art. 4(5) guarantees, see `zeroEmission_clean`). -/
def Tally.single (n : Nat) (clean ze dd : Bool) : Tally :=
  { total := n, clean := if clean then n else 0,
    zeroEmission := if clean && ze then n else 0, doubleDecker := if dd then n else 0 }

/-- Helper for Art. 5(1): a tally is consistent. -/
def Tally.wf (t : Tally) : Prop :=
  t.clean ≤ t.total ∧ t.zeroEmission ≤ t.clean ∧ t.doubleDecker ≤ t.total

/-- Helper for Art. 5(1): a single entry is consistent. -/
theorem single_wf (n : Nat) (c z d : Bool) : (Tally.single n c z d).wf := by
  cases c <;> cases z <;> cases d <;> simp [Tally.single, Tally.wf]

/-- Helper for Art. 5(1): aggregation keeps consistency. -/
theorem add_wf {a b : Tally} (ha : a.wf) (hb : b.wf) : (a.add b).wf := by
  simp only [Tally.wf, Tally.add] at *
  omega

/-- Arts. 3(2), 4 and 5(4), (5): the tally of one class in a fleet, on the award date `d`. -/
def tallyFleet (ms : NationalChoice) (cls : VehicleClass) (d : Date) :
    List (Nat × Vehicle) → Tally
  | [] => {}
  | (n, v) :: rest =>
    if v.counted ms && v.category.cls == cls then
      (Tally.single n (isClean d v) (zeroEmissionHD v) v.doubleDecker).add
        (tallyFleet ms cls d rest)
    else tallyFleet ms cls d rest

/-- Helper for Art. 5(1): the empty tally is consistent. -/
theorem empty_wf : ({} : Tally).wf := by simp [Tally.wf]

/-- Helper for Art. 5(1): a fleet tally is consistent. -/
theorem tallyFleet_wf (ms : NationalChoice) (cls : VehicleClass) (d : Date) :
    ∀ fl : List (Nat × Vehicle), (tallyFleet ms cls d fl).wf
  | [] => empty_wf
  | (n, v) :: rest => by
    simp only [tallyFleet]
    split
    · exact add_wf (single_wf _ _ _ _) (tallyFleet_wf ms cls d rest)
    · exact tallyFleet_wf ms cls d rest

/-- Art. 5(1), (2): the tally of one class over all contracts awarded in period k. -/
def tally (ms : NationalChoice) (cls : VehicleClass) (k : Nat) : List Contract → Tally
  | [] => {}
  | c :: rest =>
    if c.inScope ms && decide (periodIndex c.award = some k) then
      (tallyFleet ms cls c.award c.fleet).add (tally ms cls k rest)
    else tally ms cls k rest

/-- Helper for Art. 5(1): the aggregate tally is consistent. -/
theorem tally_wf (ms : NationalChoice) (cls : VehicleClass) (k : Nat) :
    ∀ cs : List Contract, (tally ms cls k cs).wf
  | [] => empty_wf
  | c :: rest => by
    simp only [tally]
    split
    · exact add_wf (tallyFleet_wf _ _ _ _) (tally_wf ms cls k rest)
    · exact tally_wf ms cls k rest

/-- Art. 5(1): a minimum share in basis points is met (Assumption 6). -/
def meets (targetBp part total : Nat) : Bool := decide (targetBp * total ≤ 10000 * part)

/-- Annex Table 4, footnote (*1): more than 80 % of the buses are double-deckers. -/
def Tally.doubleDeckerRelief (t : Tally) : Bool := decide (80 * t.total < 100 * t.doubleDecker)

/-- Art. 5(1), Tables 3 and 4: the targets of a class are met by a tally in period k. -/
def complies (r : Row) (k : Nat) (cls : VehicleClass) (t : Tally) : Bool :=
  meets (target cls r k) t.clean t.total &&
    (cls != .bus || meets (zeBusTarget r k t.doubleDeckerRelief) t.zeroEmission t.total)

/-- Art. 5(1): an aggregate with no vehicle of the class meets its target. -/
theorem meets_zero_total (p c : Nat) : meets p c 0 = true := by
  simp [meets]

/-- Art. 5(1): more clean vehicles never break compliance. -/
theorem meets_mono {p c c' n : Nat} (h : meets p c n = true) (hc : c ≤ c') :
    meets p c' n = true := by
  simp only [meets, decide_eq_true_eq] at *
  omega

/-- Art. 5(7): meeting a higher national target meets the Annex target. -/
theorem meets_of_higher {p q c n : Nat} (hpq : p ≤ q) (h : meets q c n = true) :
    meets p c n = true := by
  simp only [meets, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right n hpq) h

/-- Art. 5(1): an aggregate meeting the second-period share of a class would also meet the
    first-period share. -/
theorem meets_first_of_second (c : VehicleClass) (r : Row) {cl n : Nat}
    (h : meets (target c r 1) cl n = true) : meets (target c r 0) cl n = true :=
  meets_of_higher (targets_not_lower c r) h

/-- Art. 5(1), footnote (*1): an all-clean, all-zero-emission aggregate complies with every
    target. -/
theorem all_zero_emission_complies (r : Row) (k : Nat) (cls : VehicleClass) (n dd : Nat) :
    complies r k cls { total := n, clean := n, zeroEmission := n, doubleDecker := dd } = true := by
  have h1 : target cls r k ≤ 10000 := by
    cases cls <;> cases r <;> (by_cases hk : k = 0 <;> simp [target, hk, VehicleClass.table,
      lightTable, truckTable, busTable])
  have h2 : zeBusTarget r k (Tally.doubleDeckerRelief
      { total := n, clean := n, zeroEmission := n, doubleDecker := dd }) ≤ 10000 :=
    Nat.le_trans (zeBus_le_bus _ _ _) (by
      cases r <;> (by_cases hk : k = 0 <;> simp [target, hk, VehicleClass.table, busTable]))
  simp only [complies, meets, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq]
  exact ⟨Nat.mul_le_mul_right n h1, Or.inr (Nat.mul_le_mul_right n h2)⟩

/-- Art. 5(1), footnote (*1): a bus aggregate can meet the clean-bus share and still fail for
    lack of zero-emission buses (Netherlands, 2026: 65 % gas buses). -/
theorem clean_not_enough :
    complies .netherlands 1 .bus { total := 100, clean := 65, zeroEmission := 20 } = false ∧
    meets (target .bus .netherlands 1) 65 100 = true := by
  decide

/-! ## Comparisons with Regulation 2019/1242 -/

/-- Art. 4(5) and Art. 3(11) of Regulation 2019/1242: a clean heavy-duty vehicle without an
    internal combustion engine is zero-emission under both acts. -/
theorem noICE_zero_both (v : Vehicle) (hc : heavyClean v = true) (hice : v.hasICE = false)
    (passenger : Bool) (mg : Nat) :
    zeroEmissionHD v = true ∧ Climate.HeavyDutyCO2.isZeroEmission false passenger mg = true := by
  constructor
  · simp [zeroEmissionHD, hc, hice]
  · simp [Climate.HeavyDutyCO2.isZeroEmission]

/-- Art. 4(4)(b), (5): a natural-gas (other alternative fuel) bus is clean but not zero-emission;
    a non-alternative-fuel truck is not clean. -/
theorem gas_bus_clean_not_zero :
    heavyClean { category := .M3, fuel := .otherAlternative } = true ∧
    zeroEmissionHD { category := .M3, fuel := .otherAlternative } = false ∧
    heavyClean { category := .N3, fuel := .conventional } = false := by
  decide

/-- Art. 4(4)(b), second sentence: a blended biodiesel truck is not clean, an unblended one is. -/
theorem blending_matters :
    heavyClean { category := .N3, fuel := .liquidBiofuel, blendedWithFossil := true } = false ∧
    heavyClean { category := .N3, fuel := .liquidBiofuel } = true := by
  decide

/-- Annex Table 2: a plug-in hybrid at 40 g CO2/km and 50 % of the RDE limits is clean when
    awarded in 2025 but not in 2026, while a battery-electric car is clean in both. -/
theorem phev_2025_not_2026 :
    let phev : Vehicle := { category := .M1, co2GPerKm := 40, rde := [⟨30, 60⟩] }
    let bev : Vehicle := { category := .M1, co2GPerKm := 0 }
    isClean ⟨2025, 12, 31⟩ phev = true ∧ isClean ⟨2026, 1, 1⟩ phev = false ∧
    isClean ⟨2025, 12, 31⟩ bev = true ∧ isClean ⟨2026, 1, 1⟩ bev = true := by
  decide

/-- Art. 9(3): the written procedure ends without result when the chair so decides or a simple
    majority of the members so request. -/
def writtenProcedureTerminated (chairDecides : Bool) (requesting members : Nat) : Bool :=
  chairDecides || decide (members < 2 * requesting)

/-- Art. 9(3): half of the members is not a simple majority. -/
theorem half_not_majority : writtenProcedureTerminated false 13 27 = false ∧
    writtenProcedureTerminated false 14 27 = true := by
  decide

/-- Art. 13 of 32009L0033: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art13Addressees : List String := ["Member States"]

/-! ## Arts. 1, 8, 9(1), 9(2) and 10(2), (3), (6) -/

/-- Art. 1: the impacts contracting authorities and entities take into account. -/
inductive Impact where
  | energyConsumption | co2Emissions | pollutantEmissions
  deriving DecidableEq, Repr

/-- Art. 1: lifetime energy and environmental impacts, including these three. -/
def impactsConsidered : List Impact := [.energyConsumption, .co2Emissions, .pollutantEmissions]

/-- Art. 1: the two objectives. -/
inductive Objective where
  /-- Promote and stimulate the market for clean and energy-efficient vehicles. -/
  | stimulateCleanVehicleMarket
  /-- Improve the transport sector's contribution to Union environment, climate and energy
      policies. -/
  | transportContribution
  deriving DecidableEq, Repr

def objectives : List Objective := [.stimulateCleanVehicleMarket, .transportContribution]

/-- Art. 8: the Commission facilitates and structures exchanges between Member States. -/
def exchangeFacilitator : String := "Commission"

/-- Art. 9(1): the committee established by Art. 9 of Directive 2014/94 (since repealed by
    Regulation 2023/1804, references to it being read as references to that Regulation), a
    committee under Regulation 182/2011; Art. 9(2): examination procedure (Art. 5 of 182/2011). -/
def art9Outcome : EuLaw.Institutions.Comitology.Opinion → EuLaw.Institutions.Comitology.Outcome
  | .positive => .mustAdopt
  | .negative => .cannotAdopt
  | .noOpinion => .mayAdopt

/-- Art. 10(2): the content of a Member State report. -/
structure MSReport where
  measuresTaken : Bool
  futureActivities : Bool
  vehicleNumbersAndCategories : Bool
  deriving DecidableEq, Repr

def MSReport.complete (r : MSReport) : Bool :=
  r.measuresTaken && r.futureActivities && r.vehicleNumbersAndCategories

/-- Art. 10(3): the Commission's data for the reports come from TED award notices for the
    contracts of Art. 3(1)(a) and (c) only. -/
def tedDataCovers (art3Point : Char) : Bool := art3Point == 'a' || art3Point == 'c'

/-- Art. 10(6): implementing acts on the format of the reports follow Art. 9(2). -/
def reportFormatProcedure : EuLaw.Institutions.Comitology.Opinion →
    EuLaw.Institutions.Comitology.Outcome := art9Outcome

end EuLaw.Transport.CleanVehicles
