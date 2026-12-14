import EuLawLean.Agriculture.BovineIdentification

/-!
# Tests for Regulation (EC) No 1760/2000 (beef labelling)

Realistic cases for Arts. 12 to 15a, 22, 22b, 23 and 25.
-/

namespace EuLaw.Agriculture.BovineIdentificationTests

open EuLaw.Time EuLaw.Agriculture.BovineIdentification
open EuLaw.Customs.Nomenclature (cn)

-- Art. 12(1): fresh boneless beef (0201 30 00), frozen carcasses (0202 10 00), fresh thick
-- skirt (0206 10 95) and frozen thin skirt (0206 29 91) are beef; fresh pork (0203 11 10) and
-- frozen bovine tongues (0206 21 00) are not.
#guard isBeefCode (cn 201 30 00) = true
#guard isBeefCode (cn 202 10 00) = true
#guard isBeefCode (cn 206 10 95) = true
#guard isBeefCode (cn 206 29 91) = true
#guard isBeefCode (cn 203 11 10) = false
#guard isBeefCode (cn 206 21 00) = false

-- Art. 12(2): a pre-wrapped steak needs an attached label; loose meat at a butcher's counter
-- may be labelled by a written notice.
#guard mediumOk true .pointOfSale = false
#guard mediumOk false .pointOfSale = true
#guard mediumOk true .attached = true

-- Art. 25: in force on 14 August 2000; beef from an animal slaughtered on 31 August 2000 is
-- outside the Regulation, one slaughtered on 1 September 2000 within it.
#guard inForce == ⟨2000, 8, 14⟩
#guard ({ irishSteer with slaughterDate := ⟨2000, 8, 31⟩ } : Beef).inScope = false
#guard ({ irishSteer with slaughterDate := ⟨2000, 9, 1⟩ } : Beef).inScope = true

-- Art. 13(5)(b)(i): Irish steer, 'Origin: Ireland'.
#guard compliant irishSteer irishLabel = true
-- Art. 13(5)(a): the detailed form is also fine.
def irishDetailed : Label :=
  { irishLabel with originStatement := some (.detailed (.memberState .ireland) [.memberState .ireland]) }
#guard compliant irishSteer irishDetailed = true

-- Art. 13(5): a calf born in France, fattened in Italy, slaughtered in Italy.
def frenchItalian : Beef :=
  { cnCode := cn 201 30 00, reference := "FR-0012345678", born := .memberState .france,
    reared := [.memberState .france, .memberState .italy], slaughtered := .memberState .italy,
    slaughterhouseApproval := "IT 1234 M", cutting := some (.memberState .italy, "IT 567 S") }
def frenchItalianLabel : Label :=
  { reference := some "FR-0012345678", slaughteredIn := some (.memberState .italy),
    slaughterhouseApproval := some "IT 1234 M", cuttingIn := some (.memberState .italy, "IT 567 S"),
    originStatement := some (.detailed (.memberState .france) [.memberState .france, .memberState .italy]) }
#guard compliant frenchItalian frenchItalianLabel = true
-- 'Origin: Italy' is not allowed: the calf was born in France.
#guard compliant frenchItalian { frenchItalianLabel with originStatement := some (.origin (.memberState .italy)) } = false
-- Omitting the State of fattening (Italy) fails.
#guard compliant frenchItalian { frenchItalianLabel with originStatement := some (.detailed (.memberState .france) [.memberState .france]) } = false
-- Omitting the slaughterhouse approval number fails (Art. 13(2)(b)).
#guard compliant frenchItalian { frenchItalianLabel with slaughterhouseApproval := none } = false
-- Wrong cutting hall (Art. 13(2)(c)).
#guard compliant frenchItalian { frenchItalianLabel with cuttingIn := some (.memberState .italy, "IT 999 S") } = false

-- Art. 13(1): a group reference for trimmings is fine only if the group allows checks.
def groupTrimmings : Beef := { frenchItalian with form := .trimmings, groupReference := true }
#guard compliant groupTrimmings frenchItalianLabel = true
#guard compliant { groupTrimmings with groupCheckable := false } frenchItalianLabel = false

-- Art. 13(5)(b)(ii): Argentine beef with full information: 'Origin: Argentina'.
def argentine : Beef :=
  { cnCode := cn 201 30 00, reference := "AR-77", born := .third "Argentina",
    reared := [.third "Argentina"], slaughtered := .third "Argentina",
    slaughterhouseApproval := "AR 2014", imported := true }
def argentineLabel : Label :=
  { reference := some "AR-77", slaughteredIn := some (.third "Argentina"),
    slaughterhouseApproval := some "AR 2014", originStatement := some (.origin (.third "Argentina")) }
#guard regime argentine == .art13
#guard compliant argentine argentineLabel = true

-- Art. 15: Brazilian beef without birth and rearing information: 'Origin: non-EU',
-- 'Slaughtered in Brazil'.
def brazilian : Beef :=
  { cnCode := cn 202 30 90, reference := "BR-1", born := .third "Brazil", reared := [],
    slaughtered := .third "Brazil", slaughterhouseApproval := "SIF 0001", imported := true,
    allInfoAvailable := false }
