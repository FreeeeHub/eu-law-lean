import EuLawLean.Transport.LicenceValidity

namespace EuLaw.Transport.LicenceValidityTests

open EuLaw.Time
open EuLaw.Transport.LicenceValidity

-- Arts. 29-31: in force in 2026, but the different operative routes have separate dates.
#guard entryIntoForce == ⟨2025,11,25⟩
#guard !Provision.ordinary.applies ⟨2026,12,13⟩
#guard !Provision.alternativeFuelEquivalences.applies ⟨2027,11,25⟩
#guard Provision.alternativeFuelEquivalences.applies ⟨2027,11,26⟩
#guard !Provision.accompanied.applies ⟨2028,11,25⟩
#guard Provision.accompanied.applies ⟨2028,11,26⟩
#guard !Provision.ordinary.applies ⟨2029,11,25⟩
#guard Provision.ordinary.applies ⟨2029,11,26⟩
#guard Predecessor.oldAlternativeFuelRule.repealedOn == ⟨2027,11,26⟩
#guard Predecessor.chipRegulation2012.repealedOn == ⟨2029,11,26⟩
#guard transpositionOK .ordinary ⟨2028,11,20⟩ ⟨2028,11,26⟩ true true true
#guard !transpositionOK .ordinary ⟨2028,11,20⟩ ⟨2028,11,27⟩ true true true

-- Art. 7(1): professional categories, progressive and direct motorcycle access and tricycles.
#guard ordinaryAgeOK .CE 18 0 false false (some .full)
#guard !ordinaryAgeOK .CE 18 0 false false (some .accelerated)
#guard ordinaryAgeOK .DE 21 0 false false (some .accelerated)
#guard !ordinaryAgeOK .DE 23 0 false false none
#guard ordinaryAgeOK .A 20 2 false false none
#guard !ordinaryAgeOK .A 23 1 false true none
#guard !ordinaryAgeOK .A 24 1 false false none
#guard ordinaryAgeOK .A 24 0 false true none
#guard ordinaryAgeOK .A 21 0 true false none
#guard !ordinaryAgeOK .A 20 3 true true none

-- Arts. 6(1)(c)(i), 7(2),(4), 9(4)(c), 10(2): Commission agreement at 15,
-- territorial restriction and an unrenewable expiry right on the 21st birthday.
#guard youthB1AgeAndVehicleOK 15 15 2500 45 true true true true true
#guard !youthB1AgeAndVehicleOK 15 15 2500 45 true true true true false
#guard !youthB1AgeAndVehicleOK 16 16 2500 45 true false true true true
#guard !youthB1AgeAndVehicleOK 20 16 (25001/10) 45 true true true true true
#guard !youthB1AgeAndVehicleOK 21 16 2500 45 true true true true true
#guard nationalCarAgeRecognised .BE 17 true false true
#guard !nationalCarAgeRecognised .B 17 true false false
#guard validityTermOK .limitedB1 ⟨2030,3,14⟩ ⟨2009,3,15⟩ ⟨2030,3,15⟩ false false false {}
#guard !validityTermOK .limitedB1 ⟨2030,3,14⟩ ⟨2009,3,15⟩ ⟨2030,3,16⟩ false false false {}

def van : AlternativeFuelVehicle := ⟨true, true, 4250, false, false, 4250, false, false⟩
-- Art. 9(2)(j),(k): statutory start, qualifying category for two years, vehicle boundaries
-- and different trailer rules. The lower tractor threshold is strict.
#guard fuelEquivalence .B ⟨2025,11,26⟩ ⟨2027,11,26⟩ van
#guard !fuelEquivalence .B ⟨2025,11,27⟩ ⟨2027,11,26⟩ van
#guard !fuelEquivalence .B ⟨2023,1,1⟩ ⟨2027,11,25⟩ van
#guard !fuelEquivalence .B ⟨2025,1,1⟩ ⟨2027,11,26⟩ {van with tractorKg := 3500}
#guard !fuelEquivalence .B ⟨2025,1,1⟩ ⟨2027,11,26⟩ {van with motorCaravan := true}
#guard fuelEquivalence .B ⟨2025,1,1⟩ ⟨2027,11,26⟩
  {van with trailer := true, combinationKg := 5000, bTrailerQualification := true}
