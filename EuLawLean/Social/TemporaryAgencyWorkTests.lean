import EuLawLean.Social.TemporaryAgencyWork

/-!
# Tests: Directive 2008/104/EC (temporary agency work)

Invented cases: a warehouse worker placed by an agency with a logistics company, a nurse placed
with a public hospital, an engineer on a permanent agency contract, a metalworking sector
agreement, a national arrangement with a qualifying period, hiring clauses, fees and headcounts.
Member State options are set explicitly where a case uses them; they describe no particular
Member State.
-/

namespace EuLaw.Social.TemporaryAgencyWorkTests

open EuLaw.Time EuLaw.Social.TemporaryAgencyWork

/-! ## Scope (Arts. 1 and 3) -/

/-- A warehouse worker placed with a logistics company from 2 March to 30 June 2026, at 15.50
    euros an hour against 17 euros for a direct recruit, same hours and holidays (Art. 5(1)). -/
def warehouse : Assignment :=
  { start := ⟨2026, 3, 2⟩, lastDay := some ⟨2026, 6, 30⟩,
    actual := ⟨1550, 40, 25⟩, directRecruit := ⟨1700, 40, 25⟩ }

#guard warehouse.inScope {}

/- A nurse placed with a public, non-profit hospital that is engaged in economic activities
   (Art. 1(2)). -/
#guard ({ warehouse with user := { isPublic := true, forGain := false } } : Assignment).inScope {}

/- A part-time worker is covered (Art. 3(2), second subparagraph). -/
#guard ({ warehouse with status := some .partTime } : Assignment).inScope {}

/- A contract under a publicly supported retraining programme: covered unless the Member State
   uses Art. 1(3). -/
#guard ({ warehouse with trainingScheme := true } : Assignment).inScope {}
#guard !({ warehouse with trainingScheme := true } : Assignment).inScope
  { excludeTrainingSchemes := true }

/- A person not protected as a worker under national law (Art. 3(1)(a)). -/
#guard !({ warehouse with isWorker := false } : Assignment).inScope {}

/-! ## Equal treatment (Art. 5(1)) -/

/- The warehouse worker is underpaid by 1.50 euros an hour: a breach on 15 April 2026. -/
#guard !compliesArt5 {} warehouse ⟨2026, 4, 15⟩

/- Before and after the assignment Art. 5(1) imposes nothing. -/
#guard compliesArt5 {} warehouse ⟨2026, 3, 1⟩
#guard compliesArt5 {} warehouse ⟨2026, 7, 1⟩

/- Paid like the direct recruit: compliant. -/
#guard compliesArt5 {} { warehouse with actual := ⟨1700, 40, 25⟩ } ⟨2026, 4, 15⟩

/- Equal pay, but 42 hours a week against 40, or 22 days of holiday against 25: breach. -/
#guard !compliesArt5 {} { warehouse with actual := ⟨1700, 42, 25⟩ } ⟨2026, 4, 15⟩
#guard !compliesArt5 {} { warehouse with actual := ⟨1700, 40, 22⟩ } ⟨2026, 4, 15⟩

/- Equal basic conditions, but shorter breaks and rest periods than at the user
   (Art. 3(1)(f)(i)). -/
#guard !compliesArt5 {}
  { warehouse with actual := ⟨1700, 40, 25⟩, otherTimeNoLessFavourable := false } ⟨2026, 4, 15⟩

/- Equal basic conditions, but a pregnant worker is denied the user's protective rules
   (Art. 5(1), second subparagraph). -/
#guard !compliesArt5 {}
  { warehouse with actual := ⟨1700, 40, 25⟩, userRulesComplied := false } ⟨2026, 4, 15⟩

/-! ## Permanent contracts (Art. 5(2)) -/

/-- An engineer with a permanent agency contract, paid between assignments, at 30 euros an
    hour against 34 euros at the user. -/
def engineer : Assignment :=
  { start := ⟨2026, 1, 12⟩, permanentContract := true, paidBetweenAssignments := true,
    actual := ⟨3000, 37, 30⟩, directRecruit := ⟨3400, 37, 30⟩,
    derogation := .permanentContract }

