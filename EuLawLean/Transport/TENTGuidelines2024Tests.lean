import EuLawLean.Transport.TENTGuidelines2024

/-! Tests for Regulation (EU) 2024/1679 on the TEN-T guidelines. -/

namespace EuLaw.Transport.TENTGuidelines2024

open EuLaw.Time

-- Network layers and corridors.
#guard networkLayers.length == 3
#guard within .core == true
#guard corridorCount == 9
#guard corridorLayerValid .core == true
#guard corridorLayerValid .comprehensive == false
#guard thirdCountryCooperation "CH" == true

-- Rail requirements.
#guard standardGaugeMm == 1435
#guard gaugeCompliant 1435 == true
#guard gaugeCompliant 1668 == false
#guard ertmsEquipped true == true
#guard byDeadline ⟨2030, 12, 31⟩ == true
#guard byDeadline ⟨2031, 1, 1⟩ == false
#guard railComponents.length == 3
#guard comprehensiveRequired "x" == true
#guard coreRequired "x" == true
#guard additionalRailPriority "x" == true

-- Governance and final provisions.
#guard examinationArticle == 5
#guard reviewLimit == ⟨2033, 12, 31⟩
#guard exemption "x" == true
#guard repealDate == ⟨2024, 7, 18⟩
#guard entryDate ⟨2024, 6, 28⟩ == repealDate

end EuLaw.Transport.TENTGuidelines2024
