import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Substances that deplete the ozone layer: Regulation (EU) 2024/590

Source: Regulation (EU) 2024/590 of the European Parliament and of the Council of 7 February 2024
on substances that deplete the ozone layer, and repealing Regulation (EC) No 1005/2009,
OJ L, 2024/590, 20.2.2024, ELI <http://data.europa.eu/eli/reg/2024/590/oj>, original text
32024R0590 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the subject matter, covering the whole life-cycle of ozone-depleting substances and of
  products and equipment relying on them.
* Art. 2: scope over the substances of Annexes I and II and over products and equipment.
* Art. 3: definitions, in particular feedstock (full conversion, insignificant emissions).
* Art. 4: production, placing on the market, supply and use of Annex I substances prohibited, as
  are their import and export.
* Art. 5: products and equipment containing them prohibited.
* Arts. 6 to 12: derogations for feedstock, process agents (installations existing on 1 September
  1997), essential laboratory and analytical uses, critical halon uses, emergency methyl
  bromide, exemptions for products and equipment, destruction and reclamation.
* Arts. 13 and 14: imports and exports allowed only for the listed purposes.
* Art. 15: non-refillable containers prohibited except for essential laboratory and analytical
  uses.
* Art. 16: the electronic licensing system, with prior registration and time-limited licences.
* Arts. 17 to 19: customs and market surveillance controls, monitoring of illegal trade, and
  prohibition of trade with States not bound by the Protocol.
* Art. 20: recovery of used substances, mandatory for building owners and contractors from
  1 January 2025, and minimum qualification requirements for personnel.
* Art. 21: intentional release prohibited where it is not technically necessary, and precautions
  against unintentional release.
* Art. 22: delegated amendments of the Annex lists.
* Arts. 23 and 24: Member State reports by 30 June each year from 2024, and undertaking reports
  by 31 March each year from 2025, after registration in the licensing system.
* Arts. 25 and 26: cooperation between authorities and risk-based checks without prior warning
  where possible.
* Art. 27: penalties that are effective, proportionate and dissuasive, notified before
  1 January 2026.
* Art. 28: the Committee on ozone-depleting substances, under Regulation 182/2011.
* Art. 29: delegation for an indeterminate period from 11 March 2024 (3 March 2025 for
  Art. 16(13)), with the usual objection period.
* Art. 30: the review report by 1 January 2030.
* Art. 31: repeal of Regulation 1005/2009, with Art. 18 continuing until 2 March 2025 and
  Art. 27 for the 2023 reporting period.
* Art. 32: entry into force on the twentieth day following publication, with Art. 16 and
  related provisions applying from 3 March 2025.

Assumptions:
* The Annexes are not modelled as data; the lists are represented by their kinds.
* Whether a release is technically necessary and whether prior warning is needed are inputs.
-/

namespace EuLaw.Environment.OzoneDepletingSubstances

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and definitions (Arts. 1 to 3) -/

/-- Art. 2: the substance lists. -/
inductive SubstanceList where
  /-- Annex I. -/
  | annexI
  /-- Annex II. -/
  | annexII
  deriving DecidableEq, Repr

/-- Art. 2: both lists are covered, with their isomers and mixtures. -/
def covered (_l : SubstanceList) : Bool := true

/-- Art. 2: Annex II substances are covered as well as those of Annex I. -/
theorem annexII_covered : covered .annexII = true := rfl

/-- Art. 2: products and equipment relying on the substances are covered too. -/
def productsCovered (_contains : Bool) : Bool := true

/-- Art. 3: feedstock is fully converted with insignificant emissions. -/
def isFeedstock (fullyConverted insignificantEmissions : Bool) : Bool :=
  fullyConverted && insignificantEmissions

/-- Art. 3: a partial conversion is not feedstock. -/
theorem not_feedstock_if_partial (e : Bool) : isFeedstock false e = false := by
  cases e <;> rfl

/-! ## Prohibitions (Arts. 4 and 5) -/

/-- Art. 4(1): production, placing on the market and use of Annex I substances prohibited. -/
def basicUseAllowed : Bool := false

/-- Art. 4(1): the basic uses are prohibited. -/
theorem basic_use_prohibited : basicUseAllowed = false := rfl

/-- Art. 4(2): import and export of Annex I substances prohibited. -/
def basicTradeAllowed : Bool := false

/-- Art. 4(2): the basic trade is prohibited. -/
theorem basic_trade_prohibited : basicTradeAllowed = false := rfl

/-- Art. 5: products and equipment containing Annex I substances prohibited. -/
def productAllowed : Bool := false

/-- Art. 5: products and equipment are prohibited. -/
theorem products_prohibited : productAllowed = false := rfl

/-! ## Derogations (Arts. 6 to 12) -/

