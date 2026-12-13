import EuLawLean.Statistics.ESSPROSNetBenefits

/-!
# Tests for Commission Regulation (EU) No 110/2011 (ESSPROS net benefits)

Synthetic schemes, item codes, amounts and rates. Amounts are in cents of national currency
and are illustrative; they describe no Member State's legislation.
-/

namespace EuLaw.Statistics.ESSPROS.NetBenefits.Tests

open EuLaw.Time EuLaw.Statistics.ESSPROS EuLaw.Statistics.ESSPROS.NetBenefits

-- Art. 2. In force from 1 March 2011, twenty days after publication on 9 February 2011.
#guard !inForceOn ⟨2011, 2, 28⟩
#guard inForceOn ⟨2011, 3, 1⟩

/-! ## The rate formula and its rounding (Annex I point 1.3) -/

-- Regulation 263/2011, Annex I point 3.1. Gross 10,000.00 with AITR 12% and AISCR 7.5%:
-- 10,000.00 x (1 - 0.12 - 0.075) = 8,050.00, a whole number of cents, so only one figure fits.
#guard netOf 1000000 ⟨1200, 750⟩ == 805000
#guard roundsTo (scaledNet 1000000 ⟨1200, 750⟩) 805000
#guard !roundsTo (scaledNet 1000000 ⟨1200, 750⟩) 805001
#guard !roundsTo (scaledNet 1000000 ⟨1200, 750⟩) 804999

-- Gross 3,000.01 with a 0.5% contribution rate gives 2,985.00995: rounded down (298500) or up
-- (298501), both accepted; 298502 is not.
#guard roundsTo (scaledNet 300001 ⟨0, 50⟩) 298500
#guard roundsTo (scaledNet 300001 ⟨0, 50⟩) 298501
#guard !roundsTo (scaledNet 300001 ⟨0, 50⟩) 298502

-- Regulation 458/2007, Art. 2(f) and `BenefitAmounts.restricted`. Rates of exactly 12% and
-- 7.5% correspond to levies of 1,200.00 and 750.00 on 10,000.00; both routes give 8,050.00.
#guard (⟨1000000, 120000, 75000, 0⟩ : BenefitAmounts).restricted 0 == some 805000

-- Input convention: rates adding up to more than 100% are inconsistent.
#guard (⟨1200, 750⟩ : Rates).consistent
#guard !(⟨6000, 4001⟩ : Rates).consistent

/-! ## A transmission (Annex I) -/

/-- Regulation 1322/2007, Annex I point 1.1: a pension scheme and a family benefit scheme, each
    with a code for the five classification criteria. -/
private def schemes : List Transmission.SchemeEntry :=
  [⟨1, "General pension scheme", some "GPS", [1, 1, 1, 2, 1]⟩,
   ⟨2, "Family allowance scheme", none, [1, 1, 2, 2, 1]⟩]

/-- Detailed classification (ESSPROS Manual, Appendix 1), illustrative codes: 101 old-age
    pension (periodic cash), 102 old-age care (in kind), 201 family allowance (periodic cash),
    900 administration costs, which is not a benefit. -/
private def classOf : Nat → Option Expenditure
  | 101 => some (.benefit .oldAge false .periodicCash)
  | 102 => some (.benefit .oldAge false .inKind)
  | 201 => some (.benefit .familyOrChildren false .periodicCash)
  | 900 => some .administration
  | _ => none

private def items : List Nat := [101, 102, 201, 900]

/-- Regulation 1322/2007, Annex I point 1.2: the core table for 2022, the gross benefits. The
    pension scheme pays no family allowance and the family scheme no pension. -/
private def core : Transmission.QuantitativeTable where
  year := 2022
  nationalCurrency := true
  columns := Transmission.layout schemes
  amount
    | 101, 1 => some 1000000
    | 102, 1 => some 50000
    | 201, 2 => some 300001
    | 900, 1 => some 20000
    | 900, 2 => some 5000
    | _, _ => some 0

-- The core table itself is valid, so it can serve as the gross benefits.
#guard core.valid schemes items

/-- Annex I points 1.1 to 1.3: the 2022 transmission, sent on 20 December 2024. Pensions carry
    12% tax and 7.5% contributions; family allowances a 0.5% contribution, net figure rounded
    up. The fiscal benefits on pensions are reflected in the rates; those on family benefits
    are not and amount to 120.00. -/
