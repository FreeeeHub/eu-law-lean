import EuLawLean.Finance.IORPPrudentialReporting

/-!
# Tests for Implementing Regulation (EU) No 643/2014 (reporting of national prudential provisions)

Realistic cases: the legal basis read through the IORP II correlation table, the first and
annual deadlines with a public holiday, a conforming annual transmission with two structural
types and territorial differences, transmissions that fail one requirement each, and the
schedule of a competent authority that updates every two years only. Names of authorities,
acts and hyperlinks are illustrative.
-/

namespace EuLaw.Finance.IORPPrudentialReporting.Tests

open EuLaw.Time EuLaw.Finance.IORPPrudentialReporting
open EuLaw.Finance.IORP (regimeOn)

/-! ## Legal basis -/

-- The reporting duty and the two-year update continue in Art. 59(1) and (2) of IORP II.
#guard iorp2Counterpart .first == some (59, 1)
#guard iorp2Counterpart .second == some (59, 2)
-- The EIOPA mandate and the Commission's power have no counterpart in Annex II.
#guard iorp2Counterpart .third == none
#guard iorp2Counterpart .fourth == none
-- The Regulation was adopted under IORP I; the 2019 annual transmission is the first made
-- after its repeal on 13 January 2019.
#guard regimeOn entryIntoForceDate == .dir2003_41
#guard regimeOn (annualDeadline 2018) == .dir2003_41
#guard regimeOn (annualDeadline 2019) == .dir2016_2341

/-! ## Dates (Arts. 1 and 3) -/

#guard entryIntoForceDate == ⟨2014, 7, 7⟩
#guard firstDeadline [] == ⟨2015, 1, 7⟩
-- If 7 January 2015 were a public holiday where the authority acts, Art. 3(4) of Regulation
-- 1182/71 would move the last day to Thursday 8 January 2015; the first annual year is
-- still 2016.
#guard firstDeadline [⟨2015, 1, 7⟩] == ⟨2015, 1, 8⟩
#guard firstAnnualYear [⟨2015, 1, 7⟩] == 2016
-- The current cycle: provisions in force on 1 March 2027, transmitted by 30 June 2027.
#guard annualReferenceDate 2027 == ⟨2027, 3, 1⟩
#guard annualDeadline 2027 == ⟨2027, 6, 30⟩
-- 30 June 2024 was a Sunday: the fixed date is not moved (assumption).
#guard (annualDeadline 2024).weekday == .sunday
#guard !timely [] (.annual 2024) ⟨2024, 7, 1⟩
#guard timely [] (.annual 2024) ⟨2024, 6, 28⟩
-- First transmission on the last day, and one day late.
#guard timely [] .first ⟨2015, 1, 7⟩
#guard !timely [] .first ⟨2015, 1, 8⟩
-- No annual transmission for 2015; the first annual one is for 2016.
#guard !timely [] (.annual 2015) ⟨2015, 6, 1⟩
#guard timely [] (.annual 2016) ⟨2016, 6, 30⟩
-- An annual transmission sent before 1 March cannot describe the law in force on that day
-- (assumption).
#guard !timely [] (.annual 2026) ⟨2026, 2, 27⟩
-- Voluntary transmissions at any time after entry into force (Art. 1(3)), not before.
#guard timely [] .voluntary ⟨2026, 12, 12⟩
#guard !timely [] .voluntary ⟨2014, 7, 6⟩
#guard referenceDate .first == some ⟨2014, 7, 7⟩
#guard referenceDate .voluntary == none

/-! ## The template (Annex) -/

#guard isTemplateCode 10 && isTemplateCode 102 && isTemplateCode 120
-- Codes 30 and 110 are headings, 130 does not exist, Art. 11 has no line.
#guard !isTemplateCode 30 && !isTemplateCode 110 && !isTemplateCode 130
#guard !templateLines.any (·.article == 11)
-- Line 102 is Art. 17(2) of Directive 2003/41/EC, through which the solvency margin of
-- Arts. 17a to 17d is reported (recital 7).
#guard templateLines.find? (·.code == 102) == some ⟨102, 17, some 2⟩

/-! ## A conforming annual transmission -/

/-- Test fixture: technical provisions, which differ between the two structural types and
    between two territories. -/
