import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Directive (EU) 2021/1187 on TEN-T permit-granting procedures

OJ L 258, 20.7.2021, pp. 1-13. CELEX 32021L1187. ELI as assigned by EUR-Lex
<http://data.europa.eu/eli/reg/2021/1187/oj> (the instrument is a directive).
Version checked on 12 December 2026 against EUR-Lex and CELLAR: original English text,
no separate consolidation or subsequent amending act found.

## Reading the network references

* Art. 1(1)(a) refers to the Directive's own Annex. Its list is independent of changes to the
  Connecting Europe Facility (CEF). The sections below identify the infrastructure, including
  access routes where listed. Whether the works actually form part of it is a geographic input.
* For Art. 1(1)(b), before 18 July 2024 use Regulation 1315/2013, Art. 44(1) and Annex I maps
  (02013R1315-20240318). Recital 4 refers to the old CEF. Regulation 2021/1153, Arts. 29-30,
  repealed Regulation 1316/2013, saving ongoing actions. For fresh projects we read the former
  alignments using Part III, point 1 of the CEF Annex as then in force (02021R1153-20210714).
* Regulation 2024/1679, Arts. 66, 68-69 and Annexes VI-VII (02024R1679-20240628), removes the
  old CEF alignments and redirects the references. Old Art. 44 maps to Art. 11(1) and its nine
  European Transport Corridors (Annex III). These can include extended core infrastructure
  (Art. 7). The comprehensive network encompasses both priority layers (Art. 6(2)-(3)).
  Old Arts. 31 and 33 map to Arts. 43 and 45 (ICT systems, new technologies and innovation).
  For the coordinators in Art. 7(3) of the Directive, old Art. 45(1) maps to Art. 52(1).
  We assess the applicable map and technology classification at the start of the procedure.
  This is an assumption for ongoing files. We do not restart the clock on the recast date.
* The later CEF text (02021R1153-20251224) does not replace the Directive's Annex.
  Regulation 2026/1184, Art. 80(1), repeals the rail freight Regulation 913/2010 from
  14 December 2030, without displacing the above permit rules. The proposed CEF for 2028-34
  (COM(2025) 547) is not applied.

All dates supplied are assumed valid. Amounts are total costs in euro cents. We assess one
Member State's procedure at a time. National choices, the merits of reasons and the applicable
holiday calendar are inputs. The model tests procedural duties, without deciding whether
substantive environmental, safety or other authorisation requirements have been met.
-/

namespace EuLaw.Transport.TENTPermits

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-- Art. 12, first paragraph: twentieth day following publication in OJ L 258. -/
def inForce : Date := entryIntoForce ⟨2021, 7, 20⟩ (some .twentiethDay)

/-- Art. 9(1)-(2) and Art. 11(1): same date, different inclusiveness for contracts. -/
def transposition : Date := ⟨2023, 8, 10⟩

/-- Art. 1(1)(b) and Regulation 2024/1679, Art. 68: change of referenced network. -/
def recast : Date := ⟨2024, 7, 18⟩

/-- Art. 1(1)(a), Annex: relevant mode of the part of the project being assessed. -/
inductive Mode where
  | rail | road | inlandWaterway | other
  deriving DecidableEq

/-- Art. 1(1)(a), Annex: pre-identified cross-border and missing links, in corridor order.
    A repeated section has one key. The Iberian entry is restricted to interoperable lines
    of non-UIC gauge. Rail Baltic entries refer to the new fully interoperable UIC line. -/
inductive Link where
  -- Atlantic
  | evoraMerida | vitoriaSanSebastianBayonneBordeaux | aveiroSalamanca | douro | iberianNonUIC
  -- Baltic - Adriatic
  | katowiceOpoleOstravaBrno | katowiceZilina | bratislavaWien | grazMaribor
  | veneziaTriesteDivacaLjubljana | brnoWien | semmeringBaseTunnel | koralmLineTunnel | koperDivaca
  -- Mediterranean (also Venezia to Ljubljana, Iberian non-UIC lines and Koper to Divaca)
  | barcelonaPerpignan | lyonTorinoBaseTunnelAndAccess | niceVentimiglia | ljubljanaZagreb
  | zagrebBudapest | budapestMiskolcUkraine | lendavaLetenye | vasarosnamenyUkraine
  | almeriaMurcia | perpignanMontpellier | rijekaZagreb | milanoCremonaMantovaToAdriatic
  -- North Sea - Baltic
  | railBalticTallinnRigaKaunasWarszawa | swinoujscieSzczecinBerlin | viaBalticaEELVLTPL
  | railBalticKaunasVilnius | warszawaIdzikowicePoznanWroclawAndHub | nordOstseeKanal
  | berlinMagdeburgHannoverAndWesternCanals | rhineWaal | noordzeekanaalIJsselTwentekanaal
  -- North Sea - Mediterranean
  | brusselsLuxembourgStrasbourg | terneuzenGent | seineScheldtAndRelatedBasins
  | rhineScheldt | albertAndBocholtHerentalsCanals
  -- Orient/East-Med
  | dresdenPrahaKolin | wienBratislavaBudapest | bekescsabaAradTimisoara
  | craiovaCalafatVidinSofiaThessaloniki | sofiaSerbiaOrNorthMacedonia
  | turkeyAlexandroupoli | northMacedoniaThessaloniki | ioanninaKakavia
  | drobetaCraiovaVidinMontana | sofiaSerbia | hamburgDresdenPrahaPardubice
  | igoumenitsaIoannina | prahaBrno | thessalonikiKavalaAlexandroupoli | timisoaraCraiova
  -- Rhine - Alpine
  | zevenaarEmmerichOberhausen | karlsruheBasel | milanoNovaraSwitzerland
  | baselAntwerpenRotterdamAmsterdam | genovaTortonaNoviLigure | zeebruggeGent
  -- Rhine - Danube
  | munichPraha | nurnbergPlzen | munichMuhldorfFreilassingSalzburg | strasbourgKehlAppenweier
  | hraniceZilina | kosiceUkraine | wienBratislavaOrBudapest | bratislavaBudapest
  | bekescsabaAradTimisoaraSerbia | bucurestiGiurgiuRousse | danubeAndRelatedBasins
  | zlinZilina | timisoaraSerbia | stuttgartUlm | salzburgLinz | craiovaBucuresti
  | aradSighisoaraBrasovPredeal
  -- Scandinavian - Mediterranean
  | russianBorderHelsinki | fehmarnAccess | brennerBaseTunnelAndAccess | goteborgOslo
  | fehmarnFixedLink