private def base : NetTransmission where
  year := 2022
  submitted := ⟨2024, 12, 20⟩
  rates
    | 101, 1 => some ⟨1200, 750⟩
    | 201, 2 => some ⟨0, 50⟩
    | _, _ => none
  residualInRates f := f == .oldAge
  residual f := if f = .familyOrChildren then some 12000 else none
  residualNationalCurrency := true
  net
    | 101, .scheme 1 => some 805000
    | 101, .total => some 805000
    | 102, .scheme 1 => some 50000
    | 102, .total => some 50000
    | 201, .scheme 2 => some 298501
    | 201, .total => some 298501
    | _, .scheme _ => some 0
    | _, .total => some 0

-- Annex I. The transmission conforms. Administration costs (900) need no net figure, and the
-- pension scheme needs no rate for the family allowance it does not pay.
#guard base.valid schemes items classOf core

-- Annex I points 1.2 and 1.3 (assumption). Residual fiscal benefits are added at function
-- level only: family 2,985.01 + 120.00, old age 8,050.00 + 500.00 in kind.
#guard base.netByFunction items classOf .familyOrChildren == 310501
#guard base.netByFunction items classOf .oldAge == 855000

/-- Changes one net cell. -/
private def withNet (i : Nat) (c : Transmission.Column) (v : Option Nat) : NetTransmission :=
  { base with net := fun j d => if j = i ∧ d = c then v else base.net j d }

-- Annex I point 1.3. The family allowance rounded down is also accepted, if the all-schemes
-- level follows.
#guard ({ base with
    net := fun j d =>
      if j = 201 ∧ d ≠ Transmission.Column.scheme 1 then some 298500 else base.net j d }).valid
  schemes items classOf core

-- Annex I point 1.3. A pension net figure one cent too high, a benefit in kind reduced as if
-- taxed, an all-schemes figure left out or not equal to the sum: each defeats the transmission.
#guard !(withNet 101 (.scheme 1) (some 805001)).valid schemes items classOf core
#guard !(withNet 102 (.scheme 1) (some 49000)).valid schemes items classOf core
#guard !(withNet 102 .total none).valid schemes items classOf core
#guard !(withNet 201 .total (some 298500)).valid schemes items classOf core
#guard !(withNet 101 (.scheme 2) none).valid schemes items classOf core

-- Annex I point 1.1. The rates of a cash benefit paid by a scheme are required and must add up
-- to at most 100%.
#guard !({ base with rates := fun i s => if i = 101 then none else base.rates i s }).valid
  schemes items classOf core
#guard !({ base with rates := fun i s => if i = 101 then some ⟨9000, 1500⟩ else base.rates i s }
  ).valid schemes items classOf core

-- Annex I point 1.2. A residual fiscal benefit for old age, already in the rates, would be
-- counted twice; residual figures must be in national currency.
#guard !({ base with residual := fun f => if f = Risk.oldAge then some 5000 else base.residual f }
  ).valid schemes items classOf core
#guard !({ base with residualNationalCurrency := false }).valid schemes items classOf core

-- Regulation 263/2011, Art. 1(2) and (3), through `Series.net`. Data for 2022 sent on
-- 2 January 2025 are late; no data are due under this module for 2009.
#guard !({ base with submitted := ⟨2025, 1, 2⟩ }).valid schemes items classOf core
#guard !({ base with year := 2009 }).valid schemes items classOf { core with year := 2009 }

-- Annex I point 1.3. The gross benefits are those of the core table of the same year.
#guard !base.valid schemes items classOf { core with year := 2021 }

/-! ## The quality report (Annex II) -/

-- Annex II point C. The first report, on 2010, is due on 31 January 2013; none before 2010.
#guard qualityDeadline 2010 == some ⟨2013, 1, 31⟩
#guard qualityDeadline 2009 == none

/-- Annex II points B and C: the report on 2022, sent on 31 January 2025, addressing every item,
    with administrative registers and estimates by modelling. -/
private def report : QualityReport where
  year := 2022
  submitted := ⟨2025, 1, 31⟩
  items := requiredItems
  sources := [.administrative, .estimate]
  methods := [.administrativeData, .modelling]

#guard report.valid

-- Annex II point C. One day late.
#guard !({ report with submitted := ⟨2025, 2, 1⟩ }).valid

-- Annex II point B.2.3. Without the description of the revision policy, which the core report
-- of Regulation 1322/2007 does not ask for, the report is incomplete.
#guard !({ report with items := requiredItems.filter (· != Item.revision .policy) }).valid

-- Annex II point B.2.2. "Other" methodology must be specified.
#guard !({ report with methods := [.other false] }).valid
#guard ({ report with methods := [.other true] }).valid

-- Annex II point B.2.1. At least one type of source.
#guard !({ report with sources := [] }).valid

end EuLaw.Statistics.ESSPROS.NetBenefits.Tests
