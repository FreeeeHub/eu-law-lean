import EuLawLean.Social.SocialSecurity
import EuLawLean.Time.Reg1182_71

/-!
# Offsetting of benefits not due, provisional payments and contributions: Regulation (EC)
No 987/2009, Title IV, Chapter III, Sections 1 and 2 (Arts. 71 to 74)

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>,
Arts. 71 to 74, in the consolidated text `02009R0987-20261101` retrieved from CELLAR, compared
with the previous consolidated text `02009R0987-20180101` and with the amending act, Regulation
(EU) 2026/2359 (`32026R2359`, Art. 2, points (34) and (35)). "Basic Regulation" means Regulation
(EC) No 883/2004, whose Art. 84 (collection of contributions and recovery of benefits) is the
legal basis of the chapter.

## Versions and dates

Regulation (EU) 2026/2359 replaced Art. 72(1) and the whole of Art. 73. Art. 97, second
paragraph, point (2)(q) and (r), applies the new Art. 72(1) and the new Art. 73 from
2 November 2028, and Art. 94a(2) keeps Art. 73 "in the version in force before 1 November 2026"
for "settlements of claims which started before 2 November 2028". So the version of Art. 73 is
selected by the date on which the settlement started (`settlementVersion`), with `versionOn` of
`EuLawLean/Social/SocialSecurity.lean`. Arts. 71, 72(2), 72(3) and 74 are unchanged since 2010.
Art. 93 (Arts. 87, 87a and 87b of the basic Regulation apply) adds nothing specific to recovery:
Art. 87b of the basic Regulation deals with acquired rights, periods and the applicable
legislation.

## What is modelled

1. Art. 71: offsetting first, recovery under Arts. 75 to 85 only for the remainder.
2. Art. 72(1) and (3): deduction from arrears or ongoing payments, within the limits of the
   legislation of the deducting institution (an input), and transfer of the amount deducted.
3. Art. 72(2): for invalidity, old-age and survivors' benefits, deduction from arrears only,
   with the two-month time limit for communicating the undue amount; after it, the arrears go
   to the person.
4. Which provision governs an overpayment: Art. 72(1), (2), (3) or Art. 73, in both versions.
   The new Art. 73 covers every retroactive change of the applicable legislation and every
   payment or receipt by an institution that was not competent; the old Art. 73 covered only
   provisional payments under Art. 6.
5. Art. 73 (both versions): statement of the amount (three months after the determination in
   the old text, six months in the new text), deduction of cash benefits from arrears first,
   then from ongoing payments, transfer of contributions on a request made within three months
   (from the determination in the old text, from the receipt of the statement in the new text)
   and refund of the excess to the person; new Art. 73(5) (national time limits are no ground
   for refusing the settlement) and Art. 73(6) (36-month limit in a procedure under Art. 5(5) or
   Art. 6(3)).
6. Art. 74: no costs for offsetting.

Arithmetic: amounts are natural numbers (for example cents); truncated subtraction is used only
where the minuend is known to be at least the subtrahend, or where the text gives zero.

## Assumptions (also stated at each definition)

* Time limits expressed in months ("within two months", "at the latest three months after",
  "within six months of") are computed under Regulation (EEC, Euratom) No 1182/71
  (`Reg1182_71.periodEnd`): the day of the event does not count and a period ending on a
  Saturday, Sunday or public holiday ends on the next working day. Public holidays are an input.
  The implementing Regulation does not refer to Regulation 1182/71; applying it follows the
  other modules of this repository that compute EU time limits (`PostingEnforcement`, `ELA`).
* Art. 72(2): the two months run from the day on which the institution due to pay the arrears
  informed the overpaying institution (the text: "After the latter institution has informed"),
  not from the receipt of that information.
* "Older than 36 months" (Art. 73(6)): the claim is older than 36 months from the day after the
  same date 36 months later (`Date.addMonths`), not from the anniversary itself. The age is
  counted from the date on which the benefit was paid or the contribution received (an input),
  since the text does not say from when.
* The limits that the legislation of the deducting institution sets on offsetting (Art. 72(1),
  (3), Art. 73) are an input: the total that may be deducted from ongoing payments.
