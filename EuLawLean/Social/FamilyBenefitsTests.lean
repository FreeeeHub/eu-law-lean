import EuLawLean.Social.FamilyBenefits

/-!
# Tests: family benefits and special non-contributory cash benefits under Regulation (EC)
  No 883/2004 (Arts. 67 to 70)

Concrete cases checked at build time. Unless stated otherwise the date is 12 December 2026, when
the earlier version of Art. 68(2) applies and Art. 68(2a) and Art. 68b do not apply yet. Amounts
are illustrative monthly amounts in euros for one child, not actual national figures, and the
basis of each right (activity, pension, residence) is an assumption of the example, not a
statement about the national legislation concerned.
-/

namespace EuLaw.Social.FamilyBenefitsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.FamilyBenefits

def today : Date := ⟨2026, 12, 12⟩
def born2020 : Date := ⟨2020, 3, 15⟩

/-! ## Versions (Art. 91 and Art. 87b(7)) -/

-- On 12 December 2026, the earlier version applies.
#guard familyVersion today born2020 == .current
-- A child born in January 2029: the reformed version from the start.
#guard familyVersion ⟨2029, 6, 1⟩ ⟨2029, 1, 10⟩ == .reformed
-- A child born on 1 November 2028 stays under the earlier version, even in 2040.
#guard familyVersion ⟨2040, 1, 1⟩ ⟨2028, 11, 1⟩ == .current
-- Born on 2 November 2028: the reformed version.
#guard familyVersion ⟨2028, 11, 2⟩ ⟨2028, 11, 2⟩ == .reformed

/-! ## Art. 67: competent Member State -/

-- Employed in Luxembourg, residing in France: Luxembourg legislation (Art. 11(3)(a)).
def frontierWorker : Situation :=
  { date := today, residence := .FR,
    employments := [{ state := .LU, employerSeat := .LU, timeShare := 100, payShare := 100 }] }

#guard competentState frontierWorker none == .LU
-- A pensioner: the Member State competent for the pension.
#guard competentState { date := today, residence := .ES } (some .BE) == .BE
-- A national condition that the children reside in Luxembourg is deemed satisfied for children
-- residing in France.
#guard entitledArt67 (fun s res => decide (res = s)) .LU .FR
-- Whatever the residence of the family members, the result is the same.
#guard entitledArt67 (fun s res => decide (res = s)) .LU .LU ==
  entitledArt67 (fun s res => decide (res = s)) .LU .PT

/-! ## Art. 68: a frontier worker in Germany, the family residing in Luxembourg -/

-- The father works in Germany (250); the mother does not work and the family resides in
-- Luxembourg, which provides 300 on the basis of residence.
def deWorker : Entitlement := { state := .DE, basis := .activity, other := 250 }
def luResidence : Entitlement := { state := .LU, basis := .residence, other := 300 }
def frontier : Overlap :=
  { date := today, birth := born2020, childResidence := .LU,
    entitlements := [luResidence, deWorker] }

-- Art. 68(1)(a): the right based on an activity has priority.
#guard priority frontier == some .DE
-- Art. 68(2): Germany pays 250; Luxembourg is suspended up to 250 and pays the difference, 50.
#guard paidBy frontier (.category .other) .DE == 250
#guard paidBy frontier (.category .other) .LU == 50
-- The family receives the higher amount.
#guard received frontier == 300

/-! ## Art. 68(1)(b)(i): both parents work, the child resides in France -/

-- The father works in Luxembourg (300), the mother in France (140); the child lives in France.
def luWorker : Entitlement := { state := .LU, basis := .activity, other := 300 }
def frWorker : Entitlement := { state := .FR, basis := .activity, other := 140 }
def twoWorkers : Overlap :=
  { date := today, birth := born2020, childResidence := .FR,
    entitlements := [luWorker, frWorker] }

