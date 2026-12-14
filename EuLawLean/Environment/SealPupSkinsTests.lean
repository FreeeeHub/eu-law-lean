import EuLawLean.Environment.SealPupSkins

/-! Tests for Directive 83/129/EEC on imports of seal pup skins. -/

namespace EuLaw.Environment.SealPupSkins

open EuLaw.Time

-- Art. 1 and the Annex: the products.
#guard annexProduct .rawFurskin == true
#guard annexProduct .articleOfFurskin == true

-- Art. 1 and Art. 3: the prohibition.
#guard importProhibited true true false == true
#guard importProhibited true false false == false
#guard importProhibited false true false == false
#guard importProhibited true true true == false

-- Art. 1: measures and information.
#guard measuresSufficient true false == true
#guard measuresSufficient false true == true
#guard measuresSufficient false false == false
#guard mustInform true == true
#guard mustInform false == false

-- Art. 2: application from 1 October 1983.
#guard applies ⟨1983, 9, 30⟩ == false
#guard applies ⟨1983, 10, 1⟩ == true
#guard applies ⟨2026, 1, 1⟩ == true

-- Art. 4: addressees.
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Environment.SealPupSkins
