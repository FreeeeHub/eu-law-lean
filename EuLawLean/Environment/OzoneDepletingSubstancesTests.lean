import EuLawLean.Environment.OzoneDepletingSubstances

/-! Tests for Regulation (EU) 2024/590 on substances that deplete the ozone layer. -/

namespace EuLaw.Environment.OzoneDepletingSubstances

open EuLaw.Time

-- Arts. 2 to 5: scope and prohibitions.
#guard covered .annexI == true
#guard covered .annexII == true
#guard isFeedstock true true == true
#guard isFeedstock false true == false
#guard basicUseAllowed == false
#guard basicTradeAllowed == false
#guard productAllowed == false

-- Arts. 6 to 12: derogations and the 1997 date.
#guard derogationAllowed .feedstock == true
#guard derogationAllowed .criticalHalons == true
#guard mayUseProcessAgent ⟨1997, 9, 1⟩ == true
#guard mayUseProcessAgent ⟨1997, 9, 2⟩ == false
#guard decommissionAtEnd true == true

-- Arts. 13 to 19: trade and licensing.
#guard tradeAllowed .feedstock == true
#guard nonRefillableAllowed false == false
#guard mayApplyForLicence true == true
#guard licenceTimeLimited == true
#guard isImporter true == true
#guard nonPartyTradeAllowed == false

-- Arts. 20, 21, 23 and 24: recovery, release and reporting.
#guard recoveryRequired ⟨2024, 12, 31⟩ == false
#guard recoveryRequired ⟨2025, 1, 1⟩ == true
#guard releaseAllowed true == true
#guard memberStateReportFirst == ⟨2024, 6, 30⟩
#guard undertakingReportFirst == ⟨2025, 3, 31⟩
#guard mayReport true == true

-- Arts. 26 to 29: checks, penalties, committee and delegation.
#guard checkWithoutWarning false == true
#guard checkWithoutWarning true == false
#guard validPenalty ⟨true, true, true⟩ == true
#guard validPenalty ⟨false, true, true⟩ == false
#guard penaltyNotificationLimit == ⟨2026, 1, 1⟩
#guard examinationArticle == 5
#guard delegationFrom == ⟨2024, 3, 11⟩
#guard licensingDelegationFrom == ⟨2025, 3, 3⟩
#guard objectionMonths false == 2
#guard objectionMonths true == 4

-- Arts. 30 to 32: review, repeal and entry into force.
#guard reviewLimit == ⟨2030, 1, 1⟩
#guard transitionalEnd == ⟨2025, 3, 2⟩
#guard licensingApplies == ⟨2025, 3, 3⟩
#guard entryDate ⟨2024, 2, 20⟩ == ⟨2024, 3, 11⟩

end EuLaw.Environment.OzoneDepletingSubstances
