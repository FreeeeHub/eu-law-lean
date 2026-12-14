import EuLawLean.Migration.FacilitatedTransitDocuments

/-! Tests for Regulation (EC) No 694/2003 on the formats of FTD and FRTD, consolidated
27 December 2023. -/

namespace EuLaw.Migration.FacilitatedTransitDocuments

open EuLaw.Time

-- Art. 1 and Annexes: fields of each document.
#guard ftdFields.length == 20
#guard frtdFields.length == 21
#guard ftdFields.contains Field.facialImage == true
#guard frtdFields.contains Field.facialImage == true
#guard ftdFields.contains Field.entriesAuthorised == true
#guard frtdFields.contains Field.entriesAuthorised == false
#guard ftdFields.contains Field.trainDepartureFirst == false
#guard frtdFields.contains Field.trainDepartureFirst == true
#guard equivalentToLTV true == true
#guard equivalentToLTV false == false

-- Art. 2: specifications and secrecy.
#guard specifications.length == 4
#guard specificationAvailable true false == false
#guard specificationAvailable true true == true
#guard specificationAvailable false false == true

-- Art. 4: committee period.
#guard committeePeriodMonths == 2

-- Art. 5: rights of the holder.
#guard holderMayVerify true == true
#guard holderMayVerify false == false
#guard correctionAllowed true == true
#guard correctionAllowed false == false

-- Arts. 6 and 7: dates.
#guard digitalIssueDeadline [] ⟨2025, 1, 15⟩ == (⟨2026, 1, 15⟩ : Date).toDays
#guard photographDecisionDate == (⟨2005, 12, 31⟩ : Date)
#guard published == (⟨2003, 4, 17⟩ : Date)
#guard entryIntoForce == (⟨2003, 4, 18⟩ : Date)

end EuLaw.Migration.FacilitatedTransitDocuments
