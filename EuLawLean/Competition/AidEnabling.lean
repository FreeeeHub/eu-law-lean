import EuLawLean.Competition.StateAidProcedure
import EuLawLean.Competition.StateAidDeMinimis

/-!
# State aid enabling regulations: Council Regulations (EU) 2015/1588 and 2022/2586, and the block exemption and de minimis regulations adopted under them

Sources, retrieved from CELLAR on 10 December 2026:
* Council Regulation (EU) 2015/1588 of 13 July 2015 on the application of Articles 107 and 108
  TFEU to certain categories of horizontal State aid (codification), OJ L 248, 24.9.2015, p. 1,
  consolidated version 02015R1588-20181227 (amended only by Council Regulation (EU) 2018/1911,
  OJ L 311, 7.12.2018, p. 8, which added categories (xv) and (xvi) to Art. 1(1)(a)). It
  codifies and repeals Regulation (EC) No 994/98 (Art. 9) and is in force.
* Council Regulation (EU) 2022/2586 of 19 December 2022 on the application of Articles 93, 107
  and 108 TFEU to certain categories of State aid in the rail, inland waterway and multimodal
  transport sector, OJ L 338, 30.12.2022, p. 35. Unamended (no consolidated version), in force
  since 19 January 2023. Correction of the brief: it does not cover road transport as such, only
  rail, inland waterway and multimodal transport (recital 1), and it confers no de minimis power.
* Block exemption and de minimis regulations adopted under them and in force on 10 December 2026
  (dates of application verified in the consolidated texts):
  - Commission Regulation (EU) No 651/2014 (GBER), consolidated version 02014R0651-20230701, last
    amended by 2023/1315: applies until 31 December 2026 (Art. 59), with a 6-month adjustment
    period for schemes (Art. 58(4)). No successor GBER was published in the Official Journal by
    10 December 2026 (the draft was consulted on from 25 February to 23 April 2026);
  - Commission Regulation (EU) 2022/2472 (ABER, agriculture and forestry) and (EU) 2022/2473
    (FIBER, fishery and aquaculture): 1 January 2023 to 31 December 2029, 6-month adjustment;
  - Commission Regulation (EU) 2023/2831 (general de minimis, EUR 300 000 over 3 years,
    1 January 2024 to 31 December 2030, 6 further months, Art. 7(3)) and (EU) 2023/2832 (SGEI,
    EUR 750 000), modelled in `StateAidDeMinimis`; agricultural de minimis Regulation (EU)
    No 1408/2013 (consolidated 02013R1408-20241216, as amended by 2024/3118: EUR 50 000 over
    any period of 3 years, until 31 December 2032) and fishery de minimis Regulation (EU)
    No 717/2014 (consolidated 02014R0717-20231025: EUR 30 000, or EUR 40 000 with a national
    central register, over three fiscal years, until 31 December 2029);
  - Commission Regulation (EU) 2026/562 of 16 March 2026 declaring certain categories of aid in
    the rail, inland waterways and multimodal transport sector compatible with the internal
    market (the land transport block exemption, the first and so far only regulation adopted
    under 2022/2586), OJ L, 2026/562, 30.3.2026: in force on 30 March 2026, applies until
    31 December 2034 (Art. 23), schemes exempted for 6 further months (Art. 22(3)).

## The enabling regulations

* 2015/1588 Art. 1(1): the Commission may by regulation declare compatible, and exempt from
  notification, aid in favour of the categories (a)(i) to (xvi) and regional aid complying with
  the approved regional aid map (b). Art. 1(2): each regulation shall specify the purpose, the
  beneficiaries, thresholds (aid intensity, maximum amount, or maximum State support), the
  cumulation conditions and the monitoring conditions. Art. 1(3): it may set notification
  thresholds for individual aid, exclude sectors and attach further conditions.
* Art. 2: de minimis: aid granted to the same undertaking over a given period not exceeding a
  fixed amount may be deemed not to meet all the criteria of Art. 107(1) TFEU.
* Art. 3: transparency and monitoring: summaries of exempted schemes, records, an annual report
  examined by the Advisory Committee once a year.
* Art. 4: regulations apply for a specific period; aid remains exempted during an adjustment
  period of six months after amendment, repeal or expiry.
* Art. 5: evaluation report every five years. Art. 6: drafts published for comments, time limit
  not less than one month. Arts. 7 and 8: Advisory Committee on State aid (Member States,
  chaired by the Commission), consulted when a draft is published and before adoption, at a
  meeting no earlier than two months after notification; the period may be reduced only for the
  consultation before adoption, when urgent or for a simple extension (Art. 8(2)).
* 2022/2586 mirrors this for aid under Art. 93 TFEU (coordination of transport and reimbursement
  of public service obligations, excluding public passenger transport compensation covered by
  Regulation 1370/2007, Art. 1(1)(b)), with two differences modelled here: no de minimis power,
  and the 2-month period may be reduced for both consultations where urgent or for an extension
  of validity (Art. 5(2)). Its Art. 3(2) imposes the 6-month transitional period; its Art. 4
  requires the draft to be published on the website at the same time.

## Main computable rules of the adopted regulations

* GBER: Annex I SME definition, Art. 4(1) notification thresholds (wider set than
  `StateAidProcedure.gberThreshold`, with which it agrees), Art. 1(2)(a) large schemes
  (EUR 150 million average annual budget), Art. 9(1)(c) publication thresholds, Art. 17(6) SME
  investment intensities, Art. 25(5) to (7) R&D intensities and bonuses, Arts. 58(4) and 59.
* De minimis 2023/2831: Art. 4 safe harbours for loans and guarantees, Art. 5 cumulation,
  Art. 6 register and reporting deadlines (the ceiling itself is in `StateAidDeMinimis`).
* Land transport 2026/562: scope Art. 1, notification thresholds Art. 4, cumulation Art. 8,
  publication Art. 9, intensities of Arts. 10 to 17, evaluation Art. 20, monitoring Art. 21,
  period Arts. 22 and 23, SMC definition Annex IV.

Amounts are natural numbers of euros, intensities whole percentages (`aid * 100 ≤ pct * costs`).
Working-day periods reuse `MergerProcedure.addWorkingDays` on day numbers with a holiday list.
Not modelled: the qualitative category conditions (eligible cost definitions beyond the
formulas below), Annexes II and III forms, the GBER categories not listed, the content of the
Advisory Committee's opinions.
-/

namespace EuLaw.Competition.AidEnabling

open EuLaw.Time EuLaw.Competition.MergerProcedure

/-! ## Part 1. The enabling regulations -/

/-- The two Council enabling regulations. -/
inductive Enabling where
  /-- Regulation 2015/1588 (horizontal aid, Art. 107 TFEU). -/
  | horizontal
  /-- Regulation 2022/2586 (rail, inland waterway and multimodal transport, Art. 93 TFEU). -/
  | transport
  deriving DecidableEq, Repr

/-- 2015/1588 Art. 1(1): the categories that may be block-exempted. -/
inductive HorizontalCategory where
  | sme | rdi | environment | employmentTraining | culture | naturalDisasters
  | fisheriesAdverseWeather | forestry | foodNonAnnexI | biologicalResources | sports
  | remoteResidentsTransport | broadband | infrastructure
  /-- (xv), added by 2018/1911: additional national funding for EU centrally managed financial
      instruments or budgetary guarantees. -/
  | euFinancialInstruments
  /-- (xvi), added by 2018/1911: European Territorial Cooperation projects. -/
  | etcProjects
  /-- Art. 1(1)(b): regional aid complying with the approved regional aid map. -/
  | regionalMap
  deriving DecidableEq, Repr

