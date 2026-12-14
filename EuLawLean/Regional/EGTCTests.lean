import EuLawLean.Regional.EGTC

/-!
# Regulation (EC) No 1082/2006 (EGTC): tests

Members, EGTCs and dates are invented, though some compositions are modelled on real EGTCs
(a Franco-Belgian metropolitan EGTC, an EGTC with members from Hungary and Ukraine registered in
Hungary). Holidays are empty unless stated (weekends still count under Art. 3(4) of 1182/71).
-/

namespace EuLaw.Regional.EGTCTests

open EuLaw.Time EuLaw.Regional.EGTC

/-! ## Composition (Arts. 3 and 3a) -/

/-- Simplified geography: Ukraine borders Hungary by land; Norway and Sweden share a land
    border; an OCT (Aruba, linked to the Netherlands) shares a cooperation programme with Spain
    only for the purposes of this test; nothing else neighbours. -/
def geo : Geography := fun t ms =>
  if t == "UA" && ms == "HU" then ⟨true, false, false⟩
  else if t == "NO" && ms == "SE" then ⟨true, false, false⟩
  else if t == "AW" && ms == "ES" then ⟨false, false, true⟩
  else if t == "AW" && ms == "NL" then ⟨false, true, false⟩
  else ⟨false, false, false⟩

def lille : Member := ⟨"Lille metropolis", .local, .memberState "FR"⟩
def kortrijk : Member := ⟨"Kortrijk intermunicipal", .association, .memberState "BE"⟩
def flanders : Member := ⟨"Flemish Region", .regional, .memberState "BE"⟩
def szabolcs : Member := ⟨"Szabolcs county", .regional, .memberState "HU"⟩
def zakarpattia : Member := ⟨"Zakarpattia oblast", .regional, .thirdCountry "UA"⟩
def oslo : Member := ⟨"Oslo municipality", .local, .thirdCountry "NO"⟩
def aruba : Member := ⟨"Aruba government", .national, .oct "AW" "NL"⟩
def zeeland : Member := ⟨"Zeeland province", .regional, .memberState "NL"⟩
def andalusia : Member := ⟨"Andalusia", .regional, .memberState "ES"⟩
def bank : Member := ⟨"Private bank", .other, .memberState "FR"⟩

def comp (ms : List Member) (joint consistent : Bool := true) : Composition :=
  ⟨ms, joint, consistent⟩

-- Art. 3(2): two Member States.
#guard (comp [lille, kortrijk]).valid geo
-- Two Belgian members alone: one Member State, no third country: invalid.
#guard !(comp [kortrijk, flanders]).valid geo
-- Art. 3(1): an ineligible body spoils the composition.
#guard !(comp [lille, kortrijk, bank]).valid geo
-- Art. 3a(2): one Member State and a neighbouring third country, if the State considers it
-- consistent with its cooperation.
#guard (comp [szabolcs, zakarpattia]).valid geo
#guard !(comp [szabolcs, zakarpattia] true false).valid geo
-- Art. 3a(1): Norway does not neighbour France or Belgium.
#guard !(comp [lille, kortrijk, oslo]).valid geo
-- Art. 3a(1): joint cooperation is required with two Member States and a third country.
#guard (comp [szabolcs, kortrijk, zakarpattia]).valid geo
#guard !(comp [szabolcs, kortrijk, zakarpattia] false).valid geo
-- Third-country members alone: never.
#guard !(comp [zakarpattia, oslo]).valid geo
-- Art. 3a(6): the Netherlands with its own OCT only: invalid, although they neighbour.
#guard !(comp [zeeland, aruba]).valid geo
-- Art. 3a(5): Spain with Aruba (joint programme): valid.
#guard (comp [andalusia, aruba]).valid geo
-- Art. 3a(4): two Member States with the OCT.
#guard (comp [zeeland, andalusia, aruba]).valid geo

-- Art. 1(5): registered office.
#guard (comp [lille, kortrijk]).validOffice "BE"
#guard !(comp [szabolcs, zakarpattia]).validOffice "UA"

