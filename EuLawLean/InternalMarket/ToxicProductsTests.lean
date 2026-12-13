import EuLawLean.InternalMarket.ToxicProducts

/-! Tests for Directive 74/556/EEC on transitional measures for toxic products. -/

namespace EuLaw.InternalMarket.ToxicProducts

open EuLaw.Time

-- Art. 1: paid employees are covered.
#guard coversEmployees true == coversEmployees false

-- Art. 2: the routes for trade in and distribution.
#guard distributionSuffices ⟨5, .independentOrManagerial, false, false⟩ == true
#guard distributionSuffices ⟨4, .independentOrManagerial, false, false⟩ == false
#guard distributionSuffices ⟨2, .independentOrManagerial, true, false⟩ == true
#guard distributionSuffices ⟨3, .independentOrManagerial, false, true⟩ == true
#guard distributionSuffices ⟨3, .nonIndependent, true, false⟩ == true
#guard distributionSuffices ⟨4, .nonIndependent, false, true⟩ == true
#guard distributionSuffices ⟨3, .nonIndependent, false, true⟩ == false

-- Art. 3: the routes for professional use, with the highly toxic exclusion.
#guard professionalUseSuffices false ⟨6, .independentOrManagerial, false, false⟩ == true
#guard professionalUseSuffices true ⟨6, .independentOrManagerial, false, false⟩ == false
#guard professionalUseSuffices true ⟨3, .independentOrManagerial, true, false⟩ == true
#guard professionalUseSuffices false ⟨4, .independentOrManagerial, false, true⟩ == true
#guard professionalUseSuffices true ⟨4, .independentOrManagerial, false, true⟩ == false
#guard professionalUseSuffices false ⟨4, .nonIndependent, true, false⟩ == true
#guard professionalUseSuffices false ⟨5, .nonIndependent, false, true⟩ == true
#guard professionalUseSuffices true ⟨5, .nonIndependent, false, true⟩ == false
#guard routeSuffices false .distribution ⟨5, .independentOrManagerial, false, false⟩ == true
#guard routeSuffices true .professionalUse ⟨6, .independentOrManagerial, false, false⟩ == false

-- Art. 2, last paragraph: packaged products only.
#guard art2Applies true == true
#guard art2Applies false == false

-- Art. 4: proof by attestation.
#guard proofEstablished true == true
#guard proofEstablished false == false

-- Art. 5: limitations at origin and extension.
#guard mayExclude true false false == true
#guard mayExclude false true false == true
#guard mayExclude false false true == true
#guard mayExclude false false false == false

-- Art. 6: applies until coordination.
#guard stillApplies false == true
#guard stillApplies true == false

-- Art. 7: six months from notification.
#guard transpositionMonths == 6
#guard transpositionDeadline [] ⟨2026, 1, 5⟩ == (⟨2026, 7, 6⟩ : Date).toDays

-- Art. 8: addressees.
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.InternalMarket.ToxicProducts