/-- Categories inserted by the only amending act, Regulation 2018/1911. -/
def HorizontalCategory.addedBy2018 : HorizontalCategory → Bool
  | .euFinancialInstruments | .etcProjects => true
  | _ => false

/-- 2022/2586 Art. 1(1): the two Art. 93 TFEU categories. -/
inductive TransportCategory where
  /-- (a) aid for the coordination of transport. -/
  | coordination
  /-- (b) reimbursement for the discharge of public service obligations. -/
  | publicService
  deriving DecidableEq, Repr

/-- Transport modes. -/
inductive Mode where
  | rail | inlandWaterway | multimodal | road | maritime | air
  deriving DecidableEq, Repr

/-- 2022/2586 (title and recital 1): the sectors covered. -/
def Mode.inTransportScope : Mode → Bool
  | .rail | .inlandWaterway | .multimodal => true
  | _ => false

/-- A transport aid measure to be block-exempted under a regulation adopted under 2022/2586. -/
structure TransportMeasure where
  category : TransportCategory
  mode : Mode
  /-- Compensation for public passenger transport services (Regulation 1370/2007). -/
  publicPassengerCompensation : Bool

/-- 2022/2586 Art. 1(1): the measure falls within the Commission's empowerment. -/
def TransportMeasure.withinPower (m : TransportMeasure) : Bool :=
  m.mode.inTransportScope &&
    match m.category with
    | .coordination => true
    | .publicService => !m.publicPassengerCompensation

/-- Art. 1(1)(b) 2022/2586: public passenger transport compensation is never within the power. -/
theorem passenger_compensation_excluded (m : TransportMeasure) (hc : m.category = .publicService)
    (hp : m.publicPassengerCompensation = true) : m.withinPower = false := by
  simp [TransportMeasure.withinPower, hc, hp]

/-- Road transport as such is outside 2022/2586. -/
theorem road_outside (m : TransportMeasure) (h : m.mode = .road) : m.withinPower = false := by
  simp [TransportMeasure.withinPower, h, Mode.inTransportScope]

/-- 2015/1588 Art. 2: the de minimis power exists only under the horizontal regulation. -/
def deMinimisPower : Enabling → Bool
  | .horizontal => true
  | .transport => false

/-- 2015/1588 Art. 1(2) and 2022/2586 Art. 1(2): the mandatory content of a block exemption
    regulation, for each category of aid. -/
structure BerContent where
  purpose : Bool
  beneficiaries : Bool
  /-- Aid intensity, maximum amount or maximum level of State support. -/
  thresholds : Bool
  cumulation : Bool
  /-- Transparency and monitoring rules (2015/1588 Art. 3; 2022/2586 Art. 2). -/
  monitoring : Bool

/-- All five elements are specified. -/
def BerContent.complete (c : BerContent) : Bool :=
  c.purpose && c.beneficiaries && c.thresholds && c.cumulation && c.monitoring

/-- A regulation without thresholds is outside the empowerment. -/
theorem incomplete_without_thresholds (c : BerContent) (h : c.thresholds = false) :
    c.complete = false := by
  simp [BerContent.complete, h]

/-- 2015/1588 Art. 2(1): a de minimis regulation must fix an amount over a given period. -/
structure DeMinimisRule where
  celex : String
  /-- Ceiling per single undertaking, euros. -/
  ceiling : Nat
  /-- Reference period, years. -/
  years : Nat
  /-- Rolling period (true) or fiscal years (false). -/
  rolling : Bool
  deriving Repr

/-- The de minimis rule respects Art. 2(1): a fixed positive amount over a positive period. -/
def DeMinimisRule.valid (r : DeMinimisRule) : Bool := decide (0 < r.ceiling) && decide (0 < r.years)

/-- The de minimis regulations in force (main ceilings, without national caps). -/
def deMinimisRules : List DeMinimisRule :=
  [ ⟨"32023R2831", 300000, 3, true⟩,   -- general, Art. 3(2)
    ⟨"32023R2832", 750000, 3, true⟩,   -- SGEI, Art. 3(2)
    ⟨"32013R1408", 50000, 3, true⟩,    -- agriculture, Art. 3(2) as amended by 2024/3118
    ⟨"32014R0717", 30000, 3, false⟩,   -- fisheries, Art. 3(2), first subparagraph
    ⟨"32014R0717", 40000, 3, false⟩ ]  -- fisheries with a national central register

/-- Every de minimis regulation in force fixes an amount over a given period. -/
theorem deMinimis_rules_valid : ∀ r ∈ deMinimisRules, r.valid = true := by decide

/-- The general de minimis ceiling agrees with `StateAidDeMinimis`. -/
theorem general_ceiling_agrees :
    (deMinimisRules.head?.map (·.ceiling)) = some (StateAidDeMinimis.ceiling .general) := rfl

/-! ### Procedure for adopting a regulation (2015/1588 Arts. 6 and 8; 2022/2586 Arts. 4 and 5) -/

/-- The adoption file of a regulation. -/
structure Adoption where
  basis : Enabling
  /-- Publication of the draft for comments. -/
  draftPublished : Date
  /-- Time limit fixed for comments. -/
  commentDeadline : Date
  /-- Draft made public on the Commission website (2022/2586 Art. 4). -/
  websitePublished : Date
  /-- Notification of the first consultation of the Advisory Committee and its meeting. -/
  firstNotice : Date
  firstMeeting : Date
  /-- Notification of the consultation before adoption and its meeting. -/
  finalNotice : Date
  finalMeeting : Date
  adopted : Date
  /-- Urgency or (simple) extension of a regulation's validity. -/
  urgentOrExtension : Bool

/-- 2015/1588 Art. 6, 2022/2586 Art. 4: at least one month for comments. -/
def Adoption.commentsOk (a : Adoption) : Bool :=
  decide (a.draftPublished.addMonths 1 ≤ a.commentDeadline)

/-- 2015/1588 Art. 8(2), 2022/2586 Art. 5(2): the meeting takes place no earlier than two months
    after the notification, unless the period is reduced. -/
def meetingOk (notice meeting : Date) (reducible : Bool) : Bool :=
  reducible || decide (notice.addMonths 2 ≤ meeting)

/-- Whether the 2-month period may be reduced for the first consultation: never under
    2015/1588 (Art. 8(2) second subparagraph refers to paragraph 1(b) only); under 2022/2586
    where urgent or for an extension (Art. 5(2) refers to both consultations). -/
def Adoption.firstReducible (a : Adoption) : Bool :=
  match a.basis with
  | .horizontal => false
  | .transport => a.urgentOrExtension

/-- The full procedure is respected. -/
def Adoption.valid (a : Adoption) : Bool :=
  a.commentsOk &&
  -- Art. 8(1)(a) / 5(1)(a): consultation at the same time as the draft is published.
  decide (a.firstNotice = a.draftPublished) &&
  meetingOk a.firstNotice a.firstMeeting a.firstReducible &&
  -- Art. 8(1)(b) / 5(1)(b): consultation before adoption.
  meetingOk a.finalNotice a.finalMeeting a.urgentOrExtension &&
  decide (a.finalMeeting ≤ a.adopted) &&
  (match a.basis with
    | .horizontal => true
    | .transport => decide (a.websitePublished = a.draftPublished))

/-- Under 2015/1588 the first Committee meeting is never held earlier than two months after the
    publication of the draft, even in urgent cases. -/
theorem horizontal_first_meeting (a : Adoption) (hb : a.basis = .horizontal)
    (h : a.valid = true) : a.draftPublished.addMonths 2 ≤ a.firstMeeting := by
  simp only [Adoption.valid, Adoption.firstReducible, meetingOk, hb, Bool.and_eq_true,
    decide_eq_true_eq, Bool.false_or] at h
  obtain ⟨⟨⟨⟨⟨_, h1⟩, h2⟩, _⟩, _⟩, _⟩ := h
  rw [← h1]; exact h2

