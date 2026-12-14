import EuLawLean.Regional.NUTS

/-!
# Tests: Regulation (EC) No 1059/2003 (NUTS)

Threshold tests with approximate populations (Eurostat, 1 January 2024, rounded to the
thousand; used only to illustrate the arithmetic), codes and names from Annex I, LAU dates, the
amendment tests of Art. 5(2) and (3), the timing of past and hypothetical revisions, the NUTS
2024 time series, the delegation calendar and the typologies of Implementing Regulation
2019/1130.
-/

namespace EuLaw.Regional.NUTS.Tests

open EuLaw.Time EuLaw.Regional.NUTS

/-! ## Art. 3(2): thresholds -/

#guard fittingLevels 5000000 == [.nuts1]
#guard fittingLevels 2000000 == [.nuts2]
#guard fittingLevels 400000 == [.nuts3]
#guard fittingLevels 100000 == []
#guard fittingLevels 8000000 == []

/-- 16 German Länder, about 84.7 million inhabitants: average about 5.3 million, NUTS 1. -/
example : classFits .nuts1 (List.replicate 15 5000000 ++ [9700000]) = true := by decide

/-- About 107 Italian provinces with about 59 million inhabitants: average about 551 000,
    NUTS 3. -/
example : fits .nuts3 (59000000 / 107) = true := by decide

/-- 16 Polish voivodeships, about 36.6 million inhabitants: average about 2.3 million, NUTS 2. -/
example : fits .nuts2 (36600000 / 16) = true := by decide

/-- Average size rounds down. -/
example : averageSize [1, 2] = 1 := rfl

/-- Malta (about 563 000): one unit at NUTS 1 and NUTS 2 (MT0, MT00), but not by force of
    Art. 3(2) at NUTS 3, where it has two units (MT001 Malta, MT002 Gozo and Comino). -/
example : wholeStateOneUnit .nuts1 563000 = true ∧ wholeStateOneUnit .nuts2 563000 = true ∧
    wholeStateOneUnit .nuts3 563000 = false := by decide

/-- Gozo and Comino (about 41 000) is below the NUTS 3 minimum: allowed only through the
    island deviation of Art. 3(5). -/
example : nonAdminUnitOk .nuts3 41000 none = false ∧
    nonAdminUnitOk .nuts3 41000 (some .island) = true := by decide

/-- Cyprus (about 933 000): one unit at NUTS 1 (below 3 million), not required to be one unit at
    NUTS 2; its single NUTS 2 unit CY00 is within the NUTS 2 range anyway. -/
example : wholeStateOneUnit .nuts1 933000 = true ∧ wholeStateOneUnit .nuts2 933000 = false ∧
    fits .nuts2 933000 = true := by decide

/-- Slovenia (about 2.12 million): one NUTS 1 unit (SI0), two NUTS 2 units. -/
example : wholeStateOneUnit .nuts1 2124000 = true ∧ wholeStateOneUnit .nuts2 2124000 = false := by
  decide

/-! ## Art. 2: codes and names -/

#guard codeLevel "DE" == 0
#guard codeLevel "DE6" == 1
#guard codeLevel "DE60" == 2
#guard codeLevel "DE600" == 3
#guard parentCode "DE600" == "DE60"
#guard parentCode "BG510" == "BG51"
#guard isExtraRegio "ATZZZ"
#guard isExtraRegio "ATZ"
#guard !isExtraRegio "AT130"
#guard nuts2024.nuts3 == 1165
#guard nuts2027.nuts1 == 91

/-- Limburg exists in Belgium (BE22, NUTS 2) and the Netherlands (NL42, NUTS 2): the country
    identifier is added. -/
def limburgs : List NamedUnit := [⟨"BE", 2, "Limburg"⟩, ⟨"NL", 2, "Limburg"⟩, ⟨"BE", 2, "Liège"⟩]

#guard namesOk limburgs
#guard displayName limburgs ⟨"BE", 2, "Limburg"⟩ == "Limburg (BE)"
#guard displayName limburgs ⟨"BE", 2, "Liège"⟩ == "Liège"
/- Two NUTS 2 units of one Member State with the same name breach Art. 2(4). -/
#guard !namesOk [⟨"BE", 2, "Limburg"⟩, ⟨"BE", 2, "Limburg"⟩]
/- The same name at different levels is allowed (e.g. Luxembourg at every level). -/
#guard namesOk [⟨"LU", 1, "Luxembourg"⟩, ⟨"LU", 2, "Luxembourg"⟩, ⟨"LU", 3, "Luxembourg"⟩]

/-! ## Art. 4: LAU -/

#guard lauReferenceDate 2026 == ⟨2025, 12, 31⟩
#guard lauTransmissionDeadline 2026 == ⟨2026, 6, 30⟩
#guard lauTransmissionOnTime 2026 ⟨2026, 6, 30⟩
#guard !lauTransmissionOnTime 2026 ⟨2026, 7, 1⟩
#guard lauPublicationDeadline 2026 == ⟨2026, 12, 31⟩

/-! ## Art. 5(2), (3) -/

/-- NUTS 3 units of 500 000: a transfer of 5 000 (exactly 1 %) is not an amendment, 5 001 is. -/
example : boundaryChangeIsAmendment 5000 500000 = false ∧
    boundaryChangeIsAmendment 5001 500000 = true := by decide

#guard reducesStdDev [100, 200, 300] [150, 200, 250]
#guard !reducesStdDev [100, 200, 300] [300, 100, 200]
/- Merging changes the number of units: variance 20 000 before, 10 000 after. -/
#guard reducesStdDev [100, 100, 400] [200, 400]
#guard dispersion [7, 7, 7] == 0
#guard !reducesStdDev [7, 7, 7] [5, 9]

