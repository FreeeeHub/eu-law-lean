import EuLawLean.Time.Calendar

/-!
# Single Resolution Mechanism: conditions for resolution and resolution tools

Regulation (EU) No 806/2014 (SRMR), Arts. 14, 18, 22; Directive 2014/59/EU (BRRD), Arts. 32, 37.

## Legal status on 10 December 2026

Sources: CELLAR (consolidated SRMR 02014R0806-20260611, consolidated BRRD 02014L0059-20260511,
and the amending acts below), retrieved 10 December 2026.

* Directive (EU) 2024/1174 of 11 April 2024 ("daisy chain", OJ L, 2024/1174, 22.4.2024) amends
  both the BRRD and the SRMR as regards internal MREL (liquidation entities, indirect subscription
  of internal MREL within groups). It is a directive, not a regulation; its Art. 2 (amending the
  SRMR) is directly applicable: points (1) and (2) from 14 November 2024, point (3) from
  13 May 2024; Member States apply the BRRD changes from 14 November 2024.
* CMDI reform (crisis management and deposit insurance, Commission proposals of 18 April 2023,
  provisional political agreement in trilogue of 25 June 2025), adopted on 30 March 2026 and
  published in OJ L of 20 April 2026, in force on 10 May 2026 (twentieth day after publication):
  - Regulation (EU) 2026/808 amending the SRMR "as regards early intervention measures, conditions
    for resolution and funding of resolution action". Art. 2: applies from 11 May 2028; the
    amendments that concern only the functioning of the SRM apply from 11 June 2026 (hence the
    consolidated version 02014R0806-20260611).
  - Directive (EU) 2026/806 amending the BRRD (and Directive 2014/24/EU on valuation services).
    Art. 3: transposition by 11 May 2028, national measures applied from 12 May 2028; Art. 1,
    point (65) applies from 11 May 2026.
  - Directive (EU) 2026/804 amending the DGSD 2014/49/EU (scope of deposit protection, use of DGS
    funds, cross-border cooperation, transparency); not modelled here.
* Other recent amendments of the SRMR: Directive (EU) 2025/1 (insurance recovery and resolution,
  consequential changes), Regulation (EU) 2025/2088 (reporting requirements). Neither changes the
  provisions modelled.

So on 10 December 2026 the pre-CMDI rules on the conditions for resolution, the public interest
assessment, the 8 % / 5 % Fund rule and the creditor hierarchy still apply; the CMDI versions are
adopted and modelled as the regime applicable from 11 May 2028 (SRMR) and 12 May 2028 (national
law transposing the BRRD amendments).

## Conditions for resolution, Art. 18(1)

The Board adopts a resolution scheme only when (a) the entity is failing or likely to fail
(FOLTF), assessed by the ECB after consulting the Board (the Board may assess it if the ECB does
not within three calendar days of being informed); (b) having regard to timing and other relevant
circumstances, there is no reasonable prospect that any alternative private sector measures
(including IPS measures), supervisory action (including early intervention) or write-down or
conversion of capital instruments under Art. 21(1) would prevent the failure within a reasonable
timeframe; (c) resolution action is necessary in the public interest (Art. 18(5)).

Art. 18(4): the entity is FOLTF where (a) it infringes, or will in the near future, the
requirements for continuing authorisation in a way that would justify withdrawal (including losses
depleting all or a significant amount of own funds); (b) its assets are, or will in the near future
be, less than its liabilities; (c) it is, or will in the near future be, unable to pay its debts
as they fall due; (d) extraordinary public financial support is required, except a precautionary
State guarantee of central bank liquidity facilities or of newly issued liabilities, or a
precautionary recapitalisation, granted to a solvent entity to remedy a serious disturbance in the
economy. After CMDI, the exceptions move to the new Art. 18a (which adds DGS preventive measures
and other forms; precautionary CET1 acquisition limited to 2 % of the total risk exposure amount
save exceptions).

Art. 18(5), current text: resolution action is in the public interest if it is necessary for and
proportionate to one or more resolution objectives (Art. 14) and winding up under normal
insolvency proceedings "would not meet those resolution objectives to the same extent". As
replaced by Regulation 2026/808 (from 11 May 2028): not in the public interest if none of the
objectives would be at risk in insolvency; otherwise in the public interest where resolution is
necessary for and proportionate to the objectives at risk and insolvency would not meet them "more
effectively"; the Board also compares any extraordinary public financial support expected in
either case. The burden thus moves: a tie between resolution and insolvency now favours
resolution.

