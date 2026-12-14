import EuLawLean.CriminalProcedure.PrumII

/-! Tests for Regulation (EU) 2024/982 (Prüm II). -/

namespace EuLaw.CriminalProcedure.PrumII

open EuLaw.Time

-- Arts. 1 and 4: searched data.
#guard searchableData.length == 5
#guard searchableData.contains .policeRecords == true
#guard biometricData.length == 3
#guard biometricData.contains .facialImage == true

-- Arts. 1 and 4: match and core data.
#guard isMatch true == true
#guard isMatch false == false
#guard exchangeCoreData true == true
#guard exchangeCoreData false == false
#guard candidate true == true
#guard candidate false == false

-- Art. 4: roles.
#guard conductsSearch .requesting == true
#guard conductsSearch .requested == false

-- Art. 2: missing persons and human remains.
#guard missingPersonSearch true false true == true
#guard missingPersonSearch false true true == true
#guard missingPersonSearch false false true == false
#guard missingPersonSearch true true false == false

-- Art. 3: data protection instruments.
#guard protectionInstruments.length == 4
#guard protectionInstruments.contains .dir2016_680 == true

-- Art. 81: entry into force.
#guard published == (⟨2024, 4, 5⟩ : Date)
#guard entryIntoForce == (⟨2024, 4, 25⟩ : Date)

end EuLaw.CriminalProcedure.PrumII
