import EuLawLean.CriminalProcedure.Corruption

/-! Tests for Directive (EU) 2026/1021 on combatting corruption. -/

namespace EuLaw.CriminalProcedure.Corruption

open EuLaw.Time

-- Arts. 3 to 11: the offence list.
#guard offences.length == 9
#guard offences.contains .publicBribery == true
#guard offences.contains .enrichment == true

-- Art. 12(2): the minimum of the maximum penalty, in months.
#guard minimumMaxSentence true .publicBribery == 60
#guard minimumMaxSentence false .publicBribery == 36
#guard minimumMaxSentence true .misappropriation == 48
#guard minimumMaxSentence true .enrichment == 48
#guard minimumMaxSentence true .concealment == 48
#guard minimumMaxSentence true .privateBribery == 36
#guard minimumMaxSentence true .tradingInfluence == 36

-- Art. 12(3): the EUR 10 000 threshold.
#guard deMinimisThreshold == 10000
#guard thresholdMet 10000 0 false == true
#guard thresholdMet 9999 0 false == false
#guard thresholdMet 4000 10000 true == true
#guard thresholdMet 4000 10000 false == false

-- Art. 19: limitation.
#guard minLimitationYears 48 == 8
#guard minLimitationYears 36 == 5
#guard minLimitationYears 35 == 0
#guard minEnforcementYears == 10
#guard minEnforcementYearsShort == 5
#guard minDerogationYears 48 == 5
#guard minDerogationYears 36 == 3

-- Arts. 37 and 39: dates.
#guard transpositionDate == (⟨2028, 6, 1⟩ : Date)
#guard preventionTranspositionDate == (⟨2029, 6, 1⟩ : Date)
#guard published == (⟨2026, 5, 11⟩ : Date)
#guard entryIntoForce == (⟨2026, 5, 31⟩ : Date)

end EuLaw.CriminalProcedure.Corruption
