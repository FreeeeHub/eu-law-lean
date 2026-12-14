import EuLawLean.Time.Calendar
import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.OfficialJournal

/-!
# Interchange Fee Regulation: Regulation (EU) 2015/751

Regulation (EU) 2015/751 of the European Parliament and of the Council of 29 April 2015 on
interchange fees for card-based payment transactions (OJ L 123, 19.5.2015, p. 1),
ELI `https://eur-lex.europa.eu/eli/reg/2015/751/oj`.

Text used: the original text, CELEX 32015R0751, read from CELLAR on 11 December 2026. The only
consolidated version CELLAR lists is 02015R0751-20150519, dated the day of publication, and it is
not served; no English corrigendum (32015R0751R(01), R(02)) is served either. No repealing act is
recorded. The Regulation is
in force; its transitional options (Arts. 1(5), 3(3) and 16(2)) are spent.

Case law: *American Express*, C-304/16, judgment of 7 February 2018 (CELEX 62016CJ0304,
operative part read on CELLAR): under Art. 1(5) a three party scheme that issues cards with a
co-branding partner or through an agent is considered a four party scheme even where that
partner or agent does not act as an issuer within the meaning of Art. 2(2); the validity of
Art. 1(5) and Art. 2(18) was not affected.

## What is modelled

- Art. 1: scope (payer's and payee's payment service providers in the Union), the limited-use
  exclusions of Art. 1(2), the Chapter II exclusions of Art. 1(3) (commercial cards, cash
  withdrawals, three party schemes), Art. 1(4) (Art. 7 not for three party schemes), Art. 1(5)
  (three party schemes with licensees, co-branding partners or agents treated as four party,
  C-304/16; the domestic exemption until 9 December 2018 below a 3 % market share).
- Art. 2: debit, credit and prepaid card transactions (points 4, 5, 33 to 35),
  commercial cards (point 6), cross-border and domestic transactions (points 8, 9), the point of
  sale (point 29), interchange fee and net compensation (points 10, 11), three and four party
  schemes (points 17, 18), merchant service charge (point 12); the remaining points (acquirer,
  issuer, consumer, payer, payee, card-based transaction, instruments, co-badging and co-branding,
  and the general vocabulary) in the last section.
- Art. 3: the 0.2 % per transaction cap on debit card transactions (Art. 3(1)); the domestic
  options of Art. 3(2): a lower percentage with an optional fixed maximum (point (a)), a flat fee
  of at most EUR 0.05 (or its national currency equivalent at 8 June 2015, revised every five
  years) alone or with a percentage, subject to the 0.2 % scheme-wide proviso (point (b)); the
  weighted average of Art. 3(3) until 9 December 2020; the reference periods of Art. 3(4) and
  the information deadline of Art. 3(5).
- Art. 4: the 0.3 % per transaction cap on credit card transactions and the lower domestic cap.
- Art. 5: anti-circumvention, net compensation counted as part of the interchange fee.
- Arts. 6 to 12 (Chapter III, business rules): licensing (Art. 6), separation of scheme and
  processing (Art. 7, with its scope under Art. 1(4) and the EBA deadline of Art. 7(6)),
  co-badging and choice of brand (Art. 8, including the payer's override of the payee's
  priority selection), unblending (Art. 9), honour all cards (Art. 10), steering (Art. 11),
  information to the payee (Art. 12).
- Arts. 13 to 15: competent authorities, penalties and out-of-court redress, with their
  notification deadlines; Art. 16: universal cards and the 30 % share until 9 December 2016;
  Art. 17: review report by 9 June 2019 and the EUR 0.07 alternative of point (k); Art. 18: entry
  into force on 8 June 2015 and the staggered application dates.

## Units and rounding

Amounts are natural numbers in the minor unit of the currency (euro cents for the euro). Rates
are basis points (0.2 % = 20 bp). Cap tests are exact cross-multiplications
(`fee * 10000 ≤ bp * value`), so no rounding is involved. National choices (lower caps, the flat
fee in a non-euro currency, the universal card share) are parameters: no table of Member State
choices or exchange rates is encoded.

## Assumptions

1. "Until" a date (Arts. 1(5), 3(3), 16(2)) includes that date. The options are spent either
   way; the theorems at the end hold on both readings for any date after 9 December 2020.
2. The payer's payment service provider is the issuer and the payee's the acquirer (Art. 1(1)
   read with Art. 2(1) and (2)); a provider outside the Union is `none`.
3. Art. 2(29)(b) and (c) apply whenever the merchant has no fixed place of business, whatever the
   channel; otherwise the physical premises (face to face) or the fixed place of business
   (distance sales) count.
4. Art. 3(2)(a): a Member State may set a percentage of at most 0.2 % together with a fixed
   maximum amount ("the applicable percentage rate"); a cap equal to 0.2 % without a fixed
   maximum is simply Art. 3(1).