Art. 18(8) (not modelled in detail): if the public interest condition is not met, the entity is
wound up in an orderly manner under national law.

## Resolution tools, Art. 22(2) and (4)

Sale of business, bridge institution, asset separation, bail-in; applicable individually or in any
combination, except that the asset separation tool may be applied only together with another
tool.

Assumptions: each FOLTF circumstance, the absence of alternatives and the elements of the public
interest assessment are inputs (judgments of the ECB and the Board); the comparison of resolution
and insolvency is reduced to an ordering.
-/

namespace EuLaw.Banking.Resolution

open EuLaw.Time

/-! ## Dates -/

/-- Publication of Regulation 2026/808 and Directives 2026/804 and 2026/806 in the OJ. -/
def cmdiPublication : Date := ⟨2026, 4, 20⟩
/-- Entry into force of the CMDI acts (twentieth day following publication). -/
def cmdiEntryIntoForce : Date := ⟨2026, 5, 10⟩
/-- Regulation 2026/808, Art. 2: SRM-only amendments apply from 11 June 2026. -/
def srmrCmdiEarly : Date := ⟨2026, 6, 11⟩
/-- Regulation 2026/808, Art. 2: the amended SRMR applies from 11 May 2028. -/
def srmrCmdiApplication : Date := ⟨2028, 5, 11⟩
/-- Directive 2026/806, Art. 3(1): national measures apply from 12 May 2028. -/
def brrdCmdiApplication : Date := ⟨2028, 5, 12⟩
/-- Directive 2024/1174, Art. 3 and 4(2): daisy chain rules from 14 November 2024. -/
def daisyChainApplication : Date := ⟨2024, 11, 14⟩

/-- The twentieth day following publication is 10 May 2026. -/
theorem cmdi_entry_into_force_day : cmdiPublication.addDays 20 = cmdiEntryIntoForce := by decide

/-- Which version of the SRMR rules (conditions, Fund) applies on a date. -/
def srmrCmdiApplies (d : Date) : Bool := decide (srmrCmdiApplication ≤ d)

/-- Which version of national law transposing the BRRD (creditor hierarchy) applies on a date,
    assuming timely transposition. -/
def brrdCmdiApplies (d : Date) : Bool := decide (brrdCmdiApplication ≤ d)

/-! ## Failing or likely to fail, Art. 18(4) -/

/-- The facts relevant to the FOLTF assessment (each "is or will in the near future be"). -/
structure FoltfFacts where
  /-- (a) infringement of the requirements for continuing authorisation justifying withdrawal. -/
  authorisationBreach : Bool := false
  /-- (b) assets less than liabilities. -/
  assetsBelowLiabilities : Bool := false
  /-- (c) unable to pay debts or other liabilities as they fall due. -/
  illiquid : Bool := false
  /-- (d) extraordinary public financial support is required. -/
  epfsRequired : Bool := false
  /-- (d) exception: the support is a precautionary measure for a solvent entity (Art. 18(4)(d)
      (i) to (iii); Art. 18a after CMDI). -/
  epfsPrecautionary : Bool := false
  deriving Repr

/-- Art. 18(4): the entity is deemed failing or likely to fail. -/
def FoltfFacts.foltf (f : FoltfFacts) : Bool :=
  f.authorisationBreach || f.assetsBelowLiabilities || f.illiquid ||
    (f.epfsRequired && !f.epfsPrecautionary)

/-- Precautionary support alone never makes an entity FOLTF. -/
theorem precautionary_not_foltf (f : FoltfFacts) (h1 : f.authorisationBreach = false)
    (h2 : f.assetsBelowLiabilities = false) (h3 : f.illiquid = false)
    (h4 : f.epfsPrecautionary = true) : f.foltf = false := by
  simp [FoltfFacts.foltf, h1, h2, h3, h4]

/-! ## Public interest, Art. 18(5) -/

/-- How winding up under normal insolvency proceedings would meet the resolution objectives at
    risk, compared with resolution. -/
inductive InsolvencyComparison where
  /-- Insolvency would meet them less well than resolution. -/
  | worse
  /-- To the same extent. -/
  | same
  /-- More effectively. -/
  | better
  deriving DecidableEq, Repr

