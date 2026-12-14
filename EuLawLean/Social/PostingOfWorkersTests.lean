import EuLawLean.Social.PostingOfWorkers

/-!
# Tests: Directive 96/71/EC (posting of workers), as amended by Directive 2018/957

Invented cases: an electrician posted from Poland to Finland, a replacement welder, a machine
installer, short postings under the Member State options, merchant navy and third-country cases,
drivers under Directive 2020/1057, a posting straddling 30 July 2020, pay with posting
allowances, agency workers and an onward posting by a user undertaking. Member State options
are set explicitly where a case uses them; they describe no particular Member State.
-/

namespace EuLaw.Social.PostingOfWorkersTests

open EuLaw.Time EuLaw.Social.PostingOfWorkers

/-! ## Long-term posting (Art. 3(1) and (1a)) -/

/-- An electrician posted by a Polish contractor to a Finnish building site from 1 March 2026
    to 30 June 2027, under a service contract (Art. 1(3)(a)). -/
def electrician : Situation :=
  { measure := .serviceContract, normalState := .PL, host := .FI,
    start := ⟨2026, 3, 1⟩, lastDay := ⟨2027, 6, 30⟩ }

#guard electrician.inScope ⟨2026, 12, 1⟩
#guard electrician.versionOn ⟨2026, 12, 1⟩ == .amended
-- Month 10: the core of Art. 3(1), including accommodation and travel allowances.
#guard electrician.guaranteed {} ⟨2026, 12, 1⟩ .remuneration
#guard electrician.guaranteed {} ⟨2026, 12, 1⟩ .accommodation
#guard electrician.guaranteed {} ⟨2026, 12, 1⟩ .travelAllowances
#guard !electrician.guaranteed {} ⟨2026, 12, 1⟩ .otherTerm
-- The 12 months end on 28 February 2027; from 1 March 2027 all applicable terms.
#guard electrician.longTermFrom == ⟨2027, 3, 1⟩
#guard !electrician.guaranteed {} ⟨2027, 2, 28⟩ .otherTerm
#guard electrician.guaranteed {} ⟨2027, 3, 1⟩ .otherTerm
-- Except the Art. 3(1a), second subparagraph, matters.
#guard !electrician.guaranteed {} ⟨2027, 3, 1⟩ .conclusionTermination
#guard !electrician.guaranteed {} ⟨2027, 3, 1⟩ .supplementaryPension

/-- With a motivated notification the threshold moves to 18 months: 1 September 2027. -/
def electricianNotified : Situation := { electrician with motivatedNotification := true }

#guard electricianNotified.longTermFrom == ⟨2027, 9, 1⟩
#guard !electricianNotified.guaranteed {} ⟨2027, 3, 1⟩ .otherTerm
#guard !electricianNotified.guaranteed {} ⟨2027, 6, 30⟩ .otherTerm

/- A posting from 31 August 2026 with a notification: the 18 months end with February 2028,
   a leap year, so the long-term regime starts on 29 February 2028 (last day of the month). -/
#guard ({ electricianNotified with start := ⟨2026, 8, 31⟩ } : Situation).longTermFrom ==
  ⟨2028, 2, 29⟩

/-! ## Replacement (Art. 3(1a), fourth subparagraph) -/

-- The welder replaces a colleague posted for 245 days (1 March to 31 October 2026).
#guard replacementWelder.notionalStart == ⟨2026, 3, 1⟩
#guard replacementWelder.longTermFrom == ⟨2027, 3, 1⟩
#guard replacementWelder.guaranteed {} ⟨2027, 3, 1⟩ .otherTerm
-- Counted alone, his posting would reach 12 months only on 1 November 2027.
#guard ({ replacementWelder with priorDays := 0 } : Situation).longTermFrom == ⟨2027, 11, 1⟩

/-! ## Exceptions (Art. 3(2) to (6)) -/

/-- A German supplier's technicians install a printing press in Belgium for five days
    (Art. 3(2)). -/