#guard regime brazilian == .art15ThirdCountry
#guard compliant brazilian { originNonEU := true, slaughteredIn := some (.third "Brazil") } = true
#guard compliant brazilian { slaughteredIn := some (.third "Brazil") } = false
#guard compliant brazilian { originNonEU := true, slaughteredIn := some (.third "Uruguay") } = false

-- Art. 14: minced beef prepared in Germany from a German-born animal reared in Austria and
-- slaughtered in Germany: 'prepared Germany', 'slaughtered in Germany' and 'origin'.
def germanMince : Beef :=
  { cnCode := cn 201 30 00, form := .minced, saltBp := 50, reference := "LOT-2026-11",
    groupReference := true, born := .memberState .germany,
    reared := [.memberState .germany, .memberState .austria], slaughtered := .memberState .germany,
    slaughterhouseApproval := "DE BY 123 EG", preparedIn := some (.memberState .germany) }
#guard regime germanMince == .art14Minced
#guard mincedOriginRequired germanMince (.memberState .germany) = true
def germanMinceLabel : Label :=
  { reference := some "LOT-2026-11", preparedIn := some (.memberState .germany),
    slaughteredIn := some (.memberState .germany),
    mincedOrigin := some [.memberState .germany, .memberState .austria] }
#guard compliant germanMince germanMinceLabel = true
-- Without 'origin' it fails, because Austria is not the State of preparation.
#guard compliant germanMince { germanMinceLabel with mincedOrigin := none } = false
-- The date of preparation may be added (Art. 14 third paragraph).
#guard compliant germanMince { germanMinceLabel with preparationDate := some ⟨2026, 12, 10⟩ } = true
-- An added slaughterhouse number must be accurate.
#guard compliant germanMince { germanMinceLabel with slaughterhouseApproval := some "DE BY 999 EG" } = false
-- An all-German mince needs no 'origin'.
#guard compliant { germanMince with reared := [.memberState .germany] } { germanMinceLabel with mincedOrigin := none } = true

-- A false 'origin' (France) on an all-German mince fails; so does one naming an extra State.
#guard compliant { germanMince with reared := [.memberState .germany] } { germanMinceLabel with mincedOrigin := some [.memberState .france] } = false
#guard compliant germanMince { germanMinceLabel with mincedOrigin := some [.memberState .germany, .memberState .austria, .memberState .poland] } = false

-- Art. 12(4): mince with 1.5 % salt is not minced meat; it then falls under Art. 13.
#guard regime { germanMince with saltBp := 150 } == .art13

-- Art. 15a: a voluntary 'grass-fed' claim that cannot be verified.
#guard compliant irishSteer { irishLabel with voluntary := [{ verifiable := false }] } = false
#guard compliant irishSteer { irishLabel with voluntary := [{}] } = true

-- Art. 22(2): relabelling only for meat that conforms with hygiene rules; withdrawal of the
-- approval is always available.
#guard measureAvailable true .relabel = true
#guard measureAvailable false .processing = false
#guard measureAvailable false .withdrawApproval = true
#guard Penalty.ok ⟨true, true, false⟩ = false

-- Art. 22b: the delegation runs to 20 April 2021, then 20 April 2026.
#guard periodEnd 0 == ⟨2021, 4, 20⟩
#guard periodEnd 1 == ⟨2026, 4, 20⟩
#guard reportDeadline 1 == ⟨2025, 7, 20⟩
-- Art. 22b(5): notified on 15 March 2026: no entry into force on 15 May 2026, entry into
-- force possible on 16 May 2026; with the extension, only after 15 July 2026.
#guard mayEnterIntoForce ⟨2026, 3, 15⟩ false false false ⟨2026, 5, 15⟩ = false
#guard mayEnterIntoForce ⟨2026, 3, 15⟩ false false false ⟨2026, 5, 16⟩ = true
#guard mayEnterIntoForce ⟨2026, 3, 15⟩ true false false ⟨2026, 6, 1⟩ = false
#guard mayEnterIntoForce ⟨2026, 3, 15⟩ true false true ⟨2026, 4, 1⟩ = true
-- Art. 22b(3): revocation published 10 June 2026, stated date 1 July 2026.
#guard revocationEffective ⟨2026, 6, 10⟩ none == ⟨2026, 6, 11⟩
#guard revocationEffective ⟨2026, 6, 10⟩ (some ⟨2026, 7, 1⟩) == ⟨2026, 7, 1⟩

-- Art. 23(2): written procedure.
#guard writtenProcedureTerminated true 0 27 = true
#guard writtenProcedureTerminated false 14 27 = true

-- Arts. 15a, 22 and 22a.
#guard termsDelegationCovers true true true && !termsDelegationCovers false true true
#guard !art22_1Ok true true { effective := true, dissuasive := false, proportionate := true }
#guard removalRequired true true && !removalRequired true false
#guard !reportMayCirculate { withCompetentAuthorities := true, memberStateAssisted := true, outcomeDiscussedBeforeReport := false }
#guard !art22aScopeOk true true true false

end EuLaw.Agriculture.BovineIdentificationTests