/-- Inputs of the public interest assessment. -/
structure PublicInterestFacts where
  /-- At least one resolution objective (Art. 14(2)) would be at risk in insolvency. -/
  objectivesAtRisk : Bool
  /-- Resolution action is necessary for and proportionate to the objective(s). -/
  necessaryAndProportionate : Bool
  /-- Insolvency compared with resolution. -/
  insolvency : InsolvencyComparison
  deriving Repr

/-- Art. 18(5), text in force until 10 May 2028: insolvency "would not meet those resolution
    objectives to the same extent". -/
def PublicInterestFacts.currentTest (p : PublicInterestFacts) : Bool :=
  p.necessaryAndProportionate && p.insolvency == .worse

/-- Art. 18(5) as replaced by Regulation 2026/808: no public interest if no objective is at risk;
    otherwise public interest unless insolvency would meet the objectives more effectively. -/
def PublicInterestFacts.cmdiTest (p : PublicInterestFacts) : Bool :=
  p.objectivesAtRisk && p.necessaryAndProportionate && p.insolvency != .better

/-- The public interest test applicable on a date. -/
def PublicInterestFacts.test (p : PublicInterestFacts) (d : Date) : Bool :=
  if srmrCmdiApplies d then p.cmdiTest else p.currentTest

/-- After CMDI, no objective at risk means no public interest. -/
theorem cmdi_no_risk_no_pi (p : PublicInterestFacts) (h : p.objectivesAtRisk = false) :
    p.cmdiTest = false := by simp [PublicInterestFacts.cmdiTest, h]

/-- CMDI widens the public interest test: whenever objectives are at risk, a positive assessment
    under the current text stays positive under the amended text. -/
theorem current_pi_implies_cmdi (p : PublicInterestFacts) (hr : p.objectivesAtRisk = true)
    (h : p.currentTest = true) : p.cmdiTest = true := by
  cases p with
  | mk r n i => cases i <;> simp_all [PublicInterestFacts.currentTest,
      PublicInterestFacts.cmdiTest]

/-! ## Outcome, Art. 18(1) and (8) -/

/-- What happens to an entity. -/
inductive Outcome where
  /-- Not FOLTF: no resolution (supervision, early intervention). -/
  | noResolution
  /-- FOLTF, but an alternative private or supervisory measure would prevent failure. -/
  | alternativeMeasure
  /-- FOLTF, no alternative, no public interest: winding up under national law (Art. 18(8)). -/
  | windingUp
  /-- All three conditions met: the Board adopts a resolution scheme (Art. 18(6)). -/
  | resolution
  deriving DecidableEq, Repr

/-- The decision under Art. 18(1) on a date. -/
def outcome (f : FoltfFacts) (alternative : Bool) (p : PublicInterestFacts) (d : Date) :
    Outcome :=
  if !f.foltf then .noResolution
  else if alternative then .alternativeMeasure
  else if p.test d then .resolution
  else .windingUp

/-- Art. 18(1): a resolution scheme is adopted exactly when the three conditions are met. -/
theorem resolution_iff (f : FoltfFacts) (alt : Bool) (p : PublicInterestFacts) (d : Date) :
    outcome f alt p d = .resolution ↔ f.foltf = true ∧ alt = false ∧ p.test d = true := by
  unfold outcome
  cases f.foltf <;> cases alt <;> cases p.test d <;> simp

/-! ## Resolution tools, Art. 22 -/

/-- Art. 22(2). -/
inductive Tool where
  | saleOfBusiness
  | bridgeInstitution
  | assetSeparation
  | bailIn
  deriving DecidableEq, Repr

/-- Art. 22(4): at least one tool, and the asset separation tool only together with another. -/
def validCombination (ts : List Tool) : Bool :=
  ts.any (· != .assetSeparation)

/-- The asset separation tool alone is not a valid resolution action. -/
theorem assetSeparation_alone_invalid : validCombination [.assetSeparation] = false := rfl

/-- Any combination including a tool other than asset separation is valid. -/
theorem valid_of_mem (ts : List Tool) (t : Tool) (h : t ∈ ts) (ht : t ≠ .assetSeparation) :
    validCombination ts = true := by
  unfold validCombination
  rw [List.any_eq_true]
  exact ⟨t, h, by simpa using ht⟩

end EuLaw.Banking.Resolution