-- Same basis: the Member State where the child resides has priority, although its amount is
-- lower.
#guard priority twoWorkers == some .FR
#guard paidBy twoWorkers (.category .other) .FR == 140
#guard paidBy twoWorkers (.category .other) .LU == 160
#guard received twoWorkers == 300

-- The child resides in Poland, where neither parent works: the highest amount has priority
-- (Germany 250 against Austria 180), and Austria pays nothing.
def atWorker : Entitlement := { state := .AT, basis := .activity, other := 180 }
def childInPoland : Overlap :=
  { date := today, birth := born2020, childResidence := .PL,
    entitlements := [atWorker, deWorker] }

#guard priority childInPoland == some .DE
#guard paidBy childInPoland (.category .other) .AT == 0
#guard received childInPoland == 250

-- Equal amounts: the text gives no further criterion (Art. 58 of Regulation 987/2009 shares the
-- cost); the model keeps the input order.
#guard priority { childInPoland with
  entitlements := [{ atWorker with other := 250 }, deWorker] } == some .AT

/-! ## Art. 68(1)(a) and (b)(ii): pensions -/

-- A Belgian pension (20 years) and a Dutch pension (10 years), the child residing in Spain:
-- the longest period has priority.
def bePension : Entitlement := { state := .BE, basis := .pension, other := 170, periods := 240 }
def nlPension : Entitlement := { state := .NL, basis := .pension, other := 200, periods := 120 }
def pensioners : Overlap :=
  { date := today, birth := born2020, childResidence := .ES,
    entitlements := [nlPension, bePension] }

#guard priority pensioners == some .BE
#guard paidBy pensioners (.category .other) .NL == 30
-- The child residing in the Netherlands: the Netherlands has priority.
#guard priority { pensioners with childResidence := .NL } == some .NL
-- A parent working in Belgium has priority over a French pension, even for a child residing in
-- France.
def frPension : Entitlement := { state := .FR, basis := .pension, other := 140, periods := 300 }
#guard priority
  { date := today, birth := born2020, childResidence := .FR,
    entitlements := [frPension, { luWorker with state := .BE, other := 170 }] } == some .BE

/-! ## Art. 68(2), third sentence: the exception for rights based on residence only -/

-- One parent works in Germany, where the child lives (250); the other parent resides in Denmark
-- and does not work, with a right based on residence (320). The child resides in another Member
-- State than Denmark: Denmark need not pay a supplement.
def dkResidence : Entitlement := { state := .DK, basis := .residence, other := 320 }
def residenceOnly : Overlap :=
  { date := today, birth := born2020, childResidence := .DE,
    entitlements := [deWorker, dkResidence] }

#guard priority residenceOnly == some .DE
#guard paidBy residenceOnly (.category .other) .DK == 0
#guard received residenceOnly == 250
-- The child residing in Denmark, the Danish supplement (70) is due.
#guard received { residenceOnly with childResidence := .DK } == 320

/-! ## Art. 68(2) with three legislations -/

-- The child resides in Germany, where a parent works (100); the other parent works in Belgium
-- (150) and receives a Dutch pension (200).
def threeStates : Overlap :=
  { date := today, birth := born2020, childResidence := .DE,
    entitlements := [{ state := .NL, basis := .pension, other := 200 },
                     { state := .BE, basis := .activity, other := 150 },
                     { state := .DE, basis := .activity, other := 100 }] }

#guard (ranked threeStates).map (·.state) == [.DE, .BE, .NL]
-- Running total: Belgium pays 50, the Netherlands 50, the family receives the highest, 200.
#guard payments threeStates (.category .other) == [(.DE, 100), (.BE, 50), (.NL, 50)]
#guard received threeStates == 200
-- Suspension up to the priority amount only: the Netherlands pays 100, the family 250.
#guard payments threeStates (.category .other) .priorityOnly == [(.DE, 100), (.BE, 50), (.NL, 100)]
#guard received threeStates .priorityOnly == 250