def installer : Situation :=
  { measure := .serviceContract, normalState := .DE, host := .BE,
    start := ⟨2026, 9, 7⟩, lastDay := ⟨2026, 9, 11⟩, initialAssembly := true }

#guard installer.lengthDays == 5
#guard !installer.guaranteed {} ⟨2026, 9, 8⟩ .remuneration
#guard !installer.guaranteed {} ⟨2026, 9, 8⟩ .paidLeave
#guard installer.guaranteed {} ⟨2026, 9, 8⟩ .workAndRest
#guard installer.guaranteed {} ⟨2026, 9, 8⟩ .healthSafety
-- Building work of the Annex: no exception.
#guard ({ installer with buildingWork := true } : Situation).guaranteed {} ⟨2026, 9, 8⟩
  .remuneration
-- Ten days: beyond eight days.
#guard ({ installer with lastDay := ⟨2026, 9, 16⟩ } : Situation).guaranteed {} ⟨2026, 9, 8⟩
  .remuneration
-- Five days, but the post was filled for four days before (Art. 3(6)): nine days.
#guard ({ installer with priorDays := 4 } : Situation).guaranteed {} ⟨2026, 9, 8⟩ .remuneration

/-- A three-week intra-group posting from Austria to Slovenia (Art. 1(3)(b)). -/
def shortPosting : Situation :=
  { measure := .intraGroup, normalState := .AT, host := .SI,
    start := ⟨2026, 10, 5⟩, lastDay := ⟨2026, 10, 23⟩ }

#guard shortPosting.withinOneMonth
#guard shortPosting.guaranteed {} ⟨2026, 10, 6⟩ .remuneration
-- Art. 3(3): the Member State has used the one-month option.
#guard !shortPosting.guaranteed { oneMonthException := true } ⟨2026, 10, 6⟩ .remuneration
#guard shortPosting.guaranteed { oneMonthException := true } ⟨2026, 10, 6⟩ .paidLeave
-- Not for agency workers (Art. 1(3)(c)).
#guard ({ shortPosting with measure := .hireOut } : Situation).guaranteed
  { oneMonthException := true } ⟨2026, 10, 6⟩ .remuneration
-- Art. 3(4): only through a sector collective agreement where the option allows it.
#guard shortPosting.guaranteed { oneMonthByAgreement := true } ⟨2026, 10, 6⟩ .remuneration
#guard !({ shortPosting with sectorAgreementExemption := true } : Situation).guaranteed
  { oneMonthByAgreement := true } ⟨2026, 10, 6⟩ .remuneration
-- Five weeks: more than one month.
#guard !({ shortPosting with lastDay := ⟨2026, 11, 6⟩ } : Situation).withinOneMonth

/-- Art. 3(5): non-significant maintenance work, with the national option used; the exemption
    from leave and remuneration lapses once the posting exceeds 12 months (Art. 3(1a)). -/
def maintenance : Situation :=
  { measure := .serviceContract, normalState := .CZ, host := .SK,
    start := ⟨2025, 1, 6⟩, lastDay := ⟨2026, 12, 18⟩, nonSignificantWork := true }

#guard !maintenance.guaranteed { nonSignificantException := true } ⟨2025, 6, 2⟩ .paidLeave
#guard !maintenance.guaranteed { nonSignificantException := true } ⟨2025, 6, 2⟩ .remuneration
#guard maintenance.guaranteed { nonSignificantException := true } ⟨2026, 1, 6⟩ .remuneration
#guard maintenance.guaranteed {} ⟨2025, 6, 2⟩ .remuneration

/-! ## Scope (Arts. 1 and 2) -/

#guard !({ electrician with merchantNavySeagoing := true } : Situation).inScope ⟨2026, 12, 1⟩
#guard !({ electrician with host := .PL } : Situation).inScope ⟨2026, 12, 1⟩
#guard !({ electrician with establishedInMemberState := false } : Situation).inScope
  ⟨2026, 12, 1⟩
#guard !({ electrician with limitedPeriod := false } : Situation).inScope ⟨2026, 12, 1⟩
#guard !({ electrician with employmentRelationship := false } : Situation).inScope
  ⟨2026, 12, 1⟩
