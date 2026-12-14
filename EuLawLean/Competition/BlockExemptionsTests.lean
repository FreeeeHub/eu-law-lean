import EuLawLean.Competition.BlockExemptions

/-!
# Block exemptions: tests

Stylised cases; market shares (basis points), turnovers and dates are invented unless stated.
The BER periods and thresholds are those of the texts (see `BlockExemptions.lean`).
-/

namespace EuLaw.Competition.BlockExemptionsTests

open EuLaw.Time EuLaw.Competition.BlockExemptions

/-! ## Enabling acts -/

/-- A vertical category between a manufacturer, a wholesaler and a retailer. -/
def verticalCat : CategoryDef := { category := .vertical, parties := 3, differentLevels := true }
/-- A patent pool licence between three undertakings. -/
def poolLicence : CategoryDef := { category := .ipLicence, parties := 3 }

#guard EnablingAct.reg19_65.covers verticalCat
#guard !EnablingAct.reg19_65.covers { verticalCat with differentLevels := false }
#guard EnablingAct.reg19_65.covers { category := .ipLicence, parties := 2 }
#guard !EnablingAct.reg19_65.covers poolLicence
-- Standardisation is within 2821/71 though no BER was ever adopted for it.
#guard EnablingAct.reg2821_71.covers { category := .standards, parties := 10 }
#guard !EnablingAct.reg19_65.covers { category := .insuranceCommonCoverage, parties := 5 }
#guard !EnablingAct.reg1534_91.covers
  { category := .insuranceAggravatedRisks, parties := 20, confidentiality := false }
#guard !EnablingAct.reg246_2009.covers { category := .linerConsortium, parties := 4, priceFixing := true }

/-- An adoption under 19/65 with illustrative dates. -/
def vberLike : Adoption :=
  { act := .reg19_65, categories := [verticalCat], specifiesClauses := true,
    entryIntoForce := ⟨2022, 6, 1⟩, expiry := some ⟨2034, 5, 31⟩,
    draftPublished := ⟨2021, 7, 9⟩, commentDeadline := ⟨2021, 9, 17⟩,
    consultedBeforeDraft := true, consultedBeforeAdoption := true, adopted := ⟨2022, 5, 10⟩ }

#guard vberLike.lawful
-- Art. 5: a three-week comment period is too short.
#guard !{ vberLike with commentDeadline := ⟨2021, 7, 30⟩ }.lawful
-- One month counted with month-end clamping: 31 January to 28 February is enough.
#guard commentPeriodOk ⟨2023, 1, 31⟩ ⟨2023, 2, 28⟩
#guard !commentPeriodOk ⟨2023, 1, 31⟩ ⟨2023, 2, 27⟩
-- Art. 2(1): a twelve-year period is fine under 19/65, but under 246/2009 at most five years.
#guard periodOk .reg19_65 ⟨2022, 6, 1⟩ (some ⟨2034, 5, 31⟩)
#guard !periodOk .reg246_2009 ⟨2022, 6, 1⟩ (some ⟨2028, 5, 31⟩)
#guard periodOk .reg246_2009 ⟨2010, 4, 26⟩ (some ⟨2015, 4, 25⟩)
#guard !periodOk .reg246_2009 ⟨2010, 4, 26⟩ (some ⟨2015, 4, 26⟩)
-- Art. 1a: more than 50 % coverage and at least six months.
#guard disapplicationLawful 5001 ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩
#guard !disapplicationLawful 5000 ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩
#guard !disapplicationLawful 6000 ⟨2027, 1, 15⟩ ⟨2027, 7, 14⟩
#guard art1aConsultationOk false false true
#guard !art1aConsultationOk true false true
#guard art4ModificationMonths .reg19_65 = some 3 && art4ModificationMonths .reg2821_71 = some 6

/-! ## Periods of the BERs -/