/-- Art. 1(1)(a), Annex, mode column. The fixed link and its access routes have different
    entries. Katowice to Zilina occurs in both the rail and road rows. -/
def Link.includesMode (link : Link) (m : Mode) : Bool :=
  match link with
  | .katowiceZilina | .fehmarnFixedLink => m == .rail || m == .road
  | .swinoujscieSzczecinBerlin => m == .rail || m == .inlandWaterway
  | .brnoWien | .lendavaLetenye | .vasarosnamenyUkraine | .viaBalticaEELVLTPL
  | .ioanninaKakavia | .drobetaCraiovaVidinMontana | .sofiaSerbia | .zlinZilina
  | .timisoaraSerbia => m == .road
  | .douro | .milanoCremonaMantovaToAdriatic | .nordOstseeKanal
  | .berlinMagdeburgHannoverAndWesternCanals | .rhineWaal | .noordzeekanaalIJsselTwentekanaal
  | .terneuzenGent | .seineScheldtAndRelatedBasins | .rhineScheldt
  | .albertAndBocholtHerentalsCanals | .hamburgDresdenPrahaPardubice
  | .baselAntwerpenRotterdamAmsterdam | .danubeAndRelatedBasins => m == .inlandWaterway
  | _ => m == .rail

/-- Art. 1(1)(b) and (2): classification under the relevant network maps, with a separate
    corridor test. The extended core layer exists only under Regulation 2024/1679. -/
inductive Network where
  | outside | comprehensiveOnly | core (onCorridor : Bool) | extendedCore (onCorridor : Bool)

/-- Art. 1(1)(b), last clause and Art. 1(2): factual assessment under one set of guidelines.
    Mixed works with a technology component are not exclusively technological. -/
structure Classification where
  network : Network
  technologyOnly : Bool

/-- Art. 2(3): proposed work on a defined section, including changes to existing assets. -/
inductive Work where
  | construction | adaptation | modification | other
  deriving DecidableEq

/-- Arts. 1, 2(3)-(4) and 7(1): physical facts and national choice. The list records the
    Member States concerned. A link to a third country alone is not an intra-EU crossing. -/
structure Project where
  work : Work
  definedSection : Bool
  aimsAtCapacitySafetyEfficiency : Bool
  needsAuthorisingDecision : Bool
  mode : Mode
  link : Option Link
  costCents : Nat
  former : Classification
  current : Classification
  nationalOptIn : Bool
  states : List MemberState
  coversIntraEUSection : Bool

/-- Art. 2(3): all three infrastructure aims and the requirement of approval are assumed
    assessed for the proposal as a whole. -/
def Project.qualifies (p : Project) : Bool :=
  p.work != .other && p.definedSection && p.aimsAtCapacitySafetyEfficiency &&
    p.needsAuthorisingDecision

/-- Art. 7(1), (3): a project can concern several States without covering a border section. -/
def Project.multiState (p : Project) : Bool := p.states.eraseDups.length ≥ 2

/-- Art. 2(4): the cross-border section must run between at least two Member States. -/
def Project.crossBorder (p : Project) : Bool := p.multiState && p.coversIntraEUSection

/-- Art. 1(1)(a): a geographic match must be for a mode specified by the Annex. -/
def Project.listed (p : Project) : Bool := p.link.any (fun link => link.includesMode p.mode)

/-- Art. 1(1)(b): the threshold is strictly exceeded, in cents. -/
def threshold : Nat := 300000000 * 100

/-- Art. 1(1)-(2): legal basis for inclusion, giving the Annex priority over the cost test. -/
inductive Basis where
  | excluded | annex | corridor | national
  deriving DecidableEq, Repr

