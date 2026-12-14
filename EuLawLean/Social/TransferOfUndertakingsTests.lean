import EuLawLean.Social.TransferOfUndertakings

/-!
# Tests: Directive 2001/23/EC (transfers of undertakings)

Invented cases: a hospital outsourcing its canteen, a ferry operator selling a line or a single
ship, a municipal reorganisation, a logistics company sold in liquidation and in supervised
reorganisation. Member State options are set explicitly where a case uses them; they describe
no particular Member State.
-/

namespace EuLaw.Social.TransferOfUndertakingsTests

open EuLaw.Time EuLaw.Social.TransferOfUndertakings

/-! ## Scope (Arts. 1 and 2) -/

/-- A hospital hands its canteen, with its staff and equipment, to a catering company. The
    activity is ancillary to the hospital's and the hospital is not run for gain: still a
    transfer (Art. 1(1)(b) and (c)). -/
def canteen : Transfer := { ancillaryActivity := true, forGain := false }
#guard canteen.inScope

/- The caterer takes over nothing and no one: the entity does not keep its identity. -/
#guard !({ canteen with retainsIdentity := false } : Transfer).inScope

/-- A ferry line sold with its two ships, crews and booking office to a transferee in another
    Member State (Art. 1(3), first subparagraph). -/
def ferryLine : Transfer := { vessels := .partOfUndertaking }
#guard ferryLine.inScope

/- The same line sold to a transferee outside the Union, the business leaving the Union too. -/
#guard !({ ferryLine with transfereeInUnion := false, remainsInUnion := false } : Transfer).inScope

/- The transferee is outside the Union but the business stays in the Union: covered. -/
#guard ({ ferryLine with transfereeInUnion := false } : Transfer).inScope

/- A single ship sold on its own (Art. 1(3), second subparagraph). -/
#guard !({ vessels := .exclusively } : Transfer).inScope

/- A municipality moves its building permit office to the regional authority (Art. 1(1)(c),
   second sentence). -/
#guard !({ publicAdministrativeReorganisation := true } : Transfer).inScope

/- A shop outside the territorial scope of the Treaty (Art. 1(2)). -/
#guard !({ situatedInUnion := false } : Transfer).inScope

/- Art. 2(2): part-time and fixed-term cooks cannot be excluded. -/
#guard ({ nationalExclusion := some .workingHours } : Employee).covered
#guard ({ nationalExclusion := some .fixedDuration } : Employee).covered

/- Art. 2(2)(c): an agency worker placed with the canteen may be excluded when the canteen is
   transferred, not when the agency's own business is. -/
#guard !({ nationalExclusion := some (.temporaryAgency false) } : Employee).covered
#guard ({ nationalExclusion := some (.temporaryAgency true) } : Employee).covered

/- Art. 2(1)(d): a person not protected as an employee under national law. -/
#guard !({ protectedAsEmployee := false } : Employee).covered

/-! ## Rights and obligations (Art. 3) -/

/-- A cook of the canteen. -/
def cook : Employee := {}

/-- Overtime pay owed for the month before the transfer, not notified to the caterer. -/
def overtime : Obligation := { arosePriorToTransfer := true, notified := false }

/- Art. 3(1) and (2): it passes to the caterer although it was not notified; the hospital is
   released, unless the Member State provides for joint liability. -/
#guard passesToTransferee {} canteen .solvent cook overtime
#guard !transferorLiable {} canteen .solvent cook overtime
#guard transferorLiable { jointLiability := true } canteen .solvent cook overtime
#guard transfereeLiable { jointLiability := true } canteen .solvent cook overtime

/- A cook hired by the caterer the day after the transfer has no claim against the hospital
   under the Directive: the relationship did not exist on the date of transfer. -/
#guard !passesToTransferee {} canteen .solvent { employedOnTransferDate := false } overtime

/- A cook working in the hospital laundry, not assigned to the canteen. -/
#guard !passesToTransferee {} canteen .solvent { assigned := false } overtime

/-- Art. 3(4): old-age rights under the hospital's supplementary scheme pass only where the
    Member State so provides; Art. 3(4)(b) protects them in any case. -/