/-- Without urgency or extension, the regulation is adopted no earlier than two months after the
    notification of the final consultation. -/
theorem adoption_after_final_period (a : Adoption) (hu : a.urgentOrExtension = false)
    (h : a.valid = true) : a.finalNotice.addMonths 2 ≤ a.adopted := by
  simp only [Adoption.valid, meetingOk, hu, Bool.and_eq_true, decide_eq_true_eq,
    Bool.false_or] at h
  obtain ⟨⟨⟨⟨⟨_, _⟩, _⟩, h3⟩, h4⟩, _⟩ := h
  exact Nat.le_trans h3 h4

/-! ### Validity and adjustment periods (2015/1588 Art. 4; 2022/2586 Art. 3) -/

/-- What a regulation adopted under an enabling regulation is. -/
inductive Kind where
  | blockExemption
  | deMinimis
  deriving DecidableEq, Repr

/-- A regulation adopted under an enabling regulation. -/
structure Adopted where
  celex : String
  basis : Enabling
  kind : Kind
  firstDay : Date
  lastDay : Date
  /-- Months during which schemes remain exempted (or aid may still be granted) after expiry. -/
  adjustmentMonths : Nat
  deriving Repr

/-- 2015/1588 Art. 4(1) and (3), 2022/2586 Art. 3: a specific period of application and a
    6-month adjustment period; de minimis regulations only under 2015/1588. -/
def Adopted.compliant (r : Adopted) : Bool :=
  decide (r.firstDay < r.lastDay) && r.adjustmentMonths == 6 &&
    (r.kind == .blockExemption || deMinimisPower r.basis)

/-- Last day on which aid under the regulation is still covered (adjustment period included). -/
def Adopted.coverEnd (r : Adopted) : Date := r.lastDay.addMonths r.adjustmentMonths

/-- The regulations in force on 10 December 2026 adopted under the two enabling regulations
    (agricultural and fishery de minimis Regulations 1408/2013 and 717/2014 were adopted under
    Regulation 994/98, read as references to 2015/1588 under its Art. 9). -/
def adopted : List Adopted :=
  [ ⟨"32014R0651", .horizontal, .blockExemption, ⟨2014, 7, 1⟩, ⟨2026, 12, 31⟩, 6⟩,
    ⟨"32022R2472", .horizontal, .blockExemption, ⟨2023, 1, 1⟩, ⟨2029, 12, 31⟩, 6⟩,
    ⟨"32022R2473", .horizontal, .blockExemption, ⟨2023, 1, 1⟩, ⟨2029, 12, 31⟩, 6⟩,
    ⟨"32023R2831", .horizontal, .deMinimis, ⟨2024, 1, 1⟩, ⟨2030, 12, 31⟩, 6⟩,
    ⟨"32023R2832", .horizontal, .deMinimis, ⟨2024, 1, 1⟩, ⟨2030, 12, 31⟩, 6⟩,
    ⟨"32013R1408", .horizontal, .deMinimis, ⟨2014, 1, 1⟩, ⟨2032, 12, 31⟩, 6⟩,
    ⟨"32014R0717", .horizontal, .deMinimis, ⟨2014, 7, 1⟩, ⟨2029, 12, 31⟩, 6⟩,
    ⟨"32026R0562", .transport, .blockExemption, ⟨2026, 3, 30⟩, ⟨2034, 12, 31⟩, 6⟩ ]

/-- Every regulation in force respects the limits of its empowerment on duration, adjustment
    and kind. -/
theorem adopted_compliant : ∀ r ∈ adopted, r.compliant = true := by decide

/-- A de minimis regulation under 2022/2586 would be outside the empowerment. -/
theorem no_transport_deMinimis (r : Adopted) (hb : r.basis = .transport) (hk : r.kind = .deMinimis) :
    r.compliant = false := by
  simp [Adopted.compliant, hb, hk, deMinimisPower]

/-- The regulations in force on a date (adjustment periods included). -/
def coveringOn (d : Date) : List String :=
  (adopted.filter (fun r => decide (r.firstDay ≤ d) && decide (d ≤ r.coverEnd))).map (·.celex)

/-- Day of entry into force of a Council regulation entering into force on the twentieth day
    following its publication (2015/1588 Art. 10, 2022/2586 Art. 7). -/
def twentiethDay (published : Date) : Date := published.addDays 20

/-- 2015/1588 Art. 5 and 2022/2586 Art. 6: the evaluation reports are due every five years; the
    `k`-th report (from 1) is due in this year, counted from the year of entry into force. -/
def evaluationYear (entry : Date) (k : Nat) : Nat := entry.year + 5 * k