/-! ## Art. 5(4), (5): timing -/

/-- A hypothetical NUTS 2030 revision adopted on 15 September 2028 is timely and applies from
    1 January 2030; its time series are due on 1 January 2032. -/
example : amendmentTimely reg2026_195.adopted ⟨2028, 9, 15⟩ false = true ∧
    applicationDate ⟨2028, 9, 15⟩ = ⟨2030, 1, 1⟩ ∧
    timeSeriesDeadline ⟨2028, 9, 15⟩ = ⟨2032, 1, 1⟩ := by decide

/-- Adopted in October 2027: too early, unless a Member State substantially reorganises its
    administrative structure. -/
example : amendmentTimely reg2026_195.adopted ⟨2027, 10, 1⟩ false = false ∧
    amendmentTimely reg2026_195.adopted ⟨2027, 10, 1⟩ true = true := by decide

/-- Adopted in March 2028: first half of the year, never timely. -/
example : amendmentTimely reg2026_195.adopted ⟨2028, 3, 1⟩ true = false := by decide

#guard versionOn ⟨2023, 12, 31⟩ == .nuts2021
#guard versionOn ⟨2024, 1, 1⟩ == .nuts2024
#guard versionOn ⟨2026, 12, 31⟩ == .nuts2024
#guard versionOn ⟨2027, 1, 1⟩ == .nuts2027
#guard versionOn ⟨2020, 6, 30⟩ == .nuts2016

/-! ## Implementing Regulation 2024/1961 -/

#guard !mustTransmit .demography .nuts3 2012
#guard mustTransmit .demography .nuts3 2013
#guard !mustTransmit .labourMarket .nuts3 2020
#guard mustTransmit .labourMarket .nuts3 2021
#guard mustTransmit .labourMarket .nuts2 2019
#guard !mustTransmit .education .nuts3 2023
#guard mustTransmit .education .nuts2 2013
#guard !mustTransmit .hospitalDischarges .nuts2 2022
#guard mustTransmit .regionalAccountsIndustry .nuts3 2000
#guard Domain.all.length == 14
#guard (Domain.all.filter (fun d => d.startNuts3.isSome)).length == 5

/-! ## Art. 7a: delegation -/

#guard delegationPeriodEnd 0 == ⟨2023, 1, 18⟩
#guard delegationReportDeadline 0 == ⟨2022, 4, 18⟩
#guard oppositionDeadline 1 == ⟨2027, 10, 18⟩
/-- COM(2022) 181 (28 April 2022) came after the deadline. -/
example : delegationReportDeadline 0 < (⟨2022, 4, 28⟩ : Date) := by decide

/- Objection period for 2026/195, assuming notification on the day of adoption
    (13 November 2025): ends on 13 January 2026, or 13 March 2026 if extended. -/
#guard objectionPeriodEnd ⟨2025, 11, 13⟩ false == ⟨2026, 1, 13⟩
#guard objectionPeriodEnd ⟨2025, 11, 13⟩ true == ⟨2026, 3, 13⟩
/- On that assumption, 2026/195 could enter into force on 16 February 2026. -/
#guard mayEnterIntoForce ⟨2025, 11, 13⟩ ⟨2026, 2, 16⟩ false false false
/- Had the period been extended, it could not have entered into force then. -/
#guard !mayEnterIntoForce ⟨2025, 11, 13⟩ ⟨2026, 2, 16⟩ true false false
#guard mayEnterIntoForce ⟨2025, 11, 13⟩ ⟨2025, 12, 1⟩ false false true

/-! ## Typologies (Implementing Regulation 2019/1130) -/

#guard classifyCell ⟨2000, 300000, 250000⟩ == .urbanCentre
#guard classifyCell ⟨2000, 30000, 30000⟩ == .urbanCluster
#guard classifyCell ⟨500, 8000, 0⟩ == .urbanCluster
#guard classifyCell ⟨500, 4000, 0⟩ == .rural
#guard classifyCell ⟨200, 100000, 0⟩ == .rural

#guard isCity ⟨60000, 20000, 20000⟩
#guard isTownsAndSuburbs ⟨30000, 40000, 30000⟩
#guard isRuralArea ⟨0, 10000, 30000⟩
#guard !isCity ⟨0, 10000, 30000⟩

#guard urbanRural ⟨700, 150, 150⟩ == .predominantlyUrban
/- Exactly 80 % in urban clusters: predominantly urban. -/
#guard urbanRural ⟨500, 300, 200⟩ == .predominantlyUrban
#guard urbanRural ⟨400, 200, 400⟩ == .intermediate
/- Exactly 50 % rural: predominantly rural (not intermediate). -/
#guard urbanRural ⟨100, 400, 500⟩ == .predominantlyRural

#guard inCommutingZone 150 1000
#guard !inCommutingZone 149 1000
#guard isMetropolitan 500 1000
#guard isCoastalLau false 50 100 false
#guard !isCoastalLau false 49 100 false
/- Hamburg is coastal by name, although it does not border the sea. -/
#guard isCoastalRegion "DE600" false 0 1800000
#guard !isCoastalRegion "DE212" false 0 1500000

-- Art. 1(4): degree of urbanisation (population-based) uses the grids.
#guard typologyBasis true == some .grids && typologyBasis false == none
#guard complementsNuts .lau && !complementsNuts .nuts
-- Art. 4a.
#guard ({ maintained := true, publishedOnEurostatSite := true, conformsTo1089_2010 := true } : GridSystem).compliant
-- Art. 6: explanatory notes for consistent management.
#guard managementMeasureAllowed .explanatoryNotes true

end EuLaw.Regional.NUTS.Tests
