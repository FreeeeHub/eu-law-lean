import EuLawLean.Finance.FundMarketing

/-! Tests for Regulation (EU) 2019/1156 on cross-border distribution of collective investment
    undertakings. -/

namespace EuLaw.Finance.FundMarketing

open EuLaw.Time

-- Arts. 2 and 3: scope.
#guard managers.length == 4
#guard managers.contains .ucitsManagementCompany == true
#guard aifIncludes.contains "ELTIF" == true

-- Art. 4: marketing communications.
#guard marketingCompliant true true == true
#guard marketingCompliant true false == false
#guard marketingCompliant false true == false
#guard guidelinesLimit == ⟨2021, 8, 2⟩

-- Arts. 5 to 8: provisions, databases, verification and reports.
#guard publishedNationally true == true
#guard databaseLimit == ⟨2022, 2, 2⟩
#guard amendmentWorkingDays == 10
#guard firstReportLimit == ⟨2021, 3, 31⟩
#guard reportYear 1 == 2023

-- Arts. 9 to 13: fees and databases.
#guard feeProportionate 100 200 == true
#guard feePublicationLimit == ⟨2020, 2, 2⟩
#guard marketingDatabaseLimit == databaseLimit
#guard notificationsPerYear == 4

-- Arts. 14 to 17: powers, pre-marketing and amendments.
#guard hasPowers "ESMA" == true
#guard isPreMarketing true == false
#guard isPreMarketing false == true
#guard priipsAmended == true

-- Arts. 18 and 19: evaluation and application.
#guard evaluationLimit == ⟨2024, 8, 2⟩
#guard applicationDate == ⟨2019, 8, 1⟩
#guard deferredApplication == guidelinesLimit

end EuLaw.Finance.FundMarketing