/-- 2015/1588 Art. 3(4), 2022/2586 Art. 2(4): every year from `y0` to `y1` has an annual report. -/
def annualReportsOk (reported : List Nat) (y0 y1 : Nat) : Bool :=
  (List.range' y0 (y1 + 1 - y0)).all (· ∈ reported)

/-! ## Part 2. GBER (Regulation 651/2014) -/

/-- Annex I SME categories (and large undertakings). -/
inductive Size where
  | micro | small | medium | large
  deriving DecidableEq, Repr

/-- GBER Annex I Art. 2 (identical in Annex I of 2026/562): size from staff headcount (annual
    work units), annual turnover and balance sheet total (euros), aggregated with partner and
    linked enterprises (Art. 3, an input here). Art. 3(4): 25 % or more public control
    excludes SME status. -/
def size (staff turnover balance : Nat) (publicControl : Bool) : Size :=
  if publicControl then .large
  else if staff < 10 ∧ (turnover ≤ 2000000 ∨ balance ≤ 2000000) then .micro
  else if staff < 50 ∧ (turnover ≤ 10000000 ∨ balance ≤ 10000000) then .small
  else if staff < 250 ∧ (turnover ≤ 50000000 ∨ balance ≤ 43000000) then .medium
  else .large

/-- SME status. -/
def Size.isSme : Size → Bool
  | .large => false
  | _ => true

/-- 250 staff or more is never an SME, whatever the financial figures. -/
theorem not_sme_of_staff (s t b : Nat) (p : Bool) (h : 250 ≤ s) : (size s t b p).isSme = false := by
  unfold size
  split
  · rfl
  · split
    · omega
    · split
      · omega
      · split
        · omega
        · rfl

/-- 2026/562 Annex IV: small mid-cap: not an SME, fewer than 750 staff, turnover up to
    EUR 150 million or balance sheet up to EUR 129 million, not 25 % publicly controlled. -/
def isSmc (staff turnover balance : Nat) (publicControl : Bool) : Bool :=
  !(size staff turnover balance publicControl).isSme && !publicControl &&
    decide (staff < 750) && (decide (turnover ≤ 150000000) || decide (balance ≤ 129000000))

/-- An SME is never an SMC (the categories are exclusive). -/
theorem sme_not_smc (s t b : Nat) (p : Bool) (h : (size s t b p).isSme = true) :
    isSmc s t b p = false := by
  simp [isSmc, h]

/-! ### Art. 4(1): notification thresholds -/

/-- GBER Art. 4(1) categories modelled (per undertaking per project unless stated). -/
inductive GberThreshold where
  /-- (a) regional investment aid for eligible costs of EUR 110 million or more, by maximum
      regional aid intensity (percent). -/
  | regional (intensity : Nat)
  | urbanDevelopment | smeInvestment | smeConsultancy | smeFairs | etc | riskFinance
  | fundamentalResearch | industrialResearch | experimentalDevelopment | feasibilityStudy
  | researchInfrastructure | testingInfrastructure | innovationCluster | smeInnovation
  | processInnovation | training | disadvantagedRecruitment | disabledWage
  | disabledExtraCosts | disadvantagedAssistance | environmentInvestment | districtHeating
  | energyInfrastructure | cultureInvestment | cultureOperating | audiovisual | sportInvestment
  | localInfrastructure
  deriving DecidableEq, Repr

/-- Art. 4(1)(a): table of thresholds for regional investment aid (none for other intensities). -/
def regionalTable : Nat → Option Nat
  | 10 => some 8250000 | 15 => some 12380000 | 20 => some 16500000 | 25 => some 20630000
  | 30 => some 24750000 | 35 => some 28880000 | 40 => some 33000000 | 50 => some 41250000
  | 60 => some 49500000 | 70 => some 57750000 | _ => none

/-- R&D thresholds, Art. 4(1)(i)(i) to (v): doubled for Eureka, Joint Undertaking and
    Art. 25(6)(d) projects; increased by 50 % for repayable advances. -/
def rdThreshold (base : Nat) (doubled repayable : Bool) : Nat :=
  let b := if doubled then 2 * base else base
  if repayable then b + b / 2 else b

/-- GBER Art. 4(1) thresholds, euros. `none` when the threshold is not an amount (regional aid
    with an intensity outside the table). -/
def gberThreshold (doubled repayable : Bool) : GberThreshold → Option Nat
  | .regional p => regionalTable p
  | .urbanDevelopment => some 22000000
  | .smeInvestment => some 8250000
  | .smeConsultancy => some 2200000
  | .smeFairs => some 2200000
  | .etc => some 2200000
  | .riskFinance => some 16500000
  | .fundamentalResearch => some (rdThreshold 55000000 doubled repayable)
  | .industrialResearch => some (rdThreshold 35000000 doubled repayable)
  | .experimentalDevelopment => some (rdThreshold 25000000 doubled repayable)
  | .feasibilityStudy => some 8250000
  | .researchInfrastructure => some 35000000
  | .testingInfrastructure => some 25000000
  | .innovationCluster => some 10000000
  | .smeInnovation => some 10000000
  | .processInnovation => some 12500000
  | .training => some 3000000
  | .disadvantagedRecruitment => some 5500000
  | .disabledWage => some 11000000
  | .disabledExtraCosts => some 11000000
  | .disadvantagedAssistance => some 5500000
  | .environmentInvestment => some 30000000
  | .districtHeating => some 50000000
  | .energyInfrastructure => some 70000000
  | .cultureInvestment => some 165000000
  | .cultureOperating => some 82500000
  | .audiovisual => some 55000000
  | .sportInvestment => some 33000000
  | .localInfrastructure => some 11000000

/-- Art. 4(1)(a) applies only to large investment projects (eligible costs of EUR 110 million or
    more); `withinThreshold` says whether aid is below the applicable threshold. -/
def withinThreshold (c : GberThreshold) (doubled repayable : Bool) (eligible aid : Nat) : Bool :=
  match c with
  | .regional _ =>
    if eligible < 110000000 then true
    else match gberThreshold doubled repayable c with
      | some t => decide (aid ≤ t)
      | none => false
  | _ => match gberThreshold doubled repayable c with
      | some t => decide (aid ≤ t)
      | none => false

/-- Consistency with `StateAidProcedure.gberThreshold` on its five categories. -/
theorem thresholds_agree (d : Bool) :
    gberThreshold d false .smeInvestment =
      some (StateAidProcedure.gberThreshold d .smeInvestment) ∧
    gberThreshold d false .smeConsultancy =
      some (StateAidProcedure.gberThreshold d .smeConsultancy) ∧
    gberThreshold d false .fundamentalResearch =
      some (StateAidProcedure.gberThreshold d .fundamentalResearch) ∧
    gberThreshold d false .industrialResearch =
      some (StateAidProcedure.gberThreshold d .industrialResearch) ∧
    gberThreshold d false .experimentalDevelopment =
      some (StateAidProcedure.gberThreshold d .experimentalDevelopment) := by
  cases d <;> decide

/-- The regional thresholds are 75 % of EUR 110 million times the intensity, rounded to the
    nearest EUR 10 000: `|t - 825 000 * p| ≤ 5 000` for every entry of the table. -/
theorem regional_table_formula :
    ∀ p ∈ [10, 15, 20, 25, 30, 35, 40, 50, 60, 70], ∃ t, regionalTable p = some t ∧
      t ≤ 825000 * p + 5000 ∧ 825000 * p ≤ t + 5000 := by
  decide

/-- Art. 4(1)(a): a regional investment with eligible costs below EUR 110 million is never
    caught by the notification threshold. -/
theorem small_regional_within (p : Nat) (d r : Bool) (e aid : Nat) (h : e < 110000000) :
    withinThreshold (.regional p) d r e aid = true := by
  simp [withinThreshold, h]

/-- Art. 4(1)(i)(iv) and (v): doubling and the repayable advance increase both raise the R&D
    threshold. -/
theorem rdThreshold_mono (b : Nat) (d r : Bool) : b ≤ rdThreshold b d r := by
  unfold rdThreshold; cases d <;> cases r <;> simp <;> omega

/-! ### Art. 1(2)(a), Art. 9(1)(c), Art. 11(a): large schemes, publication, reporting -/

/-- Art. 1(2)(a): schemes with an average annual State aid budget per Member State above
    EUR 150 million (EUR 200 million for InvestEU financial products) are excluded from six
    months after entry into force unless the Commission extends the application after assessing
    the evaluation plan. -/
def gberLargeScheme (avgAnnualBudget : Nat) (investEU : Bool) : Bool :=
  decide (avgAnnualBudget > if investEU then 200000000 else 150000000)

/-- The last day on which a GBER scheme is covered, given its entry into force, whether it is a
    large scheme, and an extension decided by the Commission. -/
def gberSchemeCoverEnd (entry : Date) (large : Bool) (extended : Option Date) : Date :=
  if large then (extended.getD (entry.addMonths 6)) else (⟨2026, 12, 31⟩ : Date).addMonths 6

/-- Art. 9(1)(c): individual awards above which the Annex III information is published. -/
def gberPublicationThreshold (investEU primaryAgriOrFishery : Bool) : Nat :=
  if investEU then 500000 else if primaryAgriOrFishery then 10000 else 100000

/-- Art. 9(1)(c) as a test. -/
def gberMustPublish (amount : Nat) (investEU agri : Bool) : Bool :=
  decide (amount > gberPublicationThreshold investEU agri)

/-- Art. 11(a) (and 2026/562 Art. 19(a)): summary information within 20 working days following
    the entry into force of the measure (day number). -/
def summaryDeadline (hol : List Date) (entry : Date) : Nat := addWorkingDays hol entry.toDays 20

/-- The summary deadline is at least four calendar weeks after entry into force. -/
theorem summaryDeadline_ge (hol : List Date) (entry : Date) :
    entry.toDays + 20 ≤ summaryDeadline hol entry :=
  add_le_addWorkingDays hol entry.toDays 20

/-! ### Intensities: Art. 17(6) SME investment, Art. 25 R&D -/

/-- Aid within an intensity in percent of the eligible costs. -/
def withinIntensity (aid eligible pct : Nat) : Bool := decide (aid * 100 ≤ pct * eligible)

/-- Art. 17(6): investment aid to SMEs: 20 % for small (and micro) enterprises, 10 % for medium
    enterprises; large undertakings are not eligible (0). -/
def smeInvestmentIntensity : Size → Nat
  | .micro | .small => 20
  | .medium => 10
  | .large => 0

/-- Art. 25(6)(a) and (7): size bonus, percentage points. -/
def sizeBonus : Size → Nat
  | .micro | .small => 20
  | .medium => 10
  | .large => 0

/-- Art. 25(6)(b) to (d): bonuses that cannot be combined with each other. -/
inductive RdBonus where
  | none
  /-- (b) 15 points: effective collaboration, wide dissemination, open licensing or an
      Art. 107(3)(a) region. -/
  | collaboration
  /-- (c) 5 points: an Art. 107(3)(c) region. -/
  | assistedC
  /-- (d) 25 points: project jointly designed by at least three Member States. -/
  | multiCountry
  deriving DecidableEq, Repr

/-- Points of a bonus. -/
def RdBonus.points : RdBonus → Nat
  | .none => 0
  | .collaboration => 15
  | .assistedC => 5
  | .multiCountry => 25

/-- R&D activity categories of Art. 25(5). -/
inductive RdActivity where
  | fundamental | industrial | experimental | feasibility
  deriving DecidableEq, Repr

/-- Art. 25(5) to (7): maximum aid intensity, percent. Bonuses apply to industrial research and
    experimental development up to 80 %; feasibility studies get the size bonus only. -/
def rdIntensity (a : RdActivity) (s : Size) (b : RdBonus) : Nat :=
  match a with
  | .fundamental => 100
  | .industrial => min 80 (50 + sizeBonus s + b.points)
  | .experimental => min 80 (25 + sizeBonus s + b.points)
  | .feasibility => 50 + sizeBonus s

/-- Art. 25(6): with bonuses, industrial research and experimental development never exceed
    80 %. -/
theorem rd_cap (a : RdActivity) (s : Size) (b : RdBonus)
    (h : a = .industrial ∨ a = .experimental) : rdIntensity a s b ≤ 80 := by
  rcases h with h | h <;> subst h <;> simp [rdIntensity] <;> omega

/-- No R&D intensity exceeds 100 %. -/
theorem rd_le_100 (a : RdActivity) (s : Size) (b : RdBonus) : rdIntensity a s b ≤ 100 := by
  cases a <;> cases s <;> cases b <;> decide

/-- Bonuses never lower the intensity. -/
theorem rd_bonus_mono (a : RdActivity) (s : Size) (b : RdBonus) :
    rdIntensity a s .none ≤ rdIntensity a s b := by
  cases a <;> cases s <;> cases b <;> decide

/-! ### Arts. 58(4) and 59: end of the GBER -/

/-- Art. 59: last day of application. -/
def gberEnd : Date := ⟨2026, 12, 31⟩

/-- Agrees with `StateAidProcedure.gberEnd`. -/
theorem gberEnd_agrees : gberEnd = StateAidProcedure.gberEnd := rfl

/-- Art. 58(4): schemes remain exempted for 6 months, until 30 June 2027 absent a successor. -/
theorem gber_adjustment_end : gberEnd.addMonths 6 = ⟨2027, 6, 30⟩ := by decide

/-! ## Part 3. De minimis Regulation 2023/2831: transparency, cumulation, register -/

/-- Art. 4(3)(b): gross grant equivalent of a loan secured by collateral of at least 50 %:
    a proportion of the EUR 300 000 ceiling (EUR 1 500 000 over 5 years, EUR 750 000 over
    10 years), rounded up to the euro; `none` outside the safe harbour (reference rate method
    of Art. 4(3)(c) needed). The proportion is applied to the amount only, which can only
    overstate the gross grant equivalent of a shorter loan. -/
def loanGge (amount years : Nat) (collateralPct : Nat) : Option Nat :=
  if collateralPct < 50 then none
  else if years ≤ 5 ∧ amount ≤ 1500000 then some ((amount + 4) / 5)
  else if years ≤ 10 ∧ amount ≤ 750000 then some ((2 * amount + 4) / 5)
  else none

/-- Art. 4(6)(b): gross grant equivalent of a guarantee of at most 80 % of the loan:
    EUR 2 250 000 over 5 years or EUR 1 125 000 over 10 years use the whole ceiling. -/
def guaranteeGge (guaranteed loan years : Nat) : Option Nat :=
  if 100 * guaranteed > 80 * loan then none
  else if years ≤ 5 ∧ guaranteed ≤ 2250000 then some ((2 * guaranteed + 14) / 15)
  else if years ≤ 10 ∧ guaranteed ≤ 1125000 then some ((4 * guaranteed + 14) / 15)
  else none

/-- A safe-harbour loan never uses more than the EUR 300 000 ceiling. -/
theorem loanGge_le_ceiling (a y c g : Nat) (h : loanGge a y c = some g) : g ≤ 300000 := by
  unfold loanGge at h
  split at h
  · cases h
  · split at h
    · injection h with h; omega
    · split at h
      · injection h with h; omega
      · cases h

/-- A safe-harbour guarantee never uses more than the EUR 300 000 ceiling. -/
theorem guaranteeGge_le_ceiling (gu l y g : Nat) (h : guaranteeGge gu l y = some g) :
    g ≤ 300000 := by
  unfold guaranteeGge at h
  split at h
  · cases h
  · split at h
    · injection h with h; omega
    · split at h
      · injection h with h; omega
      · cases h

/-- Art. 4(7)(b): guarantees to a financial intermediary are transparent if the guaranteed
    loans total less than EUR 10 million, or less than EUR 40 million with each loan at most
    EUR 100 000. -/
def intermediaryOk (loans : List Nat) : Bool :=
  let total := loans.foldr (· + ·) 0
  decide (total < 10000000) || (decide (total < 40000000) && loans.all (· ≤ 100000))

/-- Art. 5(2): general de minimis aid may be cumulated with agricultural and fishery de minimis
    aid up to the EUR 300 000 ceiling. -/
def jointCeilingOk (general agri fishery : Nat) : Bool := decide (general + agri + fishery ≤ 300000)

/-- Art. 5(3): de minimis aid for the same eligible costs as other State aid must not take the
    total beyond the highest intensity (percent) fixed by a block exemption or decision. -/
def cumulationOk (deMinimis otherAid eligible highestPct : Nat) : Bool :=
  withinIntensity (deMinimis + otherAid) eligible highestPct

/-- Art. 6(2): registration in the central register within 20 working days of the grant. -/
def registerDeadline (hol : List Date) (granted : Date) : Nat := addWorkingDays hol granted.toDays 20

/-- Art. 6(3): records kept for 10 years from the grant. -/
def recordsUntil (granted : Date) : Date := granted.addMonths 120

/-- Art. 6(5): financial intermediaries report within 10 days of the end of a quarter, and the
    aid is deemed granted on the last day of the quarter. -/
def quarterReportDeadline (quarterEnd : Date) : Date := quarterEnd.addDays 10

/-- Art. 6(6): aggregated data for year `y` are due on 30 June of the following year (first
    submission: aid granted in 2026). -/
def aggregatedDataDue (y : Nat) : Option Date := if y < 2026 then none else some ⟨y + 1, 6, 30⟩

/-- Art. 1(1): sectors excluded from the general de minimis Regulation. -/
inductive DmSector where
  | fisheryPrimary
  /-- Processing and marketing of fishery products with aid fixed on price or quantity. -/
  | fisheryProcessingPriceLinked
  | agriPrimary
  /-- Processing and marketing of agricultural products, aid fixed on price or quantity, or
      passed on to primary producers. -/
  | agriProcessingPriceLinked
  | exportRelated
  | domesticPreference
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1): the sector is within the scope of 2023/2831. -/
def DmSector.inScope : DmSector → Bool
  | .other => true
  | _ => false

