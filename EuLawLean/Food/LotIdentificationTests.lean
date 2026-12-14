import EuLawLean.Food.LotIdentification

/-! # Lot identification of individual retail units, wholesale food and ice-cream multipacks -/

namespace EuLaw.Food.LotIdentification.Tests

open EuLaw.Time (Date)

private def current : Date := ⟨2026, 12, 12⟩
private def batch : Batch := {packagedUnderLikeConditions := true, determinedBy := .packager}
private def mark : Mark := {
  identifiesThisLot := true, responsible := .firstSeller true, prefixedByL := true
  clearlyDistinguished := false, location := .onPackaging
  easilyVisible := true, clearlyLegible := true, indelible := true }
private def biscuits : Offer := {
  batch, presentation := .prepacked, largestSideMm2 := some 8_000, unitEvidence := {marks := [mark]} }
private def unmarked : Offer := {biscuits with unitEvidence := {}}
private def withMark (m : Mark) : Offer := {biscuits with unitEvidence := {marks := [m]}}
private def withDate (d : DateMark) : Offer := {biscuits with unitEvidence := {dates := [d]}}

-- Arts. 1, 3 and 4: a packager determines the lot. The first seller established in the Union
-- takes responsibility for the mark "L0843". A contract printer can do the physical printing.
#guard biscuits.meetsLotDuty
#guard !unmarked.meetsLotDuty
#guard !(withMark {mark with responsible := .firstSeller false}).meetsLotDuty
#guard !(withMark {mark with responsible := .other}).meetsLotDuty
#guard !(withMark {mark with identifiesThisLot := false}).meetsLotDuty
#guard !({biscuits with batch := {batch with determinedBy := .other}} : Offer).meetsLotDuty
#guard !({biscuits with batch := {batch with packagedUnderLikeConditions := false}} : Offer).meetsLotDuty
#guard ({biscuits with batch := {producedUnderLikeConditions := true, determinedBy := .producer}} : Offer).meetsLotDuty
#guard !(withMark {mark with prefixedByL := false}).meetsLotDuty
#guard (withMark {mark with prefixedByL := false, clearlyDistinguished := true}).meetsLotDuty
#guard !(withMark {mark with clearlyLegible := false}).meetsLotDuty
#guard !(withMark {mark with indelible := false}).meetsLotDuty
#guard !(withMark {mark with easilyVisible := false}).meetsLotDuty

-- Art. 2(2)(b), (c): an off-site bakery's ordinary prepacked product is not an immediate
-- counter sale. Exactly 10 cm² is outside the small-packaging exemption.
#guard ({unmarked with largestSideMm2 := some 999} : Offer).meetsLotDuty
#guard !({unmarked with largestSideMm2 := some 1000} : Offer).meetsLotDuty
#guard ({unmarked with presentation := .packedAtBuyersRequestAtFinalSale} : Offer).meetsLotDuty
#guard ({unmarked with presentation := .prepackedForImmediateFinalSale} : Offer).meetsLotDuty
#guard ({unmarked with presentation := .unpackagedAtFinalSale, largestSideMm2 := none} : Offer).meetsLotDuty

-- Art. 2(2)(a): apples leaving the holding for different operations. Warehousing a later
-- consignment away from the holding cannot claim the earlier-stage exception.
private def applesOnLeaving (route : Option FarmDestination) : Offer :=
  {unmarked with farmRoute := route.map (fun d => ⟨true, true, d⟩), presentation := .nonPrepackedBeforeRetail false}
#guard (applesOnLeaving (some .temporaryStorageStation)).meetsLotDuty
#guard (applesOnLeaving (some .preparationStation)).meetsLotDuty
#guard (applesOnLeaving (some .packagingStation)).meetsLotDuty
#guard (applesOnLeaving (some .producersOrganisation)).meetsLotDuty
#guard (applesOnLeaving (some .immediateIntegrationIntoPreparationOrProcessing)).meetsLotDuty
#guard !(applesOnLeaving (some .other)).meetsLotDuty
#guard !(applesOnLeaving none).meetsLotDuty
#guard !({unmarked with farmRoute := some ⟨true, false, .temporaryStorageStation⟩} : Offer).meetsLotDuty
#guard !({unmarked with farmRoute := some ⟨false, true, .packagingStation⟩} : Offer).meetsLotDuty

