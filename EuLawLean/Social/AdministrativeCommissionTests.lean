import EuLawLean.Social.AdministrativeCommission

/-!
# Tests: Administrative Commission, Advisory Committee and final provisions (Regulation 883/2004)

Arts. 71 to 75a and 88 to 91. Concrete cases checked at build time. Votes are hypothetical
ballots with the population figures the Council uses in 2026; the delegated act and the
revocation are hypothetical, with no public holidays given (the holidays of the Parliament and
the Council are a parameter).
-/

namespace EuLaw.Social.AdministrativeCommissionTests

open EuLaw.Time EuLaw.Social.AdministrativeCommission
open EuLaw.Institutions (Vote ballot2026 againstOnly population2026)

/-! ## Art. 91: dates -/

-- First paragraph: published on 30 April 2004, in force on 20 May 2004; second paragraph:
-- applicable from 1 May 2010, the entry into force of Regulation 987/2009.
#guard entryIntoForce == ⟨2004, 5, 20⟩
#guard applicationDate == implementingRegulationInForce
-- Regulation (EU) 2026/2359, published on 27 October 2026, in force on 1 November 2026.
#guard amendingInForce == ⟨2026, 11, 1⟩
-- Regulation (EU) 2019/1149, published on 11 July 2019: Art. 74a from 31 July 2019.
#guard art74aFrom == ⟨2019, 7, 31⟩

/-! ## Art. 91, third paragraph: every point is represented -/

def letters (n : Nat) : List Char :=
  (allProvisions.filterMap point).filterMap fun (k, c) => if k = n then some c else none

-- Point (1) has letters (a) to (g), point (2) letters (a) to (p), each at least once.
#guard (letters 1).eraseDups == "abcdefg".toList
#guard (letters 2).eraseDups == "abcdefghijklmnop".toList
-- Nine Annexes in point (1)(g), two in point (2)(p), six Articles in point (2)(k).
#guard ((allProvisions.filterMap point).filter (· == (1, 'g'))).length == 9
#guard ((allProvisions.filterMap point).filter (· == (2, 'p'))).length == 2
#guard ((allProvisions.filterMap point).filter (· == (2, 'k'))).length == 6
-- Only the title of Chapter 1 of Title III is amended without being listed.
#guard allProvisions.filter (point · == none) == [.titleIIIChapter1]

-- The new posting rules (Art. 12) do not apply to a posting starting in June 2027; they apply
-- from 2 November 2028.
#guard !newVersionApplies .art12 ⟨2027, 6, 1⟩
#guard newVersionApplies .art12 ⟨2028, 11, 2⟩
-- Art. 64(1)(c) (six months of export of unemployment benefits): not on 1 January 2027.
#guard !newVersionApplies .art64_1_c ⟨2027, 1, 1⟩
#guard newVersionApplies .art64_1_c ⟨2028, 11, 2⟩
-- Art. 72(ea), Art. 75a and the delegation of Art. 88 apply from 1 November 2026.
#guard newVersionApplies .art72ea ⟨2026, 11, 1⟩ && newVersionApplies .art88a ⟨2026, 11, 1⟩
#guard !newVersionApplies .art75a ⟨2026, 10, 31⟩
-- The new long-term care chapter title: no date in Art. 91, entry into force of the amending act.
#guard newVersionFrom .titleIIIChapter1 == ⟨2026, 11, 1⟩

-- A frontier worker whose last competent State was Luxembourg, wholly unemployed on
-- 1 December 2029: the old Art. 65 still applies to him, the new one to a worker whose last
-- competent State was Belgium. With the prolongation notified, the old Art. 65 applies until
-- 2 November 2033.
def luxembourgWorker : Person := { lastCompetentLuxembourg := true }
#guard !newVersionApplies .art65 ⟨2029, 12, 1⟩ luxembourgWorker
#guard newVersionApplies .art65 ⟨2029, 12, 1⟩
#guard newVersionApplies .art65 ⟨2031, 11, 3⟩ luxembourgWorker
#guard !newVersionApplies .art65 ⟨2032, 6, 1⟩ { luxembourgWorker with luxembourgProlonged := true }
-- The derogation does not extend to Art. 12.
#guard newVersionApplies .art12 ⟨2029, 12, 1⟩ luxembourgWorker

/-! ## Art. 71: votes of the Administrative Commission -/

-- Germany, France and Italy vote against a decision: fewer than four members not in favour, the
-- qualified majority is deemed attained (Art. 16(4) TEU) despite their 46 % of the population.
#guard adopted .art16_4TEU .decision population2026 (againstOnly [.germany, .france, .italy])
-- Adding Spain: 57.7 % of the population votes against, the decision fails.
#guard !adopted .art16_4TEU .decision population2026
  (againstOnly [.germany, .france, .italy, .spain])
-- The same vote of four States under the other reading (72 % of the members): also fails.
#guard !adopted .art238_2TFEU .decision population2026
  (againstOnly [.germany, .france, .italy, .spain])
-- Eight small States against: a decision under Art. 16(4) TEU, not under Art. 238(2) TFEU.
def eightSmall : List Institutions.MemberState :=
  [.croatia, .lithuania, .slovenia, .latvia, .estonia, .cyprus, .luxembourg, .malta]