5. Art. 3(2)(b): the scheme-wide proviso ("provided always that the sum of interchange fees of
   the payment card scheme does not exceed 0,2 %") attaches to the combination of the flat fee
   with a percentage, as recital 22 explains; a flat fee alone is only limited per transaction.
   `flatOnly_alternative` shows what the other reading would add.
6. Arts. 3(2)(b) and 3(3) derogate from the per transaction cap of Art. 3(1) for domestic debit
   transactions (recitals 22 and 23); otherwise the flat fee for micropayments and the weighted
   average would have no effect.
7. Art. 5 and Art. 2(11): the net compensation is the payments, rebates and incentives the issuer
   receives less the fees it pays to the scheme (recital 31). A negative balance is not deducted
   from the explicit interchange fee (truncated subtraction). The Regulation gives no rule to
   allocate net compensation to single transactions, so Art. 5 is checked on aggregates over a
   period.
8. A three party scheme considered a four party scheme under Art. 1(5) is subject to Art. 7: the
   exclusion of Art. 1(4) only covers schemes that remain three party.
9. The share of Art. 16(2) is a share by value (recital 25: "the defined share of the total value
   of the transactions").
10. The exemption of Art. 1(5) second sentence is granted by the Member State (recital 28: "Member
    States may decide not to apply").
11. Art. 10(5): "newly issued" instruments are those issued on or after 9 June 2016, when Art. 10
    started to apply (Art. 18(2)).
12. Art. 3(2)(b): the five-yearly revision of the national currency equivalent counts from 8 June
    2015; revisions for a significant variation in exchange rates are extra events, a parameter.
13. Art. 17(k) (EUR 0.07 or 0.2 %, whichever is lower) is a topic of the review, not a rule in
    force; it is modelled only to compare it with Art. 3(1).
14. Art. 3(4) second sentence: "15 calendar months" and "three calendar months" before 9 December
    2015 are counted to the same day of the month (9 September 2014 and 9 September 2015). Read as
    whole calendar months, the period would run from 1 September 2014 to 31 August 2015. The period
    is spent and only the dates are modelled.
-/

namespace EuLaw.Finance.InterchangeFees

open EuLaw.Time EuLaw.Institutions

/-! ## Dates (Art. 18) and transitional deadlines -/

/-- Publication in the Official Journal (OJ L 123, 19.5.2015). -/
def published : Date := ⟨2015, 5, 19⟩
/-- Art. 18(1): entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2015, 6, 8⟩
/-- Art. 18(2): general date of application. -/
def generalApplication : Date := ⟨2015, 6, 8⟩
/-- Art. 18(2): Arts. 3, 4, 6 and 12 apply from 9 December 2015. -/
def capsApplication : Date := ⟨2015, 12, 9⟩
/-- Art. 18(2): Arts. 7, 8, 9 and 10 apply from 9 June 2016. -/
def businessRulesApplication : Date := ⟨2016, 6, 9⟩

/-- Art. 18(1): the twentieth day following publication on 19 May 2015 is 8 June 2015. -/
theorem art18_1_inForce : OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Art. 18(2): the general application date is the day of entry into force. -/
theorem generalApplication_eq_inForce : generalApplication = inForce := rfl

/-- Art. 18(2): the date from which each article applies. -/
def appliesFrom (art : Nat) : Date :=
  if art = 3 ∨ art = 4 ∨ art = 6 ∨ art = 12 then capsApplication
  else if art = 7 ∨ art = 8 ∨ art = 9 ∨ art = 10 then businessRulesApplication
  else generalApplication

/-- Whether article `art` applies on day `d` (Art. 18(2)). -/
def applies (art : Nat) (d : Date) : Bool := decide (appliesFrom art ≤ d)

/-- No article applies before entry into force. -/
theorem inForce_le_appliesFrom (art : Nat) : inForce ≤ appliesFrom art := by
  unfold appliesFrom
  split
  · decide
  · split <;> decide

/-- Art. 5 (anti-circumvention) applied from 8 June 2015, six months before the caps it protects
    (Arts. 3 and 4, from 9 December 2015). -/
theorem art5_before_caps :
    appliesFrom 5 = inForce ∧ appliesFrom 3 = capsApplication ∧ appliesFrom 4 = capsApplication ∧
      appliesFrom 5 < appliesFrom 3 := by decide

/-- Art. 1(5) second sentence: end of the domestic exemption for small three party schemes. -/
def threePartyExemptionEnd : Date := ⟨2018, 12, 9⟩
/-- Art. 3(3): end of the weighted average option for domestic debit card transactions. -/
def weightedAverageEnd : Date := ⟨2020, 12, 9⟩
/-- Art. 16(2): end of the option to treat a share of universal card transactions as credit. -/
def universalShareEnd : Date := ⟨2016, 12, 9⟩
/-- Art. 7(6): EBA to submit the draft regulatory technical standards by 9 December 2015. -/
def ebaRtsDeadline : Date := ⟨2015, 12, 9⟩
/-- Art. 13(4): notification of the competent authorities by 9 June 2016. -/
def authoritiesNotification : Date := ⟨2016, 6, 9⟩
/-- Art. 14(2): notification of the penalty rules by 9 June 2016. -/
def penaltiesNotification : Date := ⟨2016, 6, 9⟩
/-- Art. 15(2): notification of the out-of-court redress bodies by 9 June 2017. -/
def redressNotification : Date := ⟨2017, 6, 9⟩
/-- Art. 17: the Commission's review report by 9 June 2019. -/
def reviewReport : Date := ⟨2019, 6, 9⟩

/-- An option available "until" `last` is available on `d` (Assumption 1: inclusive). -/
def availableUntil (last d : Date) : Bool := decide (d ≤ last)

/-- Art. 7(6) and Art. 13(4) to 17: the deadlines in the order of the Regulation's timetable. -/
theorem deadlines_in_order :
    ebaRtsDeadline ≤ authoritiesNotification ∧ authoritiesNotification = penaltiesNotification ∧
      authoritiesNotification < universalShareEnd ∧ universalShareEnd < redressNotification ∧
      redressNotification < threePartyExemptionEnd ∧ threePartyExemptionEnd < reviewReport ∧
      reviewReport < weightedAverageEnd := by decide

/-! ## Places: cross-border and domestic transactions (Art. 2(8), (9), (29)) -/

/-- How a card-based payment transaction is initiated, for Art. 2(29). -/
inductive Channel where
  /-- At the physical premises of the merchant, in the given Member State. -/
  | premises (where_ : MemberState)
  /-- Distance sale or distance contract (Art. 2(29)(a), e-commerce). -/
  | distance
  deriving DecidableEq, Repr

/-- The addresses of a merchant relevant under Art. 2(29). -/
structure Merchant where
  fixedPlace : Option MemberState
  licence : Option MemberState
  taxAddress : MemberState
  deriving DecidableEq, Repr

/-- Art. 2(29): the point of sale. Physical premises; for distance sales the fixed place of
    business (point (a)); without a fixed place, the address of the business licence (point (b));
    without either, the address for tax correspondence (point (c)). Assumption 3. -/
def pointOfSale (m : Merchant) : Channel → MemberState
  | ch => match m.fixedPlace, m.licence with
    | some f, _ => match ch with
      | .premises p => p
      | .distance => f
    | none, some l => l
    | none, none => m.taxAddress

/-- Art. 2(29)(a): website or server locations play no role for distance sales. -/
theorem pointOfSale_distance (m : Merchant) (f : MemberState) (h : m.fixedPlace = some f) :
    pointOfSale m .distance = f := by
  simp [pointOfSale, h]

/-- Where the issuer, the acquirer and the point of sale are located (`none`: outside the
    Union, Assumption 2). -/
structure Places where
  issuer : Option MemberState
  acquirer : Option MemberState
  pointOfSale : MemberState
  deriving DecidableEq, Repr

/-- Art. 1(1): both the payer's and the payee's payment service providers are in the Union. -/
def Places.inUnion (p : Places) : Bool := p.issuer.isSome && p.acquirer.isSome

/-- Art. 2(8): issuer and acquirer in different Member States, or the instrument issued in a
    Member State other than that of the point of sale. -/
def Places.crossBorder (p : Places) : Bool :=
  p.issuer != p.acquirer || p.issuer != some p.pointOfSale

/-- Art. 2(9): domestic means not cross-border. -/
def Places.domestic (p : Places) : Bool := !p.crossBorder

/-- Art. 2(8) and (9): a transaction is domestic exactly when the issuer, the acquirer and the
    point of sale are all in the same Member State. -/
theorem domestic_iff (p : Places) :
    p.domestic = true ↔ p.issuer = some p.pointOfSale ∧ p.acquirer = some p.pointOfSale := by
  rcases p with ⟨i, a, s⟩
  simp only [Places.domestic, Places.crossBorder, Bool.not_eq_true', Bool.or_eq_false_iff,
    bne_eq_false_iff_eq]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h2, h1 ▸ h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1.trans h2.symm, h1⟩

/-- A domestic transaction is always within the scope of Art. 1(1). -/
theorem domestic_inUnion (p : Places) (h : p.domestic = true) : p.inUnion = true := by
  rw [domestic_iff] at h
  simp [Places.inUnion, h.1, h.2]

/-! ## Cards, transactions and schemes (Arts. 1 and 2) -/

/-- Art. 2(33) to (35): the categories of payment card (also the categories of Art. 10(2)). -/
inductive Category where
  | prepaid | debit | credit
  deriving DecidableEq, Repr

/-- Art. 2(4) and (5): the two kinds of card transaction. -/
inductive TxKind where
  | debit | credit
  deriving DecidableEq, Repr

/-- Art. 2(4): a prepaid card transaction is a debit card transaction. Art. 2(5): a credit card
    transaction is debited at a pre-agreed calendar month date in line with a prearranged credit
    facility, with or without interest, which includes deferred debit (charge) cards (recital
    17). -/
def Category.txKind : Category → TxKind
  | .prepaid => .debit
  | .debit => .debit
  | .credit => .credit

/-- Art. 2(6): the features that make a card a commercial card. -/
structure Holder where
  /-- Issued to an undertaking, a public sector entity or a self-employed natural person. -/
  businessHolder : Bool
  /-- Limited in use for business expenses. -/
  businessExpensesOnly : Bool
  /-- Payments charged directly to the account of that holder. -/
  chargedToBusinessAccount : Bool
  deriving DecidableEq, Repr

/-- Art. 2(6): all three conditions are needed. -/
def Holder.commercial (h : Holder) : Bool :=
  h.businessHolder && h.businessExpensesOnly && h.chargedToBusinessAccount

/-- Art. 2(6): a card issued to a company that employees may also use privately is not a
    commercial card. -/
theorem not_commercial_of_private_use (h : Holder) (hp : h.businessExpensesOnly = false) :
    h.commercial = false := by
  simp [Holder.commercial, hp]

/-- A payment card: its brand (Art. 2(30)), category, holder and whether the scheme can tell
    debit and credit transactions apart (Art. 16, universal cards). -/
structure Card where
  brand : Nat
  category : Category
  holder : Holder
  universal : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(2): instruments of limited use excluded from the whole Regulation. -/
inductive LimitedUse where
  /-- Point (a): usable only at the issuer's premises or in a limited network. -/
  | limitedNetwork
  /-- Point (b): a very limited range of goods or services. -/
  | limitedRange
  /-- Point (c): single Member State social or tax purpose instruments. -/
  | socialOrTax
  deriving DecidableEq, Repr

/-- Art. 1(3)(b): purchases and cash withdrawals. -/
inductive Operation where
  | purchase
  | atmWithdrawal
  | counterWithdrawal
  deriving DecidableEq, Repr

/-- The role of a co-branding partner or agent of a three party scheme (C-304/16). -/
inductive PartnerRole where
  | actsAsIssuer | notIssuer
  deriving DecidableEq, Repr

/-- Art. 2(17) and (18): the two models of payment card scheme. -/
inductive Scheme where
  | fourParty
  /-- A three party scheme, with the arrangements that matter under Art. 1(5). -/
  | threeParty (licensesPsps : Bool) (coBranding : List PartnerRole) (agents : List PartnerRole)
  deriving DecidableEq, Repr

/-- Art. 1(5) first sentence and Art. 2(18) second sentence: a three party scheme that licenses
    other payment service providers, or issues with a co-branding partner or through an agent, is
    considered a four party scheme. -/
def Scheme.deemedFourParty : Scheme → Bool
  | .fourParty => true
  | .threeParty l cb ag => l || !cb.isEmpty || !ag.isEmpty

/-- Whether the scheme is three party by its own structure (before Art. 1(5)). -/
def Scheme.isThreeParty : Scheme → Bool
  | .fourParty => false
  | .threeParty .. => true

/-- C-304/16, operative part 1: the partner's role is irrelevant; a single co-branding partner
    that does not act as an issuer already makes the scheme four party. -/
theorem coBranding_nonIssuer_fourParty (l : Bool) (rest ag : List PartnerRole) :
    (Scheme.threeParty l (.notIssuer :: rest) ag).deemedFourParty = true := by
  simp [Scheme.deemedFourParty]

/-- The same holds for an agent (C-304/16). -/
theorem agent_nonIssuer_fourParty (l : Bool) (cb rest : List PartnerRole) :
    (Scheme.threeParty l cb (.notIssuer :: rest)).deemedFourParty = true := by
  simp [Scheme.deemedFourParty]

/-- A card-based payment transaction. -/
structure Transaction where
  places : Places
  card : Card
  scheme : Scheme
  operation : Operation := .purchase
  limitedUse : Option LimitedUse := none
  /-- Value of the transaction, in minor units. -/
  value : Nat
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2): the Regulation applies. -/
def Transaction.inScope (t : Transaction) : Bool := t.places.inUnion && t.limitedUse.isNone

/-- Art. 16(1) with Art. 2(4) and (5): the kind of transaction for the caps. A domestic
    transaction with a universal card, not distinguishable by the scheme, follows the debit
    rules. -/
def Transaction.kind (t : Transaction) : TxKind :=
  if t.card.universal && t.places.domestic then .debit else t.card.category.txKind

/-- Art. 1(5) second sentence: the domestic exemption a Member State could grant, until 9 December
    2018, to a three party scheme treated as four party whose card transactions did not exceed
    3 % of the value of all card transactions in that Member State on a yearly basis
    (Assumptions 1 and 10). -/
structure ThreePartyExemption where
  granted : Bool
  schemeValue : Nat
  totalValue : Nat
  deriving DecidableEq, Repr

/-- Art. 1(5) second sentence: the exemption applies to the transaction on day `d`. -/
def ThreePartyExemption.applies (e : ThreePartyExemption) (t : Transaction) (d : Date) : Bool :=
  t.scheme.isThreeParty && t.places.domestic && availableUntil threePartyExemptionEnd d &&
    e.granted && decide (e.schemeValue * 100 ≤ 3 * e.totalValue)

/-- No exemption. -/
def noExemption : ThreePartyExemption := ⟨false, 0, 0⟩

/-- Art. 1(3) and (5): Chapter II (the caps) covers the transaction: in scope, not a commercial
    card (point (a)), not a cash withdrawal (point (b)), not a three party scheme (point (c))
    unless deemed four party, and not exempted under Art. 1(5) second sentence. -/
def Transaction.chapterII (t : Transaction) (e : ThreePartyExemption) (d : Date) : Bool :=
  t.inScope && !t.card.holder.commercial && t.operation == .purchase &&
    t.scheme.deemedFourParty && !e.applies t d

/-- Art. 1(3)(a): commercial card transactions are never capped. -/
theorem chapterII_not_commercial (t : Transaction) (e : ThreePartyExemption) (d : Date)
    (h : t.card.holder.commercial = true) : t.chapterII e d = false := by
  simp [Transaction.chapterII, h]

/-- Art. 1(3)(b): cash withdrawals are never capped. -/
theorem chapterII_purchase_only (t : Transaction) (e : ThreePartyExemption) (d : Date)
    (h : t.operation ≠ .purchase) : t.chapterII e d = false := by
  simp [Transaction.chapterII, h]

/-- Art. 1(3)(c): a pure three party scheme (no licensee, co-branding partner or agent) is not
    capped. -/
theorem chapterII_pure_threeParty (t : Transaction) (e : ThreePartyExemption) (d : Date)
    (h : t.scheme = .threeParty false [] []) : t.chapterII e d = false := by
  simp [Transaction.chapterII, h, Scheme.deemedFourParty]

/-- Art. 1(5): the exemption could never cover a cross-border transaction. -/
theorem exemption_domestic_only (e : ThreePartyExemption) (t : Transaction) (d : Date)
    (h : t.places.domestic = false) : e.applies t d = false := by
  simp [ThreePartyExemption.applies, h]

/-- Art. 1(5): the exemption has been spent since 10 December 2018. -/
theorem exemption_spent (e : ThreePartyExemption) (t : Transaction) (d : Date)
    (h : threePartyExemptionEnd < d) : e.applies t d = false := by
  have : availableUntil threePartyExemptionEnd d = false := by
    simp only [availableUntil, decide_eq_false_iff_not]
    exact fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [ThreePartyExemption.applies, this]

/-! ## Caps (Arts. 3 and 4) -/

/-- Art. 3(1): 0.2 % for debit card transactions. -/
def debitCapBp : Nat := 20
/-- Art. 4: 0.3 % for credit card transactions. -/
def creditCapBp : Nat := 30
/-- Art. 3(2)(b): EUR 0.05 per transaction, in euro cents. -/
def flatFeeEuroCents : Nat := 5

/-- A fee is within `bp` basis points of a value (exact cross-multiplication). -/
def withinBp (bp fee value : Nat) : Bool := decide (fee * 10000 ≤ bp * value)

/-- A lower rate is a stricter cap. -/
theorem withinBp_mono {a b : Nat} (hab : a ≤ b) (fee value : Nat) (h : withinBp a fee value = true) :
    withinBp b fee value = true := by
  simp only [withinBp, decide_eq_true_eq] at *
  exact Nat.le_trans h (Nat.mul_le_mul_right value hab)

/-- A lower fee stays within the cap. -/
theorem withinBp_fee_mono (bp : Nat) {f g : Nat} (hfg : f ≤ g) (value : Nat)
    (h : withinBp bp g value = true) : withinBp bp f value = true := by
  simp only [withinBp, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right 10000 hfg) h

/-- The largest fee within `bp` of `value` (rounded down to the minor unit). -/
def maxFee (bp value : Nat) : Nat := bp * value / 10000

/-- `maxFee` is the largest admissible fee. -/
theorem withinBp_iff_le_maxFee (bp fee value : Nat) :
    withinBp bp fee value = true ↔ fee ≤ maxFee bp value := by
  simp only [withinBp, maxFee, decide_eq_true_eq]
  exact (Nat.le_div_iff_mul_le (by decide)).symm

/-- Art. 3(2) and (3): the option a Member State chose for domestic debit card transactions. -/
inductive DebitOption where
  /-- No option: Art. 3(1) applies to domestic transactions as well. -/
  | standard
  /-- Art. 3(2)(a): a percentage (at most 0.2 %, Assumption 4) and an optional fixed maximum. -/
  | lowerPercent (bp : Nat) (fixedMax : Option Nat)
  /-- Art. 3(2)(b): a flat fee per transaction, possibly combined with a percentage (`bp = 0`:
      flat fee alone). -/
  | flat (fee : Nat) (bp : Nat)
  /-- Art. 3(3): a weighted average cap (at most 0.2 %), until 9 December 2020. -/
  | weightedAverage (bp : Nat)
  deriving DecidableEq, Repr

/-- The national choices relevant to the caps. -/
structure NationalChoices where
  debit : DebitOption := .standard
  /-- Art. 4 second sentence: the domestic credit cap (30 bp when no lower cap is set). -/
  creditBp : Nat := creditCapBp
  /-- Art. 3(2)(b): EUR 0.05, or the national currency equivalent on 8 June 2015 as revised. -/
  flatCeiling : Nat := flatFeeEuroCents
  /-- Art. 16(2): the share (in %) of domestic universal card transactions treated as credit. -/
  universalShare : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 3(2), 3(3), 4 and 16(2): the national choices are within what the Regulation allows on
    day `d`. -/
def NationalChoices.valid (c : NationalChoices) (d : Date) : Bool :=
  (match c.debit with
    | .standard => true
    | .lowerPercent bp _ => decide (bp ≤ debitCapBp)
    | .flat fee bp => decide (fee ≤ c.flatCeiling) && decide (bp ≤ debitCapBp)
    | .weightedAverage bp => decide (bp ≤ debitCapBp) && availableUntil weightedAverageEnd d) &&
  decide (c.creditBp ≤ creditCapBp) &&
  (c.universalShare == 0 || (decide (c.universalShare ≤ 30) && availableUntil universalShareEnd d))

/-- Per transaction test for a domestic debit card transaction under the chosen option. -/
def DebitOption.perTransaction : DebitOption → (fee value : Nat) → Bool
  | .standard, fee, value => withinBp debitCapBp fee value
  | .lowerPercent bp m, fee, value => withinBp bp fee value && m.all (fee ≤ ·)
  | .flat f bp, fee, value => decide (fee * 10000 ≤ f * 10000 + bp * value)
  | .weightedAverage _, _, _ => true

/-- Scheme-wide test over a year of domestic debit card transactions (total fees, total value):
    the proviso of Art. 3(2)(b) for a combined fee (Assumption 5) and the cap of Art. 3(3). -/
def DebitOption.aggregate : DebitOption → (totalFees totalValue : Nat) → Bool
  | .flat _ bp, tf, tv => bp == 0 || withinBp debitCapBp tf tv
  | .weightedAverage bp, tf, tv => withinBp bp tf tv
  | _, _, _ => true

/-- Arts. 3 and 4 (with Art. 16(1)): the per transaction test for a transaction covered by
    Chapter II. -/
def perTransactionOk (c : NationalChoices) (t : Transaction) (fee : Nat) : Bool :=
  match t.kind with
  | .debit => if t.places.domestic then c.debit.perTransaction fee t.value
              else withinBp debitCapBp fee t.value
  | .credit => withinBp (if t.places.domestic then min c.creditBp creditCapBp else creditCapBp)
                 fee t.value

/-- Art. 3(2)(a) implies Art. 3(1): a valid lower percentage option is always stricter. -/
theorem lowerPercent_implies_art3_1 {bp : Nat} (hbp : bp ≤ debitCapBp) (m : Option Nat)
    (fee value : Nat) (h : (DebitOption.lowerPercent bp m).perTransaction fee value = true) :
    withinBp debitCapBp fee value = true := by
  simp only [DebitOption.perTransaction, Bool.and_eq_true] at h
  exact withinBp_mono hbp fee value h.1

/-- Art. 3(2)(b) admits single transactions above 0.2 %: EUR 0.05 on a EUR 2 coffee is 2.5 %. -/
theorem flat_exceeds_art3_1 :
    (DebitOption.flat flatFeeEuroCents 0).perTransaction 5 200 = true ∧
      withinBp debitCapBp 5 200 = false := by decide

/-- Art. 3(2)(b): a flat fee of EUR 0.05 alone is at most 0.2 % exactly for transactions of at
    least EUR 25. -/
theorem flat_vs_percentage (value : Nat) :
    withinBp debitCapBp flatFeeEuroCents value = true ↔ 2500 ≤ value := by
  unfold withinBp debitCapBp flatFeeEuroCents
  rw [decide_eq_true_iff]
  omega

/-- Assumption 5, the other reading: if the scheme-wide proviso also bound a flat fee alone, a
    scheme whose domestic debit transactions average EUR 10 could not charge EUR 0.05 on each
    (0.5 % of the total). -/
theorem flatOnly_alternative :
    (DebitOption.flat 5 0).aggregate (5 * 1000) (1000 * 1000) = true ∧
      withinBp debitCapBp (5 * 1000) (1000 * 1000) = false := by decide

/-- Art. 4: a fee within the debit cap is within the credit cap. -/
theorem debit_compliant_credit_compliant (fee value : Nat)
    (h : withinBp debitCapBp fee value = true) : withinBp creditCapBp fee value = true :=
  withinBp_mono (by decide) fee value h

/-- Art. 4 second sentence: a domestic credit card transaction is never allowed more than 0.3 %,
    whatever the national choice. -/
theorem credit_cap_never_above (c : NationalChoices) (t : Transaction) (fee : Nat)
    (hk : t.kind = .credit) (h : perTransactionOk c t fee = true) :
    withinBp creditCapBp fee t.value = true := by
  simp only [perTransactionOk, hk] at h
  split at h
  · exact withinBp_mono (Nat.min_le_right _ _) fee t.value h
  · exact h

/-- Arts. 3(1) and 4: a cross-border transaction is never covered by a national option. -/
theorem crossBorder_ignores_choices (c c' : NationalChoices) (t : Transaction) (fee : Nat)
    (h : t.places.domestic = false) : perTransactionOk c t fee = perTransactionOk c' t fee := by
  simp [perTransactionOk, h]

/-! ### Aggregates: the weighted average of Art. 3(3) -/

/-- Total fees of a list of (fee, value) pairs. -/
def totalFees : List (Nat × Nat) → Nat
  | [] => 0
  | t :: ts => t.1 + totalFees ts

/-- Total value of a list of (fee, value) pairs. -/
def totalValue : List (Nat × Nat) → Nat
  | [] => 0
  | t :: ts => t.2 + totalValue ts

/-- Art. 3(3): a weighted average fee within `bp` of the average value is the same as total fees
    within `bp` of total value; so every set of transactions each within the cap is within the
    weighted average cap. -/
theorem perTransaction_implies_aggregate (bp : Nat) :
    ∀ txs : List (Nat × Nat), (∀ t ∈ txs, withinBp bp t.1 t.2 = true) →
      withinBp bp (totalFees txs) (totalValue txs) = true
  | [], _ => by simp [withinBp, totalFees, totalValue]
  | t :: ts, h => by
    have h1 := h t (by simp)
    have h2 := perTransaction_implies_aggregate bp ts (fun x hx => h x (by simp [hx]))
    unfold withinBp at h1 h2 ⊢
    rw [decide_eq_true_iff] at h1 h2 ⊢
    show (t.1 + totalFees ts) * 10000 ≤ bp * (t.2 + totalValue ts)
    rw [Nat.add_mul, Nat.mul_add]
    exact Nat.add_le_add h1 h2

/-- Art. 3(3): the converse fails. A scheme may charge 1 % on a EUR 10 transaction if it charges
    nothing on EUR 90 of others. -/
theorem aggregate_not_perTransaction :
    withinBp debitCapBp (totalFees [(10, 1000), (0, 9000)]) (totalValue [(10, 1000), (0, 9000)])
        = true ∧ withinBp debitCapBp 10 1000 = false := by decide

/-- Art. 3(3): scaling fees and values by the number of transactions `n` leaves the test unchanged (`n > 0`). -/
theorem withinBp_scale (bp fee value n : Nat) (hn : 0 < n) :
    withinBp bp (n * fee) (n * value) = withinBp bp fee value := by
  have key : n * fee * 10000 ≤ bp * (n * value) ↔ fee * 10000 ≤ bp * value := by
    rw [Nat.mul_assoc, Nat.mul_left_comm bp]
    exact ⟨fun h => Nat.le_of_mul_le_mul_left h hn, fun h => Nat.mul_le_mul_left n h⟩
  unfold withinBp
  by_cases h : fee * 10000 ≤ bp * value
  · rw [decide_eq_true h, decide_eq_true (key.mpr h)]
  · rw [decide_eq_false h, decide_eq_false (fun h' => h (key.mp h'))]

/-- Art. 3(3): the weighted average option has been spent since 10 December 2020. -/
theorem weightedAverage_spent (c : NationalChoices) (bp : Nat) (d : Date)
    (hc : c.debit = .weightedAverage bp) (hd : weightedAverageEnd < d) : c.valid d = false := by
  have : availableUntil weightedAverageEnd d = false := by
    simp only [availableUntil, decide_eq_false_iff_not]
    exact fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd h')
  simp [NationalChoices.valid, hc, this]

/-! ### Reference periods and information (Art. 3(4) and (5)) -/

/-- Art. 3(4): the values of calendar year `y` are applied from 1 April of year `y + 1`. -/
def valuesApplyFrom (y : Nat) : Date := ⟨y + 1, 4, 1⟩

/-- Art. 3(5): the information for reference year `y` must reach the competent authority before
    1 March of year `y + 1` (this date excluded). -/
def informationDeadline (y : Nat) : Date := ⟨y + 1, 3, 1⟩

/-- Art. 3(4) second sentence: the first reference period ran from 15 calendar months to three
    calendar months before 9 December 2015, the application date of Art. 3. -/
def firstPeriodStart : Date := ⟨2014, 9, 9⟩
/-- End of the first reference period. -/
def firstPeriodEnd : Date := ⟨2015, 9, 9⟩

/-- Art. 3(4): the first reference period, checked against the application date. -/
theorem firstPeriod_dates :
    firstPeriodStart.addMonths 15 = appliesFrom 3 ∧ firstPeriodEnd.addMonths 3 = appliesFrom 3 := by
  decide

/-- Art. 3(4) and (5): the information is due before the values start to apply. -/
theorem information_before_application (y : Nat) : informationDeadline y < valuesApplyFrom y := by
  show (informationDeadline y).toDays < (valuesApplyFrom y).toDays
  simp [informationDeadline, valuesApplyFrom, Date.toDays, daysBeforeMonth, daysInMonth]

/-- Art. 3(2)(b): the `k`-th five-yearly revision of the national currency equivalent of EUR 0.05
    (Assumption 12). -/
def conversionRevision (k : Nat) : Date := ⟨2015 + 5 * k, 6, 8⟩

/-- The next scheduled revision after 11 December 2026 is due on 8 June 2030. -/
theorem next_revision_2030 :
    conversionRevision 2 < ⟨2026, 12, 11⟩ ∧ ⟨2026, 12, 11⟩ < conversionRevision 3 ∧
      conversionRevision 3 = ⟨2030, 6, 8⟩ := by decide

/-! ## Anti-circumvention (Art. 5, Art. 2(10) and (11)) -/

/-- What an issuer receives and pays in relation to card-based payment transactions over a
    period. -/
structure IssuerFlows where
  /-- Explicit interchange fees received. -/
  interchange : Nat
  /-- Payments, rebates or incentives from the scheme, the acquirer or any other intermediary. -/
  received : Nat
  /-- Fees paid by the issuer to the scheme. -/
  paid : Nat
  deriving DecidableEq, Repr

/-- Art. 2(11) and recital 31: the net compensation (Assumption 7). -/
def IssuerFlows.netCompensation (f : IssuerFlows) : Nat := f.received - f.paid

/-- Art. 5 and Art. 2(10): the interchange fee for the caps includes the net compensation. -/
def IssuerFlows.effectiveFee (f : IssuerFlows) : Nat := f.interchange + f.netCompensation

/-- Art. 5: the caps checked on the effective fee over the period. -/
def art5Ok (bp : Nat) (f : IssuerFlows) (value : Nat) : Bool :=
  withinBp bp f.effectiveFee value

/-- Art. 5: complying with the effective fee implies complying with the explicit fee. -/
theorem art5_implies_explicit (bp value : Nat) (f : IssuerFlows) (h : art5Ok bp f value = true) :
    withinBp bp f.interchange value = true :=
  withinBp_fee_mono bp (Nat.le_add_right _ _) value h

/-- Art. 5: the converse fails. An issuer charging exactly 0.2 % that also receives a volume
    rebate of 0.05 % from the scheme breaches the debit cap. -/
theorem net_compensation_can_breach :
    withinBp debitCapBp 2000 1000000 = true ∧
      art5Ok debitCapBp ⟨2000, 500, 0⟩ 1000000 = false := by decide

/-- Assumption 7: fees paid to the scheme can offset incentives but never the explicit fee. -/
theorem effectiveFee_ge (f : IssuerFlows) : f.interchange ≤ f.effectiveFee :=
  Nat.le_add_right _ _

/-! ## Universal cards (Art. 16) -/

/-- Art. 16(2): the scheme-wide cap, in hundredths of a basis point, when a share `s` % (by
    value, Assumption 9) of domestic universal card transactions is treated as credit. -/
def universalBlendedCap (s : Nat) : Nat := s * creditCapBp + (100 - s) * debitCapBp

/-- Art. 16(2): the scheme-wide test for domestic universal card transactions. -/
def universalOk (s totalFee totalValue : Nat) : Bool :=
  decide (totalFee * 10000 * 100 ≤ universalBlendedCap s * totalValue)

/-- Art. 16(1): without a share, the blended cap is the debit cap. -/
theorem universal_zero : universalBlendedCap 0 = debitCapBp * 100 := rfl

/-- Art. 16(2): with the maximum share of 30 %, the blended cap is 0.23 %. -/
theorem universal_thirty : universalBlendedCap 30 = 2300 := rfl

/-- Art. 16(2): the blended cap is never above 0.23 % for a valid share. -/
theorem universalBlendedCap_le (s : Nat) (hs : s ≤ 30) : universalBlendedCap s ≤ 2300 := by
  simp only [universalBlendedCap, creditCapBp, debitCapBp]
  omega

/-- Art. 16(2): the share option has been spent since 10 December 2016. -/
theorem universalShare_spent (c : NationalChoices) (d : Date) (hs : c.universalShare ≠ 0)
    (hd : universalShareEnd < d) : c.valid d = false := by
  have : availableUntil universalShareEnd d = false := by
    simp only [availableUntil, decide_eq_false_iff_not]
    exact fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd h')
  simp [NationalChoices.valid, this, hs]

/-! ## Licensing (Art. 6) -/

/-- A rule in a licensing agreement or in scheme rules for issuing or acquiring. -/
structure LicensingRule where
  /-- Member States where the licensee may issue or acquire (`none`: the whole Union). -/
  territory : Option (List MemberState)
  /-- A country-specific licence is required to operate cross-border. -/
  countryLicence : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): territorial restrictions within the Union and country-specific licences
    for cross-border operation are prohibited. -/
def LicensingRule.prohibited (r : LicensingRule) : Bool :=
  r.territory.isSome || r.countryLicence

/-- Art. 6: the only lawful licensing rule is Union-wide with a single licence. -/
theorem licensing_lawful_iff (r : LicensingRule) :
    r.prohibited = false ↔ r.territory = none ∧ r.countryLicence = false := by
  rcases r with ⟨t, c⟩
  cases t <;> simp [LicensingRule.prohibited]

/-! ## Separation of scheme and processing (Art. 7) -/

/-- The conduct of a payment card scheme and its processing entities relevant to Art. 7. -/
structure Separation where
  /-- Art. 7(1)(a): independent accounting, organisation and decision-making. -/
  independentAccounting : Bool
  independentOrganisation : Bool
  independentDecisions : Bool
  /-- Art. 7(1)(b): bundled prices or cross-subsidies. -/
  bundledPrices : Bool
  crossSubsidy : Bool
  /-- Art. 7(1)(c): discrimination in favour of subsidiaries or shareholders, or tying. -/
  discriminates : Bool
  tying : Bool
  /-- Art. 7(3): authorisation and clearing may be processed by different entities. -/
  splitProcessingAllowed : Bool
  /-- Art. 7(4): territorial discrimination in processing rules. -/
  territorialDiscrimination : Bool
  /-- Art. 7(5): processors interoperable through international or European standards, and no
      scheme rules restricting interoperability. -/
  interoperable : Bool
  restrictsInteroperability : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1), (3), (4) and (5): all requirements met. -/
