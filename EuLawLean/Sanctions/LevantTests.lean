import EuLawLean.Sanctions.Levant

/-!
# Levant sanctions: tests

Stylised cases under Regulations 36/2012 (Syria), 2021/1275 and 1412/2006 (Lebanon) and
305/2006 (Hariri). Persons are fictional placeholders; dates and periods are those of the acts.
No public holidays are assumed unless stated.
-/

namespace EuLaw.Sanctions.LevantTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Sanctions EuLaw.Sanctions.Levant

/-! ## Annex II counts and the timeline -/

#guard syriaEntities.length = 53
#guard syriaPersonCount = 320
-- Entities No 42 (Ministry of Defence) and No 43 (Ministry of Interior) are gone.
#guard !syriaEntities.contains 42 && !syriaEntities.contains 43
-- 6 (2025/408) + 22 (2025/1094) + 7 (2026/1107) entities deleted.
#guard entitiesDeletedTotal = 35
#guard (amendments.map (·.personsDeleted)).foldl (· + ·) 0 = 7
#guard lebanonListedCount = 0 && haririListedCount = 0

-- Central Bank of Syria: all assets frozen in 2024; only assets located outside Syria in
-- February 2012 between 26 February and 28 May 2025; nothing from 29 May 2025.
#guard centralBankFrozen ⟨2024, 6, 1⟩ false
#guard centralBankFrozen ⟨2025, 3, 15⟩ true
#guard !centralBankFrozen ⟨2025, 3, 15⟩ false
#guard !centralBankFrozen ⟨2025, 5, 29⟩ true
#guard !centralBankFrozen ⟨2011, 12, 1⟩ true

/-! ## Syria: derogations -/

def listed2015 : Date := ⟨2015, 1, 27⟩

-- Art. 16(a): basic needs, authorised.
#guard permitted syria { ground := .basicNeeds, listedOn := listed2015, authorised := true }
#guard !permitted syria { ground := .basicNeeds, listedOn := listed2015 }

-- Art. 16(d): extraordinary expenses notified 3 March 2026, authorised 17 March (14 days) is
-- lawful; 16 March is too early.
#guard permitted syria
  { ground := .extraordinary, listedOn := listed2015, authorised := true,
    notifiedOn := some ⟨2026, 3, 3⟩, authorisedOn := some ⟨2026, 3, 17⟩ }
#guard !permitted syria
  { ground := .extraordinary, listedOn := listed2015, authorised := true,
    notifiedOn := some ⟨2026, 3, 3⟩, authorisedOn := some ⟨2026, 3, 16⟩ }

-- Art. 17: energy needs need four weeks: 3 March to 31 March 2026 (28 days) is enough.
#guard permitted syria
  { ground := .energyNeeds, listedOn := listed2015, authorised := true,
    notifiedOn := some ⟨2026, 3, 3⟩, authorisedOn := some ⟨2026, 3, 31⟩ }
#guard !permitted syria
  { ground := .energyNeeds, listedOn := listed2015, authorised := true,
    notifiedOn := some ⟨2026, 3, 3⟩, authorisedOn := some ⟨2026, 3, 30⟩ }

-- Art. 18(1)(a): an arbitral award of 2016 for a person listed in 2015 does not qualify; a
-- Union judgment of 2016 does.
#guard !permitted syria
  { ground := .priorDecision, listedOn := listed2015, authorised := true,
    decision := some ⟨.arbitral, ⟨2016, 4, 1⟩⟩ }
#guard permitted syria
  { ground := .priorDecision, listedOn := listed2015, authorised := true,
    decision := some ⟨.judicialUnion, ⟨2016, 4, 1⟩⟩ }

-- Art. 20: a contract concluded in 2014 qualifies, one of 2016 does not.
#guard permitted syria
  { ground := .priorContract, listedOn := listed2015, authorised := true,
    releasesFrozen := true, contractOn := some ⟨2014, 6, 1⟩ }
#guard !permitted syria
  { ground := .priorContract, listedOn := listed2015, authorised := true,
    releasesFrozen := true, contractOn := some ⟨2016, 6, 1⟩ }

-- Art. 16a(1)(d): an NGO in a UN response plan is exempt; Art. 16a(2) petroleum exemption
-- does not release frozen funds.
#guard permitted syria { ground := .humanitarianActor .ngoUnPlan, listedOn := listed2015 }
#guard permitted syria { ground := .petroleumHumanitarian, listedOn := listed2015 }
#guard !permitted syria
  { ground := .petroleumHumanitarian, listedOn := listed2015, releasesFrozen := true }

-- Art. 19: crediting is exempt only if the additions are frozen.
#guard permitted syria { ground := .crediting, listedOn := listed2015 }
#guard !permitted syria { ground := .crediting, listedOn := listed2015, proceedsFrozen := false }