/- With the Member State option: compliant. -/
#guard compliesArt5 { permanentContractExemption := true } engineer ⟨2026, 2, 2⟩

/- Without the option: breach. -/
#guard !compliesArt5 {} engineer ⟨2026, 2, 2⟩

/- With the option, but five holidays fewer: breach, Art. 5(2) concerns pay only. -/
#guard !compliesArt5 { permanentContractExemption := true }
  { engineer with actual := ⟨3000, 37, 25⟩ } ⟨2026, 2, 2⟩

/- A fixed-term agency contract cannot use Art. 5(2). -/
#guard !compliesArt5 { permanentContractExemption := true }
  { engineer with permanentContract := false } ⟨2026, 2, 2⟩

/-! ## Collective agreements (Art. 5(3)) -/

/-- A metalworking sector agreement for agency workers at 16 euros an hour, 40 hours, 25 days,
    which the social partners say respects the overall protection (for example through pay
    between assignments). -/
def sectorTerms : Conditions := ⟨1600, 40, 25⟩

def metalworker : Assignment :=
  { warehouse with actual := ⟨1600, 40, 25⟩, derogation := .collectiveAgreement sectorTerms true }

#guard compliesArt5 { collectiveAgreements := true } metalworker ⟨2026, 4, 15⟩

/- Below the agreement's own terms: breach. -/
#guard !compliesArt5 { collectiveAgreements := true }
  { metalworker with actual := ⟨1550, 40, 25⟩ } ⟨2026, 4, 15⟩

/- An agreement that does not respect the overall protection does not derogate. -/
#guard !compliesArt5 { collectiveAgreements := true }
  { metalworker with derogation := .collectiveAgreement sectorTerms false } ⟨2026, 4, 15⟩

/- Without the Member State option, the agreement does not derogate. -/
#guard !compliesArt5 {} metalworker ⟨2026, 4, 15⟩

/-! ## National arrangements and successive assignments (Art. 5(4) and (5)) -/

/-- A Member State without an extension system; an agreement of the national social partners
    sets a 12-week (84-day) qualifying period with a floor of 14 euros an hour, 40 hours and 25
    days. -/
def arrangementOptions : Options :=
  { noExtensionSystem := true,
    arrangement := some { qualifyingDays := 84, floor := some ⟨1400, 40, 25⟩ } }

def arrangementWorker : Assignment :=
  { warehouse with actual := ⟨1500, 40, 25⟩, derogation := .nationalArrangement }

/- Day 84 of the assignment (24 May 2026): still in the qualifying period. -/
#guard compliesArt5 arrangementOptions arrangementWorker ⟨2026, 5, 24⟩

/- From the 85th day, 25 May 2026: equal treatment, and 15 euros against 17 is a breach. -/
#guard !compliesArt5 arrangementOptions arrangementWorker ⟨2026, 5, 25⟩

/- Below the arrangement's floor during the qualifying period: breach. -/
#guard !compliesArt5 arrangementOptions
  { arrangementWorker with actual := ⟨1300, 40, 25⟩ } ⟨2026, 4, 1⟩

/- Where the Member State has an extension system, the arrangement does not derogate. -/
#guard !compliesArt5 { arrangementOptions with noExtensionSystem := false } arrangementWorker
  ⟨2026, 4, 1⟩

/- An arrangement without adequate protection does not derogate. -/
#guard !compliesArt5
  { arrangementOptions with
    arrangement := some { qualifyingDays := 84, floor := some ⟨1400, 40, 25⟩,
                          adequateProtection := false } }
  arrangementWorker ⟨2026, 4, 1⟩

/-- The worker had an earlier assignment with the same user from 5 January 2026 and the new one
    starts on 2 March, the break designed to restart the qualifying period. -/
def rotatedWorker : Assignment :=
  { arrangementWorker with chainStart := some ⟨2026, 1, 5⟩, designedToCircumvent := true }

/- Without a national aggregation measure, the period runs from 2 March: compliant on 15 April. -/
#guard compliesArt5 arrangementOptions rotatedWorker ⟨2026, 4, 15⟩