#guard adopted .art16_4TEU .decision population2026 (againstOnly eightSmall)
#guard !adopted .art238_2TFEU .decision population2026 (againstOnly eightSmall)
-- Amending the rules of the Administrative Commission: all 27 in favour is mutual agreement;
-- one member absent or abstaining prevents it.
#guard adopted .art16_4TEU .rules population2026 (fun _ => .inFavour)
#guard !adopted .art16_4TEU .rules population2026 maltaAbstains
-- The Commission representative and expert advisers attend but do not vote.
#guard !Attendee.commission.votes && !(Attendee.expertAdviser .france).votes
#guard (Attendee.government .france).votes
-- Norway is not a Member State in the sense of Art. 71(1): no seat there (its participation
-- under the EEA Agreement is not modelled).
#guard seat .NO == none && seat .FR == some .france

/-! ## Art. 72 to 74: tasks and prerequisites -/

-- A decision on the common structural rules for data processing (Art. 72(d)) in June 2026,
-- without and with the reasoned opinion of the Technical Commission.
def dataRules : Decision := { task := .d, date := ⟨2026, 6, 15⟩ }
#guard !dataRules.regular
#guard ({ dataRules with technicalOpinion := true } : Decision).regular
-- Adoption of the annual accounts between institutions (Art. 72(g)) needs the Audit Board report.
#guard !({ task := .g, date := ⟨2026, 6, 15⟩ } : Decision).regular
#guard ({ task := .g, date := ⟨2026, 6, 15⟩, auditReport := true } : Decision).regular
-- An opinion on the draft implementing acts on attestations (Art. 72(ea)): not a task in
-- October 2026, a task in December 2026.
#guard !({ task := .ea, date := ⟨2026, 10, 15⟩ } : Decision).regular
#guard ({ task := .ea, date := ⟨2026, 12, 1⟩ } : Decision).regular
#guard eaAllowed ⟨2026, 12, 1⟩ .opinion true && !eaAllowed ⟨2026, 12, 1⟩ .opinion false
#guard eaAllowed ⟨2026, 12, 1⟩ .revisionProposal false
-- An interpretation decision under Art. 72(a) is given publicity; an administrative one is not
-- required to be.
#guard ({ task := .a, date := ⟨2026, 6, 15⟩, interpretation := true } : Decision).publicityRequired
#guard !({ task := .a, date := ⟨2026, 6, 15⟩ } : Decision).publicityRequired
-- The Audit Board may suggest changes on average costs, not on data processing referred to it.
#guard suggestionAllowed .verifyAverageCosts && !suggestionAllowed .referredWork
-- Who composes whom.
#guard composedBy .technicalCommission == some .administrativeCommission
#guard composedBy .advisoryCommittee == some .council
#guard chairOrSecretariat .advisoryCommittee == some .europeanCommission

/-! ## Art. 75: Advisory Committee -/

-- 27 Member States: 81 full members, 27 per category.
#guard (advisoryMembers 27).length == 81
#guard ((advisoryMembers 27).filter (·.2 == .tradeUnions)).length == 27
#guard advisoryMayAct .ownInitiative && !advisoryMayAct .memberState

/-! ## Arts. 74a and 75a -/

#guard dutiesOn ⟨2019, 7, 30⟩ == []
#guard dutiesOn ⟨2019, 7, 31⟩ == [.elaCooperationAgreement]
#guard (dutiesOn ⟨2026, 12, 1⟩).length == 3
#guard applicationEnsured ⟨2026, 12, 1⟩ .institution
#guard !applicationEnsured ⟨2026, 10, 1⟩ .institution

-- A mediation between France and Belgium on the legislation applicable to a posted worker:
-- the Administrative Commission asks for the social security issue; it is referred only if both
-- States agree, or if one of them asks for it.
def postingDispute : ELA.Dispute :=
  { parties := [.FR, .BE], individualCase := true, coveredArea := true,
    courtProceedingsPending := false, solvedByDirectContact := false, socialSecurity := true }
#guard ELA.referredToAdministrativeCommission postingDispute false true true
#guard !ELA.referredToAdministrativeCommission postingDispute false true false
#guard ELA.referredToAdministrativeCommission postingDispute true false false

/-! ## Arts. 88 to 88c -/

#guard annexUpdateOn ⟨2026, 10, 31⟩ == .periodicRevision
#guard annexUpdateOn ⟨2026, 11, 1⟩ == .delegatedAct

-- A delegated act updating Annex XI, adopted on 15 March 2027 at the request of the
-- Administrative Commission and notified on 16 March 2027 to both institutions.
def annexXIUpdate : DelegatedAct :=
  { requested := true, expertsConsulted := true, adopted := ⟨2027, 3, 15⟩,
    notifiedParliament := ⟨2027, 3, 16⟩, notifiedCouncil := ⟨2027, 3, 16⟩ }