* An overpayment that is both a provisional payment under Art. 6 (or by a non-competent
  institution) and a pension overpayment within Art. 72(2) is governed by Art. 73: the new
  Art. 72(1) says so expressly ("Unless otherwise provided for in Article 73"), and Art. 73 is
  read as the special rule in the old version too.
* Art. 73, old and new: if the competent institution does not request the transfer of
  contributions within the three months, the text gives no outcome; the model returns `none`.
* Art. 73(5) exists only in the new version; under the old version the Regulation did not
  exclude a refusal based on a national time limit, which the model lets operate as an input.

## Not modelled

Art. 72(3) eligibility of the body providing social welfare assistance to reclaim (an input);
Art. 73(2) (benefits in kind are reimbursed under Arts. 66 to 68, modelled with the
postponement of Art. 67(3) in `EuLawLean/Social/Reimbursements.lean`); Art. 73(7)
(agreements between Member States) and Art. 73(8) (detailed arrangements of the Administrative
Commission); the calculation "in accordance with national law" of the excess
of contributions refunded (new Art. 73(4)); interest. Cross-border recovery (Arts. 75 to 86a)
is in `EuLawLean/Social/CrossBorderRecovery.lean`.
-/

namespace EuLaw.Social.RecoveryAndOffsetting

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Social.SocialSecurity

/-! ## Art. 71: offsetting first, recovery for the remainder -/

/-- Art. 71: the part of a claim recovered by offsetting under Arts. 72 to 74, given the amount
    that offsetting can recover ("wherever possible"). -/
def offsetPart (claim offsettable : Nat) : Nat := min claim offsettable

/-- Art. 71: the remainder, recovered in accordance with Arts. 75 to 85. -/
def recoveryPart (claim offsettable : Nat) : Nat := claim - offsetPart claim offsettable

/-- Art. 71: offsetting and recovery together cover the whole claim, without double counting. -/
theorem art71_split (claim offsettable : Nat) :
    offsetPart claim offsettable + recoveryPart claim offsettable = claim := by
  simp only [offsetPart, recoveryPart]
  omega

/-- Art. 71: recovery under Arts. 75 to 85 is used only when offsetting cannot recover the
    whole claim, and then offsetting has been used to the full. -/
theorem art71_recovery_only_remainder (claim offsettable : Nat)
    (h : 0 < recoveryPart claim offsettable) : offsetPart claim offsettable = offsettable := by
  simp only [offsetPart, recoveryPart] at *
  omega

/-- Art. 71: when offsetting can recover the whole claim, nothing is left for recovery. -/
theorem art71_no_recovery (claim offsettable : Nat) (h : claim ≤ offsettable) :
    recoveryPart claim offsettable = 0 := by
  simp only [offsetPart, recoveryPart]
  omega

/-- Art. 74: no costs are payable where the debt is recovered by offsetting under Arts. 72 and
    73. Costs (Art. 85, an input here) can arise only for the part recovered under
    Arts. 75 to 85. -/
def costsPayable (claim offsettable recoveryCosts : Nat) : Nat :=
  if recoveryPart claim offsettable = 0 then 0 else recoveryCosts

/-- Art. 74: a claim recovered entirely by offsetting costs nothing. -/
theorem art74_no_costs (claim offsettable recoveryCosts : Nat) (h : claim ≤ offsettable) :
    costsPayable claim offsettable recoveryCosts = 0 := by
  simp [costsPayable, art71_no_recovery claim offsettable h]

/-! ## Which provision governs an overpayment -/

