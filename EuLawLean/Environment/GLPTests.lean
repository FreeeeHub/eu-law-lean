import EuLawLean.Environment.GLP

/-! Tests for Directive 2004/9/EC on the inspection and verification of good laboratory
    practice. -/

namespace EuLaw.Environment.GLP

open EuLaw.Time

-- Art. 1: scope.
#guard coversTesting true == true
#guard coversInterpretation true == false

-- Art. 2: verification and endorsement.
#guard verified true == true
#guard endorsed true == true
#guard endorsed false == false

-- Art. 3: designated authorities.
#guard authorityDesignated true == true
#guard authorityDesignated false == false

-- Art. 4: reports and confidentiality.
#guard reportLimit 2026 == ⟨2026, 3, 31⟩
#guard reportOnTime 2026 ⟨2026, 3, 31⟩ == true
#guard reportOnTime 2026 ⟨2026, 4, 1⟩ == false
#guard mayReceiveConfidential false false false == false
#guard mayReceiveConfidential true false false == true
#guard confidentialStatus "some laboratory" == false

-- Arts. 5 and 6: mutual effect and exchanges.
#guard needsNewInspection true == false
#guard needsNewInspection false == true
#guard mustInformCommission true == true
#guard mayRequestAudit true == true
#guard mayRequestAudit false == false

-- Art. 6a: delegated acts.
#guard delegationStart == ⟨2019, 7, 26⟩
#guard delegationYears == 5
#guard tacitlyExtended false == true
#guard tacitlyExtended true == false
#guard reportMonthsBeforeEnd == 9
#guard oppositionMonthsBeforeEnd == 3
#guard objectionMonths false == 2
#guard objectionMonths true == 4

-- Arts. 7 and 8: the committee.
#guard committeeMonths == 3
#guard mayExamine "inspector training" == true

-- Arts. 9 to 11: repeal, entry into force, addressees.
#guard isRepealed "88/320/EEC" == true
#guard isRepealed "2004/10/EC" == false
#guard (entryIntoForceDate ⟨2004, 2, 20⟩).toDays == (⟨2004, 2, 20⟩ : Date).toDays + 20
#guard addressed "Member States" == true
#guard addressed "Third countries" == false

end EuLaw.Environment.GLP