#guard !fuelEquivalence .B ⟨2025,1,1⟩ ⟨2027,11,26⟩
  {van with trailer := true, combinationKg := 5001, bTrailerQualification := true}
#guard fuelEquivalence .BE ⟨2025,1,1⟩ ⟨2027,11,26⟩
  {van with trailer := true, combinationKg := 5400, trailerO1orO2 := true}
#guard !fuelEquivalence .BE ⟨2025,1,1⟩ ⟨2027,11,26⟩ van

def senior : Grounds := { residentHere := true, seniorMoreFrequentMeasures := true }
def homeVenue : RenewalVenue := ⟨true, 0, true, false⟩
def selfOnly : FitnessEvidence :=
  { meetsMinimumStandards := true, examinationCoveringAnnex := false,
    requiredAnnexAssessmentsMet := true, selfAssessmentCompleted := true }

-- Art. 10(2),(3), Art. 11: the state using the national-ID option can set ten years,
-- otherwise fifteen. A shorter senior term can first be set on renewal at age 65.
#guard validityYears .B true true == 10
#guard validityYears .B false true == 15
#guard validityYears .B true false == 15
#guard validityYears .D true true == 5
#guard !validityTermOK (.ordinary .B) ⟨2030,6,9⟩ ⟨1965,6,10⟩ ⟨2033,6,9⟩ true true true senior
#guard !validityTermOK (.ordinary .B) ⟨2030,6,10⟩ ⟨1965,6,10⟩ ⟨2033,6,10⟩ false true true senior
#guard renewalOK (.ordinary .B) ⟨2030,6,10⟩ ⟨1965,6,10⟩ ⟨2033,6,10⟩ true true senior homeVenue false .selfAssessment selfOnly
#guard !renewalOK (.ordinary .B) ⟨2030,6,10⟩ ⟨1965,6,10⟩ ⟨2033,6,10⟩ true true
  {senior with residentHere := false} homeVenue false .selfAssessment selfOnly
#guard !renewalOK (.ordinary .C) ⟨2030,6,10⟩ ⟨1965,6,10⟩ ⟨2035,6,10⟩ false false {} homeVenue false .selfAssessment selfOnly
#guard !renewalFitnessOK .B false .selfAssessment {selfOnly with likelyConditionFoundViaAlternatives := true}
#guard renewalFitnessOK .B false .selfAssessment
  {selfOnly with likelyConditionFoundViaAlternatives := true, examinationCoveringAnnex := true}
#guard !renewalFitnessOK .B false .selfAssessment {selfOnly with requiredAnnexAssessmentsMet := false}
#guard !renewalFitnessOK .B false .bothAlternatives selfOnly
#guard renewalFitnessOK .AM false .medical selfOnly
#guard !renewalFitnessOK .AM true .medical selfOnly
#guard !renewalOK .limitedB1 ⟨2030,3,15⟩ ⟨2009,3,15⟩ ⟨2035,3,15⟩ false false {} homeVenue false .selfAssessment selfOnly

-- Arts. 10(3), 20(3): first-issue citizenship alone gives no renewal jurisdiction.
#guard !(RenewalVenue.mk false 5 false false).competent
#guard (RenewalVenue.mk false 6 false false).competent
#guard (RenewalVenue.mk false 0 true true).competent
#guard !(RenewalVenue.mk false 0 false true).competent

def disruption : Extension := ⟨.national true, true, true, false, false, ⟨2030,1,1⟩, ⟨2030,7,1⟩⟩
-- Art. 12: six calendar months per grant, extension again only if the crisis persists.
#guard extensionRecognised disruption ⟨2029,12,1⟩ true true true true
#guard !({disruption with newExpiry := ⟨2030,7,2⟩}).permitted ⟨2029,12,1⟩
#guard !({disruption with furtherGrant := true}).permitted ⟨2029,12,1⟩
#guard ({disruption with furtherGrant := true, crisisPersists := true}).permitted ⟨2029,12,1⟩
#guard !({disruption with basis := .commission 1 true true}).permitted ⟨2029,12,1⟩
#guard !extensionRecognised {disruption with basis := .commission 2 true true}
  ⟨2029,12,1⟩ true true true false
#guard extensionRecognised {disruption with basis := .commission 2 true true}
  ⟨2029,12,1⟩ true false true false

end EuLaw.Transport.LicenceValidityTests