-- Art. 15a: no longer usable, even for "entity 42" with an authorisation.
#guard !permitted syria
  { ground := .governmentCooperation, listedOn := ⟨2012, 6, 26⟩, authorised := true,
    entityNumber := some 42 }
-- Before 2026/1107 (Annex II still containing No 42), the same request met Art. 15a.
#guard art15aEntity (42 :: syriaEntities) (some 42)

-- Art. 16a(4): deemed grant. Request received Monday 2 March 2026; the fifth working day is
-- Monday 9 March. A reaction on 9 March prevents the deemed grant, one on 10 March is late.
#guard Reg269.silenceEnd [] ⟨2026, 3, 2⟩ = (⟨2026, 3, 9⟩ : Date).toDays
#guard !deemedAuthorised syria .humanitarianAuth [] ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩)
#guard deemedAuthorised syria .humanitarianAuth [] ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩)
#guard !deemedAuthorised syria .basicNeeds [] ⟨2026, 3, 2⟩ none

-- Art. 16: inform within four weeks; an authorisation of Friday 6 March 2026 is reported by
-- Friday 3 April 2026.
#guard informDeadline syria .basicNeeds [] ⟨2026, 3, 6⟩ = some (⟨2026, 4, 3⟩ : Date).toDays
-- 2021/1275 Art. 3(2): two weeks, by Friday 20 March 2026.
#guard informDeadline lebanon .basicNeeds [] ⟨2026, 3, 6⟩ = some (⟨2026, 3, 20⟩ : Date).toDays
#guard informDeadline hariri .basicNeeds [] ⟨2026, 3, 6⟩ = none

/-! ## Syria: listing criteria -/

-- A colonel in post 2013 to 2019.
#guard listable { category := .officer, rank := .colonel, postFrom := ⟨2013, 1, 1⟩,
                  postTo := ⟨2019, 12, 31⟩ }
-- A lieutenant colonel is outside (d), unless associated with a listed person.
#guard !listable { category := .officer, rank := .lieutenantColonel }
#guard listable { category := .officer, rank := .lieutenantColonel } (associated := true)
-- A security officer who left in March 2011 is outside (e).
#guard !listable { category := .security, postFrom := ⟨2005, 1, 1⟩, postTo := ⟨2011, 3, 31⟩ }
-- A minister in office from 2010 to 2012 overlaps the window.
#guard listable { category := .minister, postFrom := ⟨2010, 1, 1⟩, postTo := ⟨2012, 6, 30⟩ }
-- Art. 15(1b): a family member shown to pose no real risk of circumvention is excluded under
-- the literal reading, not under the cumulative one.
#guard !listable { category := .family, noRisk := true }
#guard !({ category := .family, noRisk := true } : Profile).excludedConjunctive

/-! ## Syria: trade -/

#guard tradeLawful { item := .other, activity := .trade }
#guard !tradeLawful { item := .annexIA, activity := .trade, authorised := true }
#guard tradeLawful { item := .annexIA, activity := .trade, authorised := true,
                     humanitarian := true }
#guard tradeLawful { item := .annexIA, activity := .financing, authorised := true, opcw := true }
#guard tradeLawful { item := .annexIX, activity := .trade, authorised := true }
#guard !tradeLawful { item := .annexIX, activity := .trade }
#guard !tradeLawful { item := .annexV, activity := .monitoringService, authorised := true,
                      monitoringRisk := true }
-- Art. 3a: insurance of a shipment of Common Military List goods from Syria is prohibited;
-- the sale itself is not within Art. 3a.
#guard !tradeLawful { item := .militaryList, activity := .financing }
#guard tradeLawful { item := .militaryList, activity := .trade }
-- Art. 11c: suspected looted antiquity, exported in 2013: prohibited; exported in 2009: allowed.
#guard !tradeLawful { item := .culturalProperty, activity := .trade, suspectRemoval := true,
                      exportedOn := some ⟨2013, 5, 1⟩ }
#guard tradeLawful { item := .culturalProperty, activity := .trade, suspectRemoval := true,
                     exportedOn := some ⟨2009, 5, 1⟩ }
#guard tradeLawful { item := .culturalProperty, activity := .trade, suspectRemoval := true,
                     safeReturn := true }

/-! ## No claims -/

#guard !claimSatisfiable syriaBars .onBehalfOfSyrian false
#guard claimSatisfiable syriaBars .syrian true
#guard claimSatisfiable syriaBars .other false
#guard !claimSatisfiable lebanonBars .listed false
#guard ({ registeredInSyria := true } : SyrianTest).isSyrian
#guard !({} : SyrianTest).isSyrian