/-! ## Part 4. Land transport block exemption, Regulation 2026/562 -/

/-- Art. 1(1): the nine categories. -/
inductive LtCategory where
  /-- (a) Art. 10: operating aid to reduce the external costs of transport. -/
  | externalCosts
  /-- (b) Art. 11: operating aid to launch new rail or inland waterway freight connections. -/
  | newConnection
  /-- (c) Art. 12: railway service, inland waterway and multimodal facilities. -/
  | facility
  /-- (d) Art. 12: rail or inland waterway freight terminals (scheme or ad hoc). -/
  | terminal
  /-- (e) Art. 13: private sidings. -/
  | privateSiding
  /-- (f) Art. 14: acquisition of rail or inland waterway vehicles (guarantees). -/
  | vehicles
  /-- (g) Art. 15: intermodal loading units and cranes on board vessels. -/
  | iluCranes
  /-- (h) Art. 16: interoperability. -/
  | interoperability
  /-- (i) Art. 17: technical adaptation and modernisation. -/
  | modernisation
  deriving DecidableEq, Repr

/-- All nine categories are aid for the coordination of transport: none uses the public service
    limb of 2022/2586 Art. 1(1)(b), which Art. 1(2)(f) of 2026/562 excludes. -/
def LtCategory.basis (_ : LtCategory) : TransportCategory := .coordination