-- Neighbourhood includes maritime borders (Art. 3a(3)) and joint programmes.
#guard (BorderFacts.mk false true false).neighbouring
#guard (BorderFacts.mk false false true).neighbouring
#guard !(BorderFacts.mk false false false).neighbouring

/-! ## Approval (Art. 4(3)) -/

#guard mustApprove []
#guard !mustApprove [.publicInterest]
#guard refusalLawful [.lackOfCompetence] true
#guard !refusalLawful [.lackOfCompetence] false
#guard !refusalLawful [] true

-- Notification received Wednesday 15 January 2025: six months end Tuesday 15 July 2025.
def receipt : Date := ⟨2025, 1, 15⟩
#guard Date.ofDays (decisionDeadline [] receipt []) == ⟨2025, 7, 15⟩

-- Observations sent Monday 3 February 2025; the ten working days end Monday 17 February.
def obs (reply : Date) : InfoRequest := ⟨(⟨2025, 2, 3⟩ : Date).toDays, reply.toDays⟩
#guard Date.ofDays ((obs ⟨2025, 2, 17⟩).windowEnd []) == ⟨2025, 2, 17⟩
-- Reply on 17 February: no interruption.
#guard (obs ⟨2025, 2, 17⟩).interruption [] == 0
#guard decisionDeadline [] receipt [obs ⟨2025, 2, 17⟩] == decisionDeadline [] receipt []
-- Reply on 18 February: interruption of 15 days (4 to 18 February).
#guard (obs ⟨2025, 2, 18⟩).interruption [] == 15
-- Reply on 1 March: 26 days; 15 July + 26 = Sunday 10 August, so Monday 11 August.
#guard (obs ⟨2025, 3, 1⟩).interruption [] == 26
#guard Date.ofDays (decisionDeadline [] receipt [obs ⟨2025, 3, 1⟩]) == ⟨2025, 8, 11⟩
-- A carnival holiday on 17 February moves the end of the ten working days to 18 February.
#guard (obs ⟨2025, 2, 18⟩).interruption [⟨2025, 2, 17⟩] == 0

-- Notification received 31 January: six months end 31 July 2025 (Thursday).
#guard Date.ofDays (decisionDeadline [] ⟨2025, 1, 31⟩ []) == ⟨2025, 7, 31⟩
-- Received 31 August 2024: 28 February 2025 (Art. 3(2)(c) of 1182/71, last day of the month).
#guard Date.ofDays (decisionDeadline [] ⟨2024, 8, 31⟩ []) == ⟨2025, 2, 28⟩

def day (d : Date) : Nat := d.toDays

def silent : Procedure := ⟨receipt, [], none⟩
#guard silent.status [] (day ⟨2025, 7, 15⟩) == .pending
#guard silent.status [] (day ⟨2025, 7, 16⟩) == .deemedApproved
def refuses : Procedure := ⟨receipt, [], some (.object (day ⟨2025, 6, 2⟩))⟩
#guard refuses.status [] (day ⟨2025, 6, 1⟩) == .pending
#guard refuses.status [] (day ⟨2025, 6, 2⟩) == .refused
-- An objection on 16 July 2025 is too late.
def lateRefusal : Procedure := ⟨receipt, [], some (.object (day ⟨2025, 7, 16⟩))⟩
#guard lateRefusal.status [] (day ⟨2025, 8, 1⟩) == .deemedApproved
-- With a long interruption, the same objection is in time.
def refusalAfterInterruption : Procedure :=
  ⟨receipt, [obs ⟨2025, 3, 1⟩], some (.object (day ⟨2025, 8, 1⟩))⟩
#guard refusalAfterInterruption.status [] (day ⟨2025, 8, 1⟩) == .refused

def approves (d : Date) : Procedure := ⟨receipt, [], some (.approve (day d))⟩