/-- Arts. 6 to 12: the derogations from the prohibitions. -/
inductive Derogation where
  /-- Feedstock (Art. 6). -/
  | feedstock
  /-- Process agents (Art. 7). -/
  | processAgents
  /-- Essential laboratory and analytical uses (Art. 8). -/
  | laboratoryAnalytical
  /-- Critical uses of halons (Art. 9). -/
  | criticalHalons
  /-- Emergency use of methyl bromide (Art. 10). -/
  | methylBromideEmergency
  /-- Destruction and reclamation (Art. 12). -/
  | destructionOrReclamation
  deriving DecidableEq, Repr

/-- Arts. 6 to 12: each derogation permits what the basic prohibition forbids. -/
def derogationAllowed (_d : Derogation) : Bool := true

/-- Art. 6: feedstock is allowed by derogation. -/
theorem feedstock_allowed : derogationAllowed .feedstock = true := rfl

/-- Art. 9: critical halon uses are allowed by derogation. -/
theorem halons_allowed : derogationAllowed .criticalHalons = true := rfl

/-- Art. 7(2): process agents only in installations existing on 1 September 1997. -/
def processAgentInstallationLimit : Date := ⟨1997, 9, 1⟩

/-- Art. 7(2): whether an installation may use process agents, by its commissioning date. -/
def mayUseProcessAgent (commissioned : Date) : Bool :=
  decide (commissioned.toDays ≤ processAgentInstallationLimit.toDays)

/-- Art. 7(2): an installation of 2 September 1997 may not. -/
theorem later_installation_no_process_agent :
    mayUseProcessAgent ⟨1997, 9, 2⟩ = false := by decide

/-- Art. 7(2): an installation existing on 1 September 1997 may. -/
theorem existing_installation_process_agent :
    mayUseProcessAgent ⟨1997, 9, 1⟩ = true := by decide

/-- Art. 11(3): products and equipment are decommissioned at the end of their life cycle. -/
def decommissionAtEnd (endOfLife : Bool) : Bool := endOfLife

/-- Art. 11(3): at the end of life the decommissioning is due. -/
theorem decommission_due : decommissionAtEnd true = true := rfl

/-! ## Imports, exports and licensing (Arts. 13 to 17) -/

/-- Arts. 13 and 14: imports and exports are allowed only for a listed purpose. -/
def tradeAllowed (d : Derogation) : Bool := derogationAllowed d

/-- Art. 13: an import for feedstock is allowed. -/
theorem import_feedstock : tradeAllowed .feedstock = true := rfl

/-- Art. 15: non-refillable containers are prohibited, except for essential laboratory and
    analytical uses. -/
def nonRefillableAllowed (laboratoryUse : Bool) : Bool := laboratoryUse

/-- Art. 15: a non-refillable container outside laboratory uses is prohibited. -/
theorem non_refillable_prohibited : nonRefillableAllowed false = false := rfl

/-- Art. 16(2): an undertaking must be registered before applying for a licence. -/
def mayApplyForLicence (registered : Bool) : Bool := registered

/-- Art. 16(2): no licence application without registration. -/
theorem no_application_without_registration : mayApplyForLicence false = false := rfl

/-- Art. 16(4): licences are time-limited. -/
def licenceTimeLimited : Bool := true

/-- Art. 16(4): the licence is time-limited. -/
theorem licence_is_time_limited : licenceTimeLimited = true := rfl

/-- Art. 17: the holder of the licence is the importer or exporter. -/
def isImporter (holdsLicence : Bool) : Bool := holdsLicence

/-- Art. 17: without a licence, no import. -/
theorem no_import_without_licence : isImporter false = false := rfl

/-- Art. 19(1): trade with States not bound by the Protocol is prohibited. -/
def nonPartyTradeAllowed : Bool := false

/-- Art. 19(1): trade with non-Parties is prohibited. -/
theorem non_party_trade_prohibited : nonPartyTradeAllowed = false := rfl

/-! ## Recovery, release and monitoring (Arts. 18, 20 and 21) -/

/-- Art. 20(2): the recovery obligation for building owners and contractors from 1 January
    2025. -/
def recoveryFrom : Date := ⟨2025, 1, 1⟩

/-- Art. 20(2): whether the recovery obligation applies on a day. -/
def recoveryRequired (d : Date) : Bool := decide (recoveryFrom.toDays ≤ d.toDays)

/-- Art. 20(2): not required on 31 December 2024. -/
theorem no_recovery_2024 : recoveryRequired ⟨2024, 12, 31⟩ = false := by decide

/-- Art. 20(2): required on 1 January 2025. -/
theorem recovery_2025 : recoveryRequired ⟨2025, 1, 1⟩ = true := by decide

/-- Art. 21(1): the intentional release is prohibited unless technically necessary for a
    permitted use. -/
def releaseAllowed (technicallyNecessary : Bool) : Bool := technicallyNecessary

/-- Art. 21(1): no release without technical necessity. -/
theorem no_release_without_necessity : releaseAllowed false = false := rfl