-- Art. 6: the Finnish courts.
#guard electrician.jurisdiction == .FI

/- Art. 1(4): a host State requiring all core matters from Member State undertakings may not
   require only remuneration from a third-country undertaking. -/
#guard noMoreFavourable (electrician.guaranteed {} ⟨2026, 12, 1⟩)
  (electrician.guaranteed {} ⟨2026, 12, 1⟩)
#guard !noMoreFavourable (electrician.guaranteed {} ⟨2026, 12, 1⟩) (· == .remuneration)

/-! ## Drivers (Directive 2020/1057, Art. 1) -/

/-- A Lithuanian haulier's driver on a bilateral operation from Lithuania to Germany. -/
def bilateralDriver : Situation :=
  { measure := .serviceContract, normalState := .LT, host := .DE,
    start := ⟨2026, 4, 1⟩, lastDay := ⟨2026, 4, 3⟩, driver := some .bilateralGoods }

#guard !bilateralDriver.inScope ⟨2026, 4, 2⟩
#guard !({ bilateralDriver with driver := some .transit } : Situation).inScope ⟨2026, 4, 2⟩
#guard !({ bilateralDriver with driver := some .combinedRoadLeg } : Situation).inScope
  ⟨2026, 4, 2⟩
#guard ({ bilateralDriver with driver := some .cabotage } : Situation).inScope ⟨2026, 4, 2⟩
#guard ({ bilateralDriver with driver := some .crossTrade } : Situation).inScope ⟨2026, 4, 2⟩
-- Before 2 February 2022 the general rules applied, in the original wording.
/-- The same driver in June 2021. -/
def driver2021 : Situation :=
  { bilateralDriver with start := ⟨2021, 6, 1⟩, lastDay := ⟨2021, 6, 3⟩ }

#guard driver2021.inScope ⟨2021, 6, 2⟩
#guard driver2021.versionOn ⟨2021, 6, 2⟩ == .original
-- A driver hired out by an agency (Art. 1(3)(c)) is outside the specific rules.
#guard ({ bilateralDriver with measure := .hireOut } : Situation).inScope ⟨2026, 4, 2⟩
-- Cross-trade: previous drivers' periods are not cumulated (Art. 1(8)); cabotage: they are.
#guard ({ bilateralDriver with driver := some .crossTrade, priorDays := 300 } :
  Situation).countedPrior == 0
#guard ({ bilateralDriver with driver := some .cabotage, priorDays := 300 } :
  Situation).countedPrior == 300

/-! ## Versions (Art. 3 of Directive 2018/957) -/

/-- A posting from 2 January 2019 to 31 December 2020 straddling 30 July 2020. -/
def straddling : Situation :=
  { measure := .serviceContract, normalState := .PT, host := .FR,
    start := ⟨2019, 1, 2⟩, lastDay := ⟨2020, 12, 31⟩ }

-- After 13 months, still under the original wording: no long-term regime, no point (h).
#guard !straddling.guaranteed {} ⟨2020, 2, 3⟩ .otherTerm
#guard !straddling.guaranteed {} ⟨2020, 2, 3⟩ .accommodation
#guard straddling.guaranteed {} ⟨2020, 2, 3⟩ .remuneration
-- From 30 July 2020 the amended wording applies, and the months already completed count.
#guard straddling.guaranteed {} ⟨2020, 7, 30⟩ .otherTerm
#guard straddling.guaranteed {} ⟨2020, 7, 30⟩ .accommodation
#guard !straddling.guaranteed {} ⟨2020, 7, 29⟩ .otherTerm

#guard amendmentInForce == ⟨2018, 7, 29⟩
#guard transpositionDeadline == ⟨1999, 12, 16⟩
#guard reviewDeadline == ⟨2001, 12, 16⟩

/-! ## Remuneration (Art. 3(1)(c), (1b) and (7)) -/

/-- Finnish pay for the job, monthly, in cents: minimum rate EUR 2 500, mandatory remuneration
    with all its elements EUR 2 800, agency workers EUR 2 950. -/
