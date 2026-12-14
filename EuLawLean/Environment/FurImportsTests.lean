import EuLawLean.Environment.FurImports

/-! Tests for Regulation (EEC) No 3254/91 on leghold traps and fur imports. -/

namespace EuLaw.Environment.FurImports

open EuLaw.Time

-- Arts. 1 and 2: definition and date of the prohibition of use.
#guard isLegholdTrap true == true
#guard isLegholdTrap false == false
#guard mayUse ⟨1994, 12, 31⟩ == true
#guard mayUse ⟨1995, 1, 1⟩ == false

-- Arts. 3 and 4: import conditions.
#guard countryQualifies true false == true
#guard countryQualifies false true == true
#guard countryQualifies false false == false
#guard importAllowed true false == true
#guard importAllowed false true == true
#guard importAllowed false false == false
#guard suspensionYears == 1
#guard suspensionGranted true == true
#guard originCertified true == true
#guard originCertified false == false

-- Annex I.
#guard annexISpecies.length == 13
#guard annexISpecies.contains "Canis lupus" == true
#guard incorporatesListedSpecies true == true

-- Arts. 5 and 6: committee and entry into force.
#guard committeeArticle == 19
#guard voteCount 60 3 == 60
#guard councilMonths == 3
#guard commissionAdopts true == false
#guard commissionAdopts false == true
#guard entryOn ⟨1991, 11, 9⟩ == ⟨1991, 11, 9⟩

end EuLaw.Environment.FurImports