#guard BER.vber2022_720.inForce ⟨2034, 5, 31⟩ && !BER.vber2022_720.inForce ⟨2034, 6, 1⟩
#guard BER.mvber461_2010.inForce ⟨2028, 5, 31⟩ && !BER.mvber461_2010.inForce ⟨2028, 6, 1⟩
#guard BER.ttber316_2014.inForce ⟨2026, 4, 30⟩ && !BER.ttber2026_877.inForce ⟨2026, 4, 30⟩
#guard BER.ttber2026_877.inForce ⟨2026, 5, 1⟩ && BER.ttber2026_877.inForce ⟨2038, 4, 30⟩
#guard BER.cber906_2009.inForce ⟨2024, 4, 25⟩ && !BER.cber906_2009.inForce ⟨2024, 4, 26⟩
#guard BER.iber267_2010.inForce ⟨2017, 3, 31⟩ && !BER.iber267_2010.inForce ⟨2017, 4, 1⟩
#guard EnablingAct.reg1534_91.active ⟨2016, 1, 1⟩
#guard EnablingAct.reg246_2009.active ⟨2023, 1, 1⟩

/-! ## Grace periods -/

-- VBER: two calendar years after the year in which 30 % was first exceeded.
#guard withinThreshold 3000 2 [2500, 3200]
#guard withinThreshold 3000 2 [2500, 3200, 3400]
#guard !withinThreshold 3000 2 [2500, 3200, 3400, 3100]
-- TTBER 2026: three years.
#guard withinThreshold 3000 3 [2500, 3200, 3400, 3100]
#guard !withinThreshold 3000 3 [2500, 3200, 3400, 3100, 3100]
-- No grace if initially above; back below the threshold is enough.
#guard !withinThreshold 3000 2 [3200, 3100]
#guard withinThreshold 3000 2 [3200, 2900]
-- The grace runs from the first excess: a second excess after a dip is not a new grace.
#guard !withinThreshold 3000 2 [2500, 3200, 2800, 2900, 3200]

/-! ## Vertical BER -/

open Vertical in
/-- Exclusive distribution: the supplier (22 %) allocates territories to five exclusive
    distributors and restricts active sales into them; maximum resale prices. -/
def exclusiveDist : Agreement :=
  { supplierShares := [2100, 2200], buyerShares := [500],
    restrictions := [.activeSales true 5 false, .resalePrice .maximum, .placeOfEstablishment,
      .otherOnlineSales],
    obligations := [.nonCompete ⟨some 60, false, 0⟩, .narrowParity] }

#guard exclusiveDist.exempt
#guard exclusiveDist.exemptOn ⟨2026, 12, 10⟩
#guard !exclusiveDist.exemptOn ⟨2034, 6, 1⟩
-- Six exclusive distributors in the territory: hardcore.
#guard !{ exclusiveDist with restrictions := [.activeSales true 6 false] }.exempt
-- Passing the active sales ban beyond the direct customers: hardcore.
#guard !{ exclusiveDist with restrictions := [.activeSales true 2 true] }.exempt
-- A passive sales ban, a minimum resale price, an online ban: hardcore.
#guard !{ exclusiveDist with restrictions := [.passiveSales] }.exempt
#guard !{ exclusiveDist with restrictions := [.resalePrice .fixedOrMinimum] }.exempt
#guard !{ exclusiveDist with restrictions := [.internetPrevention] }.exempt
-- Banning price comparison websites as a whole channel: hardcore; limiting them: not.
#guard !{ exclusiveDist with restrictions := [.onlineAdvertising true] }.exempt
#guard { exclusiveDist with restrictions := [.onlineAdvertising false] }.exempt
-- Supplier at 31 % for three years: beyond the grace period.
#guard !{ exclusiveDist with supplierShares := [2900, 3100, 3100, 3100] }.exempt

open Vertical in
/-- Selective distribution of luxury goods (Coty-style): sales to unauthorised distributors
    are banned within the territory of the system; cross-supplies are free. -/