/-- The situation in which benefits were paid, or contributions received, unduly. -/
structure Undue where
  /-- Art. 6(2), (4) and (5): paid or received provisionally during a difference of views, the
      competent institution being identified afterwards (old Art. 73: "For the purposes of
      applying Article 6"). -/
  provisional : Bool := false
  /-- New Art. 73(1): a retroactive change of the applicable legislation, or another case in
      which an institution that was not competent paid or provided benefits, or received
      contributions, unduly. -/
  notCompetent : Bool := false
  /-- Art. 72(2): overpaid when awarding or reviewing invalidity benefits or old-age and
      survivors' pensions under Chapters 4 and 5 of Title III of the basic Regulation. -/
  pensionAward : Bool := false
  /-- Art. 72(3): social welfare assistance received during a period of entitlement to benefits
      under the legislation of another Member State. -/
  socialAssistance : Bool := false
  deriving DecidableEq, Repr

/-- The provision under which the overpayment is offset. -/
inductive Route where
  /-- Art. 72(1): general offsetting from arrears or ongoing payments, any branch. -/
  | general
  /-- Art. 72(2): offsetting from arrears of corresponding pension benefits. -/
  | pensionArrears
  /-- Art. 72(3): social welfare assistance. -/
  | socialAssistance
  /-- Art. 73: settlement between the institution that was not competent (or provisionally
      competent) and the institution identified as being competent. -/
  | settlement
  deriving DecidableEq, Repr

/-- Art. 73(1): the scope of Art. 73. Old version: provisional payments and contributions under
    Art. 6. New version (2 November 2028): retroactive change of the applicable legislation,
    including Art. 6(4) and (5), and any other case where an institution that was not competent
    paid benefits or received contributions unduly. -/
def art73Applies : Version → Undue → Bool
  | .current, u => u.provisional
  | .reformed, u => u.provisional || u.notCompetent

/-- Arts. 72 and 73: the provision that governs the overpayment. Social welfare assistance is
    not a social security benefit and has its own rule (Art. 72(3)); Art. 73 comes before
    Art. 72(1) and (2) (new Art. 72(1): "Unless otherwise provided for in Article 73";
    assumption: also in the old version); Art. 72(2) derogates from Art. 72(1). -/
def route (v : Version) (u : Undue) : Route :=
  if u.socialAssistance then .socialAssistance
  else if art73Applies v u then .settlement
  else if u.pensionAward then .pensionArrears
  else .general

/-- Arts. 72(1) and 73: benefits paid unduly by an institution that was not competent, outside
    a provisional payment under Art. 6, were offset under Art. 72(1) and are settled under
    Art. 73 from 2 November 2028. -/
theorem notCompetent_moves_to_art73 :
    route .current { notCompetent := true } = .general ∧
      route .reformed { notCompetent := true } = .settlement := by
  decide

/-- Art. 73: provisional payments under Art. 6 are settled under Art. 73 in both versions. -/
theorem provisional_settled (v : Version) (u : Undue) (hp : u.provisional = true)
    (hs : u.socialAssistance = false) : route v u = .settlement := by
  cases v <;> simp [route, art73Applies, hp, hs]

/-- Art. 72(2) never applies to an overpayment within Art. 73. -/
theorem pensionArrears_outside_art73 (v : Version) (u : Undue)
    (h : route v u = .pensionArrears) : art73Applies v u = false := by
  unfold route at h
  cases hs : u.socialAssistance <;> cases ha : art73Applies v u <;> simp_all

/-! ## Art. 72(1) and (3): offsetting from arrears or ongoing payments -/

/-- What the deducting institution pays to the person: arrears, and the part of ongoing
    payments that it may deduct "subject to the conditions and limits applying to this kind of
    offsetting procedure in accordance with the legislation it applies" (an input: the total
    deductible over the period considered). -/
structure Means where
  arrears : Nat
  ongoingDeductible : Nat
  deriving DecidableEq, Repr

/-- Art. 72(1) and (3): the amount deducted and transferred: the undue amount, within what the
    deducting institution can deduct. -/
def offsetAmount (undue : Nat) (m : Means) : Nat := min undue (m.arrears + m.ongoingDeductible)

/-- Art. 72(1): the request is possible only "within the terms and limits laid down in the
    legislation" applied by the institution that paid unduly (`requestAllowed`, an input); the
    deduction applies "regardless of the social security branch". -/
def art72_1Deduction (requestAllowed : Bool) (undue : Nat) (m : Means) : Nat :=
  if requestAllowed then offsetAmount undue m else 0

/-- Art. 72(3): the body that provided social welfare assistance may request the deduction if
    it is legally entitled to reclaim the benefits due to the person (`entitledToReclaim`) and
    the assistance was received during a period of entitlement to benefits under the
    legislation of the other Member State, of the person or, for a family member, of the
    insured person (`concurrentEntitlement`). The deduction is subject to the limits of the
    legislation of the deducting institution and the amount is transferred without delay. -/
def art72_3Deduction (entitledToReclaim concurrentEntitlement : Bool) (assistance : Nat)
    (m : Means) : Nat :=
  if entitledToReclaim && concurrentEntitlement then offsetAmount assistance m else 0