-- Art. 4: wholesale non-prepacked biscuits. The dispatch note can carry the mark only
-- where the packaging or container cannot carry it. A dispatch note cannot replace an
-- on-pack mark for the factory-sealed retail units.
private def physicalFallback (unavailable : Bool) (whereMarked : MarkLocation) : Offer :=
  {withMark {mark with location := whereMarked} with presentation := .nonPrepackedBeforeRetail unavailable}
#guard (physicalFallback false .onOtherContainer).meetsLotDuty
#guard !(physicalFallback false .relevantCommercialDocuments).meetsLotDuty
#guard (physicalFallback true .relevantCommercialDocuments).meetsLotDuty
#guard !(physicalFallback true .elsewhere).meetsLotDuty
#guard !(withMark {mark with location := .relevantCommercialDocuments}).meetsLotDuty

-- Art. 5: "best before 14 May" can identify a lot. A production date, internal date code,
-- North American month-day order, month/year or a date only on the dispatch note cannot
-- replace the mark under Art. 5.
private def dated : DateMark := ⟨.durabilityOrUseBy .bestBefore, .dayMonth, true, true, true⟩
#guard (withDate dated).meetsLotDuty
#guard (withDate {dated with purpose := .durabilityOrUseBy .useBy, format := .dayMonthYear}).meetsLotDuty
#guard !(withDate {dated with purpose := .other}).meetsLotDuty
#guard !(withDate {dated with uncoded := false}).meetsLotDuty
#guard !(withDate {dated with dayBeforeMonth := false}).meetsLotDuty
#guard !(withDate {dated with format := .monthYear}).meetsLotDuty
#guard !(withDate {dated with onLabel := false}).meetsLotDuty

-- Art. 2(2)(d): a carton of individually wrapped ice creams with tiny wrappers.
-- Neither good inner marks nor dates on the sticks replace identification of the outer carton.
private def iceCream : Offer := {
  biscuits with presentation := .individualIceCreamPortions, largestSideMm2 := some 800
                unitEvidence := {marks := [mark], dates := [dated]} }
#guard !iceCream.meetsLotDuty
#guard ({iceCream with unitEvidence := {}, combinedEvidence := {marks := [mark]}} : Offer).meetsLotDuty
#guard ({iceCream with combinedEvidence := {dates := [dated]}} : Offer).meetsLotDuty
#guard !({iceCream with combinedEvidence := {marks := [{mark with location := .relevantCommercialDocuments}]}} : Offer).meetsLotDuty

-- Arts. 6 to 9, Annexes I and II: codification introduced no new transposition period.
-- A surviving bottle of vinegar labelled on 30 June 1992 can still be traded. A new bottling
-- using its old label design has no stock relief. Specific Union duties survive.
#guard entryIntoForce == ⟨2012, 1, 5⟩
#guard assessOn ⟨2012, 1, 4⟩ biscuits true == none
#guard assessOn ⟨2012, 1, 5⟩ biscuits true == some true
#guard authorisationDeadline == ⟨1990, 6, 20⟩
private def old : EarlierStock := {labelledOn := some ⟨1992, 6, 30⟩, remaining := true}
#guard assessOn current unmarked true old == some true
#guard assessOn current unmarked true {firstMarketedOn := some ⟨1992, 6, 30⟩, remaining := true} == some true
#guard assessOn current unmarked true {old with labelledOn := some ⟨1992, 7, 1⟩} == some false
#guard assessOn current unmarked true {old with remaining := false} == some false
#guard assessOn current unmarked false old == some false
#guard assessOn current (withDate dated) false == some false
#guard successorReference .art2para3 == none
#guard successorReference .art2para2 == some (2, some 2)
#guard successorReference .art8 == some (9, none)
#guard addressees == "the Member States"

-- Art. 6: list of specific provisions (for example eggs marketing standards) kept up to date.
private def eggs : CommissionList :=
  { published := true, listed := ["Reg 2023/2465"], inForce := ["Reg 2023/2465"] }
#guard eggs.dutyMet
#guard !({ eggs with inForce := ["Reg 2023/2465", "Reg 1308/2013"] }).dutyMet
#guard specificIndicationsApply { eggs with listed := [] }

end EuLaw.Food.LotIdentification.Tests