def selective : Agreement :=
  { supplierShares := [1800], buyerShares := [100],
    restrictions := [.unauthorisedDistributors true, .endUserSales true, .otherOnlineSales] }

#guard selective.exempt
#guard !{ selective with restrictions := [.crossSupplies] }.exempt
-- A retailer may not be banned from selling to end users.
#guard !{ selective with restrictions := [.endUserSales false] }.exempt

-- Art. 5: excluded obligations are severed; the rest stays exempted.
#guard exclusiveDist.exemptObligations.length = 2
#guard ({ exclusiveDist with
    obligations := [.nonCompete ⟨some 61, false, 0⟩, .wideParity, .brandBoycott, .narrowParity] }
  ).exemptObligations = [.narrowParity]
-- Art. 5(2): ten-year non-compete for a petrol station on the supplier's land, lease of ten
-- years.
#guard !(Vertical.Obligation.nonCompete ⟨some 120, true, 120⟩).excluded
#guard (Vertical.Obligation.nonCompete ⟨some 121, true, 120⟩).excluded
-- Art. 5(3): post-term non-compete of one year protecting know-how on the premises.
#guard !(Vertical.Obligation.postTerm ⟨true, true, true, 12⟩).excluded
#guard (Vertical.Obligation.postTerm ⟨true, false, true, 12⟩).excluded
-- Art. 1(1)(f): an 85 % purchase obligation is a non-compete.
#guard Vertical.isNonCompetePurchaseShare 8500 && !Vertical.isNonCompetePurchaseShare 8000
-- Tacit renewal: indefinite unless the buyer can terminate.
#guard Vertical.tacitDuration 12 true false = none
#guard Vertical.tacitDuration 12 true true = some 12

open Vertical in
/-- Dual distribution: a manufacturer also retailing sells to an independent retailer. -/
def dual : Agreement :=
  { supplierShares := [2500], buyerShares := [300], competitors := true,
    dualDistribution := true }

#guard dual.exempt
#guard !{ dual with nonReciprocal := false }.exempt
#guard !{ dual with hybridPlatform := true }.exempt
#guard !{ dual with dualDistribution := false }.exempt

-- Art. 2(2): association of retailers; a member at EUR 54 million for two years is tolerated,
-- for three years not; EUR 56 million never.
#guard Vertical.turnoverOk [48000000, 54000000, 54000000]
#guard !Vertical.turnoverOk [54000000, 54000000, 54000000]
#guard !Vertical.turnoverOk [48000000, 56000000]
#guard !{ dual with competitors := false, association := some ⟨true, [[54000000, 54000000, 54000000]]⟩ }.exempt

-- Art. 10: transitional period.
#guard Vertical.transitional true true ⟨2023, 5, 31⟩
#guard !Vertical.transitional true true ⟨2023, 6, 1⟩

-- Link with Regulation 1/2003: covered, hence not prohibited.
#guard !({ restriction := true, affectsTrade := true, exemption := ⟨false, false, false, false⟩,
            blockExempted := exclusiveDist.exempt } : Antitrust.Agreement).prohibited

/-! ## Motor vehicle BER -/

/-- An authorised repairer agreement that bans sales of spare parts to independent repairers. -/
def repairer : MotorVehicle.Aftermarket :=
  { vber := { supplierShares := [2000], buyerShares := [100] } }

#guard repairer.exemptOn ⟨2026, 12, 10⟩
#guard !repairer.exemptOn ⟨2028, 6, 1⟩
#guard !{ repairer with restrictions := [.sparePartsToIndependentRepairers] }.exemptOn ⟨2026, 12, 10⟩
#guard MotorVehicle.newVehiclesUnderGeneralVBER ⟨2026, 12, 10⟩

/-! ## TTBER 2026/877 -/

open TechTransfer in
/-- A non-reciprocal patent licence between competitors (combined 18 %), with exclusive
    territories and an output cap on the licensee. -/
