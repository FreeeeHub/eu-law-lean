import EuLawLean.Statistics.CensusSynchronisation

/-! Tests for Directive 87/287/EEC on the synchronisation of the 1991 censuses. -/

namespace EuLaw.Statistics.CensusSynchronisation

open EuLaw.Time

-- Art. 1: windows.
#guard windowValid generalWindow == true
#guard windowValid frenchWindow == true
#guard windowValid italianWindow == true
#guard within generalWindow ⟨1991, 3, 1⟩ == true
#guard within generalWindow ⟨1991, 6, 1⟩ == false
#guard within frenchWindow ⟨1990, 2, 15⟩ == true
#guard generalWindow.stop.toDays - generalWindow.start.toDays == 91

-- Art. 2: tables.
#guard tableUnits.length == 3
#guard levels.length == 2

-- Art. 3: alternative methods.
#guard alternativeAllowed true == false
#guard alternativeAllowed false == true
#guard comparable true == true

end EuLaw.Statistics.CensusSynchronisation