def finnishPay : HostPay :=
  { minimumRate := 250000, remuneration := 280000, agencyWorkerPay := 295000 }

/-- EUR 2 600 base pay and a posting allowance of EUR 300, of which EUR 100 reimburse
    travel. -/
def splitAllowance : Pay := { base := 260000, allowance := 30000, reimbursement := some 10000 }

#guard splitAllowance.counted == 280000
#guard electrician.payCompliant {} ⟨2026, 12, 1⟩ finnishPay splitAllowance
-- The split is not determined: the whole allowance is deemed reimbursement.
#guard ({ splitAllowance with reimbursement := none } : Pay).counted == 260000
#guard !electrician.payCompliant {} ⟨2026, 12, 1⟩ finnishPay
  { splitAllowance with reimbursement := none }
-- Paying the minimum rate met the original wording, not the amended one.
#guard straddling.payCompliant {} ⟨2020, 2, 3⟩ finnishPay { base := 250000 }
#guard !straddling.payCompliant {} ⟨2020, 9, 1⟩ finnishPay { base := 250000 }
-- Art. 3(1b): an agency worker must reach the host agency workers' pay.
#guard !({ electrician with measure := .hireOut } : Situation).payCompliant {} ⟨2026, 12, 1⟩
  finnishPay splitAllowance
#guard ({ electrician with measure := .hireOut } : Situation).agencyTerms ⟨2026, 12, 1⟩
-- The five-day installer is exempt from host remuneration.
#guard installer.payCompliant {} ⟨2026, 9, 8⟩ finnishPay { base := 100000 }

/-! ## Onward posting by a user undertaking (Art. 1(3), second subparagraph) -/

/-- An Austrian agency hires a worker out to an Austrian builder, who sends him to a site in
    Slovenia. -/
def onward : OnwardPosting :=
  { normalState := .AT, workState := .SI, start := ⟨2026, 5, 4⟩, lastDay := ⟨2026, 8, 28⟩ }

#guard onward.posted
#guard onward.toSituation.measure == .hireOut
#guard onward.toSituation.agencyTerms ⟨2026, 6, 1⟩
#guard !({ onward with workState := .AT } : OnwardPosting).posted

/-! ## Art. 3(1)(i) and (8) -/

#guard Journey.underPointI .regularPlaceInHost
#guard Journey.underPointI .sentToOtherPlace
#guard !Journey.underPointI .homeToHost
#guard Source.counts {} .universallyApplicable
#guard !Source.counts {} .generallyApplicable
#guard Source.counts { generallyApplicable := true } .generallyApplicable
#guard !Source.counts { mostRepresentative := true } .otherAgreement

/-! ## Website, further terms, cooperation and enforcement (Arts. 3(1), 3(9), 3(10), 4, 5) -/

#guard !({ publishedWithoutUndueDelay := true, transparent := true, includesRemunerationElements := true, includesLongTermTerms := true, accurateAndUpToDate := true, indicatesApplicableTerms := false } : NationalWebsite).compliant
#guard websiteMitigates { publishedWithoutUndueDelay := true, transparent := true, includesRemunerationElements := true, includesLongTermTerms := true, accurateAndUpToDate := true, indicatesApplicableTerms := false }
-- Art. 3(9): only for agency workers.
#guard !furtherAgencyTermsAllowed electrician true
#guard furtherAgencyTermsAllowed { electrician with measure := .hireOut } true
#guard publicPolicyTermAllowed true true true && !publicPolicyTermAllowed true true false
#guard !({ liaisonOfficeDesignated := true, notifiedToStatesAndCommission := true, answersReasonedRequests := true, tacklesAbuses := true, seeksMissingInformation := true, freeOfCharge := false } : Cooperation).compliant
-- Art. 5: Finland and Poland are both responsible for the electrician's posting.
#guard responsibleStates electrician == [.FI, .PL]
#guard art5Compliant true true true true && !art5Compliant true true true false
#guard shamPostingProtection true 120 100 == 120 && shamPostingProtection true 90 100 == 100

end EuLaw.Social.PostingOfWorkersTests