def compLicence : Agreement :=
  { competitorsAtConclusion := true, competitorsNow := true, combinedShares := [[1700, 1800]],
    restrictions := [.exclusiveTerritory, .output true, .activeIntoOtherLicensee false],
    obligations := [.nonExclusiveGrantBack, .terminationOnChallenge true] }

#guard compLicence.exempt
#guard compLicence.exemptOn ⟨2026, 12, 10⟩ false false
#guard compLicence.severedCount = 0
#guard !{ compLicence with reciprocal := true }.exempt
#guard !{ compLicence with restrictions := [.price .maximum] }.exempt
#guard !{ compLicence with restrictions := [.output false] }.exempt
-- The first above-threshold assessment is followed by three full assessment years.
#guard !{ compLicence with combinedShares := [[1900, 2200, 2200, 2200, 2200, 2200]] }.exempt
#guard { compLicence with combinedShares := [[1900, 2200, 2200, 2200, 2200]] }.exempt
#guard { compLicence with combinedShares := [[1900, 2200, 2200, 2200]] }.exempt

open TechTransfer in
/-- A licence between non-competitors (28 % and 10 %) with a maximum price and a ban on
    active sales into other licensees' territories. -/
def nonCompLicence : Agreement :=
  { competitorsAtConclusion := false, competitorsNow := false,
    individualShares := [[2800], [1000]],
    restrictions := [.price .maximum, .activeIntoOtherLicensee true, .passiveSales true,
      .ownTechnology],
    obligations := [.noChallenge, .exclusiveGrantBack] }

#guard nonCompLicence.exempt
-- Art. 5: no-challenge, exclusive grant-back and the own-technology restriction are severed.
#guard nonCompLicence.severedCount = 3
#guard !{ nonCompLicence with restrictions := [.passiveSales false] }.exempt
-- Art. 4(3): becoming competitors later keeps the non-competitor list (but Art. 3 now applies
-- the 20 % combined threshold to the current relationship).
#guard { nonCompLicence with competitorsNow := true, combinedShares := [[1900]] }.exempt
#guard !{ nonCompLicence with
    competitorsNow := true, combinedShares := [[1900]], materiallyAmended := true }.exempt
-- A three-party pool is outside the TTBER.
#guard !{ nonCompLicence with parties := 3 }.exempt
-- Art. 10: an agreement meeting only 316/2014 is covered until 30 April 2027.
#guard { nonCompLicence with individualShares := [[3050], [1000]] }.exemptOn ⟨2027, 4, 30⟩ true true
#guard !{ nonCompLicence with individualShares := [[3050], [1000]] }.exemptOn ⟨2027, 5, 1⟩ true true
#guard !{ nonCompLicence with parties := 3 }.exemptOn ⟨2027, 4, 30⟩ true true

/-! ## R&D BER -/

open RnD in
/-- Joint R&D between competitors (24 % at conclusion), joint exploitation with joint
    production, results first marketed on 1 March 2027. -/
def jointRnd : Agreement :=
  { effectiveFrom := ⟨2025, 1, 1⟩, competitors := true, shareAtConclusion := 2400,
    access := ⟨true, true, true, true⟩, jointExploitation := true,
    exploitation := { jointProduction := true },
    rndEnd := ⟨2026, 12, 31⟩, firstMarketing := some ⟨2027, 3, 1⟩,
    restrictions := [.productionTargets, .nonCompeteDuringExploitation, .activeSales true],
    obligations := [.terminationOnChallenge] }