/-! ## Benefits of the same kind (Case C-347/12 Wiering) -/

-- The family resides in Germany, where the mother works: child benefit 250 and a child-raising
-- allowance 600. The father works in Luxembourg: family allowance 400.
def wiering : Overlap :=
  { date := today, birth := born2020, childResidence := .DE,
    entitlements := [{ state := .LU, basis := .activity, other := 400 },
                     { state := .DE, basis := .activity, other := 250, childRaising := 600 }] }

#guard priority wiering == some .DE
-- Comparing benefits of the same kind: Luxembourg pays 400 - 250 = 150; the family receives 1000.
#guard paidBy wiering (.category .other) .LU == 150
#guard received wiering == 1000
-- Comparing all benefits together: 400 is below 850, Luxembourg pays nothing.
#guard paidBy wiering .all .LU == 0
#guard receivedIn wiering .all == 850

/-! ## Art. 68b (reformed version, children born from 2 November 2028) -/

-- The child, born in January 2029, resides in Germany, where the father works and receives a
-- child-raising benefit of Annex XIII, Part I (300). The mother works in Sweden, listed in
-- Part II, with a child-raising benefit of Part I (500).
def reformDay : Date := ⟨2029, 6, 1⟩
def deParent : Entitlement :=
  { state := .DE, basis := .activity, other := 250, childRaising := 300, annexXIII := true }
def seParent : Entitlement :=
  { state := .SE, basis := .activity, other := 120, childRaising := 500, annexXIII := true }
def swedishMother : Overlap :=
  { date := reformDay, birth := ⟨2029, 1, 10⟩, childResidence := .DE,
    entitlements := [seParent, deParent] }

#guard swedishMother.version == .reformed
#guard priority swedishMother == some .DE
-- Art. 68b(2): Sweden pays its child-raising benefit in full (500), not 500 - 300.
#guard paidBy swedishMother (.category .childRaising) .SE == 500
#guard receivedIn swedishMother (.category .childRaising) == 800
-- Other benefits: Sweden's 120 is below Germany's 250, no supplement.
#guard paidBy swedishMother (.category .other) .SE == 0
-- A child born on 1 October 2028: the earlier version, Sweden pays the difference, 200.
#guard paidBy { swedishMother with birth := ⟨2028, 10, 1⟩ } (.category .childRaising) .SE
  == 200
-- Under the reformed version, a Member State not in Part II pays the difference.
#guard paidBy { swedishMother with entitlements := [{ seParent with state := .AT }, deParent] }
  (.category .childRaising) .AT == 200

-- Art. 68b(1): no derived right. The child resides in Austria with the mother, who does not
-- work; the father works in Germany. The German child-raising benefit (400) is claimed by the
-- mother as a derived right; Austria provides 180 and a child-raising benefit of 200 on the
-- basis of residence.
def derived : Overlap :=
  { date := reformDay, birth := ⟨2029, 1, 10⟩, childResidence := .AT,
    entitlements := [{ state := .AT, basis := .residence, other := 180, childRaising := 200 },
                     { state := .DE, basis := .activity, other := 250, childRaising := 400,
                       annexXIII := true, ownRight := false }] }

#guard priority derived == some .DE
-- The derived German benefit counts for nothing: Austria pays its 200 as a supplement.
#guard paidBy derived (.category .childRaising) .DE == 0
#guard paidBy derived (.category .childRaising) .AT == 200
-- Under the earlier version the German benefit is paid (400) and Austria pays nothing.
#guard paidBy { derived with birth := born2020, date := today } (.category .childRaising) .DE
  == 400
#guard paidBy { derived with birth := born2020, date := today } (.category .childRaising) .AT
  == 0

/-! ## Art. 68(3): application to the institution without priority -/