def Separation.compliant (s : Separation) : Bool :=
  s.independentAccounting && s.independentOrganisation && s.independentDecisions &&
    !s.bundledPrices && !s.crossSubsidy && !s.discriminates && !s.tying &&
    s.splitProcessingAllowed && !s.territorialDiscrimination && s.interoperable &&
    !s.restrictsInteroperability

/-- Art. 1(4) with Art. 18(2): Art. 7 applies to the scheme on day `d` (Assumption 8). -/
def art7Applies (s : Scheme) (d : Date) : Bool := s.deemedFourParty && applies 7 d

/-- Art. 7(2): the competent authority that may require an independent compliance report is that
    of the Member State of the scheme's registered office. -/
def art7ReportAuthority (registeredOffice : MemberState) : MemberState := registeredOffice

/-- Art. 1(4): Art. 7 never applies to a three party scheme with no licensee, co-branding
    partner or agent. -/
theorem art7_not_pure_threeParty (d : Date) :
    art7Applies (.threeParty false [] []) d = false := by
  simp [art7Applies, Scheme.deemedFourParty]

/-- Art. 7(1)(b): bundled pricing alone is a breach. -/
theorem bundled_breach (s : Separation) (h : s.bundledPrices = true) : s.compliant = false := by
  simp [Separation.compliant, h]

