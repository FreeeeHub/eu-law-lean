import EuLawLean.Agriculture.OrganicImports

/-! Tests for Commission Regulation (EC) No 1235/2008 on organic imports, consolidated
18 March 2021. -/

namespace EuLaw.Agriculture.OrganicImports

open EuLaw.Time

-- Art. 6: documentary evidence on every route.
#guard documentaryEvidenceRequired .compliantProducts == true
#guard documentaryEvidenceRequired .equivalentThirdCountry == true
#guard documentaryEvidenceRequired .recognisedControlBody == true
#guard documentaryEvidenceRequired .complianceControlBody == true
#guard issuerRecognised true == true
#guard issuerRecognised false == false

-- Art. 13: release for free circulation.
#guard mayRelease ⟨true, true, true⟩ == true
#guard mayRelease ⟨false, true, true⟩ == false
#guard mayRelease ⟨true, false, true⟩ == false
#guard mayRelease ⟨true, true, false⟩ == false

-- Art. 15: non-compliant products.
#guard mayReleaseNonCompliant true == true
#guard mayReleaseNonCompliant false == false

-- Art. 21: dates.
#guard published == (⟨2008, 12, 12⟩ : Date)
#guard entryIntoForce == (⟨2008, 12, 19⟩ : Date)
#guard applicationDate == (⟨2009, 1, 1⟩ : Date)

end EuLaw.Agriculture.OrganicImports