-- The frontier worker's family applies in Luxembourg on 1 December 2026.
#guard handle frontier ⟨.LU, ⟨2026, 12, 1⟩⟩ ==
  some { forward := true, supplement := 50, claimDate := ⟨2026, 12, 1⟩ }
-- Applying in Germany, the institution with priority: nothing to forward.
#guard handle frontier ⟨.DE, ⟨2026, 12, 1⟩⟩ ==
  some { forward := false, supplement := 0, claimDate := ⟨2026, 12, 1⟩ }
-- France has no entitlement in this case: Art. 68(3) does not apply to it.
#guard handle frontier ⟨.FR, ⟨2026, 12, 1⟩⟩ == none

/-! ## Art. 68a and Art. 68b(1): to whom the benefits are paid -/

-- Benefits not used for the children, at the request of the institution of their residence.
#guard payee .current (.category .other) deWorker true true == .maintainer
#guard payee .current (.category .other) deWorker true false == .beneficiary
#guard payee .current (.category .other) deWorker false true == .beneficiary
-- From the reformed version, not for a child-raising benefit of Annex XIII, Part I.
#guard payee .reformed (.category .childRaising) deParent true true == .beneficiary
#guard payee .reformed (.category .other) deParent true true == .maintainer
#guard payee .current (.category .childRaising) deParent true true == .maintainer

/-! ## Art. 69: orphans -/

-- The deceased worked 20 years in France, 10 in Belgium and 25 in Italy; a right to orphans'
-- benefits is acquired in France and Belgium, not in Italy.
def careers : List OrphanLegislation :=
  [{ state := .IT, months := 300, rightAcquired := false },
   { state := .BE, months := 120, rightAcquired := true },
   { state := .FR, months := 240, rightAcquired := true }]

-- The designated legislation gives a right: it pays.
#guard orphanState .DE true careers == some .DE
-- Otherwise: Italy (longest) gives no right, so France, the next in decreasing order.
#guard orphanState .DE false careers == some .FR
-- Without a right in France: Belgium.
#guard orphanState .DE false (careers.map fun l =>
  if l.state = .FR then { l with rightAcquired := false } else l) == some .BE
#guard orphanState .DE false [{ state := .IT, months := 300, rightAcquired := false }] == none
-- Art. 69(2): orphans' pensions follow Chapter 5.
#guard orphanRules true == .pensions

/-! ## Art. 70: special non-contributory cash benefits -/

-- A disability benefit listed in the French entry of Annex X, with the characteristics of
-- Art. 70(1) and (2) assumed for the example.
def frDisability : SpecialBenefit :=
  { state := .FR, mixedCharacter := true, minimumIncomeCover := false,
    disabilityProtection := true, taxFinanced := true, contributionDependent := false,
    listedAnnexX := true }

#guard isSpecial frDisability today
#guard coordination frDisability today == .residenceOnly
-- Provided in France only: not to a person who moves to Spain.
#guard providedTo frDisability today .FR == some true
#guard providedTo frDisability today .ES == some false
-- Not listed: not a special non-contributory benefit, other rules apply.
#guard providedTo { frDisability with listedAnnexX := false } today .ES == none
-- Listed, but financed by contributions: not one either.
#guard !isSpecial { frDisability with contributionDependent := true } today

-- A Czech benefit listed in Annex X until 31 October 2026, when the Czech entry was deleted.
def czBenefit : SpecialBenefit := { frDisability with state := .CZ }
#guard isSpecial czBenefit ⟨2026, 10, 31⟩
#guard !isSpecial czBenefit ⟨2026, 11, 1⟩
-- The Romanian entry, inserted from 1 November 2026.
def roBenefit : SpecialBenefit :=
  { frDisability with state := .RO, minimumIncomeCover := true, disabilityProtection := false }
#guard !isSpecial roBenefit ⟨2026, 10, 31⟩
#guard isSpecial roBenefit today
#guard (annexXStates today).length == 24

end EuLaw.Social.FamilyBenefitsTests