#guard jointRnd.exemptOn ⟨2026, 12, 10⟩
#guard jointRnd.exemptOn ⟨2034, 2, 28⟩
-- The working-day anniversary is protected in full; the post-period test starts on 2 March.
#guard { jointRnd with postPeriodShares := [2600] }.exemptOn ⟨2034, 3, 1⟩
#guard !{ jointRnd with postPeriodShares := [2600] }.exemptOn ⟨2034, 3, 2⟩
#guard { jointRnd with postPeriodShares := [2400] }.exemptOn ⟨2034, 3, 2⟩
#guard { jointRnd with postPeriodShares := [2400, 2700, 2800] }.exemptOn ⟨2034, 3, 2⟩
-- A later excess cannot defeat the exemption in the first assessment year.
#guard { jointRnd with postPeriodShares := [2400, 2700, 2800, 2800] }.exemptOn ⟨2034, 3, 2⟩
-- The R&D BER itself expires on 30 June 2035.
#guard !{ jointRnd with postPeriodShares := [2400] }.exemptOn ⟨2035, 7, 1⟩
-- Above 25 % at conclusion.
#guard !{ jointRnd with shareAtConclusion := 2600 }.exemptOn ⟨2026, 12, 10⟩
-- Non-competitors: any share during the R&D.
#guard { jointRnd with competitors := false, shareAtConclusion := 6000 }.exemptOn ⟨2026, 12, 10⟩
-- Sales targets need joint distribution by a joint entity; price fixing too.
#guard !{ jointRnd with restrictions := [.salesTargets] }.exemptOn ⟨2026, 12, 10⟩
#guard !{ jointRnd with restrictions := [.priceFixing true] }.exemptOn ⟨2026, 12, 10⟩
#guard { jointRnd with
    exploitation := { jointDistributionByJointEntity := true }, restrictions := [.priceFixing true]
  }.exemptOn ⟨2026, 12, 10⟩
-- Art. 3: access must be granted as soon as results are available.
#guard !{ jointRnd with access := ⟨true, true, false, true⟩ }.exemptOn ⟨2026, 12, 10⟩
#guard RnD.Obligation.noChallenge.excluded && !RnD.Obligation.terminationOnChallenge.excluded
#guard RnD.transitional true ⟨2025, 6, 30⟩ && !RnD.transitional true ⟨2025, 7, 1⟩

/-! ## Specialisation BER -/

open Specialisation in
/-- Joint production between two producers (combined 15 %) with capacity agreed and joint
    distribution at agreed prices to immediate customers. -/
def jointProd : Agreement :=
  { kind := .jointProduction, jointDistribution := true, shares := [[1400, 1500]],
    restrictions := [.capacityVolumes, .priceFixing true, .salesTargets] }

#guard jointProd.exemptOn ⟨2026, 12, 10⟩
#guard !{ jointProd with restrictions := [.marketAllocation] }.exemptOn ⟨2026, 12, 10⟩
#guard !{ jointProd with jointDistribution := false }.exemptOn ⟨2026, 12, 10⟩
-- Capacity setting is excepted only in joint production; agreed amounts only in unilateral or
-- reciprocal specialisation.
#guard !{ jointProd with kind := .unilateral, restrictions := [.capacityVolumes] }.exemptOn ⟨2026, 12, 10⟩
#guard { jointProd with kind := .reciprocal, restrictions := [.agreedAmount] }.exemptOn ⟨2026, 12, 10⟩
-- Captive use: 22 % downstream for three years.
#guard !{ jointProd with captive := true, downstreamShares := [[1900, 2200, 2200, 2200]] }.exemptOn
  ⟨2026, 12, 10⟩
#guard { jointProd with captive := true, downstreamShares := [[1900, 2200]] }.exemptOn ⟨2026, 12, 10⟩

/-! ## Expired: IBER and CBER -/

/-- A co-insurance pool assessed in 2015. -/
def pool : Insurance.Pool :=
  { coReinsurance := false, newRisks := false, established := ⟨2005, 1, 1⟩,
    shares := [1800, 2200], conditions := true }

#guard pool.exemptOn ⟨2015, 6, 1⟩
#guard !pool.exemptOn ⟨2017, 4, 1⟩
#guard { pool with shares := [1800, 2200, 2400] }.exemptOn ⟨2015, 6, 1⟩
-- Above 25 %: one year only after 25 % was first exceeded, two years in total.
#guard { pool with shares := [1800, 2600] }.exemptOn ⟨2015, 6, 1⟩
#guard !{ pool with shares := [1800, 2600, 2600] }.exemptOn ⟨2015, 6, 1⟩
-- Co-reinsurance at 27 %.
#guard { pool with coReinsurance := true, shares := [2400, 2700] }.exemptOn ⟨2015, 6, 1⟩
-- New risks: three years from establishment regardless of share.
#guard { pool with newRisks := true, established := ⟨2014, 1, 1⟩, shares := [9000] }.exemptOn
  ⟨2016, 12, 31⟩

