import EuLawLean.Transport.WaterwayCarrierAccess

/-! Tests for Directive 87/540/EEC on access to the occupation of carrier of goods by
    waterway. -/

namespace EuLaw.Transport.WaterwayCarrierAccess

open EuLaw.Time

-- Art. 1: the occupation does not depend on regularity.
#guard isOccupation true true == isOccupation true false

-- Art. 2: the 200-tonne threshold, the lower limit and ferries.
#guard vesselInScope 200 == false
#guard vesselInScope 201 == true
#guard vesselInScopeWith 200 201 == true
#guard vesselInScopeWith 100 150 == true
#guard vesselInScopeWith 100 50 == false
#guard inScopeOfDirective false 300 == true
#guard inScopeOfDirective true 300 == false

-- Art. 3: competence, acquisition routes, the certificate and the exemption.
#guard admissible ⟨.naturalPerson, false, true⟩ == true
#guard admissible ⟨.naturalPerson, true, false⟩ == true
#guard admissible ⟨.undertaking, true, false⟩ == false
#guard admissible ⟨.undertaking, false, true⟩ == true
#guard acquisitionSuffices .courses == true
#guard acquisitionSuffices .experience == true
#guard acquisitionSuffices .combination == true
#guard diplomaExempts true == true
#guard diplomaExempts false == false
#guard certificateIssued true == true
#guard certificateIssued false == false
#guard exemptedFromDirective true == true
#guard experienceGivesCertificate true == false
#guard experienceGivesCertificate false == true

-- Art. 4: provisional operation and permanent authorisation.
#guard provisionalMonths == 12
#guard extensionMonths == 6
#guard maximumProvisionalMonths == 18
#guard provisionalDeadline [] ⟨2026, 1, 5⟩ == (⟨2027, 1, 5⟩ : Date).toDays
#guard mayExtend true == true
#guard mayExtend false == false
#guard permanentAuthorisation 2 == false
#guard permanentAuthorisation 3 == true
#guard permanentAuthorisation 10 == true

-- Art. 5: acquired rights before 1 July 1990.
#guard exemptFromConditions true ⟨1990, 6, 30⟩ == true
#guard exemptFromConditions true ⟨1990, 7, 1⟩ == false
#guard exemptFromConditions false ⟨1980, 1, 1⟩ == false

-- Art. 6: decisions.
#guard reasonedDecision true == true
#guard mustWithdraw true == false
#guard mustWithdraw false == true
#guard withdrawalNeedsTime true == true
#guard mayDefendInterests true == mayDefendInterests false

-- Art. 7: mutual recognition.
#guard certificateRecognised true == true
#guard certificateRecognised false == false
#guard hostMayRequireFurtherProof true == false

-- Art. 8: evidence and its three-month validity.
#guard primaryEvidence .judicialRecord == true
#guard primaryEvidence .authorityCertificate == true
#guard primaryEvidence .declarationOnOath == false
#guard declarationAdmissible true == false
#guard declarationAdmissible false == true
#guard documentValid 3 == true
#guard documentValid 4 == false
#guard declarationValid 4 == false

-- Art. 9: financial standing.
#guard bankCertificateAccepted true == bankCertificateAccepted false
#guard financialEvidenceSufficient true false == true
#guard financialEvidenceSufficient false true == true
#guard financialEvidenceSufficient false false == false

-- Art. 10: employed persons.
#guard employedPersonsCovered true == employedPersonsCovered false

-- Art. 11: transposition and verification dates.
#guard transpositionLimit.toDays < verificationLimit.toDays
#guard forwardTexts true == true

-- Art. 12: addressees.
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Transport.WaterwayCarrierAccess