-- Establishment: Belgium silent (deemed approval), France as office State approves expressly.
def file1 : ApprovalFile := ⟨[silent, approves ⟨2025, 5, 5⟩], approves ⟨2025, 5, 5⟩, true, true⟩
#guard !file1.mayEstablish [] (day ⟨2025, 7, 15⟩)
#guard file1.mayEstablish [] (day ⟨2025, 7, 16⟩)
-- The office State staying silent: never, however long.
def file2 : ApprovalFile := ⟨[approves ⟨2025, 5, 5⟩], silent, true, true⟩
#guard !file2.mayEstablish [] (day ⟨2026, 12, 10⟩)
-- Third-country approval missing (Art. 4(3a)).
def file3 : ApprovalFile := ⟨[approves ⟨2025, 5, 5⟩], approves ⟨2025, 5, 5⟩, false, true⟩
#guard !file3.mayEstablish [] (day ⟨2026, 12, 10⟩)

/-! ## Amendments and accession (Art. 4(6), (6a)) -/

#guard approvalFor .statutesAmendment == .notificationOnly
#guard approvalFor .conventionAmendment == .allMemberStates
#guard approvalFor .accessionApprovedMS == .newMemberStateOnly
#guard approvalFor .accessionNewMS == .allMemberStates
#guard approvalFor .accessionThirdCountry == .officeStateUnder3a
#guard approvalForOld .statutesAmendment true == .allMemberStates
#guard approvalForOld .accessionApprovedMS false == .allMemberStates

/-! ## Legal personality and OJ notice (Art. 5) -/

#guard personalityDay (some 100) (some 90) == some 90
#guard personalityDay none (some 90) == some 90
#guard personalityDay none none == none
-- Registered Friday 19 December 2025: request to the Committee of the Regions by 2 January 2026,
-- or 7 January 2026 with 25 and 26 December and 1 January as holidays.
#guard Date.ofDays (corRequestDeadline [] (day ⟨2025, 12, 19⟩)) == ⟨2026, 1, 2⟩
#guard Date.ofDays (corRequestDeadline [⟨2025, 12, 25⟩, ⟨2025, 12, 26⟩, ⟨2026, 1, 1⟩]
  (day ⟨2025, 12, 19⟩)) == ⟨2026, 1, 7⟩

/-! ## Law, control, courts -/

#guard governingSource true false == .regulation
#guard governingSource false true == .convention
#guard governingSource false false == .officeStateLaw
#guard controller true == .unionFundRules
#guard controller false == .officeStateAuthorities
#guard competentCourts "FR" (.challengeToStateDecision "BE") == "BE"
#guard competentCourts "FR" (.constitutionalAppeal "BE") == "BE"
#guard competentCourts "FR" (.other (some "DE")) == "DE"
#guard competentCourts "FR" (.other none) == "FR"

/-! ## Tasks, convention, statutes, organs -/

def busLine : Task := ⟨true, .infrastructureTerms, true, true, false⟩
#guard busLine.lawful
#guard !({ busLine with byAssembly := false } : Task).lawful
#guard !({ busLine with power := .police } : Task).lawful
#guard !({ busLine with allMembersCompetent := false } : Task).lawful
#guard ({ busLine with allMembersCompetent := false, incompetenceAccepted := true } : Task).lawful
#guard !({ busLine with withinObjective := false } : Task).lawful
#guard limitationLawful false
#guard !limitationLawful true
#guard mayDelegateToMember 5 5
#guard !mayDelegateToMember 4 5

#guard conventionComplete false false (ConventionItem.all.filter (· != .thirdCountryArrangements))
#guard !conventionComplete false true (ConventionItem.all.filter (· != .thirdCountryArrangements))
-- Art. 8(3): a programme-management EGTC need not state its territory.
#guard conventionComplete true false (ConventionItem.all.filter (· != .territory))
#guard !conventionComplete false false (ConventionItem.all.filter (· != .territory))
#guard !conventionComplete false false (ConventionItem.all.filter (· != .liability))
#guard statutesComplete StatutesItem.all
#guard !statutesComplete (StatutesItem.all.filter (· != .externalAuditor))
#guard unanimous 3 3
#guard !unanimous 2 3
#guard organsValid [.assembly, .director, .additional "secretariat"]
#guard !organsValid [.assembly]
#guard budgetValid true true

/-! ## Liability (Art. 12) -/