def oldAgePension : Obligation := { kind := .supplementaryPension .oldAge }
#guard !passesToTransferee {} canteen .solvent cook oldAgePension
#guard passesToTransferee { pensionsTransfer := true } canteen .solvent cook oldAgePension
#guard PensionBenefit.oldAge.protectedByArt3_4b
#guard PensionBenefit.survivors.protectedByArt3_4b
#guard !PensionBenefit.invalidity.protectedByArt3_4b

/-! ## Collective agreements (Art. 3(3)) -/

/-- The canteen is transferred on 1 March 2026. -/
def transferDay : Date := ⟨2026, 3, 1⟩

/-- The hospital's collective agreement, open-ended. -/
def hospitalAgreement : CollectiveAgreement := {}

/- Without a national limit, the terms are still observed years later. -/
#guard observedOn {} transferDay hospitalAgreement ⟨2030, 3, 1⟩

/-- A Member State limiting the period to one year: observed up to and including 1 March 2027,
    not on 2 March 2027. -/
def oneYearLimit : Options := { agreementLimitMonths := some 12 }
#guard oneYearLimit.valid
#guard observedOn oneYearLimit transferDay hospitalAgreement ⟨2027, 3, 1⟩
#guard !observedOn oneYearLimit transferDay hospitalAgreement ⟨2027, 3, 2⟩

/-- A limit of six months is not allowed (Art. 3(3), second subparagraph). Were it applied, the
    terms would stop on 1 September 2026, within the year. -/
def sixMonthLimit : Options := { agreementLimitMonths := some 6 }
#guard !sixMonthLimit.valid
#guard !observedOn sixMonthLimit transferDay hospitalAgreement ⟨2026, 9, 2⟩

/- A transfer on 29 February 2028: the one-year period ends on 28 February 2029. -/
#guard oneYearLastDay ⟨2028, 2, 29⟩ == (⟨2029, 2, 28⟩ : Date).toDays
#guard observedOn oneYearLimit ⟨2028, 2, 29⟩ hospitalAgreement ⟨2029, 2, 28⟩
#guard !observedOn oneYearLimit ⟨2028, 2, 29⟩ hospitalAgreement ⟨2029, 3, 1⟩

/-- The caterer's own agreement applies to the transferred cooks from 1 January 2027: the
    hospital's terms stop on 31 December 2026, even under a one-year limit. -/
def replaced : CollectiveAgreement := { otherAppliesFrom := some ⟨2027, 1, 1⟩ }
#guard observedOn oneYearLimit transferDay replaced ⟨2026, 12, 31⟩
#guard !observedOn oneYearLimit transferDay replaced ⟨2027, 1, 1⟩

/-- The hospital's agreement expires on 31 May 2026: the duty ends then. -/
def expiring : CollectiveAgreement := { lastDay := some ⟨2026, 5, 31⟩ }
#guard observedOn oneYearLimit transferDay expiring ⟨2026, 5, 31⟩
#guard !observedOn oneYearLimit transferDay expiring ⟨2026, 6, 1⟩

/- Before the transfer, Art. 3(3) imposes nothing on the transferee. -/
#guard !observedOn {} transferDay hospitalAgreement ⟨2026, 2, 28⟩

/- With the conditions of Art. 1 and Art. 5(1): the canteen transfer is covered; the sale of a
   single ship, or a sale in liquidation proceedings by default, is not. -/
#guard mustObserve oneYearLimit canteen .solvent transferDay hospitalAgreement ⟨2026, 9, 1⟩
#guard !mustObserve oneYearLimit { vessels := .exclusively } .solvent transferDay
  hospitalAgreement ⟨2026, 9, 1⟩
#guard !mustObserve oneYearLimit {}
  { proceedings := true, withViewToLiquidation := true, publicSupervision := true }
  transferDay hospitalAgreement ⟨2026, 9, 1⟩

example : oneYearLastDay transferDay ≤ limitLastDay transferDay 18 := by decide

/-! ## Dismissal (Art. 4) -/

/- The caterer dismisses a cook because of the transfer. -/
#guard dismissalPrecluded {} canteen .solvent cook .transferee .transfer
/- The hospital dismisses the cook just before the transfer, at the caterer's request. -/
#guard dismissalPrecluded {} canteen .solvent cook .transferor .transfer
#guard dismissalPrecluded {} canteen .solvent { employedOnTransferDate := false } .transferor
  .transfer
/- The caterer merges two kitchens and cuts posts: economic, technical or organisational
   reasons entailing changes in the workforce. -/