/-- Art. 1(1)(b), Regulation 2024/1679, Art. 68 and Annex VII: select the classification
    at notification. The fixed list in Art. 1(1)(a) is checked separately. -/
def classificationAt (p : Project) (start : Date) : Classification :=
  if start < recast then p.former else p.current

/-- Art. 1(1)(b) and (2): the recast corridors may cross extended core sections.
    An extended core input for the earlier regime cannot establish eligibility. -/
def Network.eligibility (start : Date) : Network → Bool × Bool
  | .outside => (false, false)
  | .comprehensiveOnly => (true, false)
  | .core onCorridor => (true, onCorridor)
  | .extendedCore onCorridor =>
    if start < recast then (false, false) else (true, onCorridor)

/-- Art. 1(1)-(2), recitals 4-6 and Art. 9(1). The exclusivity exception applies to both
    mandatory routes. We take an Annex match as evidence of core membership for opt-in.
    The State's duty to notify the Commission is separate from its decision to opt in. -/
def basis (p : Project) (start : Date) : Basis :=
  let c := classificationAt p start
  let (onNetwork, onCorridor) := c.network.eligibility start
  if start < transposition || !p.qualifies then .excluded
  else if !c.technologyOnly && p.listed then .annex
  else if !c.technologyOnly && onCorridor && threshold < p.costCents then .corridor
  else if p.nationalOptIn && (onNetwork || p.listed) then .national
  else .excluded

/-- Art. 1(2): for a project brought in only by national choice, notification is owed. -/
def commissionNoticeDue (p : Project) (start : Date) : Bool := basis p start == .national

/-- Art. 9(1): even a national extension cannot bring an earlier file under this Directive. -/
theorem earlier_excluded (p : Project) (start : Date) (h : start < transposition) :
    basis p start = .excluded := by
  simp [basis, h]

/-- Art. 1(1)(a): no cost or current corridor condition for the Annex route. -/
theorem annex_independent_of_cost (p : Project) (start : Date)
    (ht : ¬start < transposition) (hq : p.qualifies = true) (hl : p.listed = true)
    (hm : (classificationAt p start).technologyOnly = false) :
    basis p start = .annex := by
  simp [basis, ht, hq, hl, hm]

/-- Art. 1(1)(b): a corridor-only mandatory case necessarily exceeds EUR 300 million. -/
theorem corridor_above_threshold (p : Project) (start : Date)
    (h : basis p start = .corridor) : threshold < p.costCents := by
  by_cases hc : threshold < p.costCents
  · exact hc
  · simp [basis, hc] at h
    grind

/-- Art. 1(1)-(2): a purely technological project can enter only by national choice. -/
theorem technology_requires_optIn (p : Project) (start : Date)
    (hx : (classificationAt p start).technologyOnly = true) (h : basis p start ≠ .excluded) :
    basis p start = .national ∧ p.nationalOptIn = true := by
  simp [basis, hx] at h ⊢
  grind

/-- Art. 2(1)-(2), recital 3: classify the step, independently of the size of the project.
    The first case includes required project-specific environmental assessments. -/
inductive Step where
  | requiredForDecision | landOrUrbanPlanning | procurementAward | nonProjectStrategy
  | administrativeAppeal | judicialReview | other
  deriving DecidableEq

/-- Arts. 1(1) and 2(2): a procurement award can be subject to Art. 8 separately. -/
def permitStep (p : Project) (start : Date) (step : Step) : Bool :=
  basis p start != .excluded && step == .requiredForDecision

/-- Art. 3(1)-(3): effort to prioritise and mandatory use of an established procedure are
    distinct. A limited trial to assess wider use gives rise to no general rollout duty.
    Budget decisions are unaffected. -/
structure PriorityDuties where
  endeavour : Bool
  useSpecialProcedure : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1)-(2): the first duty concerns the authority involved, the second the State's
    handling of the file. A limited pilot can run alongside an established procedure. -/
def priority (covered courtOrTribunal specialProcedure limitedTrialOnly : Bool) : PriorityDuties :=
  ⟨covered && !courtOrTribunal, covered && specialProcedure && !limitedTrialOnly⟩

/-! ## Notice, maturity and information -/

/-- Art. 2(6)-(7), Art. 6(1) and Art. 7(2): a joint point of contact requires agreement,
    either directly between States or through duly empowered designated authorities. -/
inductive Recipient where
  | designated
  | joint (mutualAgreement : Bool) (byDesignatedAuthorities : Bool) (empowered : Bool)
  | other

/-- Art. 6(1) and Art. 7(2): a joint authority is optional even on cross-border sections. -/
def properRecipient (p : Project) : Recipient → Bool
  | .designated => true
  | .joint agreed delegated empowered =>
    p.crossBorder && agreed && (!delegated || empowered)
  | .other => false

/-- Art. 2(5) and Art. 6(1)-(2): the applicant or initiating public authority notifies.
    We distinguish the act of notification from later receipt. Maturity includes the
    information and documents required by national law, where specified. -/
structure Notice where
  notified : Date
  received : Date
  byPromoter : Bool
  recipient : Recipient
  mature : Bool