#guard annexXIUpdate.regular none
-- Two months from 16 March 2027 is Sunday 16 May 2027: the period ends on Monday 17 May.
#guard Date.ofDays (objectionEnd [] annexXIUpdate) == ⟨2027, 5, 17⟩
#guard !annexXIUpdate.mayEnterIntoForce [] none ⟨2027, 5, 17⟩
#guard annexXIUpdate.mayEnterIntoForce [] none ⟨2027, 5, 18⟩
-- Both institutions declare early that they will not object.
#guard ({ annexXIUpdate with noObjectionDeclared := true } : DelegatedAct).mayEnterIntoForce [] none
  ⟨2027, 4, 1⟩
-- The Council extends the period: four months, ending on Friday 16 July 2027.
#guard Date.ofDays (objectionEnd [] { annexXIUpdate with extended := true }) == ⟨2027, 7, 16⟩
#guard !({ annexXIUpdate with extended := true } : DelegatedAct).mayEnterIntoForce [] none
  ⟨2027, 6, 1⟩
-- An objection of the Parliament blocks it.
#guard !({ annexXIUpdate with objection := true } : DelegatedAct).mayEnterIntoForce [] none
  ⟨2027, 6, 1⟩
-- Without consulting the Member States' experts, or adopted in October 2026: irregular.
#guard !({ annexXIUpdate with expertsConsulted := false } : DelegatedAct).regular none
#guard !({ annexXIUpdate with adopted := ⟨2026, 10, 15⟩ } : DelegatedAct).regular none
-- Notified to the Council a day after the Parliament: not simultaneous.
#guard !({ annexXIUpdate with notifiedCouncil := ⟨2027, 3, 17⟩ } : DelegatedAct).regular none

-- A revocation published on 10 January 2028 takes effect on 11 January 2028: an act adopted on
-- 12 January 2028 is irregular, the act of March 2027 is unaffected.
def revocation : Revocation := { published := ⟨2028, 1, 10⟩ }
#guard revocationEffective revocation.published revocation.specified == ⟨2028, 1, 11⟩
def lateUpdate : DelegatedAct :=
  { annexXIUpdate with
    adopted := ⟨2028, 1, 12⟩, notifiedParliament := ⟨2028, 1, 12⟩,
    notifiedCouncil := ⟨2028, 1, 12⟩ }
#guard !lateUpdate.regular (some revocation)
#guard lateUpdate.regular none
#guard annexXIUpdate.regular (some revocation)
-- A later date specified in the revocation decision: 1 March 2028.
#guard revocationEffective ⟨2028, 1, 10⟩ (some ⟨2028, 3, 1⟩) == ⟨2028, 3, 1⟩

-- Art. 88b: the implementing act on attestations. All 27 in favour: the Commission adopts it.
#guard art88bOutcome (ballot2026 fun _ => .inFavour) none == .mustAdopt
-- The six largest States abstain, no one votes against: no qualified majority either way, no
-- opinion, and no majority opposes: the Commission may adopt it.
#guard art88bOutcome (ballot2026 fun s =>
  if s ∈ [.germany, .france, .italy, .spain, .poland, .romania] then .abstain else .inFavour)
  none == .mayAdopt
-- Germany, France, Italy and Spain vote against: in the Council a blocking minority, but in the
-- committee no qualified majority either way (a negative opinion needs 15 members against):
-- no opinion, and with 4 of 27 against no simple majority opposes: the Commission may adopt.
#guard art88bOutcome (ballot2026 (againstOnly [.germany, .france, .italy, .spain])) none
  == .mayAdopt
-- The fifteen most populous States vote against: negative opinion, not adopted; if the appeal
-- committee then votes in favour unanimously, the Commission adopts it.
def fifteenLargest : List Institutions.MemberState :=
  [.germany, .france, .italy, .spain, .poland, .romania, .netherlands, .belgium, .czechia,
   .portugal, .sweden, .greece, .hungary, .austria, .bulgaria]
#guard art88bOutcome (ballot2026 (againstOnly fifteenLargest)) none == .cannotAdopt
#guard art88bOutcome (ballot2026 (againstOnly fifteenLargest))
  (some (ballot2026 fun _ => .inFavour)) == .mustAdopt

/-! ## Arts. 89 and 90 -/

-- Regulation 1408/71 applies to a claim on 30 April 2010, not on 1 May 2010 outside the listed
-- purposes; for the Greenland Regulation it remains in force as long as that Regulation has
-- been neither repealed nor modified (an input, here left at its default).
#guard reg1408Effective ⟨2010, 4, 30⟩ none
#guard !reg1408Effective ⟨2010, 5, 1⟩ none
#guard reg1408Effective ⟨2026, 12, 12⟩ (some .reg1661_85)
-- If Regulation 859/2003 has been modified, 1408/71 no longer applies for its purposes.
#guard !reg1408Effective ⟨2026, 12, 12⟩ (some .reg859_2003) { modified := true }
-- An agreement modified in the light of Regulation 883/2004.
#guard !reg1408Effective ⟨2026, 12, 12⟩ (some .swissAgreement)
  { modified := true, inLightOf883 := true }
#guard readIn98_49 .reg1408_71 == .reg883_2004

end EuLaw.Social.AdministrativeCommissionTests