/- With the measure, it ran from 5 January and ended on 29 March: breach on 15 April. -/
#guard !compliesArt5 { arrangementOptions with aggregateSuccessive := true } rotatedWorker
  ⟨2026, 4, 15⟩
#guard compliesArt5 { arrangementOptions with aggregateSuccessive := true } rotatedWorker
  ⟨2026, 3, 29⟩
#guard !compliesArt5 { arrangementOptions with aggregateSuccessive := true } rotatedWorker
  ⟨2026, 3, 30⟩

/- A genuine new assignment, not designed to circumvent: no aggregation even under the measure. -/
#guard compliesArt5 { arrangementOptions with aggregateSuccessive := true }
  { rotatedWorker with designedToCircumvent := false } ⟨2026, 4, 15⟩

/-! ## Restrictions (Art. 4) -/

/- A ban on agency work in construction for health and safety reasons: compatible. -/
#guard (Measure.restriction .healthAndSafety).compatible
/- A cap on agency work to prevent abuse: compatible. -/
#guard (Measure.restriction .labourMarket).compatible
/- A ban protecting incumbent firms from competition: not a ground of general interest. -/
#guard !(Measure.restriction .notGeneralInterest).compatible
/- A licence and a financial guarantee for agencies (Art. 4(4)). -/
#guard Measure.agencyRequirement.compatible

/-! ## Access to employment and facilities (Art. 6) -/

/- A clause forbidding the user to hire the worker for a year after the assignment. -/
#guard Clause.prohibitsHire.void
/- A penalty of six months' pay if the user hires the worker. -/
#guard Clause.preventsHire.void
/- A transfer fee covering the agency's recruitment and training costs. -/
#guard !(Clause.recompense true).void
/- A transfer fee far beyond the agency's services. -/
#guard (Clause.recompense false).void

/- A fee of 200 euros to the worker for being taken on by the user: unlawful. -/
#guard !feeLawful .hireAfterAssignment 20000
#guard !feeLawful .recruitmentByUser 5000
#guard feeLawful .recruitmentByUser 0

/- Vacancies posted on the staff notice board (Art. 6(1)). -/
#guard vacanciesOk false true
#guard !vacanciesOk false false

/- Canteen at a higher price for agency workers without an objective reason (Art. 6(4)). -/
#guard !facilitiesOk false false

/-! ## Representation and information (Arts. 7 and 8) -/

/- An agency with 30 own staff and 220 assigned workers: 250 at the agency by default. -/
#guard agencyHeadcount {} 30 220 = 250
/- A user with 45 employees and 10 agency workers, under the Art. 7(2) option: 55. -/
#guard userHeadcount { countAtUser := true } 45 10 = 55
#guard userHeadcount {} 45 10 = 45
/- Options that count agency workers nowhere are not a valid transposition. -/
#guard !({ countAtAgency := false } : Options).valid

/- The user reports on employment to its works council without mentioning agency workers. -/
#guard !art8Complies true false
#guard art8Complies false false

/-! ## Dates -/

#guard transposition == ⟨2011, 12, 5⟩
#guard commissionReview == ⟨2013, 12, 5⟩

-- Art. 9(2): lowering protection "because the Directive requires it" is unlawful.
#guard !reductionLawful 5 3 true true
-- A reform for other reasons that respects the minima is possible.
#guard reductionLawful 5 3 false true
#guard aims.length == 5
-- Art. 10(2): notification on 5 December 2011 is on time, on 6 December late.
#guard ({ measuresAgainstAgenciesAndUsers := true, procedures := true, effective := true, proportionate := true, dissuasive := true, workersMeans := true, notifiedOn := some ⟨2011, 12, 5⟩ } : Enforcement).compliant
#guard !({ measuresAgainstAgenciesAndUsers := true, procedures := true, effective := true, proportionate := true, dissuasive := true, workersMeans := true, notifiedOn := some ⟨2011, 12, 6⟩ } : Enforcement).compliant

end EuLaw.Social.TemporaryAgencyWorkTests