/-- Art. 6(1)-(2): the immature branch gives the last permissible day for a reasoned rejection.
    A failure to reject on time is not treated as deemed approval. -/
inductive Intake where
  | outside | defective | rejectBy (last : Nat) | running (start : Date)
  deriving DecidableEq, Repr

/-- Arts. 6(1)-(2) and 9(1). We take the promoter's legally effective notification date as
    the trigger, not the date of the complete file. If national law makes notification effective
    at receipt, supply that same date twice. An immature notice must be rejected. A fresh
    notification after rejection is assessed separately. -/
def intake (hol : List Date) (p : Project) (n : Notice) : Intake :=
  if !n.byPromoter || !properRecipient p n.recipient || n.received < n.notified then .defective
  else if basis p n.notified == .excluded then .outside
  else if n.mature then .running n.notified
  else .rejectBy (periodEnd hol n.received (.months 4))

/-- Art. 6(2): rejection of an immature notice must be duly justified and within four
    months of receipt. The lower bound excludes a purported rejection before receipt. -/
def rejectionComplies (hol : List Date) (p : Project) (n : Notice)
    (rejected : Date) (justified : Bool) : Bool :=
  match intake hol p n with
  | .rejectBy last => justified && n.received ≤ rejected && rejected.toDays ≤ last
  | _ => false

/-- Art. 6(1), (7): the only possible running start is notification, regardless of the
    receipt date, maturity review duration or later completion of the application. -/
theorem running_from_notification (hol : List Date) (p : Project) (n : Notice) (d : Date)
    (h : intake hol p n = .running d) : d = n.notified := by
  unfold intake at h
  grind

/-- Art. 4(1)-(3), (6)-(7): assessed at the appropriate administrative level for one
    project and one procedure. Indicative milestones must stay within the overall timetable. -/
structure Designation where
  appointed : Date
  appropriateLevel : Bool
  authoritiesForFile : Nat
  identityAccessible : Bool
  contactForPromoterAndAuthorities : Bool
  overseesTimetable : Bool
  setsMilestones : Bool
  empoweredAndWithinLimit : Bool
  guidanceRequested : Bool
  submissionGuidanceGiven : Bool

/-- Art. 4(1)-(3), (6), (7)(a),(c),(d): any number of authorities may be designated
    nationally. Only one must serve this file. Extension records are checked separately. -/
def Designation.complies (a : Designation) : Bool :=
  a.appointed ≤ transposition && a.appropriateLevel && a.authoritiesForFile == 1 &&
  a.identityAccessible && a.contactForPromoterAndAuthorities && a.overseesTimetable &&
  (!a.setsMilestones || a.empoweredAndWithinLimit) &&
  (!a.guidanceRequested || a.submissionGuidanceGiven)

/-- Art. 4(4)-(5) and Art. 6(8): the empowered authority must verify the prerequisites
    and notify the promoter itself. Otherwise the State must ensure notification. The
    authorities issuing instruments also notify the designated authority in either case. -/
def decisionNotices (empowered verifiedAll notifiedByAuthority notifiedOtherwise
    issuersInformedAuthority : Bool) : Bool :=
  issuersInformedAuthority &&
    (if empowered then verifiedAll && notifiedByAuthority
     else notifiedByAuthority || notifiedOtherwise)

/-- Art. 6(3)(a)-(c) and (4)(a)-(d): elements of the guide or individual outline, assessed
    across the required permits, decisions and opinions. -/
structure Guidance where
  scopeAndDetail : Bool
  bindingLimitsExist : Bool
  applicableLimits : Bool
  indicativeLimits : Bool
  authoritiesAndStakeholders : Bool
  instrumentsListed : Bool

/-- Art. 6(3)-(4): indicative limits are a fallback where no applicable time-limits exist. -/
def Guidance.complete (g : Guidance) : Bool :=
  g.scopeAndDetail && g.authoritiesAndStakeholders && g.instrumentsListed &&
  (if g.bindingLimitsExist then g.applicableLimits else g.indicativeLimits)

/-- Art. 4(7)(b), Art. 6(3)-(6): general guidance must be accessible and adapted where
    relevant. National law can require a project-specific outline on request. An outline,
    even if voluntarily provided, remains valid and needs reasons for changes. Supplementary
    information under paragraph 6 is discretionary. -/
def guidanceComplies (guide : Guidance) (accessibleAndAdapted nationalRequirement requested : Bool)
    (outline : Option Guidance) (customStagesAndConsultations remainsValid
      amended changesJustified : Bool) : Bool :=
  guide.complete && accessibleAndAdapted &&
    match outline with
    | none => !(nationalRequirement && requested)
    | some g =>
      g.complete && customStagesAndConsultations && remainsValid && (!amended || changesJustified)

/-! ## Duration, exclusions and extensions -/

/-- Art. 5(4), recital 13 and Art. 4(7)(c): one grant. Where the extension is expressed by
    a date or an event, supply its resolved length in additional calendar days. Informing the
    promoter of reasons and recording the grant are duties following the grant. -/
structure Extension where
  days : Nat
  dulyJustifiedCase : Bool
  appropriate : Bool
  individualDurationJustified : Bool
  onlyForCompletionAndDecision : Bool
  promoterInformedOfReasons : Bool
  recorded : Bool