def techProvisionsMainland : Entry :=
  ⟨some 81, ["Pension Funds Act, section 12"], some "https://example.org/pfa#s12",
    ["pension fund"], some "mainland"⟩
/-- Test fixture: the same line for the islands, with no hyperlink available. -/
def techProvisionsIslands : Entry :=
  ⟨some 81, ["Islands Pension Ordinance, article 4"], none, [], some "islands"⟩
/-- Test fixture: a prudential provision outside the template list, under "Other". -/
def otherProvision : Entry :=
  ⟨none, ["Decree on pension fund liquidity, articles 1 to 3"], none, ["pension fund"],
    some "whole territory"⟩

/-- Test fixture: annual transmission for 2026, sent on 15 June 2026, with two structural
    types (pension funds and pension foundations) and territorial differences. -/
def annual2026 : Report where
  authority := "Pension Supervisory Authority"
  memberState := "Member State A"
  transmitted := ⟨2026, 6, 15⟩
  kind := .annual 2026
  insurance := false
  insuranceType := none
  severalStructuralTypes := true
  structuralTypeNames := ["pension fund", "pension foundation"]
  differentTerritories := true
  entries := [techProvisionsMainland, techProvisionsIslands, otherProvision]
  electronic := true

#guard annual2026.wellFormed
#guard conforms [] annual2026
-- 35 of the 36 lines are left blank, which the text does not forbid (assumption).
#guard annual2026.blankLines.length == 35

/-! ## Transmissions that fail one requirement each -/

-- Sent on 1 July 2026, after the 30 June deadline.
#guard !conforms [] { annual2026 with transmitted := ⟨2026, 7, 1⟩ }
-- Art. 2(1)(c): the report relates to insurance undertakings but does not give their type.
#guard !conforms [] { annual2026 with insurance := true }
#guard conforms [] { annual2026 with insurance := true, insuranceType := some "life insurer" }
-- Art. 2(1)(d): "yes" with a single named structural type.
#guard !conforms [] { annual2026 with structuralTypeNames := ["pension fund"] }
-- Art. 2(1)(d): a provision restricted to a structural type that was not declared.
#guard !conforms [] { annual2026 with severalStructuralTypes := false, structuralTypeNames := [] }
-- Art. 2(1)(e): territorial differences, but a provision without its scope.
#guard !conforms []
  { annual2026 with entries := [{ techProvisionsMainland with territorialScope := none }] }
-- Art. 2(1)(f): a line with no reference to an act.
#guard !conforms [] { annual2026 with entries := [{ otherProvision with references := [] }] }
-- Art. 2(2): an unlisted provision filed under heading code 110 instead of "Other".
#guard !conforms [] { annual2026 with entries := [{ otherProvision with code := some 110 }] }
-- Art. 2(1)(a): no name of the competent authority.
#guard !conforms [] { annual2026 with authority := "" }
-- Art. 2(3): not submitted in electronic format.
#guard !conforms [] { annual2026 with electronic := false }

/-! ## Schedule (Art. 1(1)) -/

#guard dueBy [] ⟨2015, 1, 7⟩ == [.first]
#guard dueBy [] ⟨2016, 6, 30⟩ == [.first, .annual 2016]
#guard (dueBy [] ⟨2026, 12, 12⟩).length == 12

/-- Test fixture: the first transmission, sent on 5 January 2015. -/
def first2015 : Report :=
  { annual2026 with transmitted := ⟨2015, 1, 5⟩, kind := .first }

/-- Test fixture: the annual transmission of year `y`, sent on 20 June. -/
def annualOf (y : Nat) : Report :=
  { annual2026 with transmitted := ⟨y, 6, 20⟩, kind := .annual y }

-- Every transmission up to 2018 made: compliant on 1 July 2018.
#guard compliant [] [first2015, annualOf 2016, annualOf 2017, annualOf 2018] ⟨2018, 7, 1⟩
-- Updating every two years (2016 and 2018) meets Art. 59(2) of IORP II but not this
-- Regulation, which requires the 2017 transmission.
#guard !compliant [] [first2015, annualOf 2016, annualOf 2018] ⟨2018, 7, 1⟩
-- Before 30 June 2017 the 2017 transmission was not yet due.
#guard compliant [] [first2015, annualOf 2016] ⟨2017, 6, 29⟩

end EuLaw.Finance.IORPPrudentialReporting.Tests