#guard !dismissalPrecluded {} canteen .solvent cook .transferee .etoWorkforceChange
/- The caterer dismisses cooks who refuse its lower pay scale: no change in the workforce. -/
#guard dismissalPrecluded {} canteen .solvent cook .transferee .etoNoWorkforceChange
/- Dismissal for theft, unconnected with the transfer: left to national law. -/
#guard !dismissalPrecluded {} canteen .solvent cook .transferee .unconnected

/-- A trainee in a category national law does not protect against dismissal, where the Member
    State uses the Art. 4(1), second subparagraph, option. -/
def trainee : Employee := { unprotectedCategory := true }
#guard dismissalPrecluded {} canteen .solvent trainee .transferee .transfer
#guard !dismissalPrecluded { excludeUnprotectedCategories := true } canteen .solvent trainee
  .transferee .transfer

/-- Art. 4(2): the caterer moves the kitchen 80 km away and the cook resigns. -/
def relocation : Termination := ⟨true, true, true⟩
#guard employerResponsible {} canteen .solvent cook relocation
#guard employerResponsible { excludeUnprotectedCategories := true } canteen .solvent trainee
  relocation
/- A change in the cook's favour does not count. -/
#guard !employerResponsible {} canteen .solvent cook ⟨true, false, true⟩

/-! ## Insolvency (Art. 5) -/

/-- A logistics company in bankruptcy proceedings aimed at liquidation, under a court-appointed
    liquidator, sells its depot. -/
def liquidation : Insolvency :=
  { proceedings := true, withViewToLiquidation := true, publicSupervision := true }

/-- The same company in supervised reorganisation proceedings. -/
def reorganisation : Insolvency := { proceedings := true, publicSupervision := true }

def depot : Transfer := {}
def driver : Employee := {}
def unpaidWages : Obligation :=
  { arosePriorToTransfer := true, payableBeforeTransferOrOpening := true }

/- Art. 5(1): in liquidation, by default, neither Art. 3 nor Art. 4 applies. -/
#guard !passesToTransferee {} depot liquidation driver unpaidWages
#guard !dismissalPrecluded {} depot liquidation driver .transferee .transfer
/- ... unless the Member State provides otherwise. -/
#guard dismissalPrecluded { applyInLiquidation := true } depot liquidation driver .transferee
  .transfer

/-- Art. 5(2)(a): in reorganisation, the wage arrears stay with the transferor where the Member
    State uses the option and its guarantee institution gives equivalent protection. -/
def arrearsOption : Options := { insolvencyDebtsStay := true, equivalentProtection := true }
#guard passesToTransferee {} depot reorganisation driver unpaidWages
#guard !passesToTransferee arrearsOption depot reorganisation driver unpaidWages
#guard transferorLiable arrearsOption depot reorganisation driver unpaidWages
/- Without equivalent protection, the option cannot be used. -/
#guard passesToTransferee { insolvencyDebtsStay := true } depot reorganisation driver unpaidWages
/- Wages for work after the opening still pass. -/
#guard passesToTransferee arrearsOption depot reorganisation driver {}

/-- Art. 5(2)(b): a pay cut agreed with the works council to keep the depot alive. -/
def payCut : Alteration := ⟨true, true, true⟩
#guard alterationAllowed { insolvencyAlterations := true } reorganisation payCut
#guard !alterationAllowed {} reorganisation payCut
/- Imposed without agreement: not allowed. -/
#guard !alterationAllowed { insolvencyAlterations := true } reorganisation ⟨false, true, true⟩

/-- Art. 5(3): a declared serious economic crisis, in a Member State whose rule existed on
    17 July 1998. -/
def crisis : Insolvency := { seriousEconomicCrisis := true, crisisDeclaredAndReviewable := true }
#guard alterationAllowed { crisisAlterations := true, crisisRuleExisted1998 := true } crisis payCut
#guard !alterationAllowed { crisisAlterations := true } crisis payCut

/-! ## Representation (Art. 6) -/

/- The canteen stays a separate unit with its own staff delegate. -/
#guard representation {} canteen .solvent {} == .preserved
/- The canteen is absorbed into the caterer's central kitchen. -/
#guard representation {} canteen .solvent { preservesAutonomy := false } == .interim
/- The caterer's works council election rules allow a new election straight away. -/
#guard representation {} canteen .solvent { reconstitutionConditionsMet := true } ==
  .reconstituted
