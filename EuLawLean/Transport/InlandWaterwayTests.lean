import EuLawLean.Transport.InlandWaterway

/-! Tests for Regulation (EC) No 1356/96 on inland waterway transport between Member States. -/

namespace EuLaw.Transport.InlandWaterway

open EuLaw.Time

-- Art. 1: scope covers transport between Member States and transit.
#guard inScope true true false == true
#guard inScope true false true == true
#guard inScope false true true == false

-- Art. 2: the four conditions.
def operator : Operator := ⟨true, true, true, true⟩

#guard accessAllowed operator == true
#guard accessAllowed { operator with established := false } == false
#guard accessAllowed { operator with entitled := false } == false
#guard accessAllowed { operator with vesselRegisteredOrFleet := false } == false
#guard accessAllowed { operator with meets3921 := false } == false
#guard accessIgnoresNationality "FR" operator == accessIgnoresNationality "CH" operator

-- Art. 3: Convention rights preserved.
#guard conventionRightsPreserved true == true
#guard conventionRightsPreserved false == false

-- Art. 4: publication on 13 July 1996, entry into force on 2 August 1996.
#guard published == (⟨1996, 7, 13⟩ : Date)
#guard entryIntoForce == (⟨1996, 8, 2⟩ : Date)
#guard directlyApplicable "France" == true

end EuLaw.Transport.InlandWaterway