/-- Art. 5(4): no fixed cap in days. Both grants need individual justification and must be
    limited to completing the procedure and delivering the authorising decision. -/
def Extension.admissible (e : Extension) : Bool :=
  0 < e.days && e.dulyJustifiedCase && e.appropriate &&
  e.individualDurationJustified && e.onlyForCompletionAndDecision

/-- Art. 5(4): one extension and at most one further extension on the same conditions.
    An irregular schedule is flagged for review, without inventing a substitute deadline. -/
def extensionDays (grants : List Extension) : Option Nat :=
  if grants.length ≤ 2 && grants.all Extension.admissible then
    some (grants.map Extension.days).sum
  else none

/-- Art. 4(7)(c) and Art. 5(4): every granted extension entails both follow-up duties.
    A failure here is not assumed to annul a grant. -/
def extensionDuties (grants : List Extension) : Bool :=
  grants.all fun e => e.recorded && e.promoterInformedOfReasons

/-- Art. 5(4): a valid schedule necessarily satisfies the number and merits tests. -/
theorem valid_grants (gs : List Extension) (days : Nat) (h : extensionDays gs = some days) :
    gs.length ≤ 2 ∧ ∀ g ∈ gs, g.admissible = true := by
  unfold extensionDays at h
  split at h
  · rename_i ok
    simpa using ok
  · contradiction

/-- Art. 5(4): a third grant cannot add time even if each grant is individually justified. -/
theorem no_third_grant (x y z : Extension) (more : List Extension) :
    extensionDays (x :: y :: z :: more) = none := by
  simp [extensionDays]

/-- Art. 5(2): only necessary periods count. Implementation includes decisions and remedies
    resulting from the appeals or judicial proceedings. Other delay remains on the clock. -/
inductive Interruption where
  | administrativeAppeal | judicialAppeal | judicialRemedy | implementation | other
  deriving DecidableEq

/-- Art. 5(2): each record gives the actual dates needed for this ground, potentially
    overlapping other records. A promoter's ordinary delay is not an interruption. -/
structure Pause where
  ground : Interruption
  necessaryDays : List Date

/-- Art. 5(2): take the union of eligible dates, in chronological order, counting overlaps once. -/
def excludedDays (pauses : List Pause) : List Nat :=
  let dates := pauses.flatMap fun p =>
    if p.ground == .other then [] else p.necessaryDays.map Date.toDays
  dates.eraseDups.mergeSort

/-- Art. 5(1)-(2), recital 13: consume the sorted dates once. Do not revive an expired period.
    We apply the final working-day adjustment after all calendar-day adjustments. -/
def postpone (start last : Nat) : List Nat → Nat
  | [] => last
  | d :: ds =>
    if last < d then last
    else postpone start (if start < d then last + 1 else last) ds

/-- Art. 5(2): exclusion cannot shorten the period or add more than the distinct days supplied. -/
theorem postpone_bounds (start last : Nat) (ds : List Nat) :
    last ≤ postpone start last ds ∧ postpone start last ds ≤ last + ds.length := by
  induction ds generalizing last with
  | nil => simp [postpone]
  | cons d ds ih =>
    simp only [postpone, List.length_cons]
    split
    · omega
    · split
      · have := ih (last + 1)
        omega
      · have := ih last
        omega

/-- Art. 5(2), (4): with the same exclusions, a later provisional expiry cannot bring the
    final expiry forward. It can bring additional appeal days into the period. -/
theorem postpone_mono (start : Nat) (ds : List Nat) {a b : Nat} (h : a ≤ b) :
    postpone start a ds ≤ postpone start b ds := by
  induction ds generalizing a b with
  | nil => exact h
  | cons d ds ih =>
    by_cases ha : a < d
    · have hb := (postpone_bounds start b (d :: ds)).1
      rw [postpone, ite_eq_left ha]
      exact Nat.le_trans h hb
    · have hb : ¬b < d := by omega
      rw [postpone, ite_eq_right ha, postpone, ite_eq_right hb]
      apply ih
      split <;> omega

/-- Art. 5(1)-(2), (4) and Regulation 1182/71, Art. 3: start with the calendar anniversary.
    Add the resolved extensions, exclude appeal and remedy days even during extensions,
    then apply the working-day and two-working-day floors once. The result is inclusive. -/
def lastDay (hol : List Date) (start : Date) (extra : Nat) (pauses : List Pause) : Nat :=
  let raw := (Period.years 4).lastDay start + extra
  let adjusted := postpone start.toDays raw (excludedDays pauses)
  max (nextWorkingDay hol adjusted) (secondWorkingDay hol start)

/-- Art. 5(1): without adjustments, this is precisely the common four-year EU period. -/
theorem ordinary_period (hol : List Date) (start : Date) :
    lastDay hol start 0 [] = periodEnd hol start (.years 4) := by
  simp [lastDay, excludedDays, postpone, periodEnd, Period.twoDaysOrMore]