/-! ## Lebanon (2021/1275) and Hariri (305/2006) -/

#guard permitted lebanon
  { ground := .extraordinary, listedOn := ⟨2026, 1, 1⟩, authorised := true,
    notifiedOn := some ⟨2026, 3, 3⟩, authorisedOn := some ⟨2026, 3, 17⟩ }
#guard !permitted lebanon { ground := .evacuation, listedOn := ⟨2026, 1, 1⟩, authorised := true }
#guard permitted lebanon
  { ground := .humanitarianActor .memberStateAgency, listedOn := ⟨2026, 1, 1⟩ }
#guard lebanonEligible true (some .financialMisconduct) false
#guard lebanonEligible false none true

#guard permitted hariri
  { ground := .legalFees, listedOn := ⟨2006, 3, 1⟩, authorised := true,
    committeeApproved := true }
#guard !permitted hariri
  { ground := .legalFees, listedOn := ⟨2006, 3, 1⟩, authorised := true }
#guard permitted hariri
  { ground := .humanitarianActor .committeeDesignated, listedOn := ⟨2006, 3, 1⟩ }
#guard !permitted hariri
  { ground := .humanitarianActor .memberStateAgency, listedOn := ⟨2006, 3, 1⟩ }
#guard permitted hariri { ground := .interest, listedOn := ⟨2006, 3, 1⟩ }

-- Empty annexes: nothing frozen, even through holdings.
#guard !Ownership.frozen ⟨fun _ => false, [⟨1, 2, 10000⟩], []⟩ 2

/-! ## Lebanon arms services (1412/2006) -/

-- Notification received Monday 2 March 2026; the 14 days end Monday 16 March.
#guard periodEnd [] ⟨2026, 3, 2⟩ (.days 14) = (⟨2026, 3, 16⟩ : Date).toDays

def lafCase : ArmsCase :=
  { service := .technicalAssistance, recipient := .laf, activityStart := ⟨2026, 4, 1⟩,
    notificationReceived := some ⟨2026, 3, 2⟩, authorisedOn := some ⟨2026, 3, 17⟩ }

#guard armsLawful [] lafCase
-- Authorised on the last day of the objection period: too early.
#guard !armsLawful [] { lafCase with authorisedOn := some ⟨2026, 3, 16⟩ }
-- An objection on 10 March defeats the authorisation; one on 20 March is late.
#guard !armsLawful [] { lafCase with objection := some ⟨2026, 3, 10⟩ }
#guard armsLawful [] { lafCase with objection := some ⟨2026, 3, 20⟩ }
-- Authorised after the activity started.
#guard !armsLawful [] { lafCase with activityStart := ⟨2026, 3, 10⟩ }
-- A private security company: needs notification, case-by-case, and host authorisation.
#guard !armsLawful [] { lafCase with recipient := .other }
#guard armsLawful []
  { lafCase with recipient := .other, caseByCase := true, hostAuthorised := true }
#guard !armsLawful []
  { lafCase with recipient := .militia, caseByCase := true, hostAuthorised := true }
-- Financing a troop contributor's procurement for UNIFIL.
#guard armsLawful [] { service := .financing, recipient := .unifilContributor,
                       activityStart := ⟨2026, 4, 1⟩, authorisedOn := some ⟨2026, 3, 1⟩,
                       forUnifil := true }
-- Outside Lebanon: no prohibition.
#guard armsLawful [] { lafCase with lebanonNexus := false, authorisedOn := none }

/-! ## Scope and duration -/

#guard applies { memberStateNational := true }
#guard !applies {}
#guard syriaActive { listedOn := listed2015 } ⟨2027, 6, 1⟩
#guard !syriaActive { listedOn := listed2015 } ⟨2027, 6, 2⟩
#guard lebanonEnd = ⟨2027, 7, 31⟩

-- Implementing Regulation 2024/1517, Art. 1: Ali Douba (No 41) deleted, Ali Mamluk (No 3) and
-- Al-Aqila Company (B 95) replaced, No 1 unchanged.
#guard change2024_1517 ⟨.persons, 41⟩ == .deleted
#guard change2024_1517 ⟨.persons, 3⟩ == .replaced
#guard change2024_1517 ⟨.entities, 95⟩ == .replaced
#guard change2024_1517 ⟨.entities, 41⟩ == .unchanged
#guard apply2024_1517 [⟨.persons, 1⟩, ⟨.persons, 23⟩, ⟨.entities, 23⟩] == [⟨.persons, 1⟩, ⟨.entities, 23⟩]
#guard (amendments.head?.map (·.personsAmended)) == some replacedPersons2024_1517.length

end EuLaw.Sanctions.LevantTests
