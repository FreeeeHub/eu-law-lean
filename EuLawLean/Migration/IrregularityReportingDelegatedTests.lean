import EuLawLean.Migration.IrregularityReportingDelegated

/-! Tests for Commission Delegated Regulation (EU) 2015/1973. -/

namespace EuLaw.Migration.IrregularityReportingDelegated

open EuLaw.Time

-- Art. 3: threshold and finding.
#guard reportingThreshold == 10000
#guard mustReport 10000 true == false
#guard mustReport 10001 true == true
#guard mustReport 20000 false == false

-- Art. 3(2): sixteen data items.
#guard dataItems.length == 16
#guard dataItems.contains .suspectedFraud == true
#guard dataItems.contains .suspensionOrRecovery == true

-- Art. 3(3): three derogation grounds, with the fraud exception.
#guard derogationGrounds.length == 3
#guard reportable true (some .bankruptcy) false == false
#guard reportable true (some .voluntaryDisclosure) true == true
#guard reportable true none false == true
#guard mayCommunicate true false == false
#guard mayCommunicate true true == true
#guard mayCommunicate false false == true

-- Art. 4: follow-up.
#guard followUpNeeded true == true
#guard followUpNeeded false == false
#guard FollowUpOutcome.penaltyImposed ⟨true, true, false⟩ == true
#guard FollowUpOutcome.penaltyImposed ⟨false, false, false⟩ == false

-- Art. 6: entry into force.
#guard published == (⟨2015, 11, 10⟩ : Date)
#guard entryIntoForce == (⟨2015, 11, 11⟩ : Date)

end EuLaw.Migration.IrregularityReportingDelegated