/-- Art. 5(1)-(2), (4): valid extra time and suspensions never reduce the ordinary limit. -/
theorem ordinary_le_adjusted (hol : List Date) (start : Date) (extra : Nat) (ps : List Pause) :
    periodEnd hol start (.years 4) ≤ lastDay hol start extra ps := by
  rw [← ordinary_period]
  have h := (postpone_bounds start.toDays ((Period.years 4).lastDay start + extra)
    (excludedDays ps)).1
  have hw := nextWorkingDay_mono hol (Nat.le_trans (Nat.le_add_right _ _) h)
  simp only [lastDay, Nat.add_zero, show excludedDays [] = [] by simp [excludedDays], postpone]
  omega

/-- Art. 5(2), (4): increasing the duration of a valid extension preserves or enlarges
    the available window, including when further appeal days now fall inside it. -/
theorem longer_extension (hol : List Date) (start : Date) (ps : List Pause)
    {short long : Nat} (h : short ≤ long) :
    lastDay hol start short ps ≤ lastDay hol start long ps := by
  have hp := postpone_mono start.toDays (excludedDays ps)
    (Nat.add_le_add_left h ((Period.years 4).lastDay start))
  have hw := nextWorkingDay_mono hol hp
  unfold lastDay
  dsimp only
  omega

/-- Art. 5(1)-(2), (4): the final day is always a working day under Regulation 1182/71,
    Art. 3(4). The holiday calendar belongs to the State where the action is due. -/
theorem lastDay_working (hol : List Date) (start : Date) (extra : Nat) (ps : List Pause) :
    isWorkingDay hol (lastDay hol start extra ps) = true := by
  unfold lastDay secondWorkingDay
  dsimp only
  rw [Nat.max_def]
  split <;> exact nextWorkingDay_isWorking _ _

/-- Art. 2(1), Art. 5(3) and Art. 6(7): for successive decisions use the last required
    decision, positive or negative. Under the specific legislative derogation the relevant
    date is introduction to parliament, even where adoption follows much later. -/
inductive Completion where
  | decision (adopted : Date)
  | specificLegislation (introduced adopted : Date)

/-- Art. 5(3): the national legislative adoption procedure may outlast the deadline. -/
def Completion.milestone : Completion → Date
  | .decision adopted => adopted
  | .specificLegislation introduced _ => introduced

/-- Arts. 5 and 6: distinguish invalid facts, immature notice, irregular grants and delay.
    The Art. 5(5) defence concerns responsibility only. It never changes the deadline. -/
inductive Timing where
  | outside | defective | rejectionDue (day : Nat) | irregularGrants
  | timely (day : Nat) | late (day : Nat) (promoterDefence : Bool)
  deriving DecidableEq, Repr

/-- Art. 5(1)-(5) and Art. 6(7): evaluate a completed file. The complete file date checks
    chronology only. For legislation assume completion by introduction and apply authorised
    extensions to the preparatory period. Absence of the promoter defence does not alone
    establish State liability. -/
def assess (hol : List Date) (p : Project) (n : Notice) (completeFile : Date)
    (grants : List Extension) (pauses : List Pause) (finish : Completion)
    (delayDueToPromoter : Bool) : Timing :=
  match intake hol p n with
  | .outside => .outside
  | .defective => .defective
  | .rejectBy d => .rejectionDue d
  | .running start =>
    let adopted := match finish with
      | .decision d | .specificLegislation _ d => d
    if completeFile < start || finish.milestone < completeFile || adopted < finish.milestone then
      .defective
    else match extensionDays grants with
      | none => .irregularGrants
      | some extra =>
        let last := lastDay hol start extra pauses
        if finish.milestone.toDays ≤ last then .timely last
        else .late last delayDueToPromoter

/-- Art. 5(1), (3)-(4) and Art. 6(7): for a regular file, completing the application later
    cannot buy time. Both completions must be chronologically possible for this procedure. -/
theorem completion_does_not_restart (hol : List Date) (p : Project) (n : Notice)
    (grants : List Extension) (ps : List Pause) (finish : Completion) (fault : Bool)
    (start a b : Date) (hr : intake hol p n = .running start)
    (ha : ¬a < start) (hb : ¬b < start)
    (hfa : ¬finish.milestone < a) (hfb : ¬finish.milestone < b) :
    assess hol p n a grants ps finish fault = assess hol p n b grants ps finish fault := by
  simp [assess, hr, ha, hb, hfa, hfb]

/-! ## Coordination and procurement -/

/-- Art. 7(1)-(4): cooperation aims at coordinated timetables and a joint schedule.
    Paragraph 2 confers an option. Informing the coordinators and enabling their contacts
    are distinct from reporting recovery measures on request. -/
structure Coordination where
  cooperateOnSchedule : Bool
  mayFormJointAuthority : Bool
  informCoordinators : Bool
  facilitateContacts : Bool
  explainRecoveryMeasures : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1)-(4), recital 15. We read the unqualified information limb in paragraph 3 and
    the delay limb in paragraph 4 as applying to any covered file with a relevant coordinator.
    For a pending file use the actual deadline, including valid extensions, to determine delay.
    Art. 5(5) does not remove the duty to respond to a request. -/
