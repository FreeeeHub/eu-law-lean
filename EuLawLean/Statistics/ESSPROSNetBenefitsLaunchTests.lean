import EuLawLean.Statistics.ESSPROSNetBenefitsLaunch

/-!
# Tests for Commission Regulation (EU) No 263/2011 (launch of the ESSPROS net benefits module)

Concrete cases checked at build time. Amounts are illustrative, in cents of national currency,
and are not taken from any national legislation or statistics.
-/

namespace EuLaw.Statistics.ESSPROS.NetBenefitsLaunch.Tests

open EuLaw.Time EuLaw.Statistics.ESSPROS EuLaw.Statistics.ESSPROS.NetBenefitsLaunch

/-! ## Art. 3: entry into force -/

-- Published on 18 March 2011, in force on the twentieth day following, 7 April 2011.
#guard !inForceOn ⟨2011, 4, 6⟩
#guard inForceOn ⟨2011, 4, 7⟩

/-! ## Art. 1: which reference years are due, and by when -/

-- The 2005 pilot year and the years before the launch: nothing due under this act.
#guard due 2005 == none
#guard due 2009 == none
-- The first full reference year and a recent one.
#guard due 2010 == some ⟨2012, 12, 31⟩
#guard due 2024 == some ⟨2026, 12, 31⟩
-- Art. 1(1): the reference period of 2024 is the calendar year.
#guard referencePeriod 2024 == (⟨2024, 1, 1⟩, ⟨2024, 12, 31⟩)

/-- Art. 1(2): data for 2024 sent on the last day, with revisions of 2022 and 2023. -/
private def send2024 : Transmission := ⟨2024, ⟨2026, 12, 31⟩, [2022, 2023]⟩

#guard send2024.onTime
-- One day late.
#guard !({ send2024 with filed := ⟨2027, 1, 1⟩ } : Transmission).onTime
-- A "revision" of the year being reported, or of a later year, is not a revision.
#guard !({ send2024 with revised := [2024] } : Transmission).onTime
-- A date that does not exist.
#guard !({ send2024 with filed := ⟨2026, 2, 30⟩ } : Transmission).onTime
-- Data for 2009 are not collected under this act, so no filing is "on time".
#guard !({ send2024 with year := 2009, filed := ⟨2011, 6, 1⟩, revised := [] } :
  Transmission).onTime

/-! ## Art. 5(2) of Regulation 458/2007: the launch -/

#guard launchPermitted firstReferenceYear true true true .regulatoryWithScrutiny
-- An unfavourable synthesis, or the examination procedure, would not have sufficed.
#guard !launchPermitted firstReferenceYear true false true .regulatoryWithScrutiny
#guard !launchPermitted firstReferenceYear true true true .examination

/-! ## Annex I: the restricted approach -/

/-- Annex I point 3.1: EUR 1,200 of pensions, an AITR of 10 % and an AISCR of 5 %, with
    EUR 30 of residual relief not reflected in the rates. -/
private def pension : RatedItem := ⟨120000, 1000, 500, 3000, false⟩

#guard pension.net == some 105000
-- The same result from the levies themselves (EUR 120 of tax, EUR 60 of contributions).
#guard BenefitAmounts.restricted ⟨120000, 12000, 6000, 3000⟩ 0 == some 105000
-- Relief already reflected in the rates is not added again.
#guard ({ pension with residualInRates := true } : RatedItem).net == some 102000
-- A zero gross amount and rates above 100 % are rejected.
#guard ({ pension with gross := 0 } : RatedItem).net == none
#guard ({ pension with aitr := 9600 } : RatedItem).net == none
-- Rates of exactly 100 % leave only the residual relief.
#guard ({ pension with aitr := 9500 } : RatedItem).net == some 3000
-- Rounding: EUR 1,000 of tax on EUR 3,000 is 3333.33... basis points.
#guard RatedItem.net ⟨300000, 3333, 0, 0, false⟩ == some 200010
#guard RatedItem.net ⟨300000, 3334, 0, 0, false⟩ == some 199980