/-- Art. 7(6): the EBA deadline coincided with the application of Arts. 3, 4, 6 and 12, six
    months before Art. 7 itself applied. -/
theorem eba_before_art7 : ebaRtsDeadline = appliesFrom 6 ∧ ebaRtsDeadline < appliesFrom 7 := by
  decide

/-! ## Co-badging and choice of brand (Art. 8) -/

/-- Scheme rules and practices relevant to co-badging. -/
structure CoBadging where
  /-- Art. 8(1): rules hindering co-badging. -/
  hindersCoBadging : Bool
  /-- Art. 8(3): differences in treatment of issuers or acquirers not objectively justified or
      discriminatory. -/
  unjustifiedDifference : Bool
  /-- Art. 8(5): discriminatory routing or technical requirements. -/
  discriminatoryRouting : Bool
  /-- Art. 8(6): automatic mechanisms inserted by schemes, issuers, acquirers, processors or
      technical providers that limit the choice of brand. -/
  limitingMechanism : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1), (3), (5) and (6) first subparagraph. -/
def CoBadging.compliant (c : CoBadging) : Bool :=
  !c.hindersCoBadging && !c.unjustifiedDifference && !c.discriminatoryRouting &&
    !c.limitingMechanism

/-- Art. 8(2): when the provider offers co-badging, the consumer may require it, and must have
    received clear information on all brands in good time before signing. -/