/-- Art. 72(1) and (3): never more than the undue amount is deducted. -/
theorem offsetAmount_le_undue (undue : Nat) (m : Means) : offsetAmount undue m ≤ undue :=
  Nat.min_le_left _ _

/-- Art. 72(1) and (3): never more than the deducting institution can deduct under its
    legislation. -/
theorem offsetAmount_le_means (undue : Nat) (m : Means) :
    offsetAmount undue m ≤ m.arrears + m.ongoingDeductible :=
  Nat.min_le_right _ _

/-- Art. 72(1): larger arrears or ongoing payments never reduce the amount offset. -/
theorem offsetAmount_mono (undue : Nat) (m m' : Means) (ha : m.arrears ≤ m'.arrears)
    (ho : m.ongoingDeductible ≤ m'.ongoingDeductible) :
    offsetAmount undue m ≤ offsetAmount undue m' := by
  simp only [offsetAmount]
  omega

/-! ## Art. 72(2): pension overpayments offset from arrears only -/

/-- Art. 72(2): a request to deduct an overpaid pension from the arrears owed by the institution
    of another Member State for corresponding benefits. -/
structure PensionArrearsCase where
  /-- The amount overpaid. -/
  undue : Nat
  /-- The arrears payable to the person by the other institution. -/
  arrears : Nat
  /-- The day on which the other institution informed the overpaying institution of the
      arrears. -/
  informed : Date
  /-- The day on which the other institution received the communication of the undue amount,
      if it did. -/
  communicated : Option Date
  deriving DecidableEq, Repr

/-- Art. 72(2): the overpaying institution communicates the undue amount "within two months"
    after being informed of the arrears; the day (as a day number) at whose end the time limit
    expires, under Regulation 1182/71. -/
def PensionArrearsCase.deadline (hol : List Date) (c : PensionArrearsCase) : Nat :=
  periodEnd hol c.informed (.months 2)

/-- Art. 72(2): the communication was received within the time limit. -/
def PensionArrearsCase.inTime (hol : List Date) (c : PensionArrearsCase) : Bool :=
  match c.communicated with
  | some d => decide (d.toDays ≤ c.deadline hol)
  | none => false

/-- Art. 72(2): the amount deducted from the arrears and transferred to the overpaying
    institution; only arrears are used, not ongoing payments. -/
def PensionArrearsCase.transferred (hol : List Date) (c : PensionArrearsCase) : Nat :=
  if c.inTime hol then min c.undue c.arrears else 0

/-- Art. 72(2): the arrears paid out to the person ("If the deadline expires, that institution
    shall without delay pay out the arrears to the person concerned"). -/
def PensionArrearsCase.paidToPerson (hol : List Date) (c : PensionArrearsCase) : Nat :=
  c.arrears - c.transferred hol

/-- Art. 72(2): the arrears are divided between the overpaying institution and the person. -/
theorem pensionArrears_split (hol : List Date) (c : PensionArrearsCase) :
    c.transferred hol + c.paidToPerson hol = c.arrears := by
  simp only [PensionArrearsCase.paidToPerson, PensionArrearsCase.transferred]
  split <;> omega

/-- Art. 72(2): a communication received after the two months, or never, leaves all the arrears
    to the person. -/
theorem pensionArrears_late (hol : List Date) (c : PensionArrearsCase)
    (h : c.inTime hol = false) : c.paidToPerson hol = c.arrears := by
  simp [PensionArrearsCase.paidToPerson, PensionArrearsCase.transferred, h]

/-- Art. 72(2): the deduction never exceeds the arrears, unlike Art. 72(1), which may also use
    ongoing payments. -/
theorem pensionArrears_le_arrears (hol : List Date) (c : PensionArrearsCase) :
    c.transferred hol ≤ c.arrears := by
  simp only [PensionArrearsCase.transferred]
  split <;> omega

/-! ## Art. 73: settlement between the non-competent and the competent institution -/

/-- Art. 94a(2): the version of Art. 73 that applies to a settlement of claims, from the date on
    which the settlement started: the old version for settlements started before
    2 November 2028, the new version (Art. 97, second paragraph, point (2)(r)) otherwise. -/
def settlementVersion (started : Date) : Version := versionOn started

/-- Art. 94a(2): a settlement started on 1 November 2028 stays under the old Art. 73; one
    started on 2 November 2028 is under the new one. -/
theorem settlementVersion_boundary :
    settlementVersion ⟨2028, 11, 1⟩ = .current ∧ settlementVersion ⟨2028, 11, 2⟩ = .reformed := by
  decide

/-- Art. 73(1): the time limit for the statement of the amount, in months: "at the latest three
    months after the applicable legislation has been determined or the institution responsible
    ... has been identified" (old), "within six months of the determination of the change in the
    applicable legislation or of the identification of the institution responsible" (new). -/
def statementMonths : Version → Nat
  | .current => 3
  | .reformed => 6

/-- Art. 73(1): the day (as a day number) at whose end the time limit for sending the statement
    expires, counted from the determination or identification (Regulation 1182/71). -/
def statementDeadline (hol : List Date) (v : Version) (determined : Date) : Nat :=
  periodEnd hol determined (.months (statementMonths v))

/-- Art. 73(1): the statement was sent in time. -/
def statementInTime (hol : List Date) (v : Version) (determined sent : Date) : Bool :=
  decide (sent.toDays ≤ statementDeadline hol v determined)

/-- Adding more months never goes back in time (in the order of `Date.key`). -/
theorem addMonths_key_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).key ≤ (d.addMonths n).key := by
  obtain ⟨_, _, _, _, h5⟩ := hd
  have h31 := daysInMonth_le d.year d.month
  have h1 := Nat.min_le_left d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  by_cases hmn : m = n
  · subst hmn; exact Nat.le_refl _
  · omega

/-- A longer period in months never ends earlier (Regulation 1182/71 rules included). -/
theorem periodEnd_months_le (hol : List Date) {e : Date} (he : e.Valid) {m n : Nat}
    (h : m ≤ n) (hm : 1 ≤ m) : periodEnd hol e (.months m) ≤ periodEnd hol e (.months n) := by
  have hk : (e.addMonths m).toDays ≤ (e.addMonths n).toDays :=
    Date.toDays_le_of_key_le (Date.addMonths_valid he m) (Date.addMonths_valid he n)
      (addMonths_key_le he h)
  have h1 := nextWorkingDay_mono hol hk
  have hn : 1 ≤ n := Nat.le_trans hm h
  unfold periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay, ge_iff_le, decide_eq_true hm,
    decide_eq_true hn, ite_true]
  omega

