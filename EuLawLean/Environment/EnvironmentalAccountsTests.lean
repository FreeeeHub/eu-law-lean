import EuLawLean.Environment.EnvironmentalAccounts

/-! Tests for Regulation (EU) No 691/2011 on European environmental economic accounts. -/

namespace EuLaw.Environment.EnvironmentalAccounts

open EuLaw.Time

-- Art. 3: modules and Annex contents.
#guard modules.length == 9
#guard modules.contains .ecosystem == true
#guard annexItems == 6

-- Art. 3(3)(c): amendment limits.
#guard mayAmend 4 3 == true
#guard mayAmend 5 10 == false
#guard mayAmend 4 2 == false

-- Arts. 6 and 7: transmission and quality.
#guard withinDeadline 9 9 == true
#guard withinDeadline 9 10 == false
#guard transmitsConfidential true == true
#guard qualityRequestMonths == 1

-- Art. 8: derogations.
#guard derogationValid 2 == true
#guard derogationValid 3 == false
#guard derogationRequestLimit == ⟨2026, 12, 27⟩
#guard requestMonths == 3

-- Art. 9 and 9a: delegation and publications.
#guard delegationStart == ⟨2011, 8, 11⟩
#guard delegationYears == 5
#guard reportMonthsBeforeEnd == 9
#guard oppositionMonthsBeforeEnd == 3
#guard objectionMonths false == 2
#guard objectionMonths true == 4
#guard firstPublication == ⟨2024, 12, 31⟩
#guard publicationYear 1 == 2026

-- Arts. 11 and 12: committee and entry into force.
#guard committeeProcedureArticle == 5
#guard (entryDate ⟨2011, 7, 22⟩).toDays == (⟨2011, 7, 22⟩ : Date).toDays + 20

end EuLaw.Environment.EnvironmentalAccounts