-- Debts 1 000 000, assets 400 000; contributions 50 %, 30 %, 20 %.
def contribs : List Nat := [500, 300, 200]
#guard shortfall 400000 1000000 == 600000
#guard memberLiability false 400000 1000000 contribs 500 == 300000
#guard memberLiability false 400000 1000000 contribs 300 == 180000
#guard memberLiability false 400000 1000000 contribs 200 == 120000
#guard memberLiability true 400000 1000000 contribs 500 == 0
#guard memberLiability false 1000000 400000 contribs 500 == 0
-- Rounding: thirds of 100 give 33 each, 1 unallocated.
#guard (([1, 1, 1] : List Nat).map (memberShare 100 [1, 1, 1])).sum == 99
#guard mayLimitLiability true true
#guard !mayLimitLiability false true
#guard nameOk true "EGTC Euroregion limited"
#guard !nameOk true "EGTC Euroregion"
#guard nameOk false "EGTC Euroregion"

/-! ## Public interest and dissolution (Arts. 13 and 14) -/

#guard measureAvailable true false false .requireWithdrawal
#guard !measureAvailable true false true .requireWithdrawal
#guard measureAvailable true false true .prohibit
#guard !measureAvailable true true false .prohibit
#guard !measureAvailable false false false .prohibit

#guard (DissolutionCase.mk true true false none).outcome == .woundUp
#guard (DissolutionCase.mk true true true none).outcome == .timeToRectify
#guard (DissolutionCase.mk true true true (some true)).outcome == .rejected
#guard (DissolutionCase.mk true true true (some false)).outcome == .woundUp
#guard (DissolutionCase.mk false true false none).outcome == .rejected
#guard (DissolutionCase.mk true false false none).outcome == .rejected

/-! ## Dates and transitional rules -/

#guard feeLawful 150 200
#guard !feeLawful 250 200
#guard delegationEnd == ⟨2018, 12, 21⟩
#guard delegationActive ⟨2016, 1, 1⟩
#guard !delegationActive ⟨2026, 12, 10⟩
#guard objectionPeriodEnd ⟨2017, 3, 10⟩ false == ⟨2017, 6, 10⟩
#guard objectionPeriodEnd ⟨2017, 3, 10⟩ true == ⟨2017, 9, 10⟩
-- Art. 2(3) of 1302/2013: "more than six months before 22 June 2014".
#guard approvalRegime ⟨2013, 12, 21⟩ == .original
#guard approvalRegime ⟨2013, 12, 22⟩ == .amended
#guard approvalRegime ⟨2014, 3, 1⟩ == .amended
#guard approvalRegime ⟨2026, 12, 10⟩ == .amended
#guard registrationRegime ⟨2014, 3, 1⟩ true == .original
#guard registrationRegime ⟨2014, 3, 1⟩ false == .amended
#guard registrationRegime ⟨2014, 7, 1⟩ true == .amended
#guard !mustAlign ⟨2012, 5, 1⟩
#guard mustAlign ⟨2013, 12, 21⟩
#guard originalIndicativeDeadline ⟨2010, 11, 30⟩ == ⟨2011, 2, 28⟩
#guard originalStatus none 1000000 == .pending

-- Art. 1: a cross-border EGTC with personality and full capacity.
#guard ({ onUnionTerritory := true, strands := [.crossBorder], legalPersonality := true, fullCapacityInEachState := true } : Nature).conforms
#guard !({ onUnionTerritory := true, strands := [], legalPersonality := true, fullCapacityInEachState := true } : Nature).conforms
-- Art. 6: the office State must designate the controller before approving.
#guard !({ authorityDesignatedBeforeApproval := false, otherStatesRequireControl := false, arrangementsMade := false, internationalStandards := true, difficultiesEncountered := false, othersInformed := false } : FundControl).compliant false
-- Art. 16(1a): France covering an OCT link.
#guard ({ adopted := true, approvalAuthoritiesDetermined := true, submittedToCommission := true, linkedOCT := true, coversOCT := true } : NationalProvisions).compliant
#guard taskListPermitted true

end EuLaw.Regional.EGTCTests
