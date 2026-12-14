import EuLawLean.Environment.ScrapMetalEndOfWaste

/-! Tests for Regulation (EU) No 333/2011 on end-of-waste criteria for scrap metal. -/

namespace EuLaw.Environment.ScrapMetalEndOfWaste

open EuLaw.Time

-- Arts. 1 to 4: kinds and the four conditions.
#guard covered .ironAndSteel == true
#guard covered .aluminium == true
#guard isProducer ⟨true⟩ == true
#guard isProducer ⟨false⟩ == false
#guard ceasesToBeWaste ⟨true, true, true, true⟩ == true
#guard ceasesToBeWaste ⟨true, true, true, false⟩ == false
#guard ceasesToBeWaste ⟨false, true, true, true⟩ == false
#guard ceasesToBeWaste ⟨true, false, true, true⟩ == false
#guard ceasesToBeWaste ⟨true, true, false, true⟩ == false

-- Annexes I and II: the thresholds in basis points.
#guard ironForeignLimitBp == 200
#guard ironAcceptable 200 == true
#guard ironAcceptable 201 == false
#guard aluminiumForeignLimitBp == 500
#guard aluminiumYieldMinimumBp == 9000
#guard aluminiumAcceptable 500 0 == true
#guard aluminiumAcceptable 501 8999 == false
#guard aluminiumAcceptable 501 9000 == true

-- Art. 5: statement of conformity.
#guard transmitted ⟨true⟩ == true
#guard transmitted ⟨false⟩ == false
#guard statementRetentionYears == 1
#guard mayBeElectronic true == mayBeElectronic false

-- Art. 6: quality management.
#guard documentedAspects == 8
#guard documented 7 == false
#guard documented 8 == true
#guard verificationYears == 3
#guard verificationDue 2026 == 2029
#guard importerRequiresVerified true == true
#guard authorityAccess true == true

-- Art. 7: entry into force and application.
#guard (entryDate ⟨2011, 3, 23⟩).toDays == (⟨2011, 3, 23⟩ : Date).toDays + 20
#guard applies ⟨2011, 10, 8⟩ == false
#guard applies ⟨2011, 10, 9⟩ == true

end EuLaw.Environment.ScrapMetalEndOfWaste
