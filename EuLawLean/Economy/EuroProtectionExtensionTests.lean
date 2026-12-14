import EuLawLean.Economy.EuroProtectionExtension

/-! Tests for Regulation (EC) No 1339/2001 extending euro protection to non-euro Member
States, consolidated 11 February 2009. -/

namespace EuLaw.Economy.EuroProtectionExtension

open EuLaw.Time

-- Art. 1: extension to non-euro Member States, Arts. 1 to 11 of Regulation 1338/2001.
#guard extended true == false
#guard extended false == true
#guard extendedArticle 1 == true
#guard extendedArticle 11 == true
#guard extendedArticle 12 == false
#guard extendedArticle 0 == false

-- Art. 2: publication, entry into force and application.
#guard published == (⟨2001, 7, 4⟩ : Date)
#guard entryIntoForce == published
#guard applicationDate == (⟨2002, 1, 1⟩ : Date)
#guard applies ⟨2002, 1, 1⟩ false == true
#guard applies ⟨2026, 1, 1⟩ false == true
#guard applies ⟨2001, 12, 31⟩ false == false
#guard applies ⟨2001, 12, 31⟩ true == true

end EuLaw.Economy.EuroProtectionExtension