def art8_2Ok (offered requested granted informedBeforeSigning : Bool) : Bool :=
  (!(offered && requested) || granted) && informedBeforeSigning

/-- Art. 8(4): a scheme may impose reporting duties or fees only for transactions in which it is
    used, even when its brand is on the device. -/
def mayChargeFor (schemeBrand usedBrand : Nat) : Bool := schemeBrand == usedBrand

/-- Art. 8(6): the brand used for a transaction with a co-badged instrument. `available` lists
    the brands on the instrument that the payee accepts; the payee may set a priority, which the
    payer may override. -/
def selectBrand (available : List Nat) (payeePriority payerChoice : Option Nat) : Option Nat :=
  match payerChoice with
  | some b => if b ∈ available then some b else none
  | none => match payeePriority with
    | some p => if p ∈ available then some p else available.head?
    | none => available.head?

/-- Art. 8(6) second subparagraph: the payer's choice among the accepted brands always prevails
    over the payee's priority selection. -/
theorem payer_overrides (available : List Nat) (prio : Option Nat) (b : Nat) (h : b ∈ available) :
    selectBrand available prio (some b) = some b := by
  simp [selectBrand, h]

/-- Art. 8(4): a scheme cannot charge for a transaction routed through another brand. -/
theorem no_fee_other_brand (s u : Nat) (h : s ≠ u) : mayChargeFor s u = false := by
  simp [mayChargeFor, h]

