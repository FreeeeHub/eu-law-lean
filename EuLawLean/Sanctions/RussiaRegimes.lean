import EuLawLean.Sanctions.AssetFreeze

/-!
# The other Russia and Ukraine regimes: a shared skeleton

This module models eight acts of chapter 18 (common foreign and security policy) that sit beside
Regulation (EU) No 269/2014 (`EuLawLean/Sanctions/AssetFreeze.lean`, reused here):

| Act | ELI | Consolidated version used |
|---|---|---|
| Council Regulation (EU) No 208/2014 (misappropriation of Ukrainian State funds) | <https://eur-lex.europa.eu/eli/reg/2014/208/oj> | 02014R0208-20260303 (after Implementing Regulation (EU) 2026/489) |
| Council Regulation (EU) No 692/2014 (Crimea and Sevastopol) | <https://eur-lex.europa.eu/eli/reg/2014/692/oj> | 02014R0692-20250225 (after Regulation (EU) 2025/401) |
| Council Regulation (EU) 2022/263 (non-government controlled areas of Donetsk, Kherson, Luhansk and Zaporizhzhia) | <https://eur-lex.europa.eu/eli/reg/2022/263/oj> | 02022R0263-20250225 (after Regulation (EU) 2025/398) |
| Council Regulation (EU) 2024/1485 (situation in Russia, human rights) | <https://eur-lex.europa.eu/eli/reg/2024/1485/oj> | 02024R1485-20260928 (after Implementing Regulation (EU) 2026/2193) |
| Council Regulation (EU) 2024/2642 (Russia's destabilising activities) | <https://eur-lex.europa.eu/eli/reg/2024/2642/oj> | 02024R2642-20261116 (after Implementing Regulation (EU) 2026/2558) |
| Council Implementing Regulation (EU) 2025/968 (implementing 2024/2642) | <https://eur-lex.europa.eu/eli/reg_impl/2025/968/oj> | not consolidated (amending act) |
| Council Implementing Regulation (EU) 2025/1894 (implementing 269/2014) | <https://eur-lex.europa.eu/eli/reg_impl/2025/1894/oj> | not consolidated (amending act) |
| Council Regulation (EU) 2025/2600 (Art. 122(1) TFEU emergency measures, Central Bank of Russia assets) | <https://eur-lex.europa.eu/eli/reg/2025/2600/oj> | not amended |

All texts were retrieved from CELLAR on 11 December 2026. CELLAR lists no amending act adopted
after the consolidated versions above, except for the CFSP renewals below.

## Duration (the CFSP decisions, retrieved from CELLAR on 11 December 2026)

* Decision 2014/119/CFSP Art. 5 (as amended by Decision (CFSP) 2026/490): until 6 March 2027.
* Decision 2014/386/CFSP Art. 5 (as amended by Decision (CFSP) 2026/1360): until 23 June 2027.
* Decision (CFSP) 2022/266 (as amended by Decision (CFSP) 2026/438): until 24 February 2027.
* Decision (CFSP) 2024/1484 Art. 11 (as last amended): until 28 May 2027.
* Decision (CFSP) 2024/2643 Art. 10: until 9 October 2027, by Art. 1(1) of Decision (CFSP)
  2026/2258 of 8 October 2026. Correction: the consolidated text 02024D2643-20261116 still
  displays "9 October 2026" in Art. 10 although it lists Decision 2026/2258 as M15; the amending
  act is followed here.
* Regulation 2025/2600 has no end date: it is based on Art. 122(1) TFEU (qualified majority), not
  on Art. 215 TFEU, and its measures cease only on the conditions of Art. 6.

## Pending

* Case T-150/26, Central Bank of Russia v Council (action for annulment of Regulation 2025/2600,
  lodged 27 February 2026), pending; not modelled.

## Scope of the model

* Asset-freeze regimes (208/2014, 2024/1485 Arts. 6 to 18, 2024/2642 Arts. 2 to 14): one
  `FreezeRegime` record per act says which derogations and exemptions exist, the time limits to
  inform the other Member States, the silence rule and the reporting duty of listed persons. The
  conditions of derogations common with Regulation 269/2014 reuse its definitions
  (`Reg269.decisionQualifies`, `Reg269.deemedGranted`), and `priorDecision_matches_reg269`
  proves that the Art. 5-type derogation is the same rule.
* Regulation 2024/1485 Arts. 2 to 5: export bans on equipment for internal repression (Annex I),
  authorisation regime for monitoring equipment (Annex II), catch-all clause.
* Regulation 2024/2642 Arts. 1a to 1c: tangible assets (Annex III), transactions with listed
  third-country institutions (Annex IV), broadcasting (Annex V); Art. 11 no-claims with the
  "more than 50 %" test.
* Territorial regimes (692/2014 and 2022/263): one `TerritorialRegime` record with the import,
  investment, banknote, Annex II goods, services, software, tourism (and, for Crimea, cruise)
  prohibitions, their exceptions and derogations, the humanitarian exemption of Regulation
  2022/263 (Arts. 4a, 5a), the no-claims clause, damages and forum rules (692/2014 Arts. 2 to
  2e and 6 to 6b; 2022/263 Arts. 2 to 7 and 10 to 10b).
* Regulation 2025/2600: transfer prohibition, reporting calendar, safeguards, review, cessation.
* Implementing Regulations 2025/968 and 2025/1894: what they change in the lists (`ListAmendment`).

Common to all: circumvention (`Reg269.circumvents`, with dolus eventualis as read by the Court
in C-72/11 Afrasiabi, EU:C:2011:874, paras. 66 to 68, also for 208/2014 Art. 9 and 2024/1485
Art. 13(1), whose text lacks the explicit clause), liability (`Reg269.liableForFreezing`,
`Reg269.liableForAction`), jurisdiction (`Reg269.applies`: 208/2014 Art. 17, 692/2014 Art. 10,
2022/263 Art. 15, 2024/1485 Art. 23, 2024/2642 Art. 19 have the same five connecting factors),
review of the lists at least every 12 months (208/2014 Art. 14(4), 2024/1485 Art. 17(4),
2024/2642 Art. 13(4)).

Not modelled: the names in the annexes (Annex I to 208/2014: three persons; Annex IV to
2024/1485 and Annex I to 2024/2642: lists of persons; Annexes III to V to 2024/2642 are empty in
the consolidated text of 16 November 2026), the contents of the goods annexes, information
exchange and data protection articles, penalties (national law, Directive (EU) 2024/1226).

Assumptions are stated in the docstrings; whether a person meets a listing criterion, the
purposes of derogations (`purposeShown`) and good faith are inputs.
-/

namespace EuLaw.Sanctions.RussiaRegimes

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Part 1: asset-freeze regimes -/

/-- Grounds for releasing frozen funds or making funds available, across the three regimes. -/
inductive FreezeGround where
  /-- 208/2014 Art. 4(1)(a); 2024/1485 Art. 7(1)(a); 2024/2642 Art. 3(1)(a). -/
  | basicNeeds
  /-- Point (b) of the same articles: reasonable legal fees. -/
  | legalFees
  /-- Point (c): routine holding or maintenance fees. -/
  | holdingFees
  /-- Point (d): extraordinary expenses, notified at least two weeks before authorisation. -/
  | extraordinaryExpenses
  /-- 2024/1485 Art. 7(1)(e); 2024/2642 Art. 3(1)(e): accounts of diplomatic missions or
      international organisations, for official purposes. -/
  | diplomaticAccount
  /-- 2024/1485 Art. 7(1)(f); 2024/2642 Art. 3(1)(f): functioning of Union, Member State or
      partner representations in Russia. -/
  | diplomaticRussia
  /-- 2024/1485 Art. 7(1)(g); 2024/2642 Art. 3(1)(g): electronic communication services. -/
  | telecom
  /-- 2024/1485 Art. 7(1)(h): sale and transfer of proprietary rights in a Union entity owned
      by a listed person, proceeds frozen. -/
  | divestment
  /-- 2024/2642 Art. 4(1): humanitarian assistance by the listed humanitarian actors
      (exemption). -/
  | humanitarianActor
  /-- 2024/1485 Art. 8(1); 2024/2642 Art. 4(3): humanitarian assistance and basic human needs
      (derogation). -/
  | humanitarian
  /-- 208/2014 Art. 5; 2024/1485 Art. 9; 2024/2642 Art. 5: prior decisions. -/
  | priorDecision
  /-- 208/2014 Art. 6; 2024/1485 Art. 10; 2024/2642 Art. 6: prior contracts. -/
  | priorContract
  /-- 208/2014 Art. 7; 2024/1485 Art. 11; 2024/2642 Art. 7: crediting of frozen accounts. -/
  | crediting
  deriving DecidableEq, Repr

/-- Exemptions apply by law; the other grounds need an authorisation. -/
def FreezeGround.isExemption : FreezeGround → Bool
  | .humanitarianActor | .crediting => true
  | _ => false

/-- 2024/2642 Art. 4(1)(a) to (g): the humanitarian actors covered by the exemption. -/
inductive HumanitarianActor where
  | unitedNations
  | internationalOrganisation
  | unObserver
  | unPlanNgo
  | certifiedOrganisation
  | memberStateAgency
  /-- (g) employees, grantees, subsidiaries or implementing partners acting in that capacity. -/
  | partner
  deriving DecidableEq, Repr

/-- An asset-freeze regime, described by its derogations and duties. -/
structure FreezeRegime where
  /-- The grounds the act provides for. -/
  grounds : FreezeGround → Bool
  /-- Weeks within which the Member State informs the others and the Commission of an
      authorisation on this ground; `none` when the act sets no time limit. -/
  informWeeks : FreezeGround → Option Nat
  /-- First day after which a divestment (2024/1485 Art. 7(1)(h)) is late in any case. -/
  divestmentFloor : Option Date := none
  /-- Weeks within which a listed person reports its assets; `none` if no such duty. -/
  listedReportWeeks : Option Nat := none
  /-- Date until which the CFSP decision applies. -/
  applicationEnd : Date
  /-- Review of the list at least every this many months. -/
  reviewMonths : Nat := 12

/-- Regulation 208/2014 (Decision 2014/119/CFSP). Arts. 4(2), 5(2), 6(2): the Member State
    informs the others "of any authorisation", with no time limit. No humanitarian derogation,
    no reporting duty of listed persons. -/
def reg208 : FreezeRegime where
  grounds
    | .basicNeeds | .legalFees | .holdingFees | .extraordinaryExpenses
    | .priorDecision | .priorContract | .crediting => true
    | _ => false
  informWeeks _ := none
  applicationEnd := ⟨2027, 3, 6⟩

/-- Regulation 2024/1485 (Decision (CFSP) 2024/1484). Art. 7(2), 9(2), 10(2): 2 weeks;
    Art. 8(3): 4 weeks. Art. 7(1)(h): by 28 August 2024 or within 6 months of listing. Art. 13(2):
    report within 6 weeks of listing. -/
def reg1485 : FreezeRegime where
  grounds
    | .humanitarianActor => false
    | _ => true
  informWeeks
    | .humanitarian => some 4
    | .crediting => none
    | _ => some 2
  divestmentFloor := some ⟨2024, 8, 28⟩
  listedReportWeeks := some 6
  applicationEnd := ⟨2027, 5, 28⟩

/-- Regulation 2024/2642 (Decision (CFSP) 2024/2643). Art. 3(2), 5(2), 6(2): 2 weeks;
    Art. 4(5): 4 weeks. Art. 9(2): report within 6 weeks of listing. -/
def reg2642 : FreezeRegime where
  grounds
    | .divestment => false
    | _ => true
  informWeeks
    | .humanitarian | .humanitarianActor => some 4
    | .crediting => none
    | _ => some 2
  listedReportWeeks := some 6
  applicationEnd := ⟨2027, 10, 9⟩

/-- A request to release frozen funds, or to make funds available, under a freeze regime. -/
structure FreezeRequest where
  ground : FreezeGround
  listedOn : Date
  authorised : Bool := false
  authorisedOn : Option Date := none
  /-- Point (d): notification to the other Member States and the Commission. -/
  notifiedOn : Option Date := none
  decision : Option Reg269.Decision := none
  benefitsListed : Bool := false
  publicPolicyOk : Bool := true
  limitedToClaims : Bool := true
  contractOn : Option Date := none
  /-- Proceeds of a divestment, or additions to frozen accounts, remain frozen. -/
  proceedsFrozen : Bool := true
  /-- 2024/1485 Art. 7(1)(h): date of the sale and transfer. -/
  transferOn : Option Date := none
  /-- 2024/2642 Art. 4(1): the actor carrying out the humanitarian activity. -/
  actor : Option HumanitarianActor := none
  /-- 2024/2642 Art. 4(2): the listed person is identified with an asterisk. -/
  asterisk : Bool := false
  purposeShown : Bool := true

/-- 2024/1485 Art. 7(1)(h): last day for the sale and transfer: 28 August 2024 or 6 months
    after listing (Regulation 1182/71), whichever is latest. Without a floor, no divestment. -/
def divestmentDeadline (R : FreezeRegime) (hol : List Date) (listedOn : Date) : Nat :=
  match R.divestmentFloor with
  | some f => max f.toDays (periodEnd hol listedOn (.months 6))
  | none => 0

/-- The substantive conditions of the ground, other than the authorisation. -/
def freezeConditions (R : FreezeRegime) (hol : List Date) (r : FreezeRequest) : Bool :=
  match r.ground with
  | .extraordinaryExpenses =>
      r.purposeShown && (match r.notifiedOn, r.authorisedOn with
        | some n, some a => decide (n.toDays + 14 ≤ a.toDays)
        | _, _ => false)
  | .priorDecision =>
      Reg269.decisionQualifies r.listedOn r.decision && r.limitedToClaims && !r.benefitsListed
        && r.publicPolicyOk
  | .priorContract =>
      (match r.contractOn with | some c => decide (c < r.listedOn) | none => false)
        && !r.benefitsListed
  | .crediting => r.proceedsFrozen
  | .divestment =>
      r.purposeShown && r.proceedsFrozen && (match r.transferOn with
        | some t => decide (t.toDays ≤ divestmentDeadline R hol r.listedOn)
        | none => false)
  | .humanitarianActor => r.purposeShown && r.actor.isSome && !r.asterisk
  | _ => r.purposeShown

/-- The release or making available is lawful under the regime. -/
def freezePermitted (R : FreezeRegime) (hol : List Date) (r : FreezeRequest) : Bool :=
  R.grounds r.ground && freezeConditions R hol r && (r.ground.isExemption || r.authorised)

/-- A ground the act does not provide for never permits anything. -/
theorem permitted_requires_ground (R : FreezeRegime) (hol : List Date) (r : FreezeRequest)
    (h : freezePermitted R hol r = true) : R.grounds r.ground = true := by
  simp only [freezePermitted, Bool.and_eq_true] at h; exact h.1.1

/-- Derogations need an authorisation in every regime. -/
theorem freeze_derogation_requires_authorisation (R : FreezeRegime) (hol : List Date)
    (r : FreezeRequest) (hg : r.ground.isExemption = false)
    (h : freezePermitted R hol r = true) : r.authorised = true := by
  simp [freezePermitted, hg] at h; exact h.2

/-- 208/2014 has no humanitarian derogation or exemption (unlike 269/2014 Art. 2a and
    2024/2642 Art. 4). -/
theorem reg208_no_humanitarian (hol : List Date) (r : FreezeRequest)
    (h : r.ground = .humanitarian ∨ r.ground = .humanitarianActor) :
    freezePermitted reg208 hol r = false := by
  rcases h with h | h <;> simp [freezePermitted, reg208, h]

/-- 2024/1485 has no Art. 1a-style humanitarian exemption: the humanitarian route always
    needs an authorisation (Art. 8), possibly deemed granted (Art. 8(2)). -/
theorem reg1485_humanitarian_needs_authorisation (hol : List Date) (r : FreezeRequest)
    (hg : r.ground = .humanitarian ∨ r.ground = .humanitarianActor)
    (h : freezePermitted reg1485 hol r = true) : r.authorised = true := by
  rcases hg with hg | hg <;> simp [freezePermitted, reg1485, FreezeGround.isExemption, hg] at h ⊢
  exact h.2

/-- 2024/2642 Art. 4(1): the humanitarian exemption applies without authorisation. -/
theorem reg2642_humanitarian_exemption (hol : List Date) (r : FreezeRequest)
    (hg : r.ground = .humanitarianActor) (hp : r.purposeShown = true) {a : HumanitarianActor}
    (ha : r.actor = some a) (hs : r.asterisk = false) :
    freezePermitted reg2642 hol r = true := by
  simp [freezePermitted, freezeConditions, reg2642, FreezeGround.isExemption, hg, hp, ha, hs]

/-- 2024/2642 Art. 4(2): the exemption does not cover persons marked with an asterisk, even
    with an authorisation under that ground (they remain eligible under Art. 4(3)). -/
theorem reg2642_asterisk_excluded (hol : List Date) (r : FreezeRequest)
    (hg : r.ground = .humanitarianActor) (hs : r.asterisk = true) :
    freezePermitted reg2642 hol r = false := by
  simp [freezePermitted, freezeConditions, hg, hs]

/-- Only 2024/1485 has the divestment derogation. -/
theorem divestment_only_1485 (hol : List Date) (r : FreezeRequest) (hg : r.ground = .divestment) :
    freezePermitted reg208 hol r = false ∧ freezePermitted reg2642 hol r = false := by
  simp [freezePermitted, reg208, reg2642, hg]

/-- 2024/1485 Art. 7(1)(h): the deadline is never before 28 August 2024. -/
theorem divestment_deadline_floor (hol : List Date) (listedOn : Date) :
    (⟨2024, 8, 28⟩ : Date).toDays ≤ divestmentDeadline reg1485 hol listedOn := by
  simp only [divestmentDeadline, reg1485]; omega

/-- 2024/1485 Art. 7(1)(h): the deadline is never earlier than six calendar months after
    listing. -/
theorem divestment_deadline_six_months (hol : List Date) (listedOn : Date) :
    (Period.lastDay listedOn (.months 6)) ≤ divestmentDeadline reg1485 hol listedOn := by
  have := lastDay_le_periodEnd hol listedOn (.months 6)
  simp only [divestmentDeadline, reg1485]; omega

/-- 2024/1485 Art. 7(1)(h): a divestment whose proceeds are not frozen is never authorised. -/
theorem divestment_proceeds_frozen (hol : List Date) (r : FreezeRequest)
    (hg : r.ground = .divestment) (hp : r.proceedsFrozen = false) :
    freezePermitted reg1485 hol r = false := by
  simp [freezePermitted, freezeConditions, hg, hp]

/-- The prior-decision derogation of the three regimes is the rule of 269/2014 Art. 5. -/
theorem priorDecision_matches_reg269 (R : FreezeRegime) (hol : List Date) (r : FreezeRequest)
    (hg : r.ground = .priorDecision) :
    freezeConditions R hol r = Reg269.conditions
      { ground := .priorDecision, listedOn := r.listedOn, decision := r.decision,
        limitedToClaims := r.limitedToClaims, benefitsListed := r.benefitsListed,
        publicPolicyOk := r.publicPolicyOk } := by
  simp [freezeConditions, Reg269.conditions, hg]

/-- An arbitral award rendered on or after listing cannot be relied on in any regime. -/
theorem late_award_excluded (R : FreezeRegime) (hol : List Date) (r : FreezeRequest)
    (hg : r.ground = .priorDecision) {d : Date} (hd : r.decision = some ⟨.arbitral, d⟩)
    (hlate : r.listedOn ≤ d) : freezePermitted R hol r = false := by
  have : ¬ d < r.listedOn := by
    show ¬ d.toDays < r.listedOn.toDays
    have : r.listedOn.toDays ≤ d.toDays := hlate; omega
  simp [freezePermitted, freezeConditions, hg, hd, Reg269.decisionQualifies, this]

/-- Day number by which the other Member States and the Commission are informed of an
    authorisation granted on `authorisedOn` (Regulation 1182/71), if the act sets a limit. -/
def informDeadline (R : FreezeRegime) (hol : List Date) (g : FreezeGround)
    (authorisedOn : Date) : Option Nat :=
  (R.informWeeks g).map fun w => periodEnd hol authorisedOn (.weeks w)

/-- 2024/1485 Art. 8(2) and 2024/2642 Art. 4(4): humanitarian authorisation deemed granted
    after 5 working days of silence (the rule of 269/2014 Art. 2a(3)). Assumption: 2024/2642
    Art. 4(4) refers to "a request for authorisation under paragraph 1", read as paragraph 3
    since paragraph 1 is an exemption that needs no request. -/
def humanitarianDeemedGranted (hol : List Date) (receipt : Date) (reaction : Option Date) : Bool :=
  Reg269.deemedGranted hol receipt reaction

/-- 2024/1485 Art. 13(2)(a); 2024/2642 Art. 9(2)(a): last day for the listed person's report
    (6 weeks after listing, Regulation 1182/71). -/
def listedReportDeadline (R : FreezeRegime) (hol : List Date) (listedOn : Date) : Option Nat :=
  R.listedReportWeeks.map fun w => periodEnd hol listedOn (.weeks w)

/-- 2024/1485 Art. 13(3); 2024/2642 Art. 9(3): a listed person that has not reported in time
    participates in circumvention. -/
def failureToReport (R : FreezeRegime) (hol : List Date) (listedOn : Date)
    (reportedOn : Option Date) (today : Date) : Bool :=
  match listedReportDeadline R hol listedOn with
  | none => false
  | some dl => match reportedOn with
    | some r => decide (dl < r.toDays)
    | none => decide (dl < today.toDays)

/-- 208/2014 imposes no reporting duty on listed persons, so no failure to report. -/
theorem reg208_no_report_duty (hol : List Date) (l : Date) (r : Option Date) (t : Date) :
    failureToReport reg208 hol l r t = false := rfl

/-- 2024/1485 Art. 13(2): the report is never due before 6 weeks after listing. -/
theorem reg1485_report_after_six_weeks (hol : List Date) (l : Date) :
    ∃ dl, listedReportDeadline reg1485 hol l = some dl ∧ l.toDays + 42 ≤ dl := by
  refine ⟨_, rfl, ?_⟩
  have := lastDay_le_periodEnd hol l (.weeks 6)
  simp only [Period.lastDay] at this; omega

/-- Funds of an entity owned or controlled by listed persons (the freeze of 208/2014 Art. 2(1),
    2024/1485 Art. 6(1) and 2024/2642 Art. 2(1)). None of the three acts defines
    owning or controlling; assumption: the Council's Best Practices and the Commission's
    guidance apply the same tests as 269/2014 Art. 1(i), (j), so `Ownership.frozen` is reused. -/
def entityFrozen (N : Ownership.Network) (e : Nat) : Bool := Ownership.frozen N e

/-- The next review of the list is due at most `reviewMonths` after the last one. -/
def nextReviewDue (R : FreezeRegime) (last : Date) : Date := last.addMonths R.reviewMonths

/-! ### 2024/2642 Art. 11: no claims -/

/-- A claimant under 2024/2642 Art. 11(1). -/
structure Claimant2642 where
  /-- (a) listed in Annex I. -/
  listed : Bool := false
  /-- (b), (d) acting through or on behalf of a person in (a) or (c). -/
  onBehalf : Bool := false
  /-- (c) listed in Annex IV or V. -/
  annexIVorV : Bool := false
  /-- (c) established outside the Union. -/
  outsideUnion : Bool := false
  /-- (c) share of its proprietary rights owned, directly or indirectly, by Annex IV or V
      persons, in basis points. -/
  ownedShareBp : Nat := 0

/-- 2024/2642 Art. 11(1): the claim shall not be satisfied. Point (c) requires "more than
    50 %", a strict threshold. -/
def claimBarred2642 (c : Claimant2642) : Bool :=
  c.listed || c.onBehalf || c.annexIVorV || (c.outsideUnion && decide (5000 < c.ownedShareBp))

/-- Counterexample: an entity outside the Union owned exactly 50 % by an Annex IV person is not
    barred by Art. 11(1)(c), although a 50 % holding is "owning" under 269/2014 Art. 1(i). -/
theorem exactly_half_not_barred :
    claimBarred2642 { outsideUnion := true, ownedShareBp := 5000 } = false ∧
    Ownership.ownershipThreshold ≤ 5000 := by decide

/-- Art. 11(2) (and the same paragraph in every regime: 208/2014 Art. 11(2), 2024/1485
    Art. 15(2), 692/2014 Art. 6(2), 2022/263 Art. 10(2), 2025/2600 Art. 4(2)): the claimant bears
    the burden of proving that satisfying the claim is not prohibited; an unproven claim
    fails. -/
def claimEnforceable (barred provedNotBarred : Bool) : Bool := provedNotBarred && !barred

theorem unproven_claim_fails (barred : Bool) : claimEnforceable barred false = false := rfl

/-! ### 2024/2642 Arts. 1a to 1c: sectoral measures -/

/-- The sectoral prohibitions of 2024/2642. -/
inductive Transaction2642 where
  /-- Art. 1a(1): transactions involving a tangible asset listed in Annex III. -/
  | tangibleAsset
  /-- Art. 1b(1): transactions with a third-country institution or provider listed in
      Annex IV. -/
  | annexIVPerson
  /-- Art. 1c(1): broadcasting content of an Annex V entity. -/
  | broadcast
  /-- Art. 1c(3): advertising in such content. -/
  | advertising
  deriving DecidableEq, Repr

/-- The exceptions of Arts. 1a(3), (4) and 1b(2). -/
inductive Exception2642 where
  /-- Art. 1a(3): maritime or aviation safety. -/
  | safety
  /-- Art. 1a(3); Art. 1b(2)(c): humanitarian purposes. -/
  | humanitarian
  /-- Art. 1a(3): urgent prevention of serious harm to health, safety or the environment, or
      natural disasters. -/
  | emergency
  /-- Art. 1a(4); Art. 1b(2)(b): recognition or enforcement of a Member State judgment or award
      (Art. 1b(2)(b) also access to proceedings). -/
  | judicial
  /-- Art. 1a(4): investigation of infringements or other illicit activity. -/
  | investigation
  /-- Art. 1b(2)(a): pharmaceutical, medical, agricultural and food products. -/
  | foodMedical
  deriving DecidableEq, Repr

/-- A transaction is allowed: an exception applies, or (Art. 1a(5) only) the competent
    authority authorised it as strictly necessary for a purpose consistent with the objectives.
    Art. 1b has no authorisation route; Art. 1c has neither exception nor authorisation. -/
def transaction2642Allowed (t : Transaction2642) (e : Option Exception2642)
    (authorisedStrictlyNecessary : Bool) : Bool :=
  match t with
  | .tangibleAsset =>
      (match e with
       | some .foodMedical | none => false
       | some _ => true) || authorisedStrictlyNecessary
  | .annexIVPerson =>
      (match e with
       | some .foodMedical | some .judicial | some .humanitarian => true
       | _ => false)
  | .broadcast | .advertising => false

/-- Art. 1c: broadcasting and advertising for Annex V entities are never allowed. -/
theorem broadcast_never_allowed (e : Option Exception2642) (a : Bool) :
    transaction2642Allowed .broadcast e a = false ∧ transaction2642Allowed .advertising e a = false :=
  ⟨rfl, rfl⟩

/-- Art. 1b: an authorisation does not help (no derogation in Art. 1b). -/
theorem annexIV_authorisation_irrelevant (e : Option Exception2642) :
    transaction2642Allowed .annexIVPerson e true = transaction2642Allowed .annexIVPerson e false :=
  rfl

/-- Art. 1b(2): investigations are not an exception for Annex IV transactions (only for
    Annex III assets, Art. 1a(4)). -/
theorem investigation_only_tangible :
    transaction2642Allowed .annexIVPerson (some .investigation) false = false ∧
    transaction2642Allowed .tangibleAsset (some .investigation) false = true := ⟨rfl, rfl⟩

/-! ### 2024/1485 Arts. 2 to 5: export bans -/

/-- The item exported to Russia or for use in Russia. -/
inductive ExportItem where
  /-- Art. 2(1): equipment which might be used for internal repression (Annex I). -/
  | annexI
  /-- Art. 3(1): information security and telecommunications equipment, technology or software
      (Annex II); Art. 4(1): related assistance, financing and monitoring services. -/
  | annexII
  /-- Art. 5: an item not listed, with whether it is intended for internal repression. -/
  | unlisted (intendedForRepression : Bool)
  deriving DecidableEq, Repr

/-- Purposes for which an authorisation may be given. -/
inductive ExportPurpose where
  /-- Art. 2(3): solely humanitarian or protective use. -/
  | humanitarianProtective
  /-- Art. 2(3): UN or Union institution-building programmes. -/
  | institutionBuilding
  /-- Art. 2(3): crisis-management operations. -/
  | crisisManagement
  /-- Arts. 2(5)(a), 3(4)(a): diplomatic and consular representations, immune organisations. -/
  | diplomatic
  /-- Arts. 2(5)(b), 3(4)(b): electronic communication services. -/
  | telecom
  deriving DecidableEq, Repr

/-- An export (or related service) under 2024/1485. -/
structure ExportCase where
  item : ExportItem
  /-- Art. 2(2): protective equipment temporarily exported by UN, Union or Member State
      personnel, media, humanitarian or development workers, for personal use. -/
  protectivePersonalUse : Bool := false
  purpose : Option ExportPurpose := none
  authorised : Bool := false
  /-- Arts. 2(4), 3(1): the authorisation was given before the activity. -/
  authorisedBefore : Bool := false
  /-- Art. 3(2): reasonable grounds to determine use for internal repression. -/
  repressionGrounds : Bool := false
  /-- Art. 5(2): the operator had reason to suspect the intended repressive use. -/
  reasonToSuspect : Bool := false

/-- Art. 2(3) to (5) for Annex I equipment: exempted, or authorised (Art. 2(3) only before the
    activity, Art. 2(4); Art. 2(5) sets no such requirement). -/
def annexIAllowed (c : ExportCase) : Bool :=
  c.protectivePersonalUse ||
    (c.authorised && match c.purpose with
      | some .humanitarianProtective | some .institutionBuilding | some .crisisManagement =>
          c.authorisedBefore
      | some .diplomatic | some .telecom => true
      | none => false)

/-- 2024/1485 Arts. 2 to 5: the export is lawful. Assumption: an unlisted item caught by
    Art. 5(1) is treated as Annex I equipment (Art. 2(1) and its exceptions), the stricter of the
    two prohibitions Art. 5(1) refers to. -/
def exportAllowed (c : ExportCase) : Bool :=
  match c.item with
  | .annexI => annexIAllowed c
  | .annexII =>
      c.authorised && c.authorisedBefore &&
        (!c.repressionGrounds || decide (c.purpose = some .diplomatic) || decide (c.purpose = some .telecom))
  | .unlisted intended => !(intended && c.reasonToSuspect) || annexIAllowed c

/-- Art. 3(2): with reasonable grounds of repressive use, only the Art. 3(4) purposes allow
    an authorisation. -/
theorem annexII_repression_blocks (c : ExportCase) (hi : c.item = .annexII)
    (hr : c.repressionGrounds = true) (hp : c.purpose = some .humanitarianProtective) :
    exportAllowed c = false := by
  simp [exportAllowed, hi, hr, hp]

/-- Art. 2(4): an Art. 2(3) authorisation given after the activity does not cover it. -/
theorem annexI_no_retroactive (c : ExportCase) (hi : c.item = .annexI)
    (he : c.protectivePersonalUse = false) (hp : c.purpose = some .crisisManagement)
    (hb : c.authorisedBefore = false) : exportAllowed c = false := by
  simp [exportAllowed, annexIAllowed, hi, he, hp, hb]

/-- Art. 3(1): Annex II items always need a prior authorisation. -/
theorem annexII_needs_authorisation (c : ExportCase) (hi : c.item = .annexII)
    (h : exportAllowed c = true) : c.authorised = true ∧ c.authorisedBefore = true := by
  simp [exportAllowed, hi] at h; exact ⟨h.1.1, h.1.2⟩

/-- Art. 5(2): an operator without reason to suspect is not caught by the catch-all. -/
theorem unlisted_no_suspicion (c : ExportCase) (hi : c.item = .unlisted true)
    (hs : c.reasonToSuspect = false) : exportAllowed c = true := by
  simp [exportAllowed, hi, hs]

/-! ## Part 2: territorial regimes (692/2014 and 2022/263) -/

/-- A territorial regime: Crimea and Sevastopol (692/2014) or the specified territories
    (2022/263 Art. 1(d), as replaced by Regulation 2022/1903: the non-government controlled
    areas of the Donetsk, Kherson, Luhansk and Zaporizhzhia oblasts). -/
structure TerritorialRegime where
  /-- 692/2014 Art. 2a(3); 2022/263 Art. 3(3): contracts concluded before this date. -/
  priorContractCutoff : Date
  /-- 692/2014 Art. 2d(2): cruise port ban (Annex III ports). -/
  cruiseBan : Bool
  /-- 2022/263 Arts. 4a(1), 5a(1): humanitarian exemption, and Arts. 4a(2), 5a(2) derogation. -/
  humanitarianExemption : Bool
  applicationEnd : Date

/-- Regulation 692/2014 (Decision 2014/386/CFSP, until 23 June 2027). -/
def reg692 : TerritorialRegime :=
  { priorContractCutoff := ⟨2014, 12, 20⟩, cruiseBan := true, humanitarianExemption := false,
    applicationEnd := ⟨2027, 6, 23⟩ }

/-- Regulation 2022/263 (Decision (CFSP) 2022/266, until 24 February 2027). -/
def reg263 : TerritorialRegime :=
  { priorContractCutoff := ⟨2022, 2, 23⟩, cruiseBan := false, humanitarianExemption := true,
    applicationEnd := ⟨2027, 2, 24⟩ }

/-- The prohibitions (692/2014 article first, 2022/263 article second). -/
inductive Measure where
  /-- Art. 2(1)(a) / 2(1)(a): import of goods originating in the territory. -/
  | importGoods
  /-- Art. 2(1)(b) / 2(1)(b): financing, insurance of such imports. -/
  | importFinancing
  /-- Art. 2a(1)(a) / 3(1)(a): real estate. -/
  | realEstate
  /-- Art. 2a(1)(b) / 3(1)(b): participation in or control of an entity in the territory. -/
  | entityStake
  /-- Art. 2a(1)(c) / 3(1)(c): loans, credit, financing of such an entity. -/
  | entityFinancing
  /-- Art. 2a(1)(d) / 3(1)(d): joint ventures. -/
  | jointVenture
  /-- Art. 2a(1)(e) / 3(1)(e): related investment services. -/
  | investmentServices
  /-- Art. 2aa(1) / 3a(1): euro and other Member State banknotes. -/
  | banknotes
  /-- Art. 2b(1) / 4(1): Annex II goods and technology (transport, telecommunications,
      energy, oil, gas and minerals). -/
  | annexIIGoods
  /-- Art. 2b(2)(a) / 4(2)(a): related technical assistance and brokering. -/
  | annexIIAssistance
  /-- Art. 2b(2)(b) / 4(2)(b): related financing. -/
  | annexIIFinancing
  /-- Art. 2c(1) / 5(1): accounting, audit, tax, management consulting, public relations. -/
  | consulting
  /-- Art. 2c(2) / 5(2): construction, architecture, engineering, legal advice, IT
      consultancy. -/
  | construction
  /-- Art. 2c(2a) / 5(2a): market research, polling, testing, advertising. -/
  | marketResearch
  /-- Art. 2c(2b) / 5(2b): enterprise management and industrial design software. -/
  | software
  /-- Art. 2c(3)(a) / 5(3)(a): technical assistance relating to infrastructure. -/
  | infraAssistance
  /-- Art. 2c(3)(b) / 5(3)(b): services related to the above. -/
  | relatedServices
  /-- Art. 2c(3)(c) / 5(3)(c): financing related to the above. -/
  | relatedFinancing
  /-- Art. 2c(3)(d) / 5(3)(d): intellectual property in the software. -/
  | softwareIP
  /-- Art. 2d(1) / 6: services directly related to tourism. -/
  | tourism
  /-- Art. 2d(2) (692/2014 only): cruise ships calling at Annex III ports. -/
  | cruisePort
  deriving DecidableEq, Repr

/-- The investment prohibitions (Art. 2a(1) / 3(1)). -/
def Measure.isInvestment : Measure → Bool
  | .realEstate | .entityStake | .entityFinancing | .jointVenture | .investmentServices => true
  | _ => false

/-- The Annex II prohibitions (Art. 2b / 4). -/
def Measure.isAnnexII : Measure → Bool
  | .annexIIGoods | .annexIIAssistance | .annexIIFinancing => true
  | _ => false

/-- The services prohibitions (Art. 2c(1) to (3) / 5(1) to (3)). -/
def Measure.isService : Measure → Bool
  | .consulting | .construction | .marketResearch | .software | .infraAssistance
  | .relatedServices | .relatedFinancing | .softwareIP => true
  | _ => false

/-- Banknote exceptions (Art. 2aa(2) / 3a(2)). -/
inductive BanknotePurpose where
  /-- (a) personal use of travellers and their immediate family travelling with them. -/
  | travel
  /-- (b) official purposes of immune international organisations in the territory. -/
  | internationalOrganisation
  /-- (c) publicly funded civil society and media activities (Annex V / IV countries). -/
  | civilSocietyFunded
  deriving DecidableEq, Repr

/-- Exceptions to the services prohibitions. -/
inductive ServiceException where
  /-- Art. 2c(4) / 5(4): rights of defence and effective remedy (paragraphs 1 and 2). -/
  | defence
  /-- Art. 2c(5) / 5(5): access to proceedings in a Member State, recognition or enforcement
      (paragraphs 1 and 2). -/
  | judicialAccess
  /-- Art. 2c(6) / 5(6): public health emergencies, urgent prevention, natural disasters
      (paragraphs 2, 2a and 2b, not paragraph 1). -/
  | healthEmergency
  deriving DecidableEq, Repr

/-- Grounds for an authorisation by the competent authority. -/
inductive AuthGround where
  /-- Art. 2c(7) / 5(7): contribution of Ukrainian nationals to open-source projects
      (software, paragraph 2b only). -/
  | openSource
  /-- Art. 2c(8)(a) / 5(8)(a): humanitarian purposes. -/
  | humanitarian
  /-- (b) civil society promoting democracy, human rights, rule of law. -/
  | civilSociety
  /-- (c) immune international organisations. -/
  | internationalOrganisation
  /-- (d) critical energy supply; titanium, aluminium, copper, nickel, palladium, iron ore. -/
  | energyMetals
  /-- (e) critical infrastructure, hardware and software. -/
  | criticalInfrastructure
  /-- (f) civil nuclear. -/
  | nuclear
  /-- (g) electronic communication services. -/
  | telecom
  /-- Art. 2e(1)(a) / 7(1)(a): official purposes of immune international organisations. -/
  | officialPurposes
  /-- Art. 2e(1)(b) / 7(1)(b): hospitals, public health institutions, civilian education. -/
  | healthEducation
  /-- Art. 2e(1)(c) / 7(1)(c): medical appliances and equipment. -/
  | medical
  /-- Art. 2e(2) / 7(2): maintenance ensuring the safety of existing infrastructure. -/
  | maintenance
  /-- Art. 2e(3) / 7(3): urgent prevention or mitigation of serious harm. -/
  | urgentPrevention
  /-- 2022/263 Arts. 4a(2), 5a(2): exclusively humanitarian purposes in the territories. -/
  | humanitarianTerritory
  deriving DecidableEq, Repr

/-- The measures each authorisation ground can lift. Assumption: Art. 2e(3) / 7(3) covers "the
    services referred to in Article 2c / 5" in full; Arts. 4a(2) and 5a(2) cover all Annex II
    and Art. 5 measures. -/
def AuthGround.covers (R : TerritorialRegime) : AuthGround → Measure → Bool
  | .openSource, m => decide (m = .software)
  | .humanitarian, m | .civilSociety, m | .internationalOrganisation, m | .energyMetals, m
  | .criticalInfrastructure, m | .nuclear, m | .telecom, m => m.isService
  | .officialPurposes, m | .healthEducation, m | .medical, m => m.isInvestment || m.isAnnexII
  | .maintenance, m => m.isInvestment
  | .urgentPrevention, m => m.isInvestment || m.isAnnexII || m.isService
  | .humanitarianTerritory, m => R.humanitarianExemption && (m.isAnnexII || m.isService)

/-- An activity that may fall under a territorial prohibition. -/
structure Activity where
  measure : Measure
  startOn : Date
  /-- Art. 2(2) / 2(2): goods examined by the Ukrainian authorities, preferential origin
      verified, certificate of origin issued under the Association Agreement. -/
  ukrainianCertificate : Bool := false
  /-- Art. 2a(2) / 3(2): the investment is destined to entities in the territory. -/
  destinedToTerritory : Bool := true
  /-- Art. 2a(3) / 3(3): date of the contract executed. -/
  contractOn : Option Date := none
  /-- Art. 2a(3) / 3(3): date on which the competent authority was informed. -/
  informedOn : Option Date := none
  banknotePurpose : Option BanknotePurpose := none
  serviceException : Option ServiceException := none
  /-- Art. 2d(3): a ship calls at an Annex III port for maritime safety in an emergency. -/
  maritimeEmergency : Bool := false
  /-- 2022/263 Arts. 4a(1), 5a(1): carried out by a public body or publicly funded entity,
      pillar-assessed partner, certified organisation or specialised agency, for exclusively
      humanitarian purposes. -/
  humanitarianActor : Bool := false
  /-- Art. 2e(3) / 7(3), second sentence: date of the notification after an emergency export
      without prior authorisation. -/
  emergencyNotifiedOn : Option Date := none
  authGround : Option AuthGround := none
  authorised : Bool := false

/-- The measure is a prohibition of the regime (the cruise ban exists only for Crimea). -/
def prohibited (R : TerritorialRegime) (m : Measure) : Bool :=
  !decide (m = .cruisePort) || R.cruiseBan

/-- Art. 2a(3) / 3(3): the contract predates the cutoff and the competent authority was
    informed at least five working days before execution. -/
def priorContractOk (R : TerritorialRegime) (hol : List Date) (a : Activity) : Bool :=
  match a.contractOn, a.informedOn with
  | some c, some i => decide (c < R.priorContractCutoff)
      && decide (addWorkingDays hol i.toDays 5 ≤ a.startOn.toDays)
  | _, _ => false

/-- Exceptions that apply by law. -/
def exempt (R : TerritorialRegime) (hol : List Date) (a : Activity) : Bool :=
  let hum := R.humanitarianExemption && a.humanitarianActor
  match a.measure with
  | .importGoods | .importFinancing => a.ukrainianCertificate
  | .realEstate | .entityStake | .entityFinancing | .jointVenture | .investmentServices =>
      !a.destinedToTerritory || priorContractOk R hol a
  | .banknotes => a.banknotePurpose.isSome
  | .annexIIGoods | .annexIIAssistance | .annexIIFinancing => hum
  | .consulting =>
      hum || decide (a.serviceException = some .defence)
        || decide (a.serviceException = some .judicialAccess)
  | .construction => hum || a.serviceException.isSome
  | .marketResearch | .software => hum || decide (a.serviceException = some .healthEmergency)
  | .infraAssistance | .relatedServices | .relatedFinancing | .softwareIP => hum
  | .tourism => R.cruiseBan && a.maritimeEmergency
  | .cruisePort => a.maritimeEmergency

/-- Art. 2e(3) / 7(3), second sentence: in duly justified emergencies an export of Annex II
    goods may proceed without prior authorisation if notified within five working days after.
    Assumption: limited to the sale, supply, transfer or export of Annex II goods. -/
def emergencyWithoutPrior (hol : List Date) (a : Activity) : Bool :=
  decide (a.measure = .annexIIGoods) && decide (a.authGround = some .urgentPrevention) &&
    match a.emergencyNotifiedOn with
    | some n => decide (n.toDays ≤ addWorkingDays hol a.startOn.toDays 5)
    | none => false

/-- The activity is lawful under the territorial regime. -/
def allowed (R : TerritorialRegime) (hol : List Date) (a : Activity) : Bool :=
  !prohibited R a.measure || exempt R hol a || emergencyWithoutPrior hol a ||
    (a.authorised && match a.authGround with
      | some g => g.covers R a.measure
      | none => false)

/-- 2022/263 Art. 6: the tourism prohibition has no exception or derogation. -/
theorem reg263_tourism_absolute (hol : List Date) (a : Activity) (hm : a.measure = .tourism) :
    allowed reg263 hol a = false := by
  cases hg : a.authGround with
  | none => simp [allowed, prohibited, exempt, emergencyWithoutPrior, reg263, hm, hg]
  | some g =>
    cases g <;> simp [allowed, prohibited, exempt, emergencyWithoutPrior, AuthGround.covers,
      Measure.isInvestment, Measure.isAnnexII, Measure.isService, reg263, hm, hg]

/-- Art. 2(1): the import ban yields only to the Ukrainian certificate; no authorisation lifts
    it. -/
theorem import_needs_certificate (R : TerritorialRegime) (hol : List Date) (a : Activity)
    (hm : a.measure = .importGoods) (hc : a.ukrainianCertificate = false) :
    allowed R hol a = false := by
  cases hg : a.authGround with
  | none => simp [allowed, prohibited, exempt, emergencyWithoutPrior, hm, hc, hg]
  | some g =>
    cases g <;> simp [allowed, prohibited, exempt, emergencyWithoutPrior, AuthGround.covers,
      Measure.isInvestment, Measure.isAnnexII, Measure.isService, hm, hc, hg]

/-- Art. 2c(6) / 5(6) does not cover paragraph 1: consulting services are not exempt for a
    health emergency (an authorisation under paragraph 8 is needed). -/
theorem consulting_not_health_exempt (R : TerritorialRegime) (hol : List Date) (a : Activity)
    (hm : a.measure = .consulting) (hh : a.humanitarianActor = false)
    (he : a.serviceException = some .healthEmergency) (hauth : a.authorised = false) :
    allowed R hol a = false := by
  simp [allowed, prohibited, exempt, emergencyWithoutPrior, hm, hh, he, hauth]

/-- Art. 2a(3) / 3(3): a contract concluded on or after the cutoff never benefits. -/
theorem late_contract_no_grandfathering (R : TerritorialRegime) (hol : List Date) (a : Activity)
    {c : Date} (hc : a.contractOn = some c) (hlate : R.priorContractCutoff ≤ c) :
    priorContractOk R hol a = false := by
  have : ¬ c < R.priorContractCutoff := by
    show ¬ c.toDays < R.priorContractCutoff.toDays
    have : R.priorContractCutoff.toDays ≤ c.toDays := hlate; omega
  unfold priorContractOk; rw [hc]; cases a.informedOn <;> simp [this]

/-- Art. 2a(3) / 3(3): informing the authority on the day of execution is too late. -/
theorem same_day_information_too_late (R : TerritorialRegime) (hol : List Date) (a : Activity)
    {c : Date} (hc : a.contractOn = some c) (hi : a.informedOn = some a.startOn) :
    priorContractOk R hol a = false := by
  have := le_addWorkingDays hol a.startOn.toDays 5
  have : ¬ addWorkingDays hol a.startOn.toDays 5 ≤ a.startOn.toDays := by omega
  simp [priorContractOk, hc, hi, this]

/-- Art. 2a(2) / 3(2): investment not destined to the territory is outside the prohibition. -/
theorem legitimate_business (R : TerritorialRegime) (hol : List Date) (a : Activity)
    (hm : a.measure.isInvestment = true) (hd : a.destinedToTerritory = false) :
    allowed R hol a = true := by
  cases h : a.measure <;> simp_all [Measure.isInvestment, allowed, exempt]

/-- 692/2014 Art. 2d(2): a cruise ship call at an Annex III port is lawful only in a
    maritime-safety emergency (Art. 2d(3)); no authorisation ground covers it. Under 2022/263
    there is no cruise ban. -/
theorem cruise_ban_crimea_only (hol : List Date) (a : Activity) (hm : a.measure = .cruisePort) :
    allowed reg263 hol a = true ∧ allowed reg692 hol a = a.maritimeEmergency := by
  constructor
  · simp [allowed, prohibited, reg263, hm]
  · cases hg : a.authGround with
    | none => simp +decide [allowed, prohibited, exempt, emergencyWithoutPrior, reg692, hm, hg]
    | some g =>
      cases g <;> simp +decide [allowed, prohibited, exempt, emergencyWithoutPrior, AuthGround.covers,
        Measure.isInvestment, Measure.isAnnexII, Measure.isService, reg692, hm, hg]

/-- 2022/263 Art. 4a(1): Annex II exports by humanitarian actors need no authorisation; under
    692/2014 they do. -/
theorem humanitarian_exemption_263_only (hol : List Date) (a : Activity)
    (hm : a.measure = .annexIIGoods) (hh : a.humanitarianActor = true) :
    allowed reg263 hol a = true := by
  simp [allowed, exempt, reg263, hm, hh]

/-- 2c(9) / 5(9), 4a(3), 5a(3): authorisations are communicated within two weeks. -/
def territorialInformDeadline (hol : List Date) (authorisedOn : Date) : Nat :=
  periodEnd hol authorisedOn (.weeks 2)

/-- 692/2014 Art. 2d(3): the port call is reported within five working days. -/
def portCallReportDeadline (hol : List Date) (callOn : Date) : Nat :=
  addWorkingDays hol callOn.toDays 5

/-- A claimant under 692/2014 Art. 6(1) and 2022/263 Art. 10(1). -/
structure TerritorialClaimant where
  /-- (a) listed in Annex I to Regulation 269/2014. -/
  listed269 : Bool := false
  /-- (b) found by an arbitral, judicial or administrative decision to have infringed. -/
  foundInfringer : Bool := false
  /-- (c) the claim relates to goods whose import is prohibited. -/
  bannedGoods : Bool := false
  /-- (d) in the territory. -/
  inTerritory : Bool := false
  /-- (e) a Russian person, entity or body. -/
  russian : Bool := false
  /-- (f) acting through or on behalf of one of them. -/
  onBehalf : Bool := false

/-- 692/2014 Art. 6(1); 2022/263 Art. 10(1). -/
def territorialClaimBarred (c : TerritorialClaimant) : Bool :=
  c.listed269 || c.foundInfringer || c.bannedGoods || c.inTerritory || c.russian || c.onBehalf

/-- 692/2014 Art. 6a; 2022/263 Art. 10a: a Union national or company (Art. 10(c), (d) /
    Art. 15(c), (d)) recovers damages caused by third-country claims of barred claimants, if it
    has no effective access to remedies in that jurisdiction. -/
def mayRecoverDamages (unionPerson : Bool) (claimant : TerritorialClaimant)
    (effectiveRemedyAbroad : Bool) : Bool :=
  unionPerson && territorialClaimBarred claimant && !effectiveRemedyAbroad

/-- 692/2014 Art. 6b; 2022/263 Art. 10b: exceptional jurisdiction of a Member State court if no
    court has jurisdiction otherwise and the case has a sufficient connection with it. -/
def forumNecessitatis (otherJurisdiction sufficientConnection : Bool) : Bool :=
  !otherJurisdiction && sufficientConnection

/-- Art. 6a: no damages against a claimant outside the six categories. -/
theorem no_damages_against_unbarred (u e : Bool) :
    mayRecoverDamages u {} e = false := by simp [mayRecoverDamages, territorialClaimBarred]

/-! ## Part 3: Regulation 2025/2600 (Art. 122(1) TFEU) -/

/-- Art. 2(1): a transfer of assets or reserves. -/
structure CbrTransfer where
  /-- Assets or reserves of the Central Bank of Russia, or of a person acting on its behalf or
      at its direction (such as the National Wealth Fund). -/
  cbrAssets : Bool
  /-- Any purported authorisation: the Regulation provides for none. -/
  authorised : Bool := false

/-- Art. 2(1): the transfer is prohibited, with no derogation or exemption. -/
def cbrTransferProhibited (t : CbrTransfer) : Bool := t.cbrAssets

/-- Art. 2(1): no authorisation can lift the prohibition. -/
theorem cbr_no_derogation (t : CbrTransfer) (h : t.cbrAssets = true) :
    cbrTransferProhibited { t with authorised := true } = true := h

/-- Art. 3(1): first report to the Commission by 14 March 2026. -/
def cbrFirstReport : Date := ⟨2026, 3, 14⟩

/-- Art. 3(1): updated every three months. Assumption: the updates fall three, six, ...
    months after 14 March 2026. -/
def cbrReportDue (k : Nat) : Date := cbrFirstReport.addMonths (3 * k)

/-- Art. 5: first review by 31 December 2026, then every 12 months. -/
def cbrReviewDue (k : Nat) : Date := (⟨2026, 12, 31⟩ : Date).addMonths (12 * k)

/-- Art. 6(1): the measures cease to apply only when all three conditions are met:
    (a) Russia ceases its war of aggression; (b) it provides reparations allowing reconstruction
    without adverse consequences for the Union; (c) its actions objectively cease to pose a
    serious risk to the Union economy. -/
def cbrMeasuresCease (warEnded reparations riskGone : Bool) : Bool :=
  warEnded && reparations && riskGone

/-- Art. 6(1): the end of the war alone does not end the measures. -/
theorem ceasefire_alone_insufficient : cbrMeasuresCease true false true = false := rfl

/-- Art. 4(1): claims of the Russian Federation, the Central Bank, persons acting for it are not
    satisfied, and decisions they obtain in connection with Art. 2 are not recognised or
    enforced while the Regulation is in force. -/
def cbrClaimBarred (russianStateOrCbrOrAgent : Bool) : Bool := russianStateOrCbrOrAgent

/-- Unlike the Art. 215 TFEU regimes, Regulation 2025/2600 has no end date. -/
def cbrExpiry : Option Date := none

/-! ## Part 4: implementing regulations amending lists -/

/-- An implementing regulation that amends an annex list. -/
structure ListAmendment where
  adoptedOn : Date
  publishedOn : Date
  /-- Entries whose identifying information or reasons are replaced. -/
  replacedPersons : Nat
  replacedEntities : Nat
  /-- Entry numbers deleted. -/
  deleted : List Nat
  /-- Entries added. -/
  added : Nat := 0

/-- Entry into force on the day following publication (Art. 2 of both acts). -/
def ListAmendment.inForceFrom (a : ListAmendment) : Date := a.publishedOn.addDays 1

/-- Number of entries after the amendment. -/
def ListAmendment.apply (a : ListAmendment) (before : Nat) : Nat :=
  before + a.added - a.deleted.length

/-- Implementing Regulation 2025/1894 (12 September 2025, OJ L 15.9.2025), with Decision (CFSP)
    2025/1895 renewing Decision 2014/145/CFSP until 15 March 2026: recital 2, Art. 1 and Annex:
    the information on 142 persons and 134 entities in Annex I to 269/2014 is updated (counted in
    the Annex: persons 11 to 1900, entities 54 to 568), and entries 1276 (deceased) and 1202 are
    deleted. -/
def reg2025_1894 : ListAmendment :=
  { adoptedOn := ⟨2025, 9, 12⟩, publishedOn := ⟨2025, 9, 15⟩, replacedPersons := 142,
    replacedEntities := 134, deleted := [1276, 1202] }

/-- Decision (CFSP) 2025/1895: the end date set together with 2025/1894 (since replaced by
    22 September 2029, Decision (CFSP) 2026/2161, see `Reg269.applicationEnd`). -/
def renewal2025_1895 : Date := ⟨2026, 3, 15⟩

/-- Implementing Regulation 2025/968 (20 May 2025, OJ L 21.5.2025), Art. 1 and Annex: replaces
    entry 14 of Annex I to 2024/2642 (identifying information and reasons); the date of listing,
    16 December 2024, is unchanged. The entry is still in that form in the consolidated text
    of 16 November 2026 (marked M4). -/
def reg2025_968 : ListAmendment :=
  { adoptedOn := ⟨2025, 5, 20⟩, publishedOn := ⟨2025, 5, 21⟩, replacedPersons := 1,
    replacedEntities := 0, deleted := [] }

/-- The listing of entry 14 of 2024/2642, unaffected in its dates by 2025/968. -/
def entry14Listing : Reg269.Listing := { listedOn := ⟨2024, 12, 16⟩ }

/-- 2025/1894 removes two entries. -/
theorem reg2025_1894_net (n : Nat) : reg2025_1894.apply n = n - 2 := by
  simp [ListAmendment.apply, reg2025_1894]

/-- 2025/968 changes no count. -/
theorem reg2025_968_net (n : Nat) : reg2025_968.apply n = n := by
  simp [ListAmendment.apply, reg2025_968]

/-- A replacement of reasons is not a fresh listing: the person stays listed throughout. -/
theorem entry14_listed_through_amendment :
    entry14Listing.activeOn ⟨2025, 5, 21⟩ reg2642.applicationEnd = true ∧
    entry14Listing.activeOn ⟨2025, 5, 22⟩ reg2642.applicationEnd = true := by decide

/-! ### Art. 18 of 32014R0208: entry into force -/

/-- Art. 18 of 32014R0208: publication in the Official Journal on 6 March 2014. -/
def art18Publication : EuLaw.Time.Date := ⟨2014, 3, 6⟩

/-- Art. 18 of 32014R0208: entry into force on the day of its publication, that is 6 March 2014. -/
def art18EntryIntoForce : EuLaw.Time.Date := ⟨2014, 3, 6⟩

/-! ### Art. 16 of 32022R0263: entry into force -/

/-- Art. 16 of 32022R0263: publication in the Official Journal on 23 February 2022. -/
def art16Publication : EuLaw.Time.Date := ⟨2022, 2, 23⟩

/-- Art. 16 of 32022R0263: entry into force on the day following its publication, that is 24 February 2022. -/
def art16EntryIntoForce : EuLaw.Time.Date := ⟨2022, 2, 24⟩

/-! ### Art. 11 of 32014R0692: entry into force -/

/-- Art. 11 of 32014R0692: publication in the Official Journal on 24 June 2014. -/
def art11Publication : EuLaw.Time.Date := ⟨2014, 6, 24⟩

/-- Art. 11 of 32014R0692: entry into force on the day following its publication, that is 25 June 2014. -/
def art11EntryIntoForce : EuLaw.Time.Date := ⟨2014, 6, 25⟩

/-! ### Regulation 2025/2600: subject matter, report content, cooperation and entry into force
    (Arts. 1, 3 and 7) -/

/-- Art. 1: the aims of the exceptional and temporary emergency measures. -/
inductive CbrAim where
  /-- Avoid a serious deterioration of the economic stability of the Union and its States. -/
  | economicStability
  /-- Prevent significant resources being made available to Russia for its war. -/
  | denyResourcesToRussia
  deriving DecidableEq, Repr

def cbrAims : List CbrAim := [.economicStability, .denyResourcesToRussia]

/-- Art. 1: the measures are exceptional, temporary and of an emergency nature. -/
def cbrMeasuresExceptionalTemporary : Bool := true

/-- Art. 3(1): the reporting persons, other than the residual category of any natural or legal
    person holding, controlling or being counterparty to the assets. -/
inductive CbrReporter where
  | ecb | nationalCentralBank | financialSectorEntity | insurer | csd | ccp | otherPerson
  deriving DecidableEq, Repr

/-- Art. 3(1): a report to the Commission. -/
structure CbrReport where
  /-- The reporter holds or controls the assets, or is a counterparty to them. -/
  holdsControlsOrCounterparty : Bool
  /-- Already required by other provisions of Union law. -/
  alreadyRequiredElsewhere : Bool
  /-- Point (a): owner, holder or controller with name, address and VAT or tax number. -/
  identifiesOwners : Bool
  /-- Point (b): amount or market value at the reporting date. -/
  amountOrMarketValue : Bool
  /-- Point (c): types of assets with their features where available. -/
  assetTypes : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the reporting duty applies to a reporter that holds, controls or is a
    counterparty to the assets, unless Union law already requires the report. -/
def CbrReport.required (r : CbrReport) : Bool :=
  r.holdsControlsOrCounterparty && !r.alreadyRequiredElsewhere

/-- Art. 3(1)(a) to (c): the minimum content. -/
def CbrReport.complete (r : CbrReport) : Bool :=
  r.identifiesOwners && r.amountOrMarketValue && r.assetTypes

/-- Art. 3(2): an extraordinary and unforeseen loss or damage is reported immediately. -/
def cbrReportImmediately (extraordinaryLoss : Bool) : Bool := extraordinaryLoss

/-- Art. 3(3): a Commission request to a person is simultaneously sent to the competent
    authority of the relevant Member State; information received is made available to it. -/
def cbrRequestCopiedTo (addressedToPerson : Bool) : List String :=
  if addressedToPerson then ["person", "competent authority of the Member State"]
  else ["Member State"]

/-- Art. 3(4) and (5): use only for the purposes provided, and personal data processed under
    2016/679 and 2018/1725 only as necessary. -/
def cbrUseLawful (forOriginalPurpose necessaryForApplication : Bool) : Bool :=
  forOriginalPurpose && necessaryForApplication

/-- Art. 7: publication in the Official Journal on 13 December 2025, entry into force the day
    after, 14 December 2025. -/
def cbrPublished : Date := ⟨2025, 12, 13⟩
def cbrInForce : Date := cbrPublished.addDays 1

end EuLaw.Sanctions.RussiaRegimes