/-- Art. 1(1)(d) and Art. 12(2): ad hoc aid is exempted only for freight terminals. -/
def LtCategory.adHocAllowed : LtCategory → Bool
  | .terminal => true
  | _ => false

/-- Art. 4: notification thresholds, euros (`none`: no threshold). -/
def ltThreshold (c : LtCategory) (adHoc : Bool) : Option Nat :=
  match c with
  | .newConnection => some 15000000
  | .facility => some 30000000
  | .terminal => some (if adHoc then 10000000 else 30000000)
  | .privateSiding => some 4000000
  | _ => none

/-- General exclusions of Art. 1(2) and Chapter I conditions, as inputs. -/
structure LtGeneral where
  /-- Art. 1(2)(a), (b): outstanding recovery order (and, for schemes, no exclusion clause). -/
  recoveryOrder : Bool
  /-- Art. 1(2)(d): undertaking in difficulty. -/
  inDifficulty : Bool
  /-- Art. 1(2)(c), (e): local content or headquarters requirements. -/
  nonSeverableBreach : Bool
  /-- Art. 1(2)(f): public service obligations; (g): port infrastructure under the GBER. -/
  pso : Bool
  portInfraGber : Bool
  /-- Art. 5: transparent aid; Art. 6: incentive effect (application before work starts). -/
  transparent : Bool
  incentive : Bool

/-- Chapter I conditions met. -/
def LtGeneral.ok (g : LtGeneral) : Bool :=
  !g.recoveryOrder && !g.inDifficulty && !g.nonSeverableBreach && !g.pso && !g.portInfraGber &&
    g.transparent && g.incentive

/-- An aid award under 2026/562. -/
structure LtAid where
  category : LtCategory
  adHoc : Bool
  /-- Aid amount (gross grant equivalent, cumulated under Art. 8(1)), euros. -/
  amount : Nat
  general : LtGeneral
  /-- The specific conditions of the category (Chapter II) are met. -/
  specificOk : Bool

/-- Art. 3 and Art. 4: the aid is block-exempted. -/
def LtAid.exempted (a : LtAid) : Bool :=
  a.general.ok && a.specificOk && (!a.adHoc || a.category.adHocAllowed) &&
    match ltThreshold a.category a.adHoc with
    | some t => decide (a.amount ≤ t)
    | none => true

