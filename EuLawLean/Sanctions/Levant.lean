import EuLawLean.Sanctions.AssetFreeze

/-!
# Levant sanctions: Syria, Lebanon and the Hariri assassination

Five acts, with a shared asset-freeze skeleton (`Regime`, `Request`, `permitted`) that reuses
the Regulation 269/2014 building blocks of `EuLaw.Sanctions.Reg269` (decisions, deemed grant,
circumvention, liability, scope) and `EuLaw.Sanctions.Ownership` (owned or controlled).

* Council Regulation (EU) No 36/2012 of 18 January 2012 concerning restrictive measures in view
  of the situation in Syria (ELI <http://data.europa.eu/eli/reg/2012/36/oj>), consolidated
  version 02012R0036-20260520 (20 May 2026, M84), with its implementing regulations
  Council Implementing Regulation (EU) 2024/1517 of 27 May 2024
  (<http://data.europa.eu/eli/reg_impl/2024/1517/oj>) and Council Implementing Regulation (EU)
  2025/408 of 24 February 2025 (<http://data.europa.eu/eli/reg_impl/2025/408/oj>). CFSP
  basis: Decision 2013/255/CFSP.
* Council Regulation (EC) No 1412/2006 of 25 September 2006 concerning certain restrictive
  measures in respect of Lebanon (ELI <http://data.europa.eu/eli/reg/2006/1412/oj>),
  consolidated version 02006R1412-20240913 (arms-related services, UNSCR 1701 (2006)).
* Council Regulation (EU) 2021/1275 of 30 July 2021 concerning restrictive measures in view of
  the situation in Lebanon (ELI <http://data.europa.eu/eli/reg/2021/1275/oj>), consolidated
  version 02021R1275-20240913. CFSP basis: Decision (CFSP) 2021/1277.
* Council Regulation (EC) No 305/2006 of 21 February 2006 imposing specific restrictive
  measures against certain persons suspected of involvement in the assassination of former
  Lebanese Prime Minister Rafiq Hariri (ELI <http://data.europa.eu/eli/reg/2006/305/oj>),
  consolidated version 02006R0305-20240913 (UNSCR 1636 (2005)).

## Status on 11 December 2026

* Syria. The economic sanctions were suspended by Council Regulation (EU) 2025/407 (Art. 1a,
  in force 25 February 2025) and lifted by Council Regulation (EU) 2025/1098 of 27 May 2025
  (Art. 1(12): Articles 1a, 6 to 13a, 21, 21a, 21b, 23 to 26a deleted; Art. 1(13): Annexes IV,
  Va, Vb, VI, VII, VIII, X and XI deleted). What remains: the export restrictions on security
  grounds (Arts. 2 to 5, 11c), the asset freeze on persons linked to the former al-Assad
  regime and the chemical weapons sector (Arts. 14 to 22), and the general provisions
  (Arts. 27 to 35). Last listing acts: Implementing Regulations (EU) 2025/1094 (27 May 2025:
  22 entities deleted, Annexes IIa and IIb emptied, 302 persons and 50 entities amended),
  2025/1937 (22 September 2025: one person deleted after Case T-437/23 Almaghout,
  EU:T:2025:701) and 2026/1107 (18 May 2026: seven entities deleted, among them No 42 Ministry
  of Defence and No 43 Ministry of Interior, and 11 persons amended). Decision 2013/255/CFSP
  applies until 1 June 2027 (Art. 34(1) as amended by Decision (CFSP) 2026/1105). No later
  amendment was found in CELLAR or by search on 11 December 2026. Annex II as consolidated on
  20 May 2026 has 320 numbered person entries and 53 numbered entity entries.
* Implementing Regulation 2024/1517 (in force 29 May 2024): six persons deleted (five deceased
  and one other), 96 person entries and one entity entry amended. Implementing Regulation
  2025/408 (in force 26 February 2025): six entities deleted from Annex II (Industrial Bank,
  Popular Credit Bank, Saving Bank, Agricultural Cooperative Bank, Central Bank of Syria,
  Syrian Arab Airlines) and Annex IIb inserted, listing the Central Bank of Syria for
  Art. 14(2a) (assets located outside Syria as of 27 February 2012 remain frozen). Art. 14(2a)
  and Annex IIb disappeared on 29 May 2025 (Regulation 2025/1098 replaced Art. 14;
  Implementing Regulation 2025/1094 deleted the Annex IIb entry). Both implementing acts are
  therefore spent; their effects are modelled as a timeline (`amendments`,
  `centralBankFrozen`).
* Lebanon (2021/1275): Decision (CFSP) 2021/1277 applies until 31 July 2027 (Art. 9 as amended
  by Decision (CFSP) 2026/1767). Annex I is empty: nobody has ever been listed.
* Lebanon (1412/2006) and Hariri (305/2006): no amendment since 2024 other than Annex
  updates of the competent-authority websites (Commission Implementing Regulation (EU)
  2024/2465). The UN 1636 Committee has never designated anyone, so Annex I of 305/2006 is
  empty. Neither regime has an expiry date.

## Articles modelled

Syria (36/2012): Art. 2 and 2d (national options), 2a, 2b, 3, 3a, 3b, 4, 5, 11c (export,
service and cultural-property restrictions, derogations and OPCW exceptions); Art. 14 (freeze,
making available, circumvention); Art. 15(1)(a), (1a), (1b) (listing criteria and exclusion);
Arts. 15a, 16 (a) to (i), 16a, 16b, 17, 18, 19, 20, 20a, 21c (derogations and exemptions,
prior notification periods, deemed grants, information within four weeks); Art. 22 and 28
(liability); Art. 27 (no claims, onus of proof), Art. 27a (circumvention), Art. 29
(reporting), Art. 32 (listing procedure, review every 12 months), Art. 35 (scope);
Decision 2013/255/CFSP Art. 34 (duration).

Lebanon (1412/2006): Art. 2 (prohibitions), Art. 3 (derogations: prior written notification
to the Government of Lebanon and UNIFIL, 14-day objection period for the Lebanese Armed
Forces, UNIFIL routes, authorisation before the activity), Art. 7 (scope).

Lebanon (2021/1275): Art. 2 (freeze and criteria), Arts. 3 to 7 (derogations and exemptions),
Art. 8 (reporting), Art. 9 (circumvention), Art. 10 (liability), Art. 11 (no claims), Art. 13
(review), Art. 18 (scope); Decision (CFSP) 2021/1277 Art. 9 (duration).

Hariri (305/2006): Art. 2 (freeze, circumvention, humanitarian exemption of Art. 2(4) inserted
by Regulation (EU) 2023/331), Art. 3 (derogations subject to Sanctions Committee approval,
interest), Art. 4 (crediting), Art. 5 (reporting), Art. 6 (liability), Art. 8 (Annex I amended
by the Commission on Committee determinations), Art. 10 (scope).

## Assumptions

* "Owned, held or controlled" (Art. 14(1) of 36/2012, Art. 2(1) of 2021/1275 and 305/2006): none
  of these acts defines ownership or control; the Council's Best Practices apply the 50 % and
  control tests that Regulation 269/2014 codified, so `Ownership.frozen` is used.
* Art. 15(1a)(c) to (e) of 36/2012 ("in post between May 2011 and December 2024"): a period of
  office that overlaps 1 May 2011 to 31 December 2024 suffices.
* Art. 15(1b): read literally as three alternatives (not associated, or no influence, or no
  real risk of circumvention); `excludedConjunctive` gives the stricter cumulative reading.
* Art. 16a(4) of 36/2012 refers to "a request for authorisation under paragraph 2", but
  paragraph 2 is an exemption; the authorisation is in paragraph 3 (compare Art. 4(2) and (3)
  of 2021/1275). The model applies the deemed grant to paragraph 3 and proves that the literal
  reading would make paragraph 4 void (`syria16a4_literal_void`).
* Art. 3(1)(b) of 1412/2006: the authorisation for the Lebanese Armed Forces is lawful only
  once the 14 days after receipt of the notification have run without objection (periods under
  Regulation 1182/71).
* Purposes, good faith, reasonable grounds and whether a criterion is met are inputs.

## Not modelled

The Annex lists of names (Annex II of 36/2012, Annex I of 2021/1275 and 305/2006) and the
item lists (Annexes IA, V, IX, XI and the Common Military List); Art. 2c of 36/2012 (customs
pre-arrival information, seizure costs); penalties (national law, Directive (EU) 2024/1226);
Art. 16 of 2021/1275 (personal data). Arts. 16a(2) and 16b of 36/2012 still refer to the
deleted Arts. 6a and 6b, and Art. 15(1)(a) to the deleted Art. 21; those cross-references are
kept as purposes (`purposeShown`). Pending: the Council announced in 2025 a separate regime
against human rights violators and those fuelling instability in Syria; it is not part of
36/2012 and is not modelled here.
-/

namespace EuLaw.Sanctions.Levant

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Sanctions

/-! ## Shared asset-freeze skeleton -/

/-- The humanitarian actors of the post-2023 exemptions: Art. 16a(1)(a) to (g) of 36/2012
    (as replaced by Regulation 2025/407), Art. 4(1)(a) to (g) of 2021/1275 (inserted by
    Regulation (EU) 2023/2694) and Art. 2(4)(a) to (f) of 305/2006 (inserted by Regulation
    (EU) 2023/331). -/
inductive Actor where
  /-- The United Nations, its programmes, funds, specialised agencies and related
      organisations. -/
  | un
  | internationalOrg
  /-- Humanitarian organisations with UN General Assembly observer status, and members. -/
  | observer
  /-- NGOs participating in UN response plans, appeals or OCHA clusters. -/
  | ngoUnPlan
  /-- Holders of the Union Humanitarian Partnership Certificate, or certified or recognised by
      a Member State. -/
  | certified
  /-- Member States' specialised agencies. -/
  | memberStateAgency
  /-- Employees, grantees, subsidiaries or implementing partners, acting in that capacity. -/
  | partner
  /-- Other actors determined by the UN Sanctions Committee (305/2006 Art. 2(4)(f)). -/
  | committeeDesignated
  deriving DecidableEq, Repr

/-- Grounds for releasing frozen funds or making funds available, across the three freezes. -/
inductive Ground where
  /-- Humanitarian exemption by law for the actor (Syria 16a(1), Lebanon 4(1), Hariri 2(4)). -/
  | humanitarianActor (a : Actor)
  /-- Humanitarian authorisation (Syria 16a(3), Lebanon 4(2)). -/
  | humanitarianAuth
  /-- Basic needs (Syria 16(a), Lebanon 3(1)(a), Hariri 3(1)(a)). -/
  | basicNeeds
  /-- Legal fees (Syria 16(b), Lebanon 3(1)(b), Hariri 3(1)(b)). -/
  | legalFees
  /-- Holding or maintenance fees (Syria 16(c), Lebanon 3(1)(c), Hariri 3(1)(c)). -/
  | holdingFees
  /-- Extraordinary expenses, notified two weeks before (Syria 16(d), Lebanon 3(1)(d)). -/
  | extraordinary
  /-- Diplomatic or consular missions, international organisations (Syria 16(e),
      Lebanon 3(1)(e)). -/
  | diplomatic
  /-- Human safety or environmental protection (Syria 16(g)). -/
  | safetyEnvironment
  /-- Evacuations from Syria (Syria 16(h)). -/
  | evacuation
  /-- Payments of Syrian State-owned entities to the OPCW (Syria 16(i)). -/
  | opcwPayments
  /-- Petroleum products for humanitarian relief by publicly funded bodies (Syria 16a(2);
      exemption from Art. 14(2) only). -/
  | petroleumHumanitarian
  /-- From the account of a diplomatic or consular mission (Syria 16b; Art. 14(2) only). -/
  | missionAccount
  /-- Essential energy needs of the civilian population, notified four weeks before, for each
      delivery contract (Syria 17). -/
  | energyNeeds
  /-- Judicial, administrative or arbitral decisions (Syria 18, Lebanon 5). -/
  | priorDecision
  /-- Payments due under prior contracts or obligations (Syria 20, Lebanon 6). -/
  | priorContract
  /-- Crediting of frozen accounts by incoming transfers (Syria 19(1)(b), (c), 19(2),
      Lebanon 7, Hariri 4); additions frozen. -/
  | crediting
  /-- Interest or other earnings on frozen accounts (Syria 19(1)(a), Lebanon 7(2)(a),
      Hariri 3(3)); frozen. -/
  | interest
  /-- Support for Syrian students and researchers in the Union through a listed financial
      entity (Syria Art. 20a). -/
  | education
  /-- Civilian trade through the Commercial Bank of Syria (Syria 21c). -/
  | commercialBank
  /-- Cooperation of entities No 42 and No 43 with a Member State's governmental body in
      reconstruction, capacity-building, counter-terrorism and migration (Syria 15a). -/
  | governmentCooperation
  deriving DecidableEq, Repr

/-- The features of one asset-freeze regime. -/
structure Regime where
  /-- The ground exists in the regime. -/
  available : Ground → Bool
  /-- The ground applies by law, without authorisation. -/
  exemption : Ground → Bool
  /-- The exemption lifts only the prohibition on making funds available (the funds credited
      remain frozen, or no frozen funds are released). -/
  makingAvailableOnly : Ground → Bool
  /-- Prior notification to the other Member States and the Commission, in days before the
      authorisation (0: none). -/
  leadDays : Ground → Nat
  /-- The determination must be approved by the UN Sanctions Committee. -/
  committeeApproval : Ground → Bool
  /-- A request is deemed granted without reaction within five working days. -/
  deemedGrant : Ground → Bool
  /-- Period within which the other Member States and the Commission are informed of the
      authorisation (`none`: no fixed period, or no duty). -/
  inform : Ground → Option Period

/-- A request to release frozen funds or to make funds available to or for a listed person. -/
structure Request where
  ground : Ground
  /-- Date of listing of the person concerned. -/
  listedOn : Date
  /-- Frozen funds are released (rather than funds made available). -/
  releasesFrozen : Bool := false
  /-- Authorised by the competent authority (including a deemed grant). -/
  authorised : Bool := false
  authorisedOn : Option Date := none
  /-- Date of the prior notification to the other Member States and the Commission. -/
  notifiedOn : Option Date := none
  /-- Hariri Art. 3(1): the UN Sanctions Committee has approved the determination. -/
  committeeApproved : Bool := false
  decision : Option Reg269.Decision := none
  /-- The payment or decision benefits, or is received by, a listed person. -/
  benefitsListed : Bool := false
  publicPolicyOk : Bool := true
  limitedToClaims : Bool := true
  /-- Date of the contract, or when the obligation arose. -/
  contractOn : Option Date := none
  /-- The additions (interest, credits) are frozen. -/
  proceedsFrozen : Bool := true
  /-- The purpose required by the ground, as determined by the competent authority. -/
  purposeShown : Bool := true
  /-- Syria 15a: the number in Annex II, Section B, of the entity concerned. -/
  entityNumber : Option Nat := none

/-- Annex II, Section B of 36/2012 as consolidated on 20 May 2026 (after Implementing
    Regulation 2026/1107): the numbers of the 53 entity entries. -/
def syriaEntities : List Nat :=
  [1, 2, 3, 4, 9, 10, 11, 13, 14, 15, 16, 17, 21, 22, 23, 24, 25, 26, 44, 48, 52, 53, 58, 59,
   61, 62, 64, 65, 66, 67, 71, 72, 73, 74, 75, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88,
   89, 90, 91, 92, 93, 94]

/-- Annex II, Section A of 36/2012 on 20 May 2026: 320 numbered person entries. -/
def syriaPersonCount : Nat := 320

/-- Syria Art. 15a(1): the entity is No 42 or No 43 and listed in Annex II. -/
def art15aEntity (entities : List Nat) : Option Nat → Bool
  | some n => (n == 42 || n == 43) && entities.contains n
  | none => false

/-- Prior notification at least `lead` days before the authorisation (Syria 16(d), 17,
    Lebanon 3(1)(d)). -/
def notifiedAhead (lead : Nat) (r : Request) : Bool :=
  if lead = 0 then true else
  match r.notifiedOn, r.authorisedOn with
  | some n, some a => decide (n.toDays + lead ≤ a.toDays)
  | _, _ => false

/-- The conditions of the ground, other than the authorisation. -/
def conditions (R : Regime) (r : Request) : Bool :=
  R.available r.ground
    && notifiedAhead (R.leadDays r.ground) r
    && (!R.committeeApproval r.ground || r.committeeApproved)
    && (!R.makingAvailableOnly r.ground || !r.releasesFrozen)
    && (match r.ground with
        | .priorDecision =>
            Reg269.decisionQualifies r.listedOn r.decision && r.limitedToClaims
              && !r.benefitsListed && r.publicPolicyOk
        | .priorContract =>
            (match r.contractOn with | some c => decide (c < r.listedOn) | none => false)
              && !r.benefitsListed
        | .crediting | .interest => r.proceedsFrozen
        | .education | .commercialBank => r.purposeShown && !r.benefitsListed
        | .governmentCooperation => r.purposeShown && art15aEntity syriaEntities r.entityNumber
        | _ => r.purposeShown)

/-- Lawful: an exemption whose conditions are met, or a derogation whose conditions are met and
    which the competent authority has authorised. -/
def permitted (R : Regime) (r : Request) : Bool :=
  conditions R r && (R.exemption r.ground || r.authorised)

/-- Deemed authorisation (Syria 15a(2), 16a(4); Lebanon 4(3)): five working days after receipt
    without a negative decision, request for information or notice of additional time. -/
def deemedAuthorised (R : Regime) (g : Ground) (hol : List Date) (receipt : Date)
    (reaction : Option Date) : Bool :=
  R.deemedGrant g && Reg269.deemedGranted hol receipt reaction

/-- The day number by which the other Member States and the Commission must be informed of an
    authorisation given on `a`, if the regime fixes a period. -/
def informDeadline (R : Regime) (g : Ground) (hol : List Date) (a : Date) : Option Nat :=
  (R.inform g).map (periodEnd hol a)

/-! ### Generic theorems -/

/-- A derogation always needs an authorisation. -/
theorem derogation_requires_authorisation (R : Regime) (r : Request)
    (hg : R.exemption r.ground = false) (h : permitted R r = true) : r.authorised = true := by
  simp [permitted, hg] at h; exact h.2

/-- An exemption applies without authorisation. -/
theorem exemption_without_authorisation (R : Regime) (r : Request)
    (hg : R.exemption r.ground = true) (hc : conditions R r = true) : permitted R r = true := by
  simp [permitted, hg, hc]

/-- An authorisation never cures missing conditions. -/
theorem permitted_conditions (R : Regime) (r : Request) (h : permitted R r = true) :
    conditions R r = true := by
  simp only [permitted, Bool.and_eq_true] at h; exact h.1

/-- A ground the regime does not provide is never available, whatever the authorisation. -/
theorem unavailable_never (R : Regime) (r : Request) (h : R.available r.ground = false) :
    permitted R r = false := by
  simp [permitted, conditions, h]

/-- Exemptions from the making-available prohibition alone never release frozen funds (Syria
    16a(2), 16b, 19; Lebanon 7; Hariri 3(3), 4). -/
theorem makingAvailableOnly_no_release (R : Regime) (r : Request)
    (hm : R.makingAvailableOnly r.ground = true) (hr : r.releasesFrozen = true) :
    permitted R r = false := by
  simp [permitted, conditions, hm, hr]

/-- A prior-notification ground: an authorisation earlier than `lead` days after the
    notification is unlawful. -/
theorem early_authorisation_unlawful (R : Regime) (r : Request) {n a : Date}
    (hl : R.leadDays r.ground ≠ 0) (hn : r.notifiedOn = some n) (ha : r.authorisedOn = some a)
    (h : a.toDays < n.toDays + R.leadDays r.ground) : permitted R r = false := by
  have : ¬ n.toDays + R.leadDays r.ground ≤ a.toDays := by omega
  simp [permitted, conditions, notifiedAhead, hl, hn, ha, this]

/-- A ground without notification needs no notification. -/
theorem notifiedAhead_zero (r : Request) : notifiedAhead 0 r = true := rfl

/-- An empty annex freezes nothing, whatever the ownership network: no person, entity or body
    is listed, owned or controlled by a listed person. -/
theorem empty_annex_freezes_nothing (holdings : List Ownership.Holding)
    (controls : List Ownership.ControlLink) (e : Nat) :
    Ownership.frozen ⟨fun _ => false, holdings, controls⟩ e = false := by
  have hs : ∀ (x : Nat) (l : List Ownership.Holding),
      Ownership.heldShare (fun _ => false) x l = 0 := by
    intro x l; induction l with
    | nil => rfl
    | cons h t ih => simp [Ownership.heldShare, ih]
  have hc : ∀ (x : Nat) (l : List Ownership.ControlLink),
      Ownership.controlledBy (fun _ => false) x l = false := by
    intro x l; induction l with
    | nil => rfl
    | cons h t ih => simp [Ownership.controlledBy, ih]
  have hr : ∀ k x, Ownership.reach ⟨fun _ => false, holdings, controls⟩ k x = false := by
    intro k; induction k with
    | zero => intro x; rfl
    | succ k ih =>
      have hk : Ownership.reach ⟨fun _ => false, holdings, controls⟩ k = fun _ => false :=
        funext ih
      intro x
      simp only [Ownership.reach, hk, Ownership.step, hs, hc, Ownership.ownershipThreshold]
      decide
  exact hr _ e

/-! ## Syria (Regulation 36/2012) -/

/-! ### Freeze regime -/

/-- The actors of Art. 16a(1)(a) to (g). -/
def syriaActor : Actor → Bool
  | .committeeDesignated => false
  | _ => true

/-- The asset freeze of 36/2012 (Arts. 14 to 21c). -/
def syria : Regime where
  available
    | .humanitarianActor a => syriaActor a
    | _ => true
  exemption
    | .humanitarianActor _ | .petroleumHumanitarian | .missionAccount | .crediting
    | .interest => true
    | _ => false
  makingAvailableOnly
    | .petroleumHumanitarian | .missionAccount | .crediting | .interest => true
    | _ => false
  leadDays
    | .extraordinary => 14
    | .energyNeeds => 28
    | _ => 0
  committeeApproval _ := false
  deemedGrant
    | .humanitarianAuth | .governmentCooperation => true
    | _ => false
  inform
    | .basicNeeds | .legalFees | .holdingFees | .extraordinary | .diplomatic
    | .safetyEnvironment | .evacuation | .opcwPayments | .humanitarianAuth
    | .commercialBank | .governmentCooperation => some (.weeks 4)
    | _ => none

/-- Art. 16a(4) as written: the deemed grant attaches to "a request for authorisation under
    paragraph 2" (`literal = true`), or, as modelled, to the authorisation of paragraph 3. -/
def syria16a4Covers (literal : Bool) : Ground → Bool
  | .petroleumHumanitarian => literal
  | .humanitarianAuth => !literal
  | _ => false

/-- Under the literal reading, Art. 16a(4) attaches only to a ground that is an exemption by
    law, so it has no effect: the reading adopted applies it to paragraph 3. -/
theorem syria16a4_literal_void (g : Ground) (h : syria16a4Covers true g = true) :
    syria.exemption g = true := by
  cases g <;> simp_all [syria16a4Covers, syria]

/-- Art. 15a is spent since Implementing Regulation 2026/1107 deleted entities No 42 and No 43:
    no request under it can meet its conditions. -/
theorem art15a_spent (r : Request) (hg : r.ground = .governmentCooperation) :
    permitted syria r = false := by
  have h : art15aEntity syriaEntities r.entityNumber = false := by
    cases hn : r.entityNumber with
    | none => rfl
    | some n =>
      simp only [art15aEntity]
      by_cases h42 : n = 42
      · subst h42; decide
      · by_cases h43 : n = 43
        · subst h43; decide
        · simp [h42, h43]
  simp [permitted, conditions, hg, h]

/-- Art. 17: an energy-needs authorisation less than four weeks after the notification is
    unlawful. -/
theorem syria_energy_four_weeks (r : Request) (hg : r.ground = .energyNeeds) {n a : Date}
    (hn : r.notifiedOn = some n) (ha : r.authorisedOn = some a) (h : a.toDays < n.toDays + 28) :
    permitted syria r = false :=
  early_authorisation_unlawful syria r (by simp [hg, syria]) hn ha (by simp [hg, syria]; omega)

/-- Art. 16a(1)(e): a certified humanitarian organisation may make funds available to a listed
    person without authorisation. -/
theorem syria_certified_exempt (d : Date) :
    permitted syria { ground := .humanitarianActor .certified, listedOn := d } = true := rfl

/-! ### Listing criteria (Art. 15) -/

/-- Art. 15(1a)(a) to (g). -/
inductive Category where
  /-- (a) leading businesspersons operating in Syria linked to the former al-Assad regime. -/
  | businessperson
  /-- (b) members of the al-Assad or Makhlouf families. -/
  | family
  /-- (c) Government Ministers in power between May 2011 and December 2024. -/
  | minister
  /-- (d) Armed Forces, rank of colonel or higher, in post between May 2011 and December 2024. -/
  | officer
  /-- (e) security and intelligence services in post between May 2011 and December 2024. -/
  | security
  /-- (f) members of regime-affiliated militias. -/
  | militia
  /-- (g) members of bodies in the chemical weapons proliferation sector. -/
  | chemical
  deriving DecidableEq, Repr

/-- Military ranks, in order; "colonel and the equivalent or higher" (Art. 15(1a)(d)). -/
inductive Rank where
  | belowMajor | major | lieutenantColonel | colonel | brigadier | majorGeneral | general
  deriving DecidableEq, Repr

def Rank.level : Rank → Nat
  | .belowMajor => 0 | .major => 1 | .lieutenantColonel => 2 | .colonel => 3
  | .brigadier => 4 | .majorGeneral => 5 | .general => 6

/-- Start of the window of Art. 15(1a)(c) to (e): May 2011. -/
def windowStart : Date := ⟨2011, 5, 1⟩
/-- End of the window: December 2024. -/
def windowEnd : Date := ⟨2024, 12, 31⟩

/-- The facts about a person for Art. 15(1a) and (1b). -/
structure Profile where
  category : Category
  /-- Belongs to the category (businessperson linked to the regime, family member, member of
      the body concerned). -/
  member : Bool := true
  rank : Rank := .belowMajor
  /-- Period of office or post (Art. 15(1a)(c) to (e)). -/
  postFrom : Date := windowStart
  postTo : Date := windowEnd
  /-- Art. 15(1b): sufficient information that the person is not, or no longer, associated
      with the former al-Assad regime. -/
  notAssociated : Bool := false
  /-- Art. 15(1b): ... does not exercise influence over it. -/
  noInfluence : Bool := false
  /-- Art. 15(1b): ... does not pose a real risk of circumvention. -/
  noRisk : Bool := false

/-- Art. 15(1a)(c) to (e): the post overlaps May 2011 to December 2024. -/
def Profile.inWindow (p : Profile) : Bool :=
  decide (p.postFrom ≤ windowEnd) && decide (windowStart ≤ p.postTo)

/-- Art. 15(1a): the person falls within the category. -/
def Profile.inCategory (p : Profile) : Bool :=
  p.member && match p.category with
  | .minister | .security => p.inWindow
  | .officer => p.inWindow && decide (Rank.colonel.level ≤ p.rank.level)
  | _ => true

/-- Art. 15(1b), literal reading: any one of the three findings excludes the person. -/
def Profile.excluded (p : Profile) : Bool := p.notAssociated || p.noInfluence || p.noRisk

/-- Art. 15(1b), cumulative reading (not adopted). -/
def Profile.excludedConjunctive (p : Profile) : Bool :=
  p.notAssociated && p.noInfluence && p.noRisk

/-- Art. 15(1a), (1b): the person may be included or retained (the closing words "and ...
    associated with them" are the separate input `associated`). -/
def listable (p : Profile) (associated : Bool := false) : Bool :=
  (p.inCategory || associated) && !p.excluded

/-- Art. 15(1)(a): persons responsible for the violent repression, persons who benefited from or
    supported the al-Assad regime, and persons associated with them. -/
def legacyCriterion (repression benefitOrSupport associated : Bool) : Bool :=
  repression || benefitOrSupport || associated

/-- The cumulative reading excludes fewer persons than the literal one. -/
theorem conjunctive_stricter (p : Profile) (h : p.excludedConjunctive = true) :
    p.excluded = true := by
  simp only [Profile.excludedConjunctive, Profile.excluded, Bool.and_eq_true,
    Bool.or_eq_true] at h ⊢
  exact Or.inl (Or.inl h.1.1)

/-- Art. 15(1a)(d): a lieutenant colonel is not within the officer category. -/
theorem lieutenant_colonel_outside (p : Profile) (hc : p.category = .officer)
    (hr : p.rank = .lieutenantColonel) : p.inCategory = false := by
  simp [Profile.inCategory, hc, hr, Rank.level]

/-- Art. 15(1a)(c): a minister in office only after December 2024 (under the transitional
    authorities) is outside the category. -/
theorem later_minister_outside (p : Profile) (hc : p.category = .minister)
    (h : windowEnd < p.postFrom) : p.inCategory = false := by
  have : ¬ p.postFrom ≤ windowEnd := by
    show ¬ p.postFrom.toDays ≤ windowEnd.toDays
    have : windowEnd.toDays < p.postFrom.toDays := h
    omega
  simp [Profile.inCategory, Profile.inWindow, hc, this]

/-- Art. 15(1b): any one finding prevents inclusion, whatever the category. -/
theorem excluded_not_listable (p : Profile) (a : Bool) (h : p.excluded = true) :
    listable p a = false := by
  simp [listable, h]

/-! ### Export, service and cultural-property restrictions (Arts. 2 to 5, 11c) -/

/-- The item lists still in force after Regulation 2025/1098. -/
inductive Item where
  /-- Annex IA: equipment for internal repression (Art. 2a, 3(1)). -/
  | annexIA
  /-- Annex IX: equipment that might be used for internal repression, prior authorisation
      (Art. 2b, 3(4)). -/
  | annexIX
  /-- Annex V: monitoring and interception equipment (Arts. 4, 5). -/
  | annexV
  /-- Common Military List goods originating in or exported from Syria (Art. 3a). -/
  | militaryList
  /-- Syrian cultural property (Art. 11c). -/
  | culturalProperty
  /-- Any other goods (economic restrictions lifted by Regulation 2025/1098). -/
  | other
  deriving DecidableEq, Repr

/-- The activity concerned. -/
inductive Activity where
  /-- Sale, supply, transfer or export (or, for cultural property, import or export). -/
  | trade
  | technicalAssistance
  | brokering
  | financing
  /-- Telecommunication or internet monitoring or interception services to the State of Syria
      (Art. 5(1)(c)). -/
  | monitoringService
  deriving DecidableEq, Repr

/-- A transaction under Arts. 2a to 5 and 11c. -/
structure Transaction where
  item : Item
  activity : Activity
  /-- To a person in Syria or for use in Syria (Annexes IA, IX, V); for the Common Military
      List, the goods originate in or are exported from Syria. -/
  syrianNexus : Bool := true
  authorised : Bool := false
  /-- Food, agricultural, medical or other humanitarian purposes, or UN, Union or Member State
      personnel (Art. 2a(2), 3(3)). -/
  humanitarian : Bool := false
  /-- In accordance with UNSCR 2118 (2013), para. 10, and OPCW decisions; for Annex IA after
      consultation with the OPCW (Art. 2a(3), 3(5), 3b). -/
  opcw : Bool := false
  /-- Reasonable grounds to determine use for internal repression (Art. 2b(2), 3(4)). -/
  repressionRisk : Bool := false
  /-- Reasonable grounds to determine monitoring or interception by or for the Syrian regime
      (Art. 4(2)). -/
  monitoringRisk : Bool := false
  /-- Art. 11c(1): reasonable grounds to suspect removal without consent or in breach of law. -/
  suspectRemoval : Bool := false
  /-- Art. 11c(2)(a): exported from Syria before 15 March 2011. -/
  exportedOn : Option Date := none
  /-- Art. 11c(2)(b): safe return to the legitimate owners in Syria. -/
  safeReturn : Bool := false

/-- Art. 11c(2)(a): the cut-off date. -/
def culturalCutoff : Date := ⟨2011, 3, 15⟩

/-- Arts. 2a to 5 and 11c: the transaction is lawful under the Regulation. National measures
    under Arts. 2 and 2d (Member States may prohibit or require authorisation for other
    repression equipment and dual-use items) come on top. -/
def tradeLawful (t : Transaction) : Bool :=
  match t.item with
  | .annexIA => !t.syrianNexus || (t.authorised && (t.humanitarian || t.opcw))
  | .annexIX => !t.syrianNexus || (t.authorised && !t.repressionRisk)
  | .annexV => !t.syrianNexus || (t.authorised && !t.monitoringRisk)
  | .militaryList => !t.syrianNexus || !(t.activity == .financing) || t.opcw
  | .culturalProperty =>
      !t.suspectRemoval || t.safeReturn
        || (match t.exportedOn with | some d => decide (d < culturalCutoff) | none => false)
  | .other => true

/-- Regulation 2025/1098: goods outside the remaining lists may be exported to Syria freely
    under the Regulation. -/
theorem other_goods_free (t : Transaction) (h : t.item = .other) : tradeLawful t = true := by
  simp [tradeLawful, h]

/-- Art. 2b(2), 3(4): an authorisation never makes lawful an Annex IX transaction where there
    are reasonable grounds of internal repression. -/
theorem annexIX_risk_unlawful (t : Transaction) (hi : t.item = .annexIX)
    (hn : t.syrianNexus = true) (hr : t.repressionRisk = true) : tradeLawful t = false := by
  simp [tradeLawful, hi, hn, hr]

/-- Art. 2a(2), 3(3): an Annex IA authorisation needs a humanitarian or OPCW purpose. -/
theorem annexIA_needs_purpose (t : Transaction) (hi : t.item = .annexIA)
    (hn : t.syrianNexus = true) (hh : t.humanitarian = false) (ho : t.opcw = false) :
    tradeLawful t = false := by
  simp [tradeLawful, hi, hn, hh, ho]

/-- Art. 3b: financing for OPCW-mandated transport of Common Military List goods from Syria
    needs no authorisation. -/
theorem opcw_financing_no_authorisation (t : Transaction) (hi : t.item = .militaryList)
    (ho : t.opcw = true) : tradeLawful t = true := by
  simp [tradeLawful, hi, ho]

/-- Art. 11c(2)(a): cultural property exported before 15 March 2011 may be traded. -/
theorem cultural_before_cutoff (t : Transaction) (hi : t.item = .culturalProperty) {d : Date}
    (hd : t.exportedOn = some d) (h : d < culturalCutoff) : tradeLawful t = true := by
  simp [tradeLawful, hi, hd, h]

/-- Art. 3(3), 4(4): the other Member States and the Commission are informed within four weeks
    of an authorisation (day number of the last day). -/
def tradeInformDeadline (hol : List Date) (authorisedOn : Date) : Nat :=
  periodEnd hol authorisedOn (.weeks 4)

/-! ### Syrian persons and the no-claims clause (Arts. 1(o), 27) -/

/-- Art. 1(o): a Syrian person, entity or body. -/
structure SyrianTest where
  /-- (i) the State of Syria or a public authority. -/
  state : Bool := false
  /-- (ii) a natural person in, or resident in, Syria. -/
  inSyria : Bool := false
  /-- (iii) registered office in Syria. -/
  registeredInSyria : Bool := false
  /-- (iv) owned or controlled, directly or indirectly, by one of the above. -/
  ownedBySyrian : Bool := false

def SyrianTest.isSyrian (s : SyrianTest) : Bool :=
  s.state || s.inSyria || s.registeredInSyria || s.ownedBySyrian

/-- Claimants under the no-claims clauses. -/
inductive Claimant where
  | listed
  /-- Any other Syrian person, entity or body, including the Syrian government. -/
  | syrian
  | onBehalfOfListed
  | onBehalfOfSyrian
  | other
  deriving DecidableEq, Repr

/-- Art. 27(1) of 36/2012: claims of listed persons, of any other Syrian person and of persons
    acting through or on their behalf are not satisfied. -/
def syriaBars : Claimant → Bool
  | .other => false
  | _ => true

/-- Art. 11(1) of 2021/1275: only listed persons and persons acting on their behalf. -/
def lebanonBars : Claimant → Bool
  | .listed | .onBehalfOfListed => true
  | _ => false

/-- Art. 27(2), 11(2): a claim in connection with a contract whose performance was affected
    by the measures is satisfied only if the claimant proves that satisfying it is not
    prohibited: it is not a barred claimant, or performance was not affected. -/
def claimSatisfiable (bars : Claimant → Bool) (c : Claimant) (provedNotAffected : Bool) : Bool :=
  !bars c || provedNotAffected

/-- Art. 27(1)(b): even after the 2025 lifting, an unlisted Syrian company cannot enforce a
    claim affected by the measures unless it proves the contrary. -/
theorem syrian_claim_barred : claimSatisfiable syriaBars .syrian false = false := rfl

/-- Under 2021/1275 the same unlisted Syrian claimant is not barred. -/
theorem lebanon_syrian_not_barred : claimSatisfiable lebanonBars .syrian false = true := rfl

/-- The Lebanon clause bars no one that the Syria clause does not bar. -/
theorem lebanon_bars_le_syria (c : Claimant) (h : lebanonBars c = true) : syriaBars c = true := by
  cases c <;> simp_all [lebanonBars, syriaBars]

/-! ### Duration, review, reporting -/

/-- Decision 2013/255/CFSP Art. 34(1), as amended by Decision (CFSP) 2026/1105: "until
    1 June 2027". -/
def syriaEnd : Date := ⟨2027, 6, 1⟩

/-- Previous end dates: 1 June 2025 (Decision (CFSP) 2024/1510), 1 June 2026 (Decision (CFSP)
    2025/1096). -/
def syriaPreviousEnds : List Date := [⟨2025, 6, 1⟩, ⟨2026, 6, 1⟩]

/-- Art. 32(4) of 36/2012, Art. 13(4) of 2021/1275: review at least every 12 months. -/
def reviewMonths : Nat := 12

/-- Art. 29(1) of 36/2012, Art. 8(1) of 2021/1275, Art. 5(1) of 305/2006: whoever holds
    information facilitating compliance (such as accounts and amounts frozen) must supply it
    "immediately" to the competent authority of the Member State of residence or location and
    cooperate in its verification; no period in days is fixed. -/
def mustReport (holdsRelevantInfo : Bool) (c : Reg269.Connection) : Bool :=
  holdsRelevantInfo && Reg269.applies c

/-- Art. 32(2), (3): after observations or substantial new evidence the Council must review the
    listing. -/
def reviewRequired (observations newEvidence : Bool) : Bool := observations || newEvidence

/-! ### Implementing regulations: the listing timeline -/

/-- An amendment of Annex II (counts as stated in the recitals and annexes). -/
structure Amendment where
  act : String
  inForce : Date
  personsDeleted : Nat := 0
  entitiesDeleted : Nat := 0
  personsAmended : Nat := 0
  entitiesAmended : Nat := 0

/-- Implementing Regulations 2024/1517, 2025/408, 2025/1094, 2025/1937 and 2026/1107: Art. 1 of
    each amends Annex II (recorded as counts; Art. 1(2) of 2025/408 inserts Annex IIb, see
    `centralBankFrozen`), Art. 2 of each sets entry into force on the day after publication
    (`inForce`). 2025/1094 also emptied Annexes IIa and IIb. -/
def amendments : List Amendment :=
  [ { act := "2024/1517", inForce := ⟨2024, 5, 29⟩, personsDeleted := 6, personsAmended := 96,
      entitiesAmended := 1 },
    { act := "2025/408", inForce := ⟨2025, 2, 26⟩, entitiesDeleted := 6 },
    { act := "2025/1094", inForce := ⟨2025, 5, 29⟩, entitiesDeleted := 22,
      personsAmended := 302, entitiesAmended := 50 },
    { act := "2025/1937", inForce := ⟨2025, 9, 24⟩, personsDeleted := 1 },
    { act := "2026/1107", inForce := ⟨2026, 5, 20⟩, entitiesDeleted := 7,
      personsAmended := 11 } ]

/-- Entities deleted from Annex II by these acts. -/
def entitiesDeletedTotal : Nat := (amendments.map (·.entitiesDeleted)).foldl (· + ·) 0

/-- Date of listing of the Central Bank of Syria (Annex II, B, No 38; Annex IIb). -/
def centralBankListed : Date := ⟨2012, 2, 27⟩
/-- Implementing Regulation 2025/408 in force: deleted from Annex II, listed in Annex IIb. -/
def centralBankAnnexIIb : Date := ⟨2025, 2, 26⟩
/-- Regulation 2025/1098 and Implementing Regulation 2025/1094 in force: Art. 14(2a) and the
    Annex IIb entry gone. -/
def centralBankReleased : Date := ⟨2025, 5, 29⟩

/-- The Central Bank of Syria's asset is frozen on `d`: all assets while listed in Annex II;
    under Art. 14(2a) (Regulation 2025/407) only assets located outside Syria as of
    27 February 2012; none from 29 May 2025. -/
def centralBankFrozen (d : Date) (outsideSyriaOn2012 : Bool) : Bool :=
  if d < centralBankListed then false
  else if d < centralBankAnnexIIb then true
  else if d < centralBankReleased then outsideSyriaOn2012
  else false

/-- From 29 May 2025 no asset of the Central Bank of Syria is frozen under 36/2012. -/
theorem centralBank_released (d : Date) (b : Bool) (h : centralBankReleased ≤ d) :
    centralBankFrozen d b = false := by
  have h1 : ¬ d < centralBankListed := by
    show ¬ d.toDays < centralBankListed.toDays
    have : centralBankReleased.toDays ≤ d.toDays := h
    have : centralBankListed.toDays < centralBankReleased.toDays := by decide
    omega
  have h2 : ¬ d < centralBankAnnexIIb := by
    show ¬ d.toDays < centralBankAnnexIIb.toDays
    have : centralBankReleased.toDays ≤ d.toDays := h
    have : centralBankAnnexIIb.toDays < centralBankReleased.toDays := by decide
    omega
  have h3 : ¬ d < centralBankReleased := by
    show ¬ d.toDays < centralBankReleased.toDays
    have : centralBankReleased.toDays ≤ d.toDays := h
    omega
  simp [centralBankFrozen, h1, h2, h3]

/-! ## Lebanon: situation (Regulation 2021/1275) -/

/-- The actors of Art. 4(1)(a) to (g) (same as Syria). -/
def lebanonActor : Actor → Bool := syriaActor

/-- The asset freeze of 2021/1275 (Arts. 2 to 7). -/
def lebanon : Regime where
  available
    | .humanitarianActor a => lebanonActor a
    | .humanitarianAuth | .basicNeeds | .legalFees | .holdingFees | .extraordinary
    | .diplomatic | .priorDecision | .priorContract | .crediting | .interest => true
    | _ => false
  exemption
    | .humanitarianActor _ | .crediting | .interest => true
    | _ => false
  makingAvailableOnly
    | .crediting | .interest => true
    | _ => false
  leadDays
    | .extraordinary => 14
    | _ => 0
  committeeApproval _ := false
  deemedGrant
    | .humanitarianAuth => true
    | _ => false
  inform
    | .basicNeeds | .legalFees | .holdingFees | .extraordinary | .diplomatic
    | .priorDecision | .priorContract => some (.weeks 2)
    | .humanitarianAuth => some (.weeks 4)
    | _ => none

/-- Art. 2(3): the criteria. Point (a) applies to natural persons only; point (b) to natural or
    legal persons associated with persons designated under (a). -/
inductive LebanonAction where
  /-- (a)(i) obstructing government formation or elections. -/
  | obstructingPolitics
  /-- (a)(ii) obstructing accountability, good governance or critical economic reforms. -/
  | obstructingReforms
  /-- (a)(iii) serious financial misconduct concerning public funds (UNCAC) and unauthorised
      export of capital. -/
  | financialMisconduct
  deriving DecidableEq, Repr

/-- Art. 2(3)(a), (b). -/
def lebanonEligible (natural : Bool) (action : Option LebanonAction)
    (associatedWithDesignated : Bool) : Bool :=
  (natural && action.isSome) || associatedWithDesignated

/-- Art. 2(3)(a): a legal person cannot be listed for its own actions, only as associated. -/
theorem lebanon_legal_only_associated (a : Option LebanonAction) :
    lebanonEligible false a false = false := rfl

/-- Annex I of 2021/1275 on 11 December 2026: empty. -/
def lebanonListedCount : Nat := 0

/-- Decision (CFSP) 2021/1277 Art. 9, as amended by Decision (CFSP) 2026/1767: "until
    31 July 2027". -/
def lebanonEnd : Date := ⟨2027, 7, 31⟩

/-- Art. 3(2): Lebanon informs within two weeks, where Syria (Art. 16) allows four. -/
theorem lebanon_informs_faster :
    lebanon.inform .basicNeeds = some (.weeks 2) ∧ syria.inform .basicNeeds = some (.weeks 4) :=
  ⟨rfl, rfl⟩

/-- Every ground of 2021/1275 also exists in 36/2012. -/
theorem lebanon_grounds_in_syria (g : Ground) (h : lebanon.available g = true) :
    syria.available g = true := by
  cases g <;> simp_all [lebanon, syria, lebanonActor]

/-! ## Hariri (Regulation 305/2006) -/

/-- Art. 2(4)(a) to (f): no Humanitarian Partnership Certificate, no Member State agencies, but
    actors designated by the Sanctions Committee. -/
def haririActor : Actor → Bool
  | .certified | .memberStateAgency => false
  | _ => true

/-- The asset freeze of 305/2006 (Arts. 2 to 4). -/
def hariri : Regime where
  available
    | .humanitarianActor a => haririActor a
    | .basicNeeds | .legalFees | .holdingFees | .crediting | .interest => true
    | _ => false
  exemption
    | .humanitarianActor _ | .crediting | .interest => true
    | _ => false
  makingAvailableOnly
    | .crediting | .interest => true
    | _ => false
  leadDays _ := 0
  committeeApproval
    | .basicNeeds | .legalFees | .holdingFees => true
    | _ => false
  deemedGrant _ := false
  inform _ := none

/-- Art. 3(1): a national authorisation for basic expenses is not enough without the approval
    of the Sanctions Committee. -/
theorem hariri_needs_committee (r : Request) (hg : r.ground = .basicNeeds)
    (hc : r.committeeApproved = false) : permitted hariri r = false := by
  simp [permitted, conditions, hg, hc, hariri]

/-- Art. 2(4): a certified humanitarian organisation is exempt under 36/2012 and 2021/1275 but
    not under 305/2006. -/
theorem certified_not_hariri (d : Date) :
    permitted hariri { ground := .humanitarianActor .certified, listedOn := d } = false ∧
    permitted lebanon { ground := .humanitarianActor .certified, listedOn := d } = true :=
  ⟨rfl, rfl⟩

/-- 305/2006 has no ground for extraordinary expenses, decisions or prior contracts. -/
theorem hariri_no_extraordinary (r : Request) (hg : r.ground = .extraordinary) :
    permitted hariri r = false :=
  unavailable_never hariri r (by simp [hg, hariri])

/-- Annex I of 305/2006: empty (the UN 1636 Committee has designated nobody). -/
def haririListedCount : Nat := 0

/-! ## Lebanon: arms-related services (Regulation 1412/2006) -/

/-- Art. 2(a), (b): the services prohibited. -/
inductive ArmsService where
  /-- Technical assistance related to military activities or arms and related matériel. -/
  | technicalAssistance
  /-- Financing or financial assistance related to military activities. -/
  | financing
  deriving DecidableEq, Repr

/-- The recipient of the service. -/
inductive Recipient where
  /-- The armed forces of the Lebanese Republic (Art. 3(1)(b)). -/
  | laf
  | unifil
  /-- Armed forces that are or will be part of UNIFIL (Art. 3(2)(a)(ii)), or of a State that
      provides troops to UNIFIL, or its procurement authority (Art. 3(2)(b)(i)). -/
  | unifilContributor
  /-- A militia whose disarmament the UN Security Council called for in Resolutions 1559
      (2004) and 1680 (2006) (Art. 3(1)(a)(i)). -/
  | militia
  /-- Any other person, entity or body in Lebanon. -/
  | other
  deriving DecidableEq, Repr

/-- A service under 1412/2006. -/
structure ArmsCase where
  service : ArmsService
  recipient : Recipient
  /-- To a person in, or for use in, Lebanon (Art. 2). -/
  lebanonNexus : Bool := true
  authorisedOn : Option Date := none
  activityStart : Date
  /-- Art. 3(1): prior written notification by the Member State to the Government of Lebanon
      and UNIFIL; date of receipt by the Government. -/
  notificationReceived : Option Date := none
  /-- Art. 3(1)(b): date of an objection by the Government of Lebanon. -/
  objection : Option Date := none
  /-- Art. 3(1)(a)(ii), (iii): case-by-case and authorised by the Government of Lebanon or
      UNIFIL. -/
  caseByCase : Bool := false
  hostAuthorised : Bool := false
  /-- Art. 3(2): the goods are or will be used by UNIFIL, or procured for UNIFIL use. -/
  forUnifil : Bool := false

/-- Art. 3(3): authorisations only before the activity. -/
def ArmsCase.authorisedBefore (c : ArmsCase) : Bool :=
  match c.authorisedOn with
  | some a => decide (a < c.activityStart)
  | none => false

/-- Art. 3(1)(b): the authorisation for the Lebanese Armed Forces is given after the 14 days
    following receipt of the notification and no objection was raised within them. -/
def lafWindowOk (hol : List Date) (c : ArmsCase) : Bool :=
  match c.notificationReceived, c.authorisedOn with
  | some r, some a =>
      let last := periodEnd hol r (.days 14)
      decide (last < a.toDays)
        && (match c.objection with | some o => decide (last < o.toDays) | none => true)
  | _, _ => false

/-- Art. 2 with the derogations of Art. 3. -/
def armsLawful (hol : List Date) (c : ArmsCase) : Bool :=
  !c.lebanonNexus ||
    (c.authorisedBefore &&
      match c.recipient with
      | .militia => false
      | .other => c.notificationReceived.isSome && c.caseByCase && c.hostAuthorised
      | .laf => lafWindowOk hol c
      | .unifil | .unifilContributor => c.forUnifil)

/-- Art. 3(1)(a)(i): services to a militia are never authorised. -/
theorem militia_never (hol : List Date) (c : ArmsCase) (hn : c.lebanonNexus = true)
    (hr : c.recipient = .militia) : armsLawful hol c = false := by
  simp [armsLawful, hn, hr]

/-- Art. 3(3): an authorisation given after the activity has started is of no effect. -/
theorem arms_ex_post_unlawful (hol : List Date) (c : ArmsCase) (hn : c.lebanonNexus = true)
    {a : Date} (ha : c.authorisedOn = some a) (h : c.activityStart ≤ a) :
    armsLawful hol c = false := by
  have : ¬ a < c.activityStart := by
    show ¬ a.toDays < c.activityStart.toDays
    have : c.activityStart.toDays ≤ a.toDays := h
    omega
  simp [armsLawful, ArmsCase.authorisedBefore, hn, ha, this]

/-- Art. 3(1)(b): an objection of the Government of Lebanon within the 14 days defeats the
    authorisation. -/
theorem laf_objection_blocks (hol : List Date) (c : ArmsCase) (hr : c.recipient = .laf)
    {r o : Date} (hrec : c.notificationReceived = some r) (ho : c.objection = some o)
    (h : o.toDays ≤ periodEnd hol r (.days 14)) (hn : c.lebanonNexus = true) :
    armsLawful hol c = false := by
  have : ¬ periodEnd hol r (.days 14) < o.toDays := by omega
  cases ha : c.authorisedOn with
  | none => simp [armsLawful, ArmsCase.authorisedBefore, hn, ha]
  | some a => simp [armsLawful, lafWindowOk, hn, hr, hrec, ho, ha, this]

/-- Art. 3(2): the UNIFIL routes need no notification to the Government of Lebanon. -/
theorem unifil_no_notification (hol : List Date) (c : ArmsCase) (hr : c.recipient = .unifil)
    (hf : c.forUnifil = true) (hb : c.authorisedBefore = true) : armsLawful hol c = true := by
  simp [armsLawful, hr, hf, hb]

/-! ## Common provisions -/

/-- Scope: Art. 35 of 36/2012, Art. 7 of 1412/2006, Art. 18 of 2021/1275 and Art. 10 of
    305/2006 have the same five connecting factors as Art. 17 of 269/2014. -/
def applies : Reg269.Connection → Bool := Reg269.applies

/-- Circumvention: Art. 14(3), 27a of 36/2012, Art. 2(c) of 1412/2006, Art. 9 of 2021/1275,
    Art. 2(3) of 305/2006 ("knowingly and intentionally", which includes accepting the
    possibility of circumvention: C-72/11 Afrasiabi, EU:C:2011:874, paras. 66 to 68). -/
def circumvents : Reg269.Participation → Bool := Reg269.circumvents

/-- Liability for freezing in good faith: Art. 22 of 36/2012, Art. 10(1) of 2021/1275, Art. 6
    of 305/2006. -/
def liableForFreezing : Bool → Bool → Bool := Reg269.liableForFreezing

/-- Liability for infringing actions: Art. 28 of 36/2012, Art. 10(2) of 2021/1275 (no
    equivalent in 305/2006 or 1412/2006). -/
def liableForAction : Bool → Bool → Bool := Reg269.liableForAction

/-- A good-faith freeze does not give rise to liability without proved negligence. -/
theorem good_faith_not_liable : liableForFreezing true false = false := rfl

/-- The listing of `l` is active on `d` under the Syria regime (end date 1 June 2027). -/
def syriaActive (l : Reg269.Listing) (d : Date) : Bool := l.activeOn d syriaEnd

/-- Without a renewal, no Syria listing is active after 1 June 2027. -/
theorem syria_lapses (l : Reg269.Listing) {d : Date} (h : syriaEnd < d) :
    syriaActive l d = false :=
  Reg269.not_active_after_end l h

/-- Art. 1(1) and Annex I of Implementing Regulation 2025/408: the six entries deleted from
    Section B (Entities) of Annex II to Regulation 36/2012, by number. -/
def impl2025_408_deleted : List (Nat × String) :=
  [ (30, "Industrial Bank"), (31, "Popular Credit Bank"), (32, "Saving Bank"),
    (33, "Agricultural Cooperative Bank"), (38, "Central Bank of Syria"),
    (50, "Syrian Arab Airlines") ]

/-- Art. 1(2) and Annex II of 2025/408: the single entry of the inserted Annex IIb (list of
    Art. 14(2a)), with its reasons and date of listing. -/
structure AnnexIIbEntry where
  number : Nat
  name : String
  reasons : String
  listed : Date
  deriving DecidableEq, Repr

def impl2025_408_annexIIb : List AnnexIIbEntry :=
  [ ⟨1, "Central Bank of Syria", "Provides financial support to the Syrian regime.",
      ⟨2012, 2, 27⟩⟩ ]

/-- Art. 1 of 2025/408: the deletions match the recorded count, and the only entity moved to
    Annex IIb is the Central Bank of Syria, deleted from Annex II as entry 38 and keeping its
    2012 listing date. -/
theorem impl2025_408_consistent :
    some impl2025_408_deleted.length =
        ((amendments.find? (·.act == "2025/408")).map (·.entitiesDeleted)) ∧
      impl2025_408_annexIIb.map (·.name) = ["Central Bank of Syria"] ∧
      (38, "Central Bank of Syria") ∈ impl2025_408_deleted ∧
      impl2025_408_annexIIb.map (·.listed) = [centralBankListed] := by decide

/-! ### Art. 19 of 32021R1275: entry into force -/

/-- Art. 19 of 32021R1275: publication in the Official Journal on 2 August 2021. -/
def art19Publication : EuLaw.Time.Date := ⟨2021, 8, 2⟩

/-- Art. 19 of 32021R1275: entry into force on the day following its publication, that is 3 August 2021. -/
def art19EntryIntoForce : EuLaw.Time.Date := ⟨2021, 8, 3⟩

/-! ### Art. 37 of 32012R0036: entry into force -/

/-- Art. 37 of 32012R0036: publication in the Official Journal on 19 January 2012. -/
def art37Publication : EuLaw.Time.Date := ⟨2012, 1, 19⟩

/-- Art. 37 of 32012R0036: entry into force on the day of its publication, that is 19 January 2012. -/
def art37EntryIntoForce : EuLaw.Time.Date := ⟨2012, 1, 19⟩

/-! ### Art. 8 of 32006R1412: entry into force -/

/-- Art. 8 of 32006R1412: publication in the Official Journal on 27 September 2006. -/
def art8Publication : EuLaw.Time.Date := ⟨2006, 9, 27⟩

/-- Art. 8 of 32006R1412: entry into force on the day of its publication, that is 27 September 2006. -/
def art8EntryIntoForce : EuLaw.Time.Date := ⟨2006, 9, 27⟩

/-! ### Art. 11 of 32006R0305: entry into force -/

/-- Art. 11 of 32006R0305: publication in the Official Journal on 22 February 2006. -/
def art11Publication : EuLaw.Time.Date := ⟨2006, 2, 22⟩

/-- Art. 11 of 32006R0305: entry into force on the day of its publication, that is 22 February 2006. -/
def art11EntryIntoForce : EuLaw.Time.Date := ⟨2006, 2, 22⟩

/-! ### Art. 36 of 32012R0036: repeal -/

/-- Art. 36 of 32012R0036: Regulation (EU) No 442/2011 is repealed. -/
def art36Repealed : String := "Regulation (EU) No 442/2011"

/-! ### Implementing Regulation 2024/1517, Art. 1: the amendment of Annex II by entry number -/

/-- A section of Annex II to Regulation 36/2012. -/
inductive AnnexIISection where
  | persons | entities
  deriving DecidableEq, Repr

/-- An Annex II entry, identified by its section and number. -/
structure AnnexIIEntry where
  section_ : AnnexIISection
  number : Nat
  deriving DecidableEq, Repr

/-- Implementing Regulation 2024/1517, Annex, point (1)(i): the six entries deleted from
    Section A (persons): Nos 23, 41, 145, 227, 289 and 337. -/
def deleted2024_1517 : List AnnexIIEntry :=
  [23, 41, 145, 227, 289, 337].map (⟨.persons, ·⟩)

/-- Implementing Regulation 2024/1517, Annex, point (1)(ii): the 96 Section A entries
    replaced by new wording. -/
def replacedPersons2024_1517 : List Nat :=
  [3, 9, 14, 16, 20, 31, 33, 34, 37, 46, 48, 49, 51, 56, 58, 59, 64, 66, 77, 82, 87, 89, 91,
   93, 99, 102, 108, 112, 113, 126, 127, 130, 133, 134, 139, 146, 148, 151, 155, 158, 160, 162,
   163, 164, 165, 172, 188, 190, 193, 204, 206, 207, 209, 210, 211, 213, 218, 219, 221, 223,
   225, 230, 234, 238, 240, 246, 268, 271, 275, 276, 282, 284, 287, 290, 292, 294, 295, 298,
   300, 303, 305, 308, 310, 312, 318, 322, 329, 335, 336, 338, 339, 346, 348, 350, 351, 354]

/-- Implementing Regulation 2024/1517, Annex, points (1)(ii) and (2): the entries replaced,
    the 96 persons and Section B (entities) entry 95. -/
def replaced2024_1517 : List AnnexIIEntry :=
  replacedPersons2024_1517.map (⟨.persons, ·⟩) ++ [⟨.entities, 95⟩]

/-- What Art. 1 of Implementing Regulation 2024/1517 does to an entry of Annex II. -/
inductive EntryChange where
  | deleted | replaced | unchanged
  deriving DecidableEq, Repr

/-- Art. 1 of Implementing Regulation 2024/1517: Annex II is amended as set out in its Annex. -/
def change2024_1517 (e : AnnexIIEntry) : EntryChange :=
  if deleted2024_1517.contains e then .deleted
  else if replaced2024_1517.contains e then .replaced
  else .unchanged

/-- Applying Art. 1 of Implementing Regulation 2024/1517 to the list of entries of Annex II. -/
def apply2024_1517 (entries : List AnnexIIEntry) : List AnnexIIEntry :=
  entries.filter (fun e => !deleted2024_1517.contains e)

/-- The entry lists match the counts recorded in `amendments`. -/
theorem counts_2024_1517 : deleted2024_1517.length = 6 ∧ replacedPersons2024_1517.length = 96 :=
  ⟨rfl, rfl⟩

end EuLaw.Sanctions.Levant