/- In liquidation, an entity below the threshold for representation keeps interim
   representation only under the Art. 6(1), third subparagraph, option. -/
#guard representation {} depot liquidation { constitutionConditionsMet := false } == .none
#guard representation { liquidationRepresentation := true } depot liquidation
  { constitutionConditionsMet := false } == .interim
/- Art. 6(2). -/
#guard formerRepresentativeProtected canteen { termExpiresByTransfer := true }

/-! ## Information and consultation (Art. 7) -/

/-- The hospital informs the canteen staff delegate of all four items on 2 February 2026, and
    consults on the caterer's new shift pattern. -/
def hospitalInfo : InfoFacts :=
  { transferDate := transferDay, directlyAffectedOn := ⟨2026, 4, 1⟩,
    changeEffectedOn := transferDay, given := .full, informedOn := ⟨2026, 2, 2⟩,
    measuresEnvisaged := true, consultedInGoodTime := true, withViewToAgreement := true }
#guard complies {} .transferor hospitalInfo

/- Informing on the day of the transfer is too late. -/
#guard !complies {} .transferor { hospitalInfo with informedOn := transferDay }

/- Leaving out the reasons for the transfer. -/
#guard !complies {} .transferor
  { hospitalInfo with given := { Information.full with reasons := false } }

/- Measures envisaged but no consultation (Art. 7(2)). -/
#guard !complies {} .transferor { hospitalInfo with consultedInGoodTime := false }

/-- The caterer informs its own representatives on 15 March 2026, after the transfer but before
    its existing staff are affected on 1 April 2026 (Art. 7(1), third subparagraph). -/
def catererInfo : InfoFacts := { hospitalInfo with informedOn := ⟨2026, 3, 15⟩ }
#guard complies {} .transferee catererInfo
#guard !complies {} .transferor catererInfo

/- The parent company decided the outsourcing and did not pass on the information: no excuse
   (Art. 7(4)). -/
#guard !complies {} .transferor
  { hospitalInfo with informedOn := transferDay, decisionByController := true,
                      controllerWithheldInformation := true }

/-- Art. 7(5): a Member State limiting the duty to undertakings large enough for a collegiate
    body; a small canteen below that size owes nothing to its delegate under the Directive. -/
def small : InfoFacts := { hospitalInfo with meetsCollegiateThreshold := false, given := .nothing }
#guard complies { collegiateThresholdLimit := true } .transferor small
#guard !complies {} .transferor small

/-- Art. 7(3): with an arbitration board, only transfers with serious disadvantages for a
    considerable number of employees trigger the duty, which then covers at least the
    measures. -/
def arbitration : Options := { arbitrationBoardLimit := true }
#guard complies arbitration .transferor { hospitalInfo with given := .nothing }
#guard !complies arbitration .transferor
  { hospitalInfo with given := .nothing, seriousDisadvantages := true }
#guard complies arbitration .transferor
  { hospitalInfo with given := ⟨false, false, false, true⟩, seriousDisadvantages := true }

/-- Art. 7(6): no representatives through no fault of the staff: each cook must be told
    directly, whatever the size of the undertaking. -/
def noDelegate : InfoFacts :=
  { hospitalInfo with hasRepresentatives := false, noRepresentativesThroughNoFault := true }
#guard complies {} .transferor noDelegate
#guard complies { collegiateThresholdLimit := true } .transferor noDelegate
#guard !complies { collegiateThresholdLimit := true } .transferor
  { noDelegate with meetsCollegiateThreshold := false, given := .nothing }

/-! ## Dates (Arts. 10, 12, 13) -/

#guard inForce == ⟨2001, 4, 11⟩
#guard repealOf77_187 == ⟨2001, 4, 11⟩
#guard transposition98_50 > inForce
#guard commissionAnalysisBefore == ⟨2006, 7, 17⟩

-- Arts. 5(4), 8, 9, 11, 14.
#guard arts3and4Apply {} ((({ proceedings := true, withViewToLiquidation := true, publicSupervision := true } : Insolvency)).effective true)
#guard protectionApplied 3 5 == 5 && protectionApplied 3 1 == 3
#guard judicialRouteAvailable "representative" false && !judicialRouteAvailable "competitor" true

end EuLaw.Social.TransferOfUndertakingsTests