/-- A liner consortium assessed in 2023. -/
def consortium : Consortia.Consortium :=
  { shares := [2800, 3200, 3250], noticeMonths := 6, initialMonths := 24,
    restrictions := [.capacityAdjustment] }

#guard consortium.exemptOn ⟨2023, 3, 1⟩
#guard !consortium.exemptOn ⟨2024, 4, 26⟩
-- Third consecutive year above 30 %: six months after the end of that year.
#guard { consortium with shares := [2800, 3200, 3250, 3100] }.exemptOn ⟨2023, 6, 30⟩
#guard !{ consortium with shares := [2800, 3200, 3250, 3100] }.exemptOn ⟨2023, 7, 1⟩
#guard { consortium with shares := [2800, 3200, 3250, 3100], nonMemberWithdrawal := true }.exemptOn
  ⟨2023, 7, 1⟩
-- Above 33 %: also a breach.
#guard !{ consortium with shares := [2800, 3400, 2900] }.exemptOn ⟨2023, 3, 1⟩
#guard !{ consortium with restrictions := [.priceFixing] }.exemptOn ⟨2023, 3, 1⟩
#guard !{ consortium with noticeMonths := 7 }.exemptOn ⟨2023, 3, 1⟩
#guard { consortium with integrated := true, noticeMonths := 12, initialMonths := 36 }.exemptOn
  ⟨2023, 3, 1⟩

/-! ## Part IV. Enabling acts: Arts. 2(2), 3, 4, 7 and 8 -/

#guard !amendmentLawful .reg19_65 true false && amendmentLawful .reg246_2009 true false
#guard retroactivityAllowed .reg2821_71 { reg17RetroDecisionWouldApply := true, existedAtEntryIntoForce := false, compliesWithBER := false }
#guard !retroactivityAllowed .reg246_2009 { reg17RetroDecisionWouldApply := true, existedAtEntryIntoForce := true, compliesWithBER := false }
-- An agreement of 1960, notified in January 1963 and modified within three months: relief under
-- 19/65; the same modified in month 5 still qualifies under 2821/71 (six months).
def old1960 : TransitionalCase := { occasion := .original1962, createdOn := ⟨1960, 5, 1⟩, notificationRequired := true, notifiedOn := some ⟨1963, 1, 15⟩, modifiedWithinMonths := some 3, modificationNotified := true }
#guard transitionalRelief .reg19_65 old1960
#guard !transitionalRelief .reg19_65 { old1960 with modifiedWithinMonths := some 5 }
#guard transitionalRelief .reg2821_71 { old1960 with modifiedWithinMonths := some 5 }
#guard !transitionalRelief .reg19_65 { old1960 with notifiedOn := some ⟨1963, 2, 1⟩ }
-- 1995 accession under 246/2009: no relief if already under Art. 53(1) EEA.
def nordic : TransitionalCase := { occasion := .accession1995, createdOn := ⟨1994, 6, 1⟩ }
#guard transitionalRelief .reg246_2009 nordic
#guard !transitionalRelief .reg246_2009 { nordic with underEEA53 := true }
#guard !transitionalRelief .reg246_2009 old1960
#guard !reliefInvocable .reg1534_91 true false
#guard reg1534_91ReportDue ⟨1993, 4, 1⟩ == ⟨1999, 4, 1⟩
#guard readReference "479/92" == "246/2009"
#guard reg246_2009InForce == ⟨2009, 4, 14⟩

end EuLaw.Competition.BlockExemptionsTests
