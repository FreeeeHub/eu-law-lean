import EuLawLean.Statistics.ESSPROSTransmission

/-!
# Tests for Commission Regulation (EC) No 1322/2007 (ESSPROS transmission and quality)

Synthetic schemes, item codes, amounts and headcounts. Amounts are in cents of national
currency and are illustrative. Item codes stand for elementary items of the ESSPROS Manual.
-/

namespace EuLaw.Statistics.ESSPROS.Transmission.Tests

open EuLaw.Time EuLaw.Statistics.ESSPROS EuLaw.Statistics.ESSPROS.Transmission

-- Art. 2. Published on 13 November 2007, in force on the twentieth day after, 3 December.
#guard !inForceOn ⟨2007, 12, 2⟩
#guard inForceOn ⟨2007, 12, 3⟩

/-! ## List of schemes (Annex I point 1.1) -/

/-- Annex I point 1.1. A general pension scheme with an abbreviation, an occupational scheme
    without one. The five classification codes are illustrative. -/
private def general : SchemeEntry := ⟨1, "General pension scheme", some "GPS", [1, 1, 2, 1, 3]⟩
private def occupational : SchemeEntry :=
  ⟨2, "Occupational scheme", none, [2, 2, 1, 1, 1]⟩
private def schemes : List SchemeEntry := [general, occupational]

-- Annex I point 1.1(1) to (4): the abbreviation is optional; name, five codes and a
-- distinct serial number are not.
#guard validSchemeList schemes
#guard !validSchemeList [general, { occupational with serial := 1 }]
#guard !validSchemeList [general, { occupational with name := "" }]
#guard !validSchemeList [general, { occupational with classification := [2, 2, 1, 1] }]

/-! ## Quantitative table (Annex I point 1.2) -/

/-- Items 101 and 102: two elementary old-age cash items; item 201: social contributions. -/
private def items : List Nat := [101, 102, 201]

/-- Annex I point 1.2: the 2024 table, with a zero entered for the occupational scheme's
    second item rather than left blank. -/
private def table2024 : QuantitativeTable where
  year := 2024
  nationalCurrency := true
  columns := [.total, .scheme 1, .scheme 2]
  amount
    | 101, 1 => some 500000
    | 102, 1 => some 20000
    | 201, 1 => some 480000
    | 101, 2 => some 70000
    | 102, 2 => some 0
    | 201, 2 => some 75000
    | _, _ => none

-- Annex I points 1.2.1 and 1.2.2: column order is free; each column once; all items filled.
#guard table2024.valid schemes items
#guard !({ table2024 with columns := [.scheme 1, .scheme 2] } : QuantitativeTable).valid
  schemes items
#guard !({ table2024 with columns := [.total, .scheme 1, .scheme 2, .scheme 3] } :
  QuantitativeTable).valid schemes items
#guard !({ table2024 with columns := [.total, .scheme 1, .scheme 2, .total] } :
  QuantitativeTable).valid schemes items
#guard !({ table2024 with nationalCurrency := false } : QuantitativeTable).valid schemes items
-- Regulation 458/2007, Art. 3(1): no core data before reference year 2008.
#guard !({ table2024 with year := 2007 } : QuantitativeTable).valid schemes items
-- Annex I point 1.2.2: a blank is not a zero.
#guard !({ table2024 with
  amount := (fun i s => if i == 102 && s == 2 then none else table2024.amount i s) } :
  QuantitativeTable).valid schemes items

-- Annex I point 1.2.1, third indent: a third scheme needs a third scheme column.
private def health : SchemeEntry := ⟨3, "Health insurance", none, [1, 1, 1, 1, 1]⟩
#guard !table2024.valid (schemes ++ [health]) items
#guard ({ table2024 with
  columns := table2024.columns ++ [.scheme 3]
  amount :=(fun i s => if s == 3 then some 0 else table2024.amount i s) } :
  QuantitativeTable).valid (schemes ++ [health]) items

-- Annex I point 1.2.2: the total column and the aggregates are computed.
#guard table2024.total schemes 101 == 570000
#guard table2024.aggregate schemes items (fun i => i < 200) (.scheme 1) == 520000
#guard table2024.aggregate schemes items (fun i => i < 200) .total == 590000

/-- Regulation 458/2007, Annex I point 1.1: items 101 and 102 are non-means-tested periodic
    old-age cash benefits, item 201 social contributions. -/
private def expenditureOf : Nat → Option Expenditure
  | 101 | 102 => some (.benefit .oldAge false .periodicCash)
  | _ => none
private def receiptOf : Nat → Option Receipt
  | 201 => some .socialContributions
  | _ => none

#guard table2024.expenditure items expenditureOf 1 (.benefit .oldAge false .periodicCash)
  == 520000
#guard table2024.receipts items receiptOf 2 .socialContributions == 75000
#guard table2024.expenditure items expenditureOf 1 .administration == 0

/-! ## Qualitative information (Annex I point 1.3) -/

/-- Annex I point 1.3.2: the general scheme has two detailed benefits, the occupational one. -/
private def benefitsOf : Nat → List Nat
  | 1 => [1, 2]
  | 2 => [1]
  | _ => []

