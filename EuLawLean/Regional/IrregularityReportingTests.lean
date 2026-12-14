import EuLawLean.Regional.IrregularityReporting

/-! Tests for Implementing Regulation (EU) 2015/1974 on the reporting of irregularities. -/

namespace EuLaw.Regional.IrregularityReporting

open EuLaw.Time

-- Arts. 1 and 2: quarters and deadlines.
#guard quarterMonths * quartersPerYear == 12
#guard reportDelayMonths == 2
#guard followUpSent true == true
#guard immediateReport true == true
#guard indicateOthers ["FR", "DE"] == true

-- Art. 3: the IMS channel.
#guard viaIMS "IMS" == true
#guard viaIMS "paper" == false

-- Art. 4: euro and conversion.
#guard inEuro "EUR" == true
#guard inEuro "DEM" == false
#guard monthlyRate false 10 12 == 12
#guard monthlyRate true 10 12 == 10

-- Art. 5: entry into force.
#guard (entryDate ⟨2015, 11, 10⟩).toDays == (⟨2015, 11, 10⟩ : Date).toDays + 1

end EuLaw.Regional.IrregularityReporting
