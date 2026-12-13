import EuLawLean.Food.QuickFrozenInspection
import EuLawLean.Food.QuickFrozenMonitoring

namespace EuLaw.Food.QuickFrozenInspectionTests

open EuLaw.Food.QuickFrozenInspection

def probe : Instrument :=
  { responseSecondsTo90Percent := 180, maxErrorC := 0.5, maxAmbientDriftC := 0.3,
    resolutionC := 0.1, checkedRegularly := true, calibrationCertificateCurrent := true,
    easilyCleanableProbe := true, goodThermalContact := true, electricsProtectedFromCondensation := true }

def doubts : Preliminary := ⟨true, true⟩
def peas : CommunityTest :=
  { selection := .unloading [.doorTop, .topRearCorner, .centre, .frontBottomCorner],
    representativeOfWarmestPoints := true, instrument := probe, product := .cannotBeDrilled,
    placement := .packageCentre true true true, probePreCooledCloseToProduct := true,
    keptInSelectedEnvironment := true, steadyReading := true, measuredProductC := -17 }

-- Art. 1(2): a warmer air reading may prompt investigation; it is not the temperature of
-- the peas. With no remaining reasonable doubt an inspector cannot use the Annex II test.
#guard sampleWithinLimit (-18) ⟨true, false⟩ .centimetres (some peas) none == none
#guard sampleWithinLimit (-18) ⟨false, true⟩ .centimetres (some peas) none == none
#guard sampleWithinLimit (-18) doubts .centimetres none none == none
#guard sampleWithinLimit (-18) doubts .centimetres (some peas) none == some false
#guard sampleWithinLimit (-15) doubts .centimetres (some peas) none == some true
#guard sampleWithinLimit (-17) doubts .centimetres (some peas) none == some true

-- A closed retail cabinet may use a visible thermometer under Regulation 37/2005.
-- An absent logger by itself neither establishes reasonable doubt nor fixes a sample result.
#guard EuLaw.Food.QuickFrozenMonitoring.required ⟨2026, 12, 13⟩ true (.retailDisplay false) ==
  some (.visibleThermometer false)
#guard sampleWithinLimit (-18) ⟨true, false⟩ .centimetres
  (some { peas with selection := .retailDisplay [0,1,2] }) none == none

-- Annex I: in transit every door (or pair) must have top and bottom samples; unloading has
-- four designated samples. Cold-store examples do not impose an exhaustive list.
#guard (Selection.inTransit [(true,true),(true,false)]).followsAnnex true == false
#guard (Selection.inTransit [(true,true),(true,true)]).followsAnnex true
#guard (Selection.unloading [.doorTop,.centre,.frontCentre]).followsAnnex true == false
#guard (Selection.unloading [.doorTop,.centre,.frontCentre,.elsewhere]).followsAnnex true == false
#guard (Selection.coldStore [11,23] true).followsAnnex true
#guard !(Selection.coldStore [11,11] true).followsAnnex true
#guard !(Selection.coldStore [11,23] false).followsAnnex true
#guard !(Selection.retailDisplay [1,1,2]).followsAnnex true
#guard !(Selection.retailDisplay [1,2,3]).followsAnnex false

-- Annex II, points 5 and 6: exact instrument tolerances and the special package-centre route.
#guard probe.followsAnnex
#guard !({ probe with responseSecondsTo90Percent := 180.1 } : Instrument).followsAnnex
#guard !({ probe with maxErrorC := 0.51 } : Instrument).followsAnnex
#guard !({ probe with maxAmbientDriftC := 0.31 } : Instrument).followsAnnex
#guard !({ probe with calibrationCertificateCurrent := false } : Instrument).followsAnnex
#guard ({ peas with placement := .packageCentre true true false } : CommunityTest).result doubts .centimetres == none
#guard ({ peas with steadyReading := false } : CommunityTest).result doubts .centimetres == none
#guard placementOK .millimetres .standardDepthFits (.drilled 2.5 2 true true)
#guard !placementOK .centimetres .standardDepthFits (.drilled 2.5 2 true true)
#guard placementOK .centimetres .standardDepthFits (.drilled 25 2 true true)
#guard !placementOK .millimetres .standardDepthFits (.drilled 25 2 true true)
#guard placementOK .centimetres (.tooSmallForStandardDepth 4) (.drilled 8 2 true true)
#guard !placementOK .centimetres (.tooSmallForStandardDepth 4) (.drilled 7.9 2 true true)
#guard !placementOK .centimetres .cannotBeDrilled (.drilled 25 2 true true)

-- Art. 2: a valid alternative may establish a result. In a conflict the Community product
-- measurement governs, in either direction. A non-qualifying test alone gives no finding.
def other : AlternativeTest := ⟨true, true, -19⟩
#guard sampleWithinLimit (-18) doubts .centimetres none (some other) == some true
#guard sampleWithinLimit (-18) doubts .centimetres (some peas) (some other) == some false
#guard sampleWithinLimit (-18) doubts .centimetres (some { peas with measuredProductC := -19 })
  (some { other with measuredProductC := -17 }) == some true
#guard sampleWithinLimit (-18) doubts .centimetres none
  (some { other with preservesFreeMovement := false }) == none
#guard sampleWithinLimit (-18) doubts .centimetres none
  (some { other with scientificallyValid := false }) == none

-- Arts. 3 and 4: a Member State may accompany publication with a reference; the deadline
-- and the obligation to notify the Commission forthwith apply under either reference route.
#guard transpositionOK ⟨1993, 7, 31⟩ true false true
#guard !transpositionOK ⟨1993, 8, 1⟩ true false true
#guard !transpositionOK ⟨1993, 7, 31⟩ false true false
#guard !transpositionOK ⟨1993, 7, 31⟩ true false false
#guard addressees == ["Member States"]

end EuLaw.Food.QuickFrozenInspectionTests