/-- Art. 73(1): six months never end before three months, so a statement in time under the old
    version is in time under the new one. -/
theorem statementInTime_reformed (hol : List Date) {determined : Date} (hd : determined.Valid)
    (sent : Date) (h : statementInTime hol .current determined sent = true) :
    statementInTime hol .reformed determined sent = true := by
  have hp := periodEnd_months_le hol hd (show 3 ≤ 6 by decide) (show 1 ≤ 3 by decide)
  unfold statementInTime statementDeadline statementMonths at *
  have h' := of_decide_eq_true h
  exact decide_eq_true (Nat.le_trans h' hp)

/-- Art. 73(1) (old) and (3) (new): cash benefits paid unduly are first deducted from the arrears
    of the corresponding benefits owed by the institution identified as being competent. -/
def fromArrears (undue arrears : Nat) : Nat := min undue arrears

/-- Art. 73(1), third subparagraph (old) and (3), second subparagraph (new): what exceeds the
    arrears is deducted from ongoing payments within the conditions and limits of the legislation
    of the competent institution. -/
def fromOngoing (undue : Nat) (m : Means) : Nat := min (undue - m.arrears) m.ongoingDeductible

/-- Art. 73: the amount of cash benefits deducted and transferred to the institution that paid
    unduly (both versions). -/
def cashSettled (undue : Nat) (m : Means) : Nat := fromArrears undue m.arrears + fromOngoing undue m

/-- Art. 73: deducting arrears first gives the same total as Art. 72(1), which leaves the order
    open. -/
theorem cashSettled_eq_offsetAmount (undue : Nat) (m : Means) :
    cashSettled undue m = offsetAmount undue m := by
  simp only [cashSettled, fromArrears, fromOngoing, offsetAmount]
  omega

/-- Art. 73: ongoing payments are touched only if the undue amount exceeds the arrears ("If the
    amount ... exceeds the amount of arrears ..., or if arrears do not exist"). -/
theorem ongoing_only_beyond_arrears (undue : Nat) (m : Means) (h : 0 < fromOngoing undue m) :
    m.arrears < undue ∧ fromArrears undue m.arrears = m.arrears := by
  simp only [fromOngoing, fromArrears] at *
  omega

/-- Art. 73(1), second subparagraph (old) and (3), first subparagraph (new): arrears that cover
    the undue amount settle it in full, without touching ongoing payments. -/
theorem arrears_suffice (undue : Nat) (m : Means) (h : undue ≤ m.arrears) :
    fromOngoing undue m = 0 ∧ cashSettled undue m = undue := by
  simp only [cashSettled, fromOngoing, fromArrears]
  omega

/-- Art. 73(2), second subparagraph (old) and (4), second subparagraph (new): the competent
    institution requests the transfer of contributions at the latest three months after the
    applicable legislation was determined (old) or after it received the statement of the amount
    (new). The day (as a day number) at whose end that time limit expires. -/
def contributionRequestDeadline (hol : List Date) (v : Version)
    (determined statementReceived : Date) : Nat :=
  match v with
  | .current => periodEnd hol determined (.months 3)
  | .reformed => periodEnd hol statementReceived (.months 3)

/-- Art. 73(2) (old) and (4) (new): the contributions received unduly (or provisionally) that
    are transferred to the competent institution, and the excess refunded to the person, when
    the competent institution requested the transfer in time. The transfer settles the
    contributions owed to the competent institution for the period (`owed`); they are deemed
    paid to it retroactively. Without a request in time the article gives no outcome
    (`none`). -/
def contributionSplit (requestedInTime : Bool) (received owed : Nat) : Option (Nat × Nat) :=
  if requestedInTime then some (min received owed, received - owed) else none

/-- Art. 73(2) and (4): every euro received unduly is either transferred to the competent
    institution or refunded to the person, and no more than the contributions owed is
    transferred. -/
theorem contributionSplit_sum (received owed t r : Nat)
    (h : contributionSplit true received owed = some (t, r)) : t + r = received ∧ t ≤ owed := by
  simp only [contributionSplit, ite_true, Option.some.injEq, Prod.mk.injEq] at h
  omega

/-- Art. 73(2), first subparagraph (old) and (4), first subparagraph (new): no refund to the
    person who paid before the institution has ascertained the amounts from the competent
    institution. -/
def mayRefundContributions (ascertained : Bool) : Bool := ascertained

/-- New Art. 73(6): in a procedure under Art. 5(5) or Art. 6(3) commenced on `commenced`, a
    claim is excluded when it is older than 36 months at that date, counted from `claimDate`
    (assumption: the date of the undue payment or receipt; the limit is passed from the day
    after the same date 36 months later). -/
def olderThan36Months (claimDate commenced : Date) : Bool :=
  decide (claimDate.addMonths 36 < commenced)

/-- Art. 73(5) and (6): must the institution identified as being competent settle the claim
    with the institution that was not competent?
    * New version: a national time limit is "not a valid ground for the refusal" (para. 5); only
      the 36-month limit of para. 6 excludes claims, and only in a procedure under Art. 5(5) or
      Art. 6(3) (`procedure`, the date on which it commenced).
    * Old version: the Regulation contained neither rule; a refusal on a national time limit
      (`nationalLimitBars`, an input) is not excluded by it. -/
def settlementDue (v : Version) (nationalLimitBars : Bool) (procedure : Option Date)
    (claimDate : Date) : Bool :=
  match v with
  | .current => !nationalLimitBars
  | .reformed =>
    match procedure with
    | some commenced => !olderThan36Months claimDate commenced
    | none => true

/-- New Art. 73(5): under the new version, national time limits make no difference. -/
theorem nationalLimit_irrelevant (b b' : Bool) (procedure : Option Date) (claimDate : Date) :
    settlementDue .reformed b procedure claimDate =
      settlementDue .reformed b' procedure claimDate :=
  rfl

/-- New Art. 73(6): outside a procedure under Art. 5(5) or Art. 6(3), no age limit applies. -/
theorem no_age_limit_outside_procedure (b : Bool) (claimDate : Date) :
    settlementDue .reformed b none claimDate = true := rfl

end EuLaw.Social.RecoveryAndOffsetting