/-! ## Unblending (Art. 9) -/

/-- Art. 9(1): separate merchant service charges are required for two card products of different
    category or brand with different interchange fee levels, unless the payee asked in writing
    for blended charges. -/
def separateChargesRequired (brand₁ brand₂ : Nat) (cat₁ cat₂ : Category) (fee₁ fee₂ : Nat)
    (writtenBlendRequest : Bool) : Bool :=
  (brand₁ != brand₂ || cat₁ != cat₂) && fee₁ != fee₂ && !writtenBlendRequest

/-- Art. 9(2): the agreement specifies the merchant service charge, interchange fee and scheme
    fee for each category and brand unless the payee later asks otherwise in writing. -/
def agreementDetailRequired (laterWrittenRequest : Bool) : Bool := !laterWrittenRequest

/-- Art. 9(1): a written request for blended pricing removes the duty. -/
theorem blend_on_request (b₁ b₂ : Nat) (c₁ c₂ : Category) (f₁ f₂ : Nat) :
    separateChargesRequired b₁ b₂ c₁ c₂ f₁ f₂ true = false := by
  simp [separateChargesRequired]

/-! ## Honour All Cards (Art. 10) -/

/-- A card product as seen by a payee: issuer, brand, category, whether it is a consumer card and
    whether its interchange fees are regulated under Chapter II. -/