/-- Art. 18: monitoring of illegal trade feeds the Commission's delegated criteria. -/
def tradeMonitoring (illegalTradeSuspected : Bool) : Bool := illegalTradeSuspected

/-! ## Reporting (Arts. 23 and 24) -/

/-- Art. 23(1): Member State reports from 30 June 2024, then every year. -/
def memberStateReportFirst : Date := ⟨2024, 6, 30⟩

/-- Art. 24(1): undertaking reports from 31 March 2025, then every year. -/
def undertakingReportFirst : Date := ⟨2025, 3, 31⟩

/-- The Member State reports come before the undertaking reports. -/
theorem member_state_reports_first :
    memberStateReportFirst.toDays < undertakingReportFirst.toDays := by decide

/-- Art. 24(1): an undertaking reports only after registration in the licensing system. -/
def mayReport (registered : Bool) : Bool := registered

/-- Art. 24(1): no report without registration. -/
theorem no_report_without_registration : mayReport false = false := rfl

/-- Art. 24(1): a registered undertaking reports. -/
theorem registered_may_report : mayReport true = true := rfl

/-! ## Enforcement, penalties and delegation (Arts. 26, 27, 28 and 29) -/

/-- Art. 26(3): checks without prior warning, except where prior notification is necessary. -/
def checkWithoutWarning (priorNotificationNecessary : Bool) : Bool := !priorNotificationNecessary

/-- Art. 26(3): no warning where it is not necessary. -/
theorem no_warning : checkWithoutWarning false = true := rfl

/-- Art. 27: a penalty. -/
structure Penalty where
  /-- Whether it is effective. -/
  effective : Bool
  /-- Whether it is proportionate. -/
  proportionate : Bool
  /-- Whether it is dissuasive. -/
  dissuasive : Bool

/-- Art. 27(2): a penalty is valid only if effective, proportionate and dissuasive. -/
def validPenalty (p : Penalty) : Bool :=
  p.effective && p.proportionate && p.dissuasive

/-- Art. 27(2): an ineffective penalty is not valid. -/
theorem ineffective_invalid (pr d : Bool) : validPenalty ⟨false, pr, d⟩ = false := by
  cases pr <;> cases d <;> rfl

/-- Art. 27(1): the notification of penalty rules is due before 1 January 2026. -/
def penaltyNotificationLimit : Date := ⟨2026, 1, 1⟩

/-- Art. 28(2): the examination procedure of Regulation 182/2011, its Art. 5. -/
def examinationArticle : Nat := 5

/-- Art. 28(2): the procedure is that of Art. 5. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-- Art. 28(2): a Committee opinion is not required for the Commission to be assisted. -/
def committeeAssisted (_opinion : Bool) : Bool := true

/-- Art. 28(2): the Commission is assisted whatever the opinion. -/
theorem assisted_always (b : Bool) : committeeAssisted b = true := rfl

/-- Art. 29(2): the delegation starts on 11 March 2024. -/
def delegationFrom : Date := ⟨2024, 3, 11⟩

/-- Art. 29(2): the licensing delegation starts on 3 March 2025. -/
def licensingDelegationFrom : Date := ⟨2025, 3, 3⟩

/-- Art. 29(2): the licensing delegation comes later. -/
theorem licensing_delegation_later :
    delegationFrom.toDays < licensingDelegationFrom.toDays := by decide

/-- Art. 29(6): an objection period of two months, extended by two at the initiative of the
    Parliament or the Council. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 29(6): two months without extension. -/
theorem objection_two : objectionMonths false = 2 := rfl

/-- Art. 29(6): four months with extension. -/
theorem objection_four : objectionMonths true = 4 := rfl

/-! ## Review, repeal and entry into force (Arts. 30 to 32) -/

/-- Art. 30(1): the review report by 1 January 2030. -/
def reviewLimit : Date := ⟨2030, 1, 1⟩

/-- Art. 31(2): Art. 18 of the repealed Regulation continues until 2 March 2025. -/
def transitionalEnd : Date := ⟨2025, 3, 2⟩

/-- Art. 32: Art. 16 and related provisions apply from 3 March 2025. -/
def licensingApplies : Date := ⟨2025, 3, 3⟩

/-- The transitional period ends the day before the licensing provisions apply. -/
theorem transition_before_licensing : transitionalEnd.toDays < licensingApplies.toDays := by
  decide

/-- Art. 31(1): the repealed Regulation. -/
def repealedRegulation : String := "1005/2009"

/-- Art. 31(1): Regulation 1005/2009 is repealed. -/
theorem repealed : repealedRegulation = "1005/2009" := rfl

/-- Art. 32: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 32: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 32: the OJ of 20 February 2024 gives entry into force on 11 March 2024, the start of
    the delegation of Art. 29(2). -/
theorem entry_2024 : entryDate ⟨2024, 2, 20⟩ = delegationFrom := by decide

end EuLaw.Environment.OzoneDepletingSubstances
