import EuLawLean.InternalMarket.ToxicProductsEstablishment

/-! Tests for Directive 74/557/EEC on freedom of establishment in the trade in toxic products. -/

namespace EuLaw.InternalMarket.ToxicProductsEstablishment

open EuLaw.Time

-- Art. 1: natural persons and companies are beneficiaries.
#guard isBeneficiary .naturalPerson == true
#guard isBeneficiary .companyOrFirm == true

-- Art. 2: scope by product and trader.
#guard coveredProduct .toxicSubstanceOrPreparation == true
#guard coveredProduct .biologicalPesticide == true
#guard coveredProduct .medicinalProduct == false
#guard coveredTrader .established == true
#guard coveredTrader .itinerant == false
#guard coveredTrader .hawker == false
#guard coveredTrader .pedlar == false
#guard inScope .biologicalPesticide .established == true
#guard inScope .medicinalProduct .established == false
#guard inScope .toxicSubstanceOrPreparation .itinerant == false

-- Art. 2(2): an amendment of the national lists is communicated.
#guard amendmentDuty true == true
#guard amendmentDuty false == false

-- Art. 3: abolition whatever the description.
#guard abolitionApplies "intermediary" == abolitionApplies "trader"

-- Art. 4: named restrictions and equal treatment.
#guard abolished .belgianProfessionalCard == true
#guard abolished .luxembourgLimitedAuthorisation == true
#guard equalTreatment true false == true
#guard equalTreatment true true == false
#guard equalTreatment false false == false

-- Art. 5: posts, membership and the Luxembourg exception.
#guard mayReserveForNationals ⟨true⟩ == true
#guard mayReserveForNationals ⟨false⟩ == false
#guard mayJoin true == mayJoin false
#guard mayVoteInChamberManagement true == false
#guard mayVoteInChamberManagement false == true

-- Art. 6: aids.
#guard mayGrantAid true == false
#guard mayGrantAid false == true

-- Art. 7: evidence, validity, designation and bank certificates.
#guard primaryEvidence .judicialRecord == true
#guard primaryEvidence .authorityCertificate == true
#guard primaryEvidence .declarationOnOath == false
#guard declarationAdmissible true == false
#guard declarationAdmissible false == true
#guard documentValid 0 == true
#guard documentValid 3 == true
#guard documentValid 4 == false
#guard authoritiesDesignated true == true
#guard authoritiesDesignated false == false
#guard bankCertificateAccepted true == bankCertificateAccepted false

-- Art. 8: six months from notification.
#guard transpositionMonths == 6
#guard transpositionDeadline [] ⟨2026, 1, 5⟩ == (⟨2026, 7, 6⟩ : Date).toDays

-- Art. 9: addressees.
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.InternalMarket.ToxicProductsEstablishment
