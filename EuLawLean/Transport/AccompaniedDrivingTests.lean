import EuLawLean.Transport.AccompaniedDriving

namespace EuLaw.Transport.AccompaniedDrivingTests

open EuLaw.Time
open EuLaw.Transport.AccompaniedDriving

def car : Application := ⟨.B, ⟨2011,11,26⟩, true, true, false, false, false⟩
def instructor : Companion :=
  ⟨⟨2004,11,26⟩, ⟨2023,11,25⟩, true, true, true, true, false, false, true, true⟩

-- Art. 17: mandatory category B at 17 from November 2028. The category B scheme travels
-- across the Union, including to a state without an optional heavy-vehicle scheme.
#guard !mayIssueUnder18 ⟨2028,11,25⟩ {car with birth := ⟨2010,12,20⟩}
#guard !mayIssueUnder18 ⟨2028,11,26⟩ {car with birth := ⟨2011,11,27⟩}
#guard accompaniedDriveOK ⟨2028,11,26⟩ ⟨2028,11,26⟩ car true false false instructor
#guard !accompaniedDriveOK ⟨2028,11,26⟩ ⟨2029,11,26⟩ car true false false instructor
#guard !mayIssueUnder18 ⟨2028,11,26⟩ {car with nationalAdditionalConditionsMet := false}
-- More than five years of holding the companion's relevant EU category: equality fails.
#guard !accompaniedDriveOK ⟨2028,11,26⟩ ⟨2028,11,26⟩ car true true false
  {instructor with relevantCategoryIssued := ⟨2023,11,26⟩}
#guard !accompaniedDriveOK ⟨2028,11,26⟩ ⟨2028,11,26⟩ car true false false
  {instructor with birth := ⟨2004,11,27⟩}
#guard !accompaniedDriveOK ⟨2028,11,26⟩ ⟨2028,11,26⟩ car true false false
  {instructor with disqualifiedInLicenceIssuingStateWithinLastFiveYears := true}
#guard !accompaniedDriveOK ⟨2028,11,26⟩ ⟨2028,11,26⟩ car true false false
  {instructor with inFrontPassengerSeat := false}
#guard !accompaniedDriveOK ⟨2028,11,26⟩ ⟨2028,11,26⟩ car true true false
  {instructor with additionalIssuerConditionsMet := false}
#guard accompaniedDriveOK ⟨2028,11,26⟩ ⟨2028,11,26⟩ car true false false
  {instructor with additionalIssuerConditionsMet := false}

-- Optional C with full CPC, mutual recognition only between participants. C1E names the
-- CPC under Art. 6(2). CE is outside this accompanied scheme.
def lorry : Application := {car with category := .C, issuerOffersHeavySchemeForCategory := true, holdsArt6_1CPC := true}
#guard accompaniedDriveOK ⟨2028,11,26⟩ ⟨2028,12,1⟩ lorry true false true instructor
#guard !accompaniedDriveOK ⟨2028,11,26⟩ ⟨2028,12,1⟩ lorry true false false instructor
#guard !mayIssueUnder18 ⟨2028,11,26⟩ {lorry with issuerOffersHeavySchemeForCategory := false}
#guard !mayIssueUnder18 ⟨2028,11,26⟩ {lorry with holdsArt6_1CPC := false, holdsArt6_2CPC := true}
#guard mayIssueUnder18 ⟨2028,11,26⟩ {lorry with category := .C1E, holdsArt6_2CPC := true}
#guard !mayIssueUnder18 ⟨2028,11,26⟩ {lorry with category := .CE}

-- Art. 18: two years minimum, new period after AM, balance only after another category.
#guard probationEnd ⟨2029,11,25⟩ .B true .none 24 == none
#guard probationEnd ⟨2029,11,26⟩ .B true .none 23 == none
#guard probationEnd ⟨2030,6,1⟩ .B true .onlyAM 24 == some ⟨2032,6,1⟩
#guard probationEnd ⟨2030,6,1⟩ .B true (.other ⟨2031,2,1⟩) 24 == some ⟨2031,2,1⟩
#guard probationEnd ⟨2030,6,1⟩ .B true (.other ⟨2029,2,1⟩) 24 == none
#guard probationEnd ⟨2030,6,1⟩ .B true (.other ⟨2031,2,1⟩) 24 (some ⟨2032,1,1⟩) == some ⟨2032,1,1⟩
#guard probationEnd ⟨2030,6,1⟩ .AM true (.other ⟨2031,2,1⟩) 24 (some ⟨2032,1,1⟩) == none
#guard !probationRecordOK true true false true false true
#guard !probationRecordOK true false true true false false
#guard probationRecordOK true true true true true true

#guard probationEnd ⟨2030,6,1⟩ .AM true .onlyAM 24 == none
#guard probationEnd ⟨2030,6,1⟩ .B true .onlyAM 24 (some ⟨2033,6,1⟩) == some ⟨2033,6,1⟩
#guard probationEnd ⟨2030,6,1⟩ .B true .onlyAM 24 (some ⟨2031,6,1⟩) == none

def novicePolicy : NovicePolicy :=
  { stricterAlcoholRules := true, stricterAlcoholSanctions := false, implementsAlcoholMeasures := true
    sanctionsMeetAllSafeguards := false, measuresAgainstDrugDriving := true
    measuresOnBeltsAndChildRestraints := true, generalZeroTolerance := false, zeroToleranceAligned := false
    additionalDomesticRoadSafetyRules := false, commissionInformedOfExtraRules := false }

#guard novicePolicy.complies
#guard !({novicePolicy with stricterAlcoholSanctions := true}).complies
#guard !({novicePolicy with additionalDomesticRoadSafetyRules := true}).complies
#guard !({novicePolicy with measuresOnBeltsAndChildRestraints := false}).complies
#guard !({novicePolicy with generalZeroTolerance := true}).complies

end EuLaw.Transport.AccompaniedDrivingTests