-- Annex I points 3.1 and 3.4: what enters the calculation.
#guard (Levy.mk .tax .periodicCash .recipient).deducted
#guard (Levy.mk .socialContribution .lumpSum .recipient).deducted
#guard !(Levy.mk .tax .inKind .recipient).deducted
#guard !(Levy.mk .tax .periodicCash .other).deducted
#guard !(Levy.mk .other .periodicCash .recipient).deducted

/-- Art. 2(b) and (c) of Regulation 458/2007: an old-age intervention and a qualifying scheme. -/
private def oldAge : Intervention := ⟨.publicBody, [.oldAge], false, false⟩
private def scheme : Scheme := ⟨true, 1, true, true⟩

/-- Annex I point 3.4: a pensioners' tax allowance worth EUR 50, of which EUR 20 relieves the tax
    on the pension and EUR 30 the tax on other income. -/
private def allowance : FiscalParts := ⟨2000, 3000⟩

#guard residualAdded oldAge (.taxBreak scheme false false) allowance false == 2000
-- Already in the rates: nothing added.
#guard residualAdded oldAge (.taxBreak scheme false false) allowance true == 0
-- A tax break promoting the provision of social protection is not a fiscal benefit.
#guard residualAdded oldAge (.taxBreak scheme true false) allowance false == 0
-- A cash transfer is not a fiscal benefit at all.
#guard residualAdded oldAge (.transfer scheme .periodicCash) allowance false == 0

/-! ## Annex II: classification -/

-- A means-tested periodic cash benefit enters the total, the means-tested, cash and periodic
-- rows; a non-means-tested benefit in kind only the total and the non-means-tested row.
#guard rowsOf true .periodicCash == [.total, .benefits true, .cash true, .periodic true]
#guard rowsOf false .inKind == [.total, .benefits false]

/-- Annex II: illustrative net amounts. Old age: EUR 1,000 periodic and EUR 50 lump sum not
    means-tested, EUR 200 periodic means-tested; housing: EUR 300 in kind, means-tested. -/
private def amounts : Amounts
  | .oldAge, false, .periodicCash => 100000
  | .oldAge, false, .lumpSum => 5000
  | .oldAge, true, .periodicCash => 20000
  | .housing, true, .inKind => 30000
  | _, _, _ => 0

#guard Row.value amounts .oldAge (.cash false) == 105000
#guard Row.value amounts .oldAge .total == 125000
#guard Row.allFunctions amounts .total == 155000
#guard Row.allFunctions amounts (.benefits true) == 50000
-- The cash rows miss the housing benefit in kind.
#guard Row.allFunctions amounts (.cash true) == 20000

/-! ## Annex III: dissemination -/

#guard eurostatPublicationValid
  [(.totalNet, .group), (.liableShare, .group), (.byFunction, .group), (.meansTestSplit, .group)]
-- Missing the proportion liable to levies.
#guard !eurostatPublicationValid
  [(.totalNet, .group), (.byFunction, .group), (.meansTestSplit, .group)]
-- One extra output published by scheme.
#guard !eurostatPublicationValid
  [(.totalNet, .group), (.liableShare, .group), (.byFunction, .group), (.meansTestSplit, .group),
   (.other 1, .single)]

-- EUR 1,200 liable out of EUR 1,500: 8000 basis points; none for zero gross benefits.
#guard liableShareBp [(120000, true), (30000, false)] == some 8000
#guard liableShareBp [] == none

#guard detailSent (.specificUser .commissionDepartment) true
#guard !detailSent (.specificUser .commissionDepartment) false
#guard !detailSent .other true

-- Consent: a national compiler may publish by scheme. Without it: only compliant aggregates.
#guard mayPublish (.specificUser .nationalCompiler) .single true false
#guard !mayPublish (.specificUser .nationalCompiler) .single false true
#guard mayPublish (.specificUser .internationalInstitution) .group false true
#guard !mayPublish (.specificUser .internationalInstitution) .group false false
#guard !mayPublish .eurostat .single true true

end EuLaw.Statistics.ESSPROS.NetBenefitsLaunch.Tests
