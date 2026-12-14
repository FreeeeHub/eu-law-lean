import EuLawLean.Customs.GreenLine

/-! Tests for Regulation (EC) No 866/2004 on the Green Line regime in Cyprus. -/

namespace EuLaw.Customs.GreenLine

open EuLaw.Time

-- Arts. 1 to 3: the line and checks.
#guard lineUses.length == 2
#guard checked "person" == true
#guard surveyed "segment" == true

-- Arts. 4, 4a and 5a: goods.
#guard goodsAdmitted true true == true
#guard goodsAdmitted false true == false
#guard temporaryAllowed true == false
#guard temporaryAllowed false == true
#guard returningGoods true == true

-- Arts. 6 and 7: allowances and taxation.
#guard allowanceWithin 100 100 == true
#guard allowanceWithin 101 100 == false
#guard serviceTaxed true == true

-- Arts. 8 to 10: implementation, Annexes and policy.
#guard compliant "Republic of Cyprus" == true
#guard annexAmended true true == true
#guard annexAmended true false == false
#guard effective true false == true
#guard effective true true == false
#guard effective false false == false

-- Arts. 11 and 12: review and entry into force.
#guard annualReport 2026 == true
#guard firstReportMaxYears == 1

end EuLaw.Customs.GreenLine