def coordination (p : Project) (start : Date) (overdue requested : Bool) : Coordination :=
  let covered := basis p start != .excluded
  ⟨covered && p.multiState, covered && p.crossBorder, covered, covered && p.multiState,
    covered && overdue && requested⟩

/-- Art. 2(4) and Art. 7(1)-(2): a project eligible for a joint authority also requires
    cooperation on scheduling, even if the option is not exercised. -/
theorem joint_implies_cooperation (p : Project) (start : Date) (late asked : Bool)
    (h : (coordination p start late asked).mayFormJointAuthority = true) :
    (coordination p start late asked).cooperateOnSchedule = true := by
  simp [coordination, Project.crossBorder] at h ⊢
  exact ⟨h.1, h.2.1⟩

/-- Art. 9(2): commencement can substitute for dispatch only if no call is foreseen. -/
inductive ProcurementStart where
  | callSent (sent : Date)
  | callNotYetSent
  | noCallForeseen (commenced : Date)

/-- Art. 9(2): a strict cut-off, unlike Art. 9(1). -/
def ProcurementStart.afterCutoff : ProcurementStart → Bool
  | .callSent d | .noCallForeseen d => transposition < d
  | .callNotYetSent => false

/-- Art. 8(1), recital 18: the joint entity and the laws, if any, specified in an agreement
    between the participating States. An agreement purporting to choose several laws is
    distinguished from no agreement. Art. 9(3) tests continued application of the old law. -/
structure JointEntity where
  formed : Date
  stillUnderLawOf9August2021 : Bool
  registeredOffice : MemberState
  agreement : Option (List MemberState)

/-- Art. 9(3): both the early establishment and continuing-law tests must hold. -/
def JointEntity.grandfathered (e : JointEntity) : Bool :=
  e.formed < inForce && e.stillUnderLawOf9August2021

/-- Art. 8(1)-(2): the States may direct a subsidiary to use the parent's applicable law.
    Where the parent is grandfathered, that law must be supplied from its continuing regime. -/
inductive Purchaser where
  | joint (entity : JointEntity)
  | subsidiary (mandatoryParentLaw : Option MemberState)
  | other

/-- Art. 8: distinguish inapplicability from a duty to select one law with no fixed choice. -/
inductive LawRule where
  | outside | anySingle | required (state : MemberState) | invalidAgreement
  deriving DecidableEq, Repr

/-- Art. 8(1) and Art. 9(3): in the absence of an agreement, apply the registered-office
    limb only (Directive 2014/24/EU, Art. 39(5)(a), or 2014/25/EU, Art. 57(5)(a)).
    An agreement can displace the default but must identify one Member State's law. -/
def jointRule (e : JointEntity) : LawRule :=
  if e.grandfathered then .outside
  else match e.agreement with
    | none => .required e.registeredOffice
    | some laws =>
      match laws.eraseDups with
      | [s] => .required s
      | _ => .invalidAgreement

/-- Art. 1(1), final sentence, and Arts. 8-9: apply the project, contract and entity tests
    cumulatively. We read Art. 9(3) narrowly as exempting the joint entity itself. The
    subsidiary is a separate purchaser under Art. 8(2). -/
def procurement (p : Project) (start : Date) (contract : ProcurementStart)
    (buyer : Purchaser) : LawRule :=
  if basis p start == .excluded || !p.crossBorder || !contract.afterCutoff then .outside
  else match buyer with
    | .joint e => jointRule e
    | .subsidiary none => .anySingle
    | .subsidiary (some s) => .required s
    | .other => .outside

/-- Art. 8(1)-(2): check the laws actually applied. No finding for a procurement outside
    Art. 8. Repeated references to the same legal order count once. -/
def LawRule.complies (laws : List MemberState) : LawRule → Option Bool
  | .outside => none
  | .invalidAgreement => some false
  | .anySingle => some (laws.eraseDups.length == 1)
  | .required s => some (laws.eraseDups == [s])

/-- Art. 8(1)-(2): a positive finding, including one based on an agreement or a subsidiary
    mandate, always entails exactly one distinct national legal order. -/
theorem one_law (laws : List MemberState) (rule : LawRule)
    (h : LawRule.complies laws rule = some true) : laws.eraseDups.length = 1 := by
  cases rule <;> simp [LawRule.complies] at h
  · exact h
  · rw [h]
    rfl

/-- Art. 9(1): a recent contract cannot reactivate a project whose procedure began too soon. -/
theorem old_project_no_procurement (p : Project) (start : Date) (contract : ProcurementStart)
    (buyer : Purchaser) (h : start < transposition) :
    procurement p start contract buyer = .outside := by
  simp [procurement, earlier_excluded p start h]

/-- Art. 9(2): dispatch on the transposition date cannot suffice under either law choice. -/
theorem cutoff_call_excluded (p : Project) (start : Date) (buyer : Purchaser) :
    procurement p start (.callSent transposition) buyer = .outside := by
  have h : ¬transposition < transposition := Nat.lt_irrefl _
  simp [procurement, ProcurementStart.afterCutoff, h]

/-- Art. 9(3): continued application of the historic regime precludes the Art. 8(1)
    registered-office default even for a newly dispatched call. -/
