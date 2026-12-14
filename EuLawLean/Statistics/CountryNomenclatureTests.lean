import EuLawLean.Statistics.CountryNomenclature

/-! Tests for Commission Regulation (EC) No 750/2005 on the country nomenclature. -/

namespace EuLaw.Statistics.CountryNomenclature

open EuLaw.Time

-- Art. 1: the nomenclature entries.
#guard sample.length == 6
#guard noDuplicateAlpha sample == true
#guard noDuplicateNumeric sample == true
#guard lookup "DE" sample == some ⟨"DE", "004", "Germany"⟩
#guard lookup "CH" sample == some ⟨"CH", "039", "Switzerland"⟩
#guard lookup "XX" sample == none

-- Art. 2: numeric codes and dates.
#guard numericCodeAllowed false == true
#guard numericCodeAllowed true == false
#guard published == (⟨2005, 5, 19⟩ : Date)
#guard validFrom == (⟨2005, 6, 1⟩ : Date)
#guard entryIntoForce == validFrom

end EuLaw.Statistics.CountryNomenclature