structure Product where
  issuer : Nat
  brand : Nat
  category : Category
  consumer : Bool
  regulated : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1) to (3): may a scheme or provider oblige a payee accepting `accepted` also to accept
    `required`? Only for consumer instruments of the same brand and category subject to Chapter II
    (Art. 10(2)), or for the same product from another issuer (honour all issuers, Art. 10(3)). -/
def honourRuleAllowed (accepted required : Product) : Bool :=
  (accepted.brand == required.brand && accepted.category == required.category &&
      accepted.consumer && required.consumer && accepted.regulated && required.regulated) ||
    ({ accepted with issuer := required.issuer } == required)

/-- Art. 10(1): a payee accepting debit cards cannot be forced to accept credit cards. -/
theorem debit_not_forced_credit (a r : Product) (ha : a.category = .debit)
    (hr : r.category = .credit) : honourRuleAllowed a r = false := by
  rcases a with ⟨ai, ab, ac, acons, areg⟩
  rcases r with ⟨ri, rb, rc, rcons, rreg⟩
  simp only at ha hr
  subst ha hr
  simp [honourRuleAllowed]

/-- Art. 10(1) and (2): a payee accepting only consumer cards cannot be forced to accept
    commercial cards. -/
theorem consumer_not_forced_commercial (a r : Product) (ha : a.consumer = true)
    (hr : r.consumer = false) : honourRuleAllowed a r = false := by
  rcases a with ⟨ai, ab, ac, acons, areg⟩
  rcases r with ⟨ri, rb, rc, rcons, rreg⟩
  simp only at ha hr
  subst ha hr
  simp [honourRuleAllowed]

/-- Art. 10(3): a scheme or provider may always require a payee not to refuse a card because of
    the identity of its issuer, when it accepts the same product from another issuer. -/
theorem honour_all_issuers (a : Product) (i : Nat) :
    honourRuleAllowed a { a with issuer := i } = true := by
  simp [honourRuleAllowed]

/-- Art. 10(4): where a payee not accepting all cards of a scheme must inform consumers: at the
    entrance and at the till, or for distance sales on its website or other medium in good time
    before the purchase. -/
def art10_4Ok (distanceSale atEntrance atTill online inGoodTime : Bool) : Bool :=
  if distanceSale then online && inGoodTime else atEntrance && atTill

/-- Art. 10(5): instruments are electronically identifiable; newly issued ones (Assumption 11)
    also visibly. -/
def art10_5Ok (issued : Date) (electronic visible : Bool) : Bool :=
  electronic && (decide (issued < businessRulesApplication) || visible)

/-! ## Steering (Art. 11) -/

/-- Rules in licensing agreements, scheme rules or acquiring agreements, for Art. 11. -/
inductive SteeringRule where
  /-- Preventing payees from steering consumers to a preferred instrument (Art. 11(1)). -/
  | noSteering
  /-- Preventing payees from treating one scheme's instruments more or less favourably
      (Art. 11(1) second sentence). -/
  | equalTreatment
  /-- Preventing payees from informing payers about interchange fees and merchant service charges
      (Art. 11(2)). -/
  | noFeeInformation
  /-- Any other rule, outside Art. 11. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): prohibited rules. Art. 11(3) leaves the rules on charges and reductions of
    the payment services and consumer rights directives untouched; they are not modelled. -/
def SteeringRule.prohibited : SteeringRule → Bool
  | .other => false
  | _ => true

/-! ## Information to the payee (Art. 12) -/

/-- What the payee's provider gives after a transaction. -/
structure PayeeInfo where
  reference : Bool
  amountInAccountCurrency : Bool
  /-- Charges, with the merchant service charge and the interchange fee shown separately. -/
  chargesSeparate : Bool
  aggregated : Bool
  priorExplicitConsent : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1): the three items, aggregation only with the payee's prior and explicit consent. -/
def PayeeInfo.ok (i : PayeeInfo) : Bool :=
  i.reference && i.amountInAccountCurrency && i.chargesSeparate &&
    (!i.aggregated || i.priorExplicitConsent)

/-- Art. 12(2): periodic provision, if agreed, at least once a month, in a form the payee can
    store and reproduce unchanged. -/
def periodicOk (intervalMonths : Nat) (storable : Bool) : Bool :=
  decide (1 ≤ intervalMonths) && decide (intervalMonths ≤ 1) && storable

/-- Art. 12(2): a quarterly statement is not enough. -/
theorem quarterly_not_ok : periodicOk 3 true = false := by decide

/-! ## Enforcement (Arts. 13 to 15) -/

/-- A Member State's implementation of Arts. 13 to 15. -/
structure Enforcement where
  /-- Art. 13(1) to (3): one or more competent authorities, possibly existing bodies. -/
  authorities : List Nat
  powers : Bool
  /-- Art. 13(5) and (6): adequate resources, effective monitoring including circumvention. -/
  resources : Bool
  monitoring : Bool
  authoritiesNotified : Option Date
  /-- Art. 14(1): penalty rules, notified under Art. 14(2). -/
  penalties : Bool
  penaltiesNotified : Option Date
  /-- Art. 15(1): independent out-of-court bodies for disputes between payees and their
      providers, notified under Art. 15(2). -/
  redressBodies : List Nat
  redressIndependent : Bool
  redressNotified : Option Date
  deriving DecidableEq, Repr

/-- Notified by the deadline. -/
def notifiedBy (deadline : Date) : Option Date → Bool
  | some d => decide (d ≤ deadline)
  | none => false

/-- Arts. 13, 14 and 15 complied with on time. -/
def Enforcement.compliant (e : Enforcement) : Bool :=
  !e.authorities.isEmpty && e.powers && e.resources && e.monitoring &&
    notifiedBy authoritiesNotification e.authoritiesNotified &&
    e.penalties && notifiedBy penaltiesNotification e.penaltiesNotified &&
    !e.redressBodies.isEmpty && e.redressIndependent &&
    notifiedBy redressNotification e.redressNotified

/-- Art. 15: the redress procedure covers disputes between payees and their own payment service
    providers. -/
inductive Dispute where
  | payeeVsProvider | payerVsProvider | payeeVsPayer
  deriving DecidableEq, Repr

/-- Art. 15(1): disputes within the redress procedure. -/
def Dispute.inArt15 : Dispute → Bool
  | .payeeVsProvider => true
  | _ => false

/-! ## Review (Art. 17) -/

/-- Art. 17(k): the alternative debit cap the review had to consider, the lower of EUR 0.07 and
    0.2 % (Assumption 13: not law in force). -/
def art17kCap (value : Nat) : Nat := min 7 (maxFee debitCapBp value)

/-- Art. 17(k): the alternative would only lower fees on debit transactions above EUR 35. -/
theorem art17k_vs_art3_1 :
    art17kCap 3500 = maxFee debitCapBp 3500 ∧ art17kCap 10000 < maxFee debitCapBp 10000 := by
  decide