theorem preserved_regime (p : Project) (start : Date) (contract : ProcurementStart)
    (e : JointEntity) (h : e.grandfathered = true) :
    procurement p start contract (.joint e) = .outside := by
  simp [procurement, jointRule, h]

/-! ## Reporting and final provisions -/

/-- Art. 10(2): first national submission by 10 August 2026, then every two years.
    Index zero is the first return. These are fixed calendar dates. -/
def nationalReturnDue (index : Nat) : Date := ⟨2026 + 2 * index, 8, 10⟩

/-- Art. 10(2): the four reporting elements. An average is an exact ratio in days. An
    empty reporting population has no defined mean. -/
structure ReturnData where
  procedures : Nat
  averageDays : Option (Nat × Nat)
  overruns : Nat
  jointAuthorityEstablished : Bool
  deriving DecidableEq, Repr

/-- Art. 10(2): assume the reporting cohort and the method for measuring duration are
    supplied by the State. Each covered observation records days and whether the applicable
    limit was exceeded, including any overrun excused under Art. 5(5). -/
def nationalReturn (observations : List (Nat × Bool)) (jointEstablished : Bool) : ReturnData :=
  ⟨observations.length,
    if observations.isEmpty then none else some ((observations.map Prod.fst).sum, observations.length),
    (observations.filter Prod.snd).length, jointEstablished⟩

/-- Art. 10(2): reported overruns cannot exceed the number of procedures. -/
theorem overruns_bounded (xs : List (Nat × Bool)) (joint : Bool) :
    (nationalReturn xs joint).overruns ≤ (nationalReturn xs joint).procedures := by
  exact List.length_filter_le _ _

/-- Art. 10(1)-(2): the first Commission report on implementation and results goes to both
    institutions. Subsequent intervals must be regular, with no numerical period specified. -/
def reportingComplies (first : Date) (toParliament toCouncil implementationAndResults
    usesNationalReturns regularFollowUp : Bool) : Bool :=
  first ≤ (⟨2027, 2, 10⟩ : Date) && toParliament && toCouncil && implementationAndResults &&
    usesNationalReturns && regularFollowUp

/-- Art. 11(1)-(2) and Art. 12, second paragraph: obligations of each Member State.
    The reference may be in the measures or accompany their official publication. -/
def transpositionComplies (effective : Date) (immediatelyInformed referenceInMeasures
    referenceAtPublication mainTextsCommunicated : Bool) : Bool :=
  effective ≤ transposition && immediatelyInformed &&
    (referenceInMeasures || referenceAtPublication) && mainTextsCommunicated

/-! ## Definitions and competences completed (Arts. 2 and 4) -/

/-- Art. 2(1): who takes a decision that may form part of the authorising decision. -/
inductive Decider where
  | nationalAuthority
  | administrativeAppealAuthority
  | judicialAppealAuthority
  deriving DecidableEq, Repr

/-- Art. 2(1): an authorising decision is one decision or a set of decisions, simultaneous or
    successive, possibly administrative, taken by authorities of a Member State (not appeal
    authorities), that determines whether the promoter may implement the project in the area
    concerned. -/
structure DecisionSet where
  deciders : List Decider
  determinesEntitlementToImplement : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1). -/
def DecisionSet.isAuthorisingDecision (d : DecisionSet) : Bool :=
  !d.deciders.isEmpty && d.deciders.all (· == .nationalAuthority) &&
    d.determinesEntitlementToImplement

/-- Art. 2(1): a decision of an appeal authority is not part of the authorising decision, which
    is without prejudice to it. -/
theorem appeal_not_authorising (d : DecisionSet) (h : Decider.judicialAppealAuthority ∈ d.deciders) :
    d.isAuthorisingDecision = false := by
  simp only [DecisionSet.isAuthorisingDecision, Bool.and_eq_false_iff]
  left; right
  simp only [List.all_eq_false]
  exact ⟨_, h, by decide⟩

/-- Art. 2(5): the project promoter is the applicant for authorisation or the public authority
    initiating the project. -/
def isPromoter (applicant initiatingPublicAuthority : Bool) : Bool :=
  applicant || initiatingPublicAuthority

/-- Art. 4(7), second subparagraph: after a rejected notification (Art. 6(1)) the designated
    authority may, without being obliged to, advise on the missing information or documents.
    Art. 4(8): paragraph 7 leaves the other authorities' competences intact and the promoter may
    still contact them directly for specific permits, decisions or opinions. -/
structure ContactRights where
  mayAdviseAfterRejection : Bool
  otherAuthoritiesKeepCompetence : Bool
  promoterMayContactIssuersDirectly : Bool
  deriving DecidableEq, Repr

/-- Art. 4(7) second subparagraph and Art. 4(8): the position under the Directive. -/
def contactRights : ContactRights := ⟨true, true, true⟩

/-- Art. 4(8): the one-stop contact of Art. 4(7)(a) is not exclusive. -/
theorem contact_not_exclusive : contactRights.promoterMayContactIssuersDirectly = true := rfl

end EuLaw.Transport.TENTPermits
