import EuLawLean.Tax.ExciseCertificates

/-! Tests for Implementing Regulation (EU) 2021/2266 on excise certificates. -/

namespace EuLaw.Tax.ExciseCertificates

open EuLaw.Time

-- Arts. 1, 2 and 5: categories and box 17v.
#guard categories.length == 5
#guard categories.contains .distillery == true
#guard box17v true .distillery == "certified independent small distillery"
#guard box17v false .distillery == "independent small distillery"
#guard box17v true .brewery == "certified independent small brewery"

-- Art. 5(2): identification numbers.
#guard vatIndicated true == false
#guard vatIndicated false == true

-- Art. 5(3): production units.
#guard productionUnit true == "hectolitres of pure alcohol"
#guard productionUnit false == "hectolitres"

-- Art. 4: self-certification.
#guard selfCertification true true == true
#guard selfCertification false true == false

end EuLaw.Tax.ExciseCertificates
