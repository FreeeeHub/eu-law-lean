import EuLawLean.Health.OrphanMedicinalProducts

/-! Tests for Commission Regulation (EC) No 847/2000, consolidated 19 June 2018. -/

namespace EuLaw.Health.OrphanMedicinalProducts

open EuLaw.Time

-- Art. 2(1): prevalence.
#guard meetsPrevalence 50 100000 == true
#guard meetsPrevalence 51 100000 == false
#guard meetsPrevalence 500 1000000 == true
#guard meetsPrevalence 0 100000 == true

-- Art. 2(3) and 3(2): significant benefit.
#guard designationCondition false false == false
#guard designationCondition true false == true
#guard designationCondition false true == true
#guard significantBenefit true false == true
#guard significantBenefit false true == true
#guard significantBenefit false false == false

-- Art. 2(4): when an application may be made.
#guard mayApply true false == true
#guard mayApply false true == true
#guard mayApply false false == false

-- Art. 3(3)(b) and (c): similarity.
#guard similarMedicinalProduct true true == true
#guard similarMedicinalProduct true false == false
#guard similarMedicinalProduct false true == false
#guard similarActiveSubstance true false false == true
#guard similarActiveSubstance false true true == true
#guard similarActiveSubstance false true false == false

-- Art. 3(3)(d): clinical superiority.
#guard clinicallySuperior true false false false == true
#guard clinicallySuperior false true false false == true
#guard clinicallySuperior false false true true == true
#guard clinicallySuperior false false true false == false
#guard clinicallySuperior false false false false == false

end EuLaw.Health.OrphanMedicinalProducts