/-! ## The state of the law on 11 December 2026 -/

/-- Every transitional option has lapsed: Arts. 1(5) second sentence, 3(3) and 16(2). -/
theorem transitional_options_spent :
    availableUntil threePartyExemptionEnd ⟨2026, 12, 11⟩ = false ∧
      availableUntil weightedAverageEnd ⟨2026, 12, 11⟩ = false ∧
      availableUntil universalShareEnd ⟨2026, 12, 11⟩ = false := by decide

/-- Every article applies on 11 December 2026. -/
theorem all_apply_2026 (art : Nat) : applies art ⟨2026, 12, 11⟩ = true := by
  unfold applies appliesFrom
  split
  · decide
  · split <;> decide

/-! ## The remaining definitions of Art. 2

Art. 2 is now covered in full: the points not used by the caps and business rules above are
modelled here as predicates over a small vocabulary of actors and instruments. -/

/-- Art. 2(24): a payment service provider is authorised for the payment services of the Annex
    to Directive 2007/64/EC or recognised as an electronic money issuer; Art. 2(1) and (2): it
    acts as acquirer when it contracts with a payee to accept and process card-based payment
    transactions, as issuer when it contracts to provide a payer with a payment instrument.
    "A payment service provider can be an issuer or an acquirer or both." -/
structure Provider where
  authorisedPSD : Bool
  eMoneyIssuer : Bool
  contractsWithPayeeToAccept : Bool
  contractsToProvideInstrumentToPayer : Bool
  deriving DecidableEq, Repr

/-- Art. 2(24). -/
def Provider.isPSP (p : Provider) : Bool := p.authorisedPSD || p.eMoneyIssuer

/-- Art. 2(1). -/
def Provider.isAcquirer (p : Provider) : Bool := p.isPSP && p.contractsWithPayeeToAccept

/-- Art. 2(2). -/
def Provider.isIssuer (p : Provider) : Bool := p.isPSP && p.contractsToProvideInstrumentToPayer

/-- Art. 2(24), last sentence: one provider can be both issuer and acquirer. -/
theorem issuer_and_acquirer_possible :
    ∃ p : Provider, p.isIssuer = true ∧ p.isAcquirer = true :=
  ⟨⟨true, false, true, true⟩, by decide, by decide⟩

/-- Art. 2(1) and (2): an entity that is not a payment service provider is neither. -/
theorem not_psp_neither (p : Provider) (h : p.isPSP = false) :
    p.isAcquirer = false ∧ p.isIssuer = false := by
  simp [Provider.isAcquirer, Provider.isIssuer, h]

/-- Art. 2(3): a consumer is a natural person acting outside trade, business or profession. -/
def isConsumer (naturalPerson actingForTrade : Bool) : Bool := naturalPerson && !actingForTrade

/-- Art. 2(13), (14) and (25): the roles of a payment service user. The payer either holds a
    payment account and allows a payment order from it, or, without a payment account, gives a
    payment order; a payment service user is payer, payee or both. -/
structure User where
  intendedRecipient : Bool
  holdsAccountAndAllowsOrder : Bool
  givesOrderWithoutAccount : Bool
  deriving DecidableEq, Repr

/-- Art. 2(13). -/
def User.isPayee (u : User) : Bool := u.intendedRecipient

/-- Art. 2(14). -/
def User.isPayer (u : User) : Bool := u.holdsAccountAndAllowsOrder || u.givesOrderWithoutAccount

/-- Art. 2(25). -/
def User.isPaymentServiceUser (u : User) : Bool := u.isPayer || u.isPayee

/-- Art. 2(14): a payer need not hold a payment account. -/
theorem payer_without_account : (User.mk false false true).isPayer = true := by decide

/-- How a payment is initiated, for Art. 2(7) and (20). -/
inductive Service where
  | card | creditTransfer | directDebit | other
  deriving DecidableEq, Repr

/-- Art. 2(7): a card-based payment transaction uses a payment card scheme's infrastructure and
    business rules, by any card, telecommunication, digital or IT device or software, and results
    in a debit or credit card transaction; transactions based on other kinds of payment services
    are excluded. Art. 2(20): an instrument initiating a credit transfer or a direct debit within
    Regulation 260/2012 is not a card-based payment instrument. -/
def isCardBased (viaSchemeRules : Bool) (s : Service) (result : Option TxKind) : Bool :=
  viaSchemeRules && s == .card && result.isSome

/-- Art. 2(7) and (20): a credit transfer is never a card-based payment transaction. -/
theorem creditTransfer_not_cardBased (b : Bool) (r : Option TxKind) :
    isCardBased b .creditTransfer r = false := by
  simp [isCardBased]

/-- Art. 2(19) to (23), (26) to (28): the remaining vocabulary, as the things the Regulation
    names. Art. 2(19) payment instrument: personalised devices or procedures agreed between user
    and provider to initiate a payment order. Art. 2(21) payment application: software or
    equivalent on a device to initiate card-based transactions. Art. 2(22) payment account,
    including an electronic money account. Art. 2(23) payment order: an instruction by a payer to
    its provider. Art. 2(26) payment transaction: transferring funds, irrespective of underlying
    obligations. Art. 2(27) processing: handling a payment instruction between acquirer and
    issuer; Art. 2(28) processing entity: anyone providing it. Art. 2(15) payment card: an
    instrument to initiate a debit or credit card transaction. Art. 2(16) payment card scheme: a
    single set of rules separated from any infrastructure, with its decision-making body. -/
inductive Term where
  | paymentInstrument | paymentApplication | paymentAccount | paymentOrder
  | paymentTransaction | processing | processingEntity | paymentCard | paymentCardScheme
  deriving DecidableEq, Repr

/-- Art. 2(26): a payment transaction is identified by the transfer of funds alone; the
    underlying obligation between payer and payee plays no role. -/
def isPaymentTransaction (transfersFunds _underlyingObligation : Bool) : Bool := transfersFunds

theorem paymentTransaction_irrespective (t u v : Bool) :
    isPaymentTransaction t u = isPaymentTransaction t v := rfl

/-- Art. 2(16): a scheme is separated from its infrastructure; Art. 7(1)(a) builds on this. -/
def isScheme (singleRuleSet separatedFromInfrastructure : Bool) : Bool :=
  singleRuleSet && separatedFromInfrastructure

/-- Art. 2(30) to (32): brands on an instrument. Co-badging is two or more payment brands, or
    payment applications of the same brand; co-branding is at least one payment brand and at
    least one non-payment brand. -/
structure Branding where
  paymentBrands : Nat
  applicationsOfSameBrand : Nat
  nonPaymentBrands : Nat
  deriving DecidableEq, Repr

/-- Art. 2(31). -/
def Branding.coBadged (b : Branding) : Bool :=
  decide (2 ≤ b.paymentBrands) || decide (2 ≤ b.applicationsOfSameBrand)

/-- Art. 2(32). -/
def Branding.coBranded (b : Branding) : Bool :=
  decide (1 ≤ b.paymentBrands) && decide (1 ≤ b.nonPaymentBrands)

/-- Art. 2(31), (32): a card with one payment brand and an airline logo is co-branded, not
    co-badged; two payment brands make it co-badged. -/
theorem coBranding_vs_coBadging :
    (Branding.mk 1 1 1).coBranded = true ∧ (Branding.mk 1 1 1).coBadged = false ∧
      (Branding.mk 2 1 0).coBadged = true ∧ (Branding.mk 2 1 0).coBranded = false := by decide

end EuLaw.Finance.InterchangeFees