/-- Art. 4: aid above the notification threshold must be notified. -/
theorem above_lt_threshold (a : LtAid) (t : Nat) (ht : ltThreshold a.category a.adHoc = some t)
    (h : t < a.amount) : a.exempted = false := by
  simp only [LtAid.exempted, ht, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right; omega

/-- Ad hoc aid outside freight terminals is never exempted. -/
theorem adHoc_only_terminals (a : LtAid) (h1 : a.adHoc = true) (h2 : a.category ≠ .terminal) :
    a.exempted = false := by
  cases hc : a.category <;> simp_all [LtAid.exempted, LtCategory.adHocAllowed]

/-- Aid to an undertaking in difficulty is never exempted. -/
theorem difficulty_excluded (a : LtAid) (h : a.general.inDifficulty = true) :
    a.exempted = false := by
  simp [LtAid.exempted, LtGeneral.ok, h]

/-- The ad hoc terminal threshold is a third of the scheme threshold. -/
theorem terminal_thresholds : ltThreshold .terminal true = some 10000000 ∧
    ltThreshold .terminal false = some 30000000 := ⟨rfl, rfl⟩

/-! ### Art. 10: external costs -/

/-- Art. 10(4): eligible costs: the difference in external costs per unit (euro cents per
    passenger-km, tonne-km or vehicle-km) times the units realised, converted to euros
    (rounded down). -/
def externalCostsEligible (diffCentsPerUnit units : Nat) : Nat := diffCentsPerUnit * units / 100

/-- Art. 10(5): at most 60 % of the eligible costs. -/
def externalCostsOk (aid diffCentsPerUnit units : Nat) : Bool :=
  withinIntensity aid (externalCostsEligible diffCentsPerUnit units) 60

/-! ### Art. 11: new freight connections -/

/-- Art. 11(6): maximum intensity in the `y`-th year of operation (1 to 5); no aid after the
    fifth year (Art. 11(3)). -/
def connectionIntensity : Nat → Nat
  | 1 => 80 | 2 => 70 | 3 => 60 | 4 => 50 | 5 => 40 | _ => 0

/-- Art. 2(d), (e): a connection is new if the terminals have not been directly connected by
    scheduled services for at least three years before the start of operations. -/
def newConnection (lastService : Option Date) (start : Date) : Bool :=
  match lastService with
  | none => true
  | some d => decide (d.addMonths 36 ≤ start)

/-- Art. 11(6): the intensity decreases from year to year. -/
theorem connection_decreasing : ∀ y ∈ [1, 2, 3, 4, 5],
    connectionIntensity (y + 1) ≤ connectionIntensity y := by decide

/-- Art. 11(3): no aid after five years. -/
theorem connection_five_years (y : Nat) (h : 5 < y) : connectionIntensity y = 0 := by
  unfold connectionIntensity
  split <;> first | rfl | omega

/-- Aid over the five years with equal losses `L` each year never exceeds 3 times `L` (80 + 70 +
    60 + 50 + 40 = 300 %). -/
theorem connection_total : (List.range 7).foldr (fun y acc => connectionIntensity y + acc) 0 = 300 :=
  rfl

/-- Art. 11: aid for operating losses in each year (list of (year, aid, losses)). -/
def connectionAidOk (years : List (Nat × Nat × Nat)) : Bool :=
  years.all (fun ⟨y, aid, loss⟩ => withinIntensity aid loss (connectionIntensity y))

/-! ### Arts. 12 and 13: facilities, terminals and private sidings -/

/-- Art. 12(5) to (7): facility aid is within the lower of the funding gap and 50 % of the
    eligible costs (60 % along the TEN-T, Art. 12(7)); aid up to EUR 5 million needs no funding
    gap calculation (Art. 12(6)). -/
def facilityAidOk (aid eligible fundingGap : Nat) (tenT : Bool) : Bool :=
  withinIntensity aid eligible (if tenT then 60 else 50) &&
    (decide (aid ≤ 5000000) || decide (aid ≤ fundingGap))

/-- Art. 13(4), (5): private sidings: lower of the funding gap and 50 %, gap not needed up to
    EUR 2.5 million. -/
def sidingAidOk (aid eligible fundingGap : Nat) : Bool :=
  withinIntensity aid eligible 50 && (decide (aid ≤ 2500000) || decide (aid ≤ fundingGap))

/-- Facility aid never exceeds 60 % of the eligible costs. -/
theorem facility_le_60 (aid e g : Nat) (t : Bool) (h : facilityAidOk aid e g t = true) :
    aid * 100 ≤ 60 * e := by
  simp only [facilityAidOk, withinIntensity, Bool.and_eq_true, decide_eq_true_eq] at h
  cases t <;> simp at h <;> omega

/-- Above EUR 5 million, facility aid above the funding gap is not exempted. -/
theorem facility_gap_binds (aid e g : Nat) (t : Bool) (h1 : 5000000 < aid) (h2 : g < aid) :
    facilityAidOk aid e g t = false := by
  simp only [facilityAidOk, Bool.and_eq_false_iff, Bool.or_eq_false_iff, decide_eq_false_iff_not]
  right; omega

/-- Art. 12(10), second sentence: the competitive award of the operation of a facility linked
    to its users is not required for upgrades costing at most 10 % of the initial investment
    over at least five years. -/
def smallUpgrade (upgradeCosts initialInvestment periodYears : Nat) : Bool :=
  decide (5 ≤ periodYears) && decide (10 * upgradeCosts ≤ initialInvestment)

/-- Art. 12(2): ad hoc terminal aid requires demand above the combined capacity of the aided
    and alternative facilities. -/
def adHocDemandOk (demand aidedCapacity alternatives : Nat) : Bool :=
  decide (demand > aidedCapacity + alternatives)

/-! ### Art. 14: vehicle guarantees -/

/-- Art. 2(oo): new entrant: licence for the market segment less than 20 years before the aid,
    and not linked to a railway undertaking licensed before 1 January 2010. -/
def newEntrant (licence granted : Date) (linkedToIncumbent : Bool) : Bool :=
  decide (granted < licence.addMonths 240) && !linkedToIncumbent

/-- A guarantee for the acquisition of rail or inland waterway vehicles. -/
structure VehicleGuarantee where
  /-- Art. 14(3): new entrant in rail, or SME or SMC operator or lessor. -/
  eligibleBeneficiary : Bool
  newLoan : Bool
  loan : Nat
  eligibleCosts : Nat
  guaranteed : Nat
  years : Nat
  /-- Fee, basis points per year. -/
  feeBp : Nat
  /-- Sovereign rating of the granting Member State between AAA and A. -/
  highRating : Bool

/-- Art. 14(3) to (6). -/
def VehicleGuarantee.ok (g : VehicleGuarantee) : Bool :=
  g.eligibleBeneficiary && g.newLoan && decide (g.loan ≤ g.eligibleCosts) &&
    decide (100 * g.guaranteed ≤ 80 * g.loan) && decide (g.years ≤ 15) &&
    (!g.highRating || decide (50 ≤ g.feeBp))

/-- The guaranteed amount never exceeds 80 % of the eligible costs. -/
theorem guarantee_le_costs (g : VehicleGuarantee) (h : g.ok = true) :
    100 * g.guaranteed ≤ 80 * g.eligibleCosts := by
  simp only [VehicleGuarantee.ok, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-! ### Arts. 15 to 17: loading units, cranes, interoperability, modernisation -/

/-- Art. 15(5): 40 % of the extra cost of an intermodal loading unit, 20 % of the price of a
    crane on board a vessel. -/
def iluIntensity (crane : Bool) : Nat := if crane then 20 else 40

/-- Art. 16(3) investment types. -/
inductive Interop where
  /-- (a) ETCS, FRMCS, ATO; (b) digital automatic coupling. -/
  | ertmsOrDac
  /-- (c) stand-alone GSM-R. -/
  | gsmR
  /-- (d) to (k) other interoperability investments. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 16(5): 90 % for ERTMS and DAC, 50 % otherwise. -/
def interopIntensity : Interop → Nat
  | .ertmsOrDac => 90
  | _ => 50

/-- Art. 16(4): stand-alone GSM-R costs are eligible only if incurred by 31 December 2031. -/
def interopCostEligible (i : Interop) (incurred : Date) : Bool :=
  match i with
  | .gsmR => decide (incurred ≤ (⟨2031, 12, 31⟩ : Date))
  | _ => true

/-- Arts. 16(8) and 17(8): the investment is finalised at least one year before it becomes
    mandatory at Union level. -/
def finalisedInTime (finalised : Date) (mandatory : Option Date) : Bool :=
  match mandatory with
  | none => true
  | some m => decide (finalised.addMonths 12 ≤ m)

/-- Art. 17(5): modernisation, 30 %. -/
def modernisationIntensity : Nat := 30

/-- Highest intensity of each category (operating aid: first year of a connection). -/
def maxIntensity : LtCategory → Nat
  | .externalCosts => 60
  | .newConnection => 80
  | .facility => 60
  | .terminal => 60
  | .privateSiding => 50
  | .vehicles => 80   -- guarantee coverage of the loan
  | .iluCranes => 40
  | .interoperability => 90
  | .modernisation => 30

/-- No category allows more than 90 % (ERTMS and DAC). -/
theorem maxIntensity_le_90 (c : LtCategory) : maxIntensity c ≤ 90 := by cases c <;> decide

/-- The stand-alone GSM-R window closes at the end of 2031. -/
theorem gsmR_closed : interopCostEligible .gsmR ⟨2032, 1, 1⟩ = false := by decide

/-! ### Art. 8: cumulation -/

/-- Art. 8(3)(b), (c): aid for the same eligible costs (other State aid or de minimis aid) may be
    cumulated only up to the highest intensity of this Regulation. -/
def ltCumulationOk (aids : List Nat) (eligible highestPct : Nat) : Bool :=
  withinIntensity (aids.foldr (· + ·) 0) eligible highestPct

/-- Adding aid for the same costs never helps compliance. -/
theorem ltCumulation_anti (a : Nat) (aids : List Nat) (e p : Nat)
    (h : ltCumulationOk (a :: aids) e p = true) : ltCumulationOk aids e p = true := by
  simp only [ltCumulationOk, withinIntensity, List.foldr_cons, decide_eq_true_eq] at h ⊢
  have h' := of_decide_eq_true h
  have : (a + aids.foldr (· + ·) 0) * 100 = a * 100 + aids.foldr (· + ·) 0 * 100 := Nat.add_mul _ _ _
  omega

/-! ### Arts. 9, 19, 20, 21: publication, reporting, evaluation, monitoring -/

/-- Art. 9(1)(c): individual awards above EUR 100 000 are published. -/
def ltMustPublish (amount : Nat) : Bool := decide (amount > 100000)

/-- Art. 9(4): publication within 6 months of the grant, or for tax advantages within one year
    from the date the tax declaration is due. -/
def ltPublicationDeadline (granted : Date) (taxDeclarationDue : Option Date) : Date :=
  match taxDeclarationDue with
  | none => granted.addMonths 6
  | some t => t.addMonths 12

/-- Art. 20(2): ex post evaluation required: budget over EUR 150 million in any year or
    EUR 750 million in total, and a total duration over three years from 30 March 2026. -/
def ltNeedsEvaluation (maxAnnual total durationMonths : Nat) : Bool :=
  (decide (maxAnnual > 150000000) || decide (total > 750000000)) && decide (durationMonths > 36)

/-- Art. 20(1) and Art. 1(2)(h): a scheme subject to evaluation is covered only for six months
    from entry into force, or until a later date decided by the Commission. -/
def ltSchemeCovered (entry : Date) (evaluated : Bool) (extended : Option Date) (d : Date) : Bool :=
  decide (d ≤ ltCoverEnd) &&
    (!evaluated || decide (d ≤ extended.getD (entry.addMonths 6)))
where
  /-- Art. 23 and Art. 22(3): 31 December 2034 plus six months. -/
  ltCoverEnd : Date := (⟨2034, 12, 31⟩ : Date).addMonths 6

/-- Art. 20(7)(a): the draft evaluation plan is notified within 20 working days of the entry into
    force of the scheme. -/
def evaluationPlanDeadline (hol : List Date) (entry : Date) : Nat := addWorkingDays hol entry.toDays 20

/-- Art. 20(10): the final evaluation report is submitted at the latest nine months before the
    expiry of the scheme. -/
def finalReportInTime (submitted expiry : Date) : Bool := decide (submitted.addMonths 9 ≤ expiry)

/-- Art. 21(1): records kept 10 years from the last grant; Art. 21(3): information supplied
    within 20 working days of a request. -/
def ltRecordsUntil (lastGrant : Date) : Date := lastGrant.addMonths 120

/-- Art. 21(3). -/
def infoDeadline (hol : List Date) (request : Date) : Nat := addWorkingDays hol request.toDays 20

/-- A large scheme subject to evaluation without an extension is not covered seven months after
    its entry into force. -/
theorem evaluated_scheme_lapses :
    ltSchemeCovered ⟨2026, 6, 1⟩ true none ⟨2027, 1, 1⟩ = false := by decide

/-- Art. 23 and Art. 22(3): schemes are covered until 30 June 2035. -/
theorem lt_cover_end : ltSchemeCovered.ltCoverEnd = ⟨2035, 6, 30⟩ := by decide

/-- The 6-month transitional period of 2026/562 (Art. 22(3)) is the one required by 2022/2586
    Art. 3. -/
theorem lt_transitional_matches :
    (adopted.find? (·.celex == "32026R0562")).map (·.coverEnd) = some ⟨2035, 6, 30⟩ := by decide

/-! ## Transparency and monitoring (2015/1588 Art. 3, 2022/2586 Art. 2) -/

/-- What happened under an exemption regulation in a Member State, as relevant to the
    transparency and monitoring duties. -/
structure Monitoring where
  /-- Paragraph 2: a scheme or individual aid was implemented without notification under an
      exemption regulation. -/
  exemptAidImplemented : Bool
  /-- Paragraph 2: summaries of the information on that aid were sent to the Commission. -/
  summariesSent : Bool
  /-- Paragraph 2: the Commission published them. -/
  summariesPublished : Bool
  /-- Paragraph 3: all information on the application of the regulations was recorded and
      compiled. -/
  recordsKept : Bool
  /-- Paragraph 3: the Commission had information giving reasons to believe a regulation was not
      applied properly, and asked for information. -/
  commissionRequested : Bool
  /-- Paragraph 3: the Member State provided the information requested. -/
  informationProvided : Bool
  /-- Paragraph 4: the years for which an annual report was sent. -/
  reportedYears : List Nat
  /-- Paragraph 4: the Commission made the reports accessible to the other Member States. -/
  reportsShared : Bool
  /-- Paragraph 4: the Advisory Committee examined and evaluated the reports in the year. -/
  committeeExamined : Bool

/-- 2015/1588 Art. 3 and 2022/2586 Art. 2, paragraphs 2 to 4, over the years `y0` to `y1`:
    summaries sent and published for exempted aid, records kept, information supplied when the
    Commission asks on reasonable grounds, a report every year, shared with the other Member
    States and examined by the Committee. Paragraph 1 is the content requirement checked by
    `BerContent.monitoring`. -/
def Monitoring.ok (m : Monitoring) (y0 y1 : Nat) : Bool :=
  (!m.exemptAidImplemented || (m.summariesSent && m.summariesPublished)) &&
    m.recordsKept && (!m.commissionRequested || m.informationProvided) &&
    annualReportsOk m.reportedYears y0 y1 && m.reportsShared && m.committeeExamined

/-- Paragraph 3: a Member State that keeps no records is in breach, whatever else it does. -/
theorem monitoring_needs_records (m : Monitoring) (y0 y1 : Nat) (h : m.recordsKept = false) :
    m.ok y0 y1 = false := by
  simp [Monitoring.ok, h]

/-- Paragraph 2: without exempted aid there is nothing to summarise. -/
theorem no_summary_without_exempt_aid (m : Monitoring) (y0 y1 : Nat)
    (h : m.exemptAidImplemented = false) :
    m.ok y0 y1 = (m.recordsKept && (!m.commissionRequested || m.informationProvided) &&
      annualReportsOk m.reportedYears y0 y1 && m.reportsShared && m.committeeExamined) := by
  simp [Monitoring.ok, h]

/-- Non-vacuity: a Member State reporting for 2023 to 2025 with everything in order. -/
theorem monitoring_witness :
    Monitoring.ok ⟨true, true, true, true, false, false, [2023, 2024, 2025], true, true⟩
      2023 2025 = true := by decide

/-! ## Regulation 2015/1588: transparency, Advisory Committee and repeal (Arts. 3, 7 and 9) -/

/-- 2015/1588 Art. 3(2) to (4): what a Member State does for exempted aid. -/
structure TransparencyRecord where
  /-- Art. 3(2): summaries of each exempted scheme or individual aid outside a scheme forwarded
      to the Commission for publication on its website. -/
  summariesForwarded : Bool
  /-- Art. 3(3): all information on the application of the block exemptions recorded and
      compiled. -/
  recordsCompiled : Bool
  /-- Art. 3(3): information the Commission asks for, when it doubts proper application. -/
  commissionRequested : Bool
  requestedInformationSupplied : Bool
  /-- Art. 3(4): years for which an annual report was supplied. -/
  reportedYears : List Nat
  deriving DecidableEq, Repr

/-- Art. 3(2) to (4): the Member State's transparency and monitoring duties for the years
    `y0` to `y1`. -/
def TransparencyRecord.compliant (r : TransparencyRecord) (y0 y1 : Nat) : Bool :=
  r.summariesForwarded && r.recordsCompiled &&
    (!r.commissionRequested || r.requestedInformationSupplied) && annualReportsOk r.reportedYears y0 y1

/-- Art. 3(1): an exemption regulation adopted under Art. 1 must impose detailed transparency
    and monitoring rules including those of Art. 3(2) to (4). -/
def exemptionRegulationLawful (imposesArt3Rules : Bool) : Bool := imposesArt3Rules

/-- Art. 3(4): the Commission gives all Member States access to the reports; the Committee
    examines and evaluates them once a year. -/
def art3_4CommissionSide (accessGivenToAll committeeEvaluatedThisYear : Bool) : Bool :=
  accessGivenToAll && committeeEvaluatedThisYear

/-- Art. 7: the Advisory Committee on State aid: representatives of the Member States, chaired by
    a representative of the Commission. -/
structure AdvisoryCommittee where
  members : List String
  chairFromCommission : Bool
  deriving DecidableEq, Repr

def AdvisoryCommittee.wellComposed (c : AdvisoryCommittee) (memberStates : List String) : Bool :=
  c.chairFromCommission && memberStates.all (c.members.contains ·)

/-- Art. 9: Regulation 994/98 is repealed; a reference to it is read as a reference to
    2015/1588 under the Annex II correlation table. -/
def referenceTo (celex : String) : String :=
  if celex == "31998R0994" then "32015R1588" else celex

/-- Art. 9: the de minimis Regulations 1408/2013 and 717/2014, adopted under 994/98, rest on
    2015/1588. -/
theorem old_basis_read_as_new : referenceTo "31998R0994" = "32015R1588" := rfl

/-- Art. 3(3): when the Commission asks, unsupplied information is a breach whatever the
    reports. -/
theorem request_must_be_answered (r : TransparencyRecord) (y0 y1 : Nat)
    (h1 : r.commissionRequested = true) (h2 : r.requestedInformationSupplied = false) :
    r.compliant y0 y1 = false := by
  simp [TransparencyRecord.compliant, h1, h2]

end EuLaw.Competition.AidEnabling