/-- Annex I point 1.3.2: everything was described in earlier years except benefit 2 of the
    general scheme, introduced in 2024. -/
private def earlier : Subject → Bool
  | .benefit 1 2 => false
  | _ => true

/-- Annex I point 1.3.2: updates, and the new benefit provided in full. -/
private def qual2024 : Qualitative where
  year := 2024
  entries
    | .benefit 1 2 => some .provided
    | .country | .scheme 1 | .scheme 2 | .benefit 1 1 | .benefit 2 1 => some .updated
    | _ => none

#guard qual2024.valid schemes benefitsOf earlier
-- Annex I point 1.3.2: a new benefit cannot be merely "updated".
#guard !({ qual2024 with
  entries := (fun x => if x == .benefit 1 2 then some .updated else qual2024.entries x) } :
  Qualitative).valid schemes benefitsOf earlier
-- Annex I point 1.3.1: the information on all schemes of the country is required.
#guard !({ qual2024 with
  entries := (fun x => if x == .country then none else qual2024.entries x) } :
  Qualitative).valid schemes benefitsOf earlier
-- Annex I point 1.3.2: every detailed benefit, not only every scheme.
#guard !({ qual2024 with
  entries := (fun x => if x == .benefit 2 1 then none else qual2024.entries x) } :
  Qualitative).valid schemes benefitsOf earlier
-- A first transmission, where nothing was provided before, needs everything provided.
#guard !qual2024.valid schemes benefitsOf (fun _ => false)
#guard ({ qual2024 with entries := fun _ => some .provided } : Qualitative).valid schemes
  benefitsOf (fun _ => false)

-- Annex I point 1 with Regulation 458/2007, Annex I point 1.2: one transmission by 30 June
-- of year N+2.
#guard coreTransmissionValid schemes items benefitsOf earlier table2024 qual2024
  ⟨2026, 6, 30⟩
#guard !coreTransmissionValid schemes items benefitsOf earlier table2024 qual2024
  ⟨2026, 7, 1⟩
#guard !coreTransmissionValid schemes items benefitsOf earlier table2024
  { qual2024 with year := 2023 } ⟨2026, 6, 30⟩

/-! ## Pension beneficiaries table (Annex I point 2) -/

/-- Regulation 458/2007, Annex II: person 1 receives an old-age pension from both schemes,
    person 2 an old-age pension from the general scheme, person 3 a survivor's pension from
    the general scheme, and person 4 an old-age pension that ended in November 2024. -/
private def payments : List Payment :=
  [⟨1, 1, some .oldAge, .periodicCash, false, ⟨2010, 1, 1⟩, none⟩,
   ⟨1, 2, some .oldAge, .periodicCash, false, ⟨2010, 1, 1⟩, none⟩,
   ⟨2, 1, some .oldAge, .periodicCash, false, ⟨2015, 7, 1⟩, none⟩,
   ⟨3, 1, some .survivors, .periodicCash, false, ⟨2020, 3, 1⟩, none⟩,
   ⟨4, 1, some .oldAge, .periodicCash, false, ⟨2005, 1, 1⟩, some ⟨2024, 11, 30⟩⟩]

/-- Gender codes 1 and 2: persons 1 and 3 have code 2, persons 2 and 4 code 1. -/
private def genderOf (id : Nat) : Nat := if id % 2 == 1 then 2 else 1

/-- Annex I point 2.2: only old-age and survivors' pensions have expenditure in the country. -/
private def expenditure (c : Pension) : Bool := c == .oldAge || c == .survivors

/-- Annex I point 2.1: both schemes pay at least one category. -/
private def hasCategory (s : Nat) : Bool := s == 1 || s == 2

/-- Annex I point 2.2: the 2024 table, stock on 31 December 2024; gender only for all schemes. -/
private def pensions2024 : PensionTable where
  year := 2024
  schemes := [1, 2]
  cell
    | .category .oldAge, .allSchemes => some 2
    | .category .oldAge, .scheme 1 => some 2
    | .category .oldAge, .scheme 2 => some 1
    | .category .oldAge, .gender 1 => some 1
    | .category .oldAge, .gender 2 => some 1
    | .category .survivors, .allSchemes => some 1
    | .category .survivors, .scheme 1 => some 1
    | .category .survivors, .scheme 2 => some 0
    | .category .survivors, .gender 1 => some 0
    | .category .survivors, .gender 2 => some 1
    | _, _ => none

#guard pensions2024.valid schemes hasCategory expenditure [1, 2]
#guard pensions2024.agrees payments genderOf [1, 2]
#guard pensionTransmissionValid schemes hasCategory expenditure [1, 2] payments genderOf
  pensions2024 ⟨2026, 5, 31⟩
-- Regulation 458/2007, Annex II point 2: 1 June is too late for the pension module.
#guard !pensionTransmissionValid schemes hasCategory expenditure [1, 2] payments genderOf
  pensions2024 ⟨2026, 6, 1⟩
-- Annex I point 2.2 ("Reference date"): person 4 is not in the year-end stock, so a count
-- of everyone paid during the year (3) does not agree with the records.
#guard !({ pensions2024 with cell := (fun r c =>
  if r == .category .oldAge && c == .allSchemes then some 3 else pensions2024.cell r c) } :
  PensionTable).agrees payments genderOf [1, 2]
-- Annex I point 2.2 ("Data on gender"): the gender figures for all schemes are compulsory.
#guard !({ pensions2024 with cell := (fun r c =>
  if c == .gender 2 then none else pensions2024.cell r c) } : PensionTable).valid schemes
  hasCategory expenditure [1, 2]
#guard !pensions2024.valid schemes hasCategory expenditure []
-- Annex I point 2.2 ("Questionnaire"): no figure for a category without expenditure.
#guard !({ pensions2024 with cell := (fun r c =>
  if r == .category .disability && c == .allSchemes then some 0 else pensions2024.cell r c) } :
  PensionTable).valid schemes hasCategory expenditure [1, 2]
-- Annex I point 2.1: a scheme without a beneficiaries category has no column, one with a
-- category must have one.
#guard !pensions2024.valid schemes (fun s => s == 1) expenditure [1, 2]
#guard !({ pensions2024 with schemes := [1] } : PensionTable).valid schemes hasCategory
  expenditure [1, 2]
-- Regulation 458/2007, Art. 4(2): no table for a year before 2008.
#guard !({ pensions2024 with year := 2007 } : PensionTable).valid schemes hasCategory
  expenditure [1, 2]

/-! ## Quality reports (Annex II) -/

/-- Annex II point 1: the core report on 2024, sent on 30 September 2026, without
    cross-sources. Both schemes are covered by administrative registers. -/
private def coreReport : QualityReport where
  series := .core
  year := 2024
  submitted := ⟨2026, 9, 30⟩
  items := requiredItems .core false
  sources := [.listed .administrative, .listed .estimate]
  sourcesOf := fun _ => [.listed .administrative]

#guard coreReport.valid schemes false
-- Annex II point 1.1.1.1, last indent: with cross-sources, the benefits by source are due.
#guard !coreReport.valid schemes true
#guard ({ coreReport with items := requiredItems .core true } : QualityReport).valid schemes true
-- Annex II point 3.1: end of September, not 1 October.
#guard !({ coreReport with submitted := ⟨2026, 10, 1⟩ } : QualityReport).valid schemes false
-- Annex II point 1.1.1.3: the conceptual adjustments item cannot be dropped for the core.
#guard !({ coreReport with items := (requiredItems .core false).erase .conceptualRevisions } :
  QualityReport).valid schemes false
-- Annex II point 1.1.1.1, third indent: a scheme covered by no declared type of source.
#guard !({ coreReport with sourcesOf := fun s => if s == 2 then [] else [.listed .administrative] }
  : QualityReport).valid schemes false
#guard !({ coreReport with sourcesOf := fun _ => [.listed .survey] } : QualityReport).valid
  schemes false

/-- Annex II point 2: the pension report on 2024, sent on 31 August 2026. -/
private def pensionReport2024 : QualityReport :=
  { coreReport with series := .pensions, submitted := ⟨2026, 8, 31⟩,
                    items := requiredItems .pensions false }

#guard pensionReport2024.valid schemes false
-- Annex II point 3.2: the pension report is due a month earlier than the core report.
#guard !({ pensionReport2024 with submitted := ⟨2026, 9, 1⟩ } : QualityReport).valid schemes false
-- Annex II point 2: the core list does not satisfy the pension module (no double counting).
#guard !({ pensionReport2024 with items := requiredItems .core true } : QualityReport).valid
  schemes false
-- Annex II point 2.1.2(d): double counting between categories in aggregation is required.
#guard !({ pensionReport2024 with
  items := (requiredItems .pensions false).erase (.doubleCounting .inAggregation) } :
  QualityReport).valid schemes false
-- Annex II point 3: the first report concerns 2008; none for net benefits under this act.
#guard !({ pensionReport2024 with year := 2007, submitted := ⟨2009, 8, 31⟩ } :
  QualityReport).valid schemes false
#guard ({ pensionReport2024 with year := 2008, submitted := ⟨2010, 8, 31⟩ } :
  QualityReport).valid schemes false
#guard !({ coreReport with series := .net } : QualityReport).valid schemes false

-- Annex II point 3: the four dates for reference year 2024. Eurostat's consolidated versions
-- are a duty of the Commission and are checked separately.
#guard reportDeadline .core 2024 == some ⟨2026, 9, 30⟩
#guard reportDeadline .pensions 2024 == some ⟨2026, 8, 31⟩
#guard consolidationDeadline .core 2024 == some ⟨2026, 12, 31⟩
#guard consolidationDeadline .pensions 2024 == some ⟨2026, 11, 30⟩
#guard consolidationDeadline .net 2024 == none
#guard consolidationOnTime .pensions 2024 ⟨2026, 11, 30⟩
#guard !consolidationOnTime .pensions 2024 ⟨2026, 12, 1⟩
#guard consolidationOnTime .core 2024 ⟨2026, 12, 31⟩

end EuLaw.Statistics.ESSPROS.Transmission.Tests
