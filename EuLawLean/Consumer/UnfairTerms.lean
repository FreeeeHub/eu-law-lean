import EuLawLean.Time.Calendar

/-!
# Council Directive 93/13/EEC on unfair terms in consumer contracts

Consolidated text of 28 May 2022 (01993L0013-20220528), retrieved from CELLAR on 10 December 2026:
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:01993L0013-20220528>. The Directive
has been amended twice: by Directive 2011/83/EU (new Art. 8a, information on more stringent
national provisions) and by Directive (EU) 2019/2161 (new Art. 8b, penalties, applicable from
28 May 2022). No amendment was adopted in 2024 to 2026; this is still the current text.

Pending: the Digital Fairness Act proposal (COM(2026) 1100, procedure 2026/0356(COD), adopted by
the Commission on 11 November 2026) is reported to update the Directive alongside the Unfair
Commercial Practices Directive; it is not adopted and is not modelled.

## Modelled

* Art. 2: consumer contract (natural person acting outside trade, trader acting for trade).
* Art. 1(2): terms reflecting mandatory statutory or regulatory provisions are excluded; following
  RWE Vertrieb (C-92/11) this includes default rules that apply by law where the parties have not
  agreed otherwise.
* Art. 3(1) and (2): only terms not individually negotiated are assessed; a term drafted in
  advance is always non-negotiated, and the trader bears the burden of proving negotiation.
* Art. 3(1) unfairness test, as read in Aziz (C-415/11, paras. 68 and 69): significant imbalance
  (the term puts the consumer in a worse legal position than the national default rules) contrary
  to good faith (the trader could not reasonably assume that the consumer would have agreed to
  the term in individual negotiations).
* Art. 4(2): terms on the main subject matter or the adequacy of the price are excluded from the
  assessment only if they are in plain and intelligible language. Transparency is not merely
  formal and grammatical: the consumer must be able to evaluate, on clear and intelligible
  criteria, the economic consequences for him (Kásler, C-26/13, para. 75; for foreign-currency
  loans, the exchange-rate risk must be explained, Andriciuc, C-186/16, paras. 45 to 50). In
  Kásler (para. 59) a term on the exchange rate spread is not the main subject matter unless it
  is the consideration for a service; in Andriciuc (para. 41) the term obliging repayment in the
  foreign currency is.
* Art. 3(3) and the Annex: the indicative, non-exhaustive grey list (points 1(a) to 1(q)) and the
  carve-outs of point 2. A listed term is not necessarily unfair and an unlisted term can be
  (Commission v Sweden, C-478/99, para. 20).
* Arts. 8 and 8a: more stringent national law (review of negotiated terms or of core terms,
  Caja de Ahorros, C-484/08; national black lists).
* Art. 5: plain language and contra proferentem, which does not apply in the collective
  proceedings of Art. 7(2).
* Art. 6(1): an unfair term is not binding. The court cannot rewrite it, including by removing
  words in a way that changes its substance (Banco Español de Crédito, C-618/10, para. 73,
  and Abanca, C-70/17 and C-179/17, para. 64). A separate unfair obligation can be removed
  on the conditions in Bank BPH (C-19/20, para. 80) and D.B.P. (C-80/21 to C-82/21,
  paras. 61 to 64). The contract continues if, on an objective approach under national law, it can
  continue without the term (Pereničová, C-453/10, para. 32); otherwise it falls, unless the
  Kásler exception applies (C-26/13, paras. 80 to 85): where annulment would expose the consumer
  to particularly unfavourable consequences, the court may substitute a supplementary provision
  of national law of a dispositive nature, not a general clause of equity or established customs
  (Dziubak, C-260/18, para. 62), and not where the consumer, duly informed, accepts the annulment
  (Dziubak, paras. 54 to 56 and 66 to 68). The consumer, duly informed, may waive the protection
  and keep the term (Pannon, C-243/08, para. 33).
* Art. 6(2): choosing the law of a non-Member country cannot deprive a consumer of the
  Directive's protection for a contract closely connected with the territory of the Member
  States (Commission v Spain, C-70/03, paras. 32 and 33).
* Ex officio review: Océano Grupo (C-240/98), Mostaza Claro (C-168/05), Pannon (C-243/08), Banco
  Español de Crédito (C-618/10, payment orders), Asturcom (C-40/08, enforcement of final arbitral
  awards only where national law allows comparable public-policy review).
* Restitution: Gutiérrez Naranjo (C-154/15, C-307/15 and C-308/15): everything paid under the
  term is restored from the conclusion of the contract, with no temporal limitation; a national
  limitation period for the restitution claim is compatible only if it does not start before the
  consumer could know of the unfairness (Raiffeisen Bank, C-698/18 and C-699/18; BCP, C-776/19),
  and the action for a declaration of unfairness is not time-barred.
* Art. 8b: penalties; for penalties under Art. 21 of Regulation (EU) 2017/2394 (coordinated
  actions on widespread infringements and widespread infringements with a Union dimension) the
  maximum fine is at least 4 % of the trader's annual turnover in the Member State or Member
  States concerned, or at least EUR 2 million when turnover information is not available.
* Art. 10(1): contracts concluded after 31 December 1994.

## Assumptions

* Evaluative findings (imbalance, good faith, transparency, whether the contract can continue,
  whether annulment is particularly unfavourable) are Boolean inputs, assessed at the time of
  conclusion (Art. 4(1)) except the consequences of annulment, which are assessed at the time of
  the dispute (Dziubak, para. 51).
* A national black-list entry is represented by an Annex item: a term matching it is unfair in
  all circumstances (if the term is within the Directive's scope).
* Contra proferentem: each plausible reading of an ambiguous term is represented by the amount it
  makes the consumer pay; in individual proceedings the cheapest reading prevails. In Art. 7(2)
  proceedings the term is assessed in its most unfavourable reading, so that ambiguous terms can
  be prohibited (the rationale given in Commission v Spain, C-70/03, para. 16).
* Art. 8b amounts are in whole euros; 4 % compliance is checked as `100 * max ≥ 4 * turnover`,
  with no rounding, and the smallest compliant maximum is `4 * turnover / 100` rounded up.

Arts. 7, 8a, 9 and 10 are completed in the last section. Not modelled: national procedural
rules on res judicata.
-/

namespace EuLaw.Consumer.UnfairTerms

open EuLaw.Time

/-! ## Scope: Arts. 1, 2 and 10 -/

/-- The parties to the contract (Art. 2(b) and (c)). -/
structure Parties where
  /-- The counterparty of the trader is a natural person. -/
  naturalPerson : Bool
  /-- That person acts for purposes outside his trade, business or profession. -/
  outsideTrade : Bool
  /-- The other party acts for purposes relating to its trade, business or profession. -/
  traderActsForTrade : Bool
  deriving DecidableEq, Repr

/-- Art. 2: a contract between a consumer and a seller or supplier. -/
def Parties.consumerContract (p : Parties) : Bool :=
  p.naturalPerson && p.outsideTrade && p.traderActsForTrade

/-- Art. 2(b), C-570/21 YYY, paras. 44 to 58: the purpose of this person's contract.
    For mixed use, the national court assesses whether the professional purpose predominates
    in the contract as a whole. It weighs both the allocation of funds and qualitative facts,
    such as why the lender required professional debt to be repaid. -/
inductive ContractPurpose where
  | privateUse
  | professionalUse
  | mixedUse (professionalPurposePredominates : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(b)-(c), C-570/21 YYY: parties for the assessment of one natural person's
    contract. A co-debtor acting privately and in a position analogous to the borrower
    vis-à-vis the lender benefits from protection (para. 52). Assess each person's role.
    A professional element need not be negligible under this Directive.
    <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62021CJ0570> -/
def Parties.forNaturalPerson (purpose : ContractPurpose) (supplierActsForTrade : Bool) : Parties :=
  let outsideTrade := match purpose with
    | .privateUse => true
    | .professionalUse => false
    | .mixedUse predominant => !predominant
  ⟨true, outsideTrade, supplierActsForTrade⟩

/-- A typical consumer contract. -/
def Parties.b2c : Parties := ⟨true, true, true⟩

/-- Art. 10(1): the Directive applies to contracts concluded after 31 December 1994. -/
def concludedInTime (concluded : Date) : Bool :=
  decide (Date.toDays ⟨1994, 12, 31⟩ < concluded.toDays)

/-! ## The Annex (Art. 3(3)) -/

/-- Annex, point 1: the indicative list of terms which may be regarded as unfair. -/
inductive GreyItem where
  /-- (a) excluding liability for death or personal injury. -/
  | a
  /-- (b) inappropriately excluding the consumer's rights for non-performance, including set-off. -/
  | b
  /-- (c) binding the consumer while the trader's performance depends on its will alone. -/
  | c
  /-- (d) retaining sums when the consumer cancels without reciprocal compensation. -/
  | d
  /-- (e) a disproportionately high sum in compensation for the consumer's failure. -/
  | e
  /-- (f) discretionary dissolution by the trader only. -/
  | f
  /-- (g) termination of a contract of indeterminate duration without reasonable notice. -/
  | g
  /-- (h) automatic extension with an unreasonably early deadline to opt out. -/
  | h
  /-- (i) terms the consumer had no real opportunity to know before conclusion. -/
  | i
  /-- (j) unilateral alteration of terms without a valid reason specified in the contract. -/
  | j
  /-- (k) unilateral alteration of the characteristics of the product or service. -/
  | k
  /-- (l) price set on delivery or increased without a right to cancel. -/
  | l
  /-- (m) the trader decides on conformity or has the exclusive right to interpret. -/
  | m
  /-- (n) limiting commitments made by agents or subjecting them to a formality. -/
  | n
  /-- (o) consumer must perform although the trader does not. -/
  | o
  /-- (p) transfer of the contract reducing the consumer's guarantees. -/
  | p
  /-- (q) excluding or hindering legal action, e.g. compulsory arbitration, burden of proof. -/
  | q
  deriving DecidableEq, Repr

/-- The facts relevant to the carve-outs of Annex point 2. -/
structure AnnexContext where
  /-- The trader is a supplier of financial services. -/
  financialServices : Bool := false
  /-- There is a valid reason for the termination or alteration. -/
  validReason : Bool := false
  /-- The trader must inform the consumer immediately (2(a)) or at the earliest opportunity
      (2(b)). -/
  informsPromptly : Bool := false
  /-- The alteration concerns the rate of interest or other charges for financial services. -/
  rateOrCharges : Bool := false
  /-- The consumer is free to dissolve the contract (immediately, 2(b)). -/
  consumerMayDissolve : Bool := false
  /-- The contract is of indeterminate duration. -/
  indeterminateDuration : Bool := false
  /-- The consumer is informed with reasonable notice (2(b), second subparagraph). -/
  reasonableNotice : Bool := false
  /-- 2(c): transferable securities or products whose price follows a market rate the trader does
      not control, or a contract for the purchase or sale of foreign currency. -/
  marketLinked : Bool := false
  /-- 2(d): a lawful price-indexation clause explicitly describing the method. -/
  explicitIndexation : Bool := false
  deriving DecidableEq, Repr

/-- Annex point 2: the term is carved out of item (g), (j) or (l). -/
def GreyItem.carvedOut : GreyItem → AnnexContext → Bool
  | .g, x => x.marketLinked ||
      (x.financialServices && x.indeterminateDuration && x.validReason && x.informsPromptly)
  | .j, x => x.marketLinked ||
      (x.financialServices && x.rateOrCharges && x.validReason && x.informsPromptly &&
        x.consumerMayDissolve) ||
      (x.indeterminateDuration && x.reasonableNotice && x.consumerMayDissolve)
  | .l, x => x.marketLinked || x.explicitIndexation
  | _, _ => false

/-- A term matching item `i` falls within the indicative list in context `x`. -/
def GreyItem.listed (it : GreyItem) (x : AnnexContext) : Bool := !(it.carvedOut x)

/-! ## Terms -/

/-- What a term is about, for Art. 4(2). -/
inductive Subject where
  /-- The definition of the main subject matter of the contract. -/
  | mainSubjectMatter
  /-- The adequacy of the price or remuneration against the goods or services. -/
  | price
  /-- Any other (ancillary) term. -/
  | ancillary
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 5: transparency, formal and substantive (Kásler, para. 75). -/
structure Transparency where
  /-- The term is formally and grammatically intelligible. -/
  grammaticallyClear : Bool
  /-- An average consumer, reasonably well informed and observant, could evaluate the economic
      consequences of the term for him (for a foreign-currency loan: the exchange-rate risk was
      explained, Andriciuc, para. 50). -/
  consequencesClear : Bool
  deriving DecidableEq, Repr

/-- Plain and intelligible language in the sense of Arts. 4(2) and 5. -/
def Transparency.plain (t : Transparency) : Bool := t.grammaticallyClear && t.consequencesClear

/-- A transparent term. -/
def Transparency.full : Transparency := ⟨true, true⟩

/-- A contractual term, with the findings needed for Arts. 1 to 4, assessed at the time of
    conclusion (Art. 4(1)). -/
structure Term where
  /-- Art. 1(2): the term reflects a mandatory statutory or regulatory provision (including a
      default rule applying by law, RWE Vertrieb) or an international convention. -/
  reflectsMandatoryRule : Bool := false
  /-- Art. 3(2), third subparagraph: the trader has proved that the consumer influenced the
      substance of the term. Absent proof, the term is not individually negotiated. -/
  negotiationProved : Bool := false
  /-- What the term is about. -/
  subject : Subject := .ancillary
  /-- Transparency findings. -/
  transparency : Transparency := Transparency.full
  /-- Significant imbalance: the term puts the consumer in a worse legal position than the
      national rules applying in its absence (Aziz, para. 68). -/
  imbalance : Bool := false
  /-- Good faith: the trader, dealing fairly and equitably, could reasonably assume that the
      consumer would have agreed to the term in individual negotiations (Aziz, para. 69). -/
  traderCouldExpectAgreement : Bool := true
  /-- The Annex items the term matches. -/
  grey : List GreyItem := []
  deriving Repr

/-- More stringent national law under Arts. 8 and 8a. -/
structure NationalLaw where
  /-- The unfairness assessment extends to individually negotiated terms. -/
  reviewNegotiated : Bool := false
  /-- The unfairness assessment extends to core terms (Caja de Ahorros, C-484/08). -/
  reviewCoreTerms : Bool := false
  /-- Items considered unfair in all circumstances (a national black list). -/
  blackList : List GreyItem := []
  deriving Repr

/-- The Directive's minimum: no more stringent national provision. -/
def NationalLaw.minimum : NationalLaw := {}

/-- Arts. 1(2) and 2: the term is within the scope of the Directive. -/
def inScope (p : Parties) (t : Term) : Bool := p.consumerContract && !t.reflectsMandatoryRule

/-- Art. 3(1) and (2): the term is not individually negotiated, or national law reviews
    negotiated terms. -/
def nonNegotiatedOrExtended (n : NationalLaw) (t : Term) : Bool :=
  !t.negotiationProved || n.reviewNegotiated

/-- Art. 4(2): the term is excluded from the unfairness assessment as a core term. -/
def coreExcluded (n : NationalLaw) (t : Term) : Bool :=
  t.subject != .ancillary && t.transparency.plain && !n.reviewCoreTerms

/-- The term may be assessed for unfairness. -/
def assessable (n : NationalLaw) (p : Parties) (t : Term) : Bool :=
  inScope p t && nonNegotiatedOrExtended n t && !coreExcluded n t

/-- Art. 3(1): significant imbalance contrary to the requirement of good faith. -/
def Term.failsGeneralTest (t : Term) : Bool := t.imbalance && !t.traderCouldExpectAgreement

/-- The term matches an item of the national black list. -/
def blackListed (n : NationalLaw) (t : Term) : Bool := t.grey.any (n.blackList.contains ·)

/-- Art. 2(b), C-570/21 YYY: when the business purpose is limited and does not predominate,
    the same terms can be assessed as in a wholly private contract with that supplier. -/
theorem mixed_nonpredominant_assessable (n : NationalLaw) (t : Term) (supplier : Bool) :
    assessable n (.forNaturalPerson (.mixedUse false) supplier) t =
      assessable n (.forNaturalPerson .privateUse supplier) t := rfl

/-- The term is unfair. -/
def unfair (n : NationalLaw) (p : Parties) (t : Term) : Bool :=
  assessable n p t && (t.failsGeneralTest || blackListed n t)

/-! ## Art. 5: interpretation -/

/-- The procedure in which a term is interpreted. -/
inductive Proceedings where
  /-- A dispute between a trader and a consumer. -/
  | individual
  /-- An action under Art. 7(2) on terms drawn up for general use. -/
  | collective
  deriving DecidableEq, Repr

/-- The smallest of `a` and the elements of `l`. -/
def minOf : Nat → List Nat → Nat
  | a, [] => a
  | a, b :: l => minOf (min a b) l

/-- The largest of `a` and the elements of `l`. -/
def maxOf : Nat → List Nat → Nat
  | a, [] => a
  | a, b :: l => maxOf (max a b) l

/-- The reading retained, given the consumer's cost under each plausible reading (`first` and
    `rest`): in individual proceedings the most favourable to the consumer (Art. 5, second
    sentence), in Art. 7(2) proceedings the most unfavourable (Art. 5, third sentence). -/
def retainedReading : Proceedings → Nat → List Nat → Nat
  | .individual, a, l => minOf a l
  | .collective, a, l => maxOf a l

/-! ## Art. 6(1): consequences -/

/-- The findings that decide the consequences of unfairness. -/
structure Consequences where
  /-- On an objective approach under national law, the contract can continue without the term
      (Pereničová, para. 32; Dziubak, para. 40). -/
  canContinueWithout : Bool
  /-- Annulling the whole contract would expose the consumer to particularly unfavourable
      consequences, assessed at the time of the dispute (Kásler, para. 83; Dziubak, para. 51). -/
  annulmentPrejudicial : Bool := false
  /-- A supplementary provision of national law of a dispositive nature can replace the term
      (not a general clause of equity or established customs, Dziubak, para. 62). -/
  dispositiveProvision : Bool := false
  /-- The consumer, duly informed, accepts the annulment of the contract (Dziubak, para. 56). -/
  consumerAcceptsAnnulment : Bool := false
  /-- The consumer, duly informed, wishes to keep the term (Pannon, para. 33). -/
  consumerWaives : Bool := false
  deriving DecidableEq, Repr

/-- What a court may do with an unfair term. -/
inductive Remedy where
  /-- The term stays, at the consumer's informed choice. -/
  | keepTerm
  /-- The term is not applied; the rest of the contract continues. -/
  | disapply
  /-- The term is revised to a moderated, acceptable content (for example a lower interest
      rate). -/
  | moderate
  /-- The term is replaced by a supplementary provision of national law (Kásler). -/
  | substitute
  /-- The contract as a whole falls. -/
  | annul
  deriving DecidableEq, Repr

/-- The Kásler exception: substitution of a dispositive national provision. -/
def kaslerSubstitution (c : Consequences) : Bool :=
  !c.consumerWaives && !c.canContinueWithout && c.annulmentPrejudicial &&
    c.dispositiveProvision && !c.consumerAcceptsAnnulment

/-- Art. 6(1), as interpreted by the Court: the remedies available to the court. -/
def permitted (c : Consequences) : Remedy → Bool
  | .keepTerm => c.consumerWaives
  | .disapply => !c.consumerWaives && c.canContinueWithout
  | .moderate => false
  | .substitute => kaslerSubstitution c
  | .annul => !c.consumerWaives && !c.canContinueWithout

/-- The outcome, taking the Kásler substitution whenever it is available. -/
def outcome (c : Consequences) : Remedy :=
  if c.consumerWaives then .keepTerm
  else if c.canContinueWithout then .disapply
  else if kaslerSubstitution c then .substitute
  else .annul

/-- The contract survives. -/
def contractSurvives (c : Consequences) : Bool := outcome c != .annul

/-- The unfair term binds the consumer. -/
def termBinds (n : NationalLaw) (p : Parties) (t : Term) (c : Consequences) : Bool :=
  !unfair n p t || outcome c == .keepTerm

/-- Art. 6(1) and Art. 7(1), C-19/20, para. 80: findings on a proposed removal of
    one element of a term. The national court assesses the legal obligations and the
    substance of the remainder rather than the layout or punctuation of the clause. -/
structure Severance where
  separateObligation : Bool
  individuallyAssessable : Bool
  deterrenceEnsuredByNationalLegislation : Bool
  changesSubstance : Bool
  deriving Repr

/-- Art. 6(1), Art. 7(1), C-19/20, para. 80 and C-80/21 to C-82/21, paras. 62 to 64:
    the conditions for disapplying this element alone under Bank BPH, leaving the rest
    binding. Assess unfairness for the proposed obligation and consider whether the contract
    can continue after that removal. A false result leaves whole-term remedies open. For
    example, unfair default interest and ordinary interest may be distinct terms even if
    drafted together. Disapply the whole default-interest term through the ordinary remedy
    (C-19/20, paras. 72 to 75, citing C-96/16 and C-94/17). -/
def mayDisapplyElementAlone (n : NationalLaw) (p : Parties) (element : Term)
    (s : Severance) (c : Consequences) : Bool :=
  unfair n p element && s.separateObligation && s.individuallyAssessable &&
    s.deterrenceEnsuredByNationalLegislation && !s.changesSubstance && permitted c .disapply

/-- Art. 6(1), C-19/20, para. 80: even a separately assessable obligation cannot be struck
    alone if the proposed deletion would change the substance of the remaining term. -/
theorem no_severance_altering_substance (n : NationalLaw) (p : Parties) (element : Term)
    (s : Severance) (c : Consequences) (h : s.changesSubstance = true) :
    mayDisapplyElementAlone n p element s c = false := by
  simp [mayDisapplyElementAlone, h]

/-- Art. 6(2): the choice and the court's finding about the contract's territorial links.
    Under C-70/03, paras. 32 and 33, the finding can take account of different ties.
    Residence and place of conclusion are not cumulative prerequisites. Supply facts for
    the contract at conclusion. A later EU accession alone does not bring a pre-accession
    domestic contract under the Directive (Tudoran, C-92/14, paras. 25 to 29). The calling
    assessment must establish the Directive's temporal application in the forum. -/
structure LawChoice where
  nonMemberLawChosen : Bool
  closeConnectionToMemberStates : Bool
  deriving Repr

/-- Arts. 2, 6(2) and 10(1): when the anti-evasion safeguard for a choice of law applies. -/
def LawChoice.triggersSafeguard (choice : LawChoice) (concluded : Date) (p : Parties) : Bool :=
  concludedInTime concluded && p.consumerContract &&
    choice.nonMemberLawChosen && choice.closeConnectionToMemberStates

/-- Art. 6(1)-(2): the effect of Art. 6(2) on one term. `otherwiseBinds` is the lawful
    result after all other applicable rules, including Art. 6(1) where it already governs.
    If the choice triggers the safeguard, the consumer retains the Directive's minimum as
    well as any protection afforded by the governing law. -/
def termBindsAfterChoice (choice : LawChoice) (concluded : Date) (p : Parties) (t : Term)
    (c : Consequences) (otherwiseBinds : Bool) : Bool :=
  otherwiseBinds && (!choice.triggersSafeguard concluded p || termBinds .minimum p t c)

/-- Art. 6(2): the safeguard can preserve additional protection under the otherwise
    applicable law. It can never make a term binding if that law already disapplies it. -/
theorem choice_preserves_nonbinding (choice : LawChoice) (d : Date) (p : Parties)
    (t : Term) (c : Consequences) : termBindsAfterChoice choice d p t c false = false := rfl

/-- The amount the consumer owes under the term after the court's decision, given what the term
    stipulates, the moderated amount a court might propose, and the amount under the
    dispositive provision. -/
def amountOwed (r : Remedy) (stipulated moderated dispositive : Nat) : Nat :=
  match r with
  | .keepTerm => stipulated
  | .disapply => 0
  | .moderate => moderated
  | .substitute => dispositive
  | .annul => 0

/-! ## Ex officio review -/

/-- The kind of proceedings before the national court. -/
inductive Forum where
  /-- Ordinary proceedings between trader and consumer (Océano Grupo, Pannon). -/
  | ordinary
  /-- Order for payment proceedings (Banco Español de Crédito, paras. 53 to 57). -/
  | paymentOrder
  /-- Action for annulment of an arbitration award (Mostaza Claro, para. 39). -/
  | arbitrationAnnulment
  /-- Enforcement of a final arbitral award not challenged by the consumer (Asturcom). -/
  | awardEnforcement
  deriving DecidableEq, Repr

/-- The procedural facts. -/
structure Procedure where
  /-- The forum. -/
  forum : Forum
  /-- The consumer pleaded the unfairness. -/
  consumerRaised : Bool := false
  /-- The court has the legal and factual elements necessary (Pannon, para. 32). -/
  elementsAvailable : Bool
  /-- For award enforcement: national law lets the court review comparable domestic public
      policy rules of its own motion (Asturcom, paras. 52 to 54, principle of equivalence). -/
  nationalPublicPolicyReview : Bool := false
  deriving DecidableEq, Repr

/-- The court must examine the unfairness of the term of its own motion. -/
def mustExamine (pr : Procedure) : Bool :=
  pr.consumerRaised ||
    (pr.elementsAvailable &&
      match pr.forum with
      | .awardEnforcement => pr.nationalPublicPolicyReview
      | _ => true)

/-! ## Restitution -/

/-- A payment made under the term. -/
structure Payment where
  /-- Date of payment. -/
  date : Date
  /-- Amount in euros (or cents). -/
  amount : Nat
  deriving DecidableEq, Repr

/-- The total of the payments. -/
def total : List Payment → Nat
  | [] => 0
  | q :: ps => q.amount + total ps

/-- Restitution under Art. 6(1) (Gutiérrez Naranjo, para. 75): all payments made under the term,
    from the conclusion of the contract. -/
def restitution (ps : List Payment) : Nat := total ps

/-- A restitution limited to payments made on or after `cutoff` (the rule of the Spanish
    Tribunal Supremo of 9 May 2013, held incompatible in Gutiérrez Naranjo, para. 75). -/
def restitutionFrom (cutoff : Date) : List Payment → Nat
  | [] => 0
  | q :: ps => (if cutoff ≤ q.date then q.amount else 0) + restitutionFrom cutoff ps

/-- A national limitation period of `years` years for the restitution claim, running from the
    day the consumer knew or could reasonably have known of the unfairness (Raiffeisen Bank,
    paras. 61 to 67; BCP, para. 46). The action for a declaration of unfairness itself is not
    time-barred (Raiffeisen Bank, para. 58). -/
def restitutionInTime (knowledge claim : Date) (years : Nat) : Bool :=
  decide (claim ≤ knowledge.addMonths (12 * years))

/-! ## Art. 8b: penalties -/

/-- A penalty case. -/
structure PenaltyCase where
  /-- The penalty is imposed in accordance with Art. 21 of Regulation (EU) 2017/2394
      (coordinated action on a widespread infringement or a widespread infringement with a Union
      dimension). -/
  cpcArt21 : Bool
  /-- Annual turnover of the trader in the Member State or Member States concerned, in euros;
      `none` if the information is not available. -/
  turnover : Option Nat
  deriving DecidableEq, Repr

/-- EUR 2 million (Art. 8b(5)). -/
def fallbackFloor : Nat := 2000000

/-- Art. 8b(4) and (5): the smallest maximum fine the Member State must provide for, in whole
    euros (4 % rounded up); `none` where the paragraphs do not apply and Art. 8b(1) (effective,
    proportionate and dissuasive) alone governs. -/
def minimumMaximum (c : PenaltyCase) : Option Nat :=
  if c.cpcArt21 then
    match c.turnover with
    | some t => some ((4 * t + 99) / 100)
    | none => some fallbackFloor
  else none

/-- The national maximum fine `m` meets Art. 8b(4) and (5). -/
def compliantMaximum (c : PenaltyCase) (m : Nat) : Bool :=
  if c.cpcArt21 then
    match c.turnover with
    | some t => decide (4 * t ≤ 100 * m)
    | none => decide (fallbackFloor ≤ m)
  else true

/-- Art. 8b(2): a Member State that restricts penalties may only impose them where the term is
    defined as unfair in all circumstances in national law or the trader continues to use a term
    found unfair in a final decision under Art. 7(2). -/
def penaltyAvailable (restricted blackListedNationally continuedAfterFinalDecision : Bool) :
    Bool :=
  !restricted || blackListedNationally || continuedAfterFinalDecision

/-- Art. 8b applies from 28 May 2022 (Art. 7(1), second subparagraph, of Directive 2019/2161). -/
def penaltiesApply (d : Date) : Bool := decide (Date.toDays ⟨2022, 5, 28⟩ ≤ d.toDays)

/-! ## Theorems -/

/-- Art. 6(1) and Pannon: an unfair term never binds the consumer, unless the consumer, duly
    informed, chooses to keep it. -/
theorem unfair_never_binds (n : NationalLaw) (p : Parties) (t : Term) (c : Consequences)
    (hu : unfair n p t = true) (hw : c.consumerWaives = false) :
    termBinds n p t c = false := by
  simp [termBinds, hu, outcome, hw]
  cases c.canContinueWithout <;> cases kaslerSubstitution c <;> simp

/-- Art. 6(1)-(2): a connected choice of non-Member law cannot make an unfair term binding
    on a protected consumer who has not waived the protection. -/
theorem connected_choice_cannot_restore_unfair_term (choice : LawChoice) (d : Date) (p : Parties)
    (t : Term) (c : Consequences) (otherwiseBinds : Bool)
    (hs : choice.triggersSafeguard d p = true)
    (hu : unfair .minimum p t = true) (hw : c.consumerWaives = false) :
    termBindsAfterChoice choice d p t c otherwiseBinds = false := by
  simp [termBindsAfterChoice, hs, unfair_never_binds .minimum p t c hu hw]

/-- Whatever the remedy the court may order (other than the consumer's waiver), the consumer owes
    nothing under the unfair term itself, except where the Kásler substitution applies. -/
theorem nothing_owed_under_term (c : Consequences) (hw : c.consumerWaives = false)
    (hk : kaslerSubstitution c = false) (s m d : Nat) :
    amountOwed (outcome c) s m d = 0 := by
  simp [outcome, hw, hk]
  cases c.canContinueWithout <;> simp [amountOwed]

/-- Art. 4(2): a core term is excluded from the assessment only if it is transparent. -/
theorem core_exclusion_requires_transparency (n : NationalLaw) (t : Term)
    (h : coreExcluded n t = true) : t.transparency.plain = true := by
  simp [coreExcluded] at h
  exact h.1.2

/-- Kásler: a core term whose economic consequences were not made clear (for example a
    foreign-currency loan without explanation of the exchange-rate risk) is assessable, if the
    other conditions are met. -/
theorem opaque_core_term_assessable (n : NationalLaw) (p : Parties) (t : Term)
    (hs : inScope p t = true) (hn : t.negotiationProved = false)
    (ho : t.transparency.consequencesClear = false) : assessable n p t = true := by
  simp [assessable, hs, nonNegotiatedOrExtended, hn, coreExcluded, Transparency.plain, ho]

/-- A transparent core term is never unfair under the minimum standard of the Directive, however
    unbalanced the price. -/
theorem transparent_core_never_unfair (p : Parties) (t : Term) (hc : t.subject ≠ .ancillary)
    (ht : t.transparency.plain = true) : unfair NationalLaw.minimum p t = false := by
  have : coreExcluded NationalLaw.minimum t = true := by
    simp [coreExcluded, ht, NationalLaw.minimum]
    cases h : t.subject <;> simp_all
  simp [unfair, assessable, this]

/-- Art. 1(2): a term reflecting a mandatory provision is never unfair, under any national law. -/
theorem mandatory_rule_excluded (n : NationalLaw) (p : Parties) (t : Term)
    (h : t.reflectsMandatoryRule = true) : unfair n p t = false := by
  simp [unfair, assessable, inScope, h]

/-- Art. 3(2): absent proof of negotiation by the trader, the term is within Art. 3. -/
theorem burden_on_trader (n : NationalLaw) (t : Term) (h : t.negotiationProved = false) :
    nonNegotiatedOrExtended n t = true := by
  simp [nonNegotiatedOrExtended, h]

/-- Art. 8 (minimum harmonisation): more stringent national law only widens unfairness. If a term
    is unfair under the Directive's minimum, it is unfair under every national law. -/
theorem minimum_harmonisation (n : NationalLaw) (p : Parties) (t : Term)
    (h : unfair NationalLaw.minimum p t = true) : unfair n p t = true := by
  simp [unfair, assessable, nonNegotiatedOrExtended, coreExcluded, NationalLaw.minimum,
    blackListed] at h ⊢
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  exact ⟨⟨⟨h1, Or.inl h2⟩, Or.inl h3⟩, Or.inl h4⟩

/-- Art. 6(1), Banco Español de Crédito: the court can never revise (moderate) an unfair term. -/
theorem no_moderation (c : Consequences) : permitted c .moderate = false := rfl

/-- The outcome is always a permitted remedy. -/
theorem outcome_permitted (c : Consequences) : permitted c (outcome c) = true := by
  unfold outcome
  cases hw : c.consumerWaives <;> cases hc : c.canContinueWithout <;>
    cases hk : kaslerSubstitution c <;> simp [hw, hc, hk, permitted]

/-- Substitution by a national provision requires that the contract could not continue without
    the term, that annulment would harm the consumer and that the consumer did not accept the
    annulment (Kásler, Dziubak). -/
theorem substitution_conditions (c : Consequences) (h : permitted c .substitute = true) :
    c.canContinueWithout = false ∧ c.annulmentPrejudicial = true ∧
      c.dispositiveProvision = true ∧ c.consumerAcceptsAnnulment = false := by
  simp [permitted, kaslerSubstitution] at h
  exact ⟨h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

/-- Art. 6(1): absent a waiver and the Kásler substitution, the contract survives if and only if
    it can continue without the unfair term. -/
theorem survives_iff_can_continue (c : Consequences) (hw : c.consumerWaives = false)
    (hk : kaslerSubstitution c = false) :
    contractSurvives c = true ↔ c.canContinueWithout = true := by
  cases h : c.canContinueWithout <;> simp [contractSurvives, outcome, hw, hk, h]

/-- Pereničová: when the contract can continue without the term, it does, whether or not
    annulment would be more advantageous to the consumer or accepted by him. -/
theorem consumer_preference_irrelevant (c : Consequences) (hw : c.consumerWaives = false)
    (hc : c.canContinueWithout = true) (b₁ b₂ : Bool) :
    outcome { c with annulmentPrejudicial := b₁, consumerAcceptsAnnulment := b₂ } =
      .disapply := by
  simp [outcome, hw, hc]

/-- Dziubak: an informed consumer who accepts the annulment cannot be kept in the contract by a
    substitution. -/
theorem acceptance_prevents_substitution (c : Consequences)
    (h : c.consumerAcceptsAnnulment = true) : kaslerSubstitution c = false := by
  simp [kaslerSubstitution, h]

/-- Commission v Sweden: a grey-listed term is not necessarily unfair. -/
theorem grey_not_sufficient :
    ∃ t : Term, t.grey = [.h] ∧ unfair NationalLaw.minimum .b2c t = false :=
  ⟨{ grey := [.h] }, rfl, rfl⟩

/-- Art. 3(3): the list is non-exhaustive, so an unlisted term can be unfair. -/
theorem grey_not_necessary :
    ∃ t : Term, t.grey = [] ∧ unfair NationalLaw.minimum .b2c t = true :=
  ⟨{ imbalance := true, traderCouldExpectAgreement := false }, rfl, rfl⟩

/-- Annex point 2: only items (g), (j) and (l) have carve-outs. -/
theorem carve_outs_only_g_j_l (it : GreyItem) (x : AnnexContext)
    (h : it.carvedOut x = true) : it = .g ∨ it = .j ∨ it = .l := by
  cases it <;> simp_all [GreyItem.carvedOut]

/-- Annex point 2(c): for foreign-currency and market-linked contracts, items (g), (j) and (l)
    never apply. -/
theorem market_linked_carved_out (x : AnnexContext) (h : x.marketLinked = true) :
    GreyItem.listed .g x = false ∧ GreyItem.listed .j x = false ∧
      GreyItem.listed .l x = false := by
  simp [GreyItem.listed, GreyItem.carvedOut, h]

/-- Art. 5: in individual proceedings the retained reading costs the consumer no more than any
    plausible reading. -/
theorem minOf_le (a : Nat) (l : List Nat) : ∀ x ∈ a :: l, minOf a l ≤ x := by
  induction l generalizing a with
  | nil => intro x hx; simp at hx; simp [minOf, hx]
  | cons b l ih =>
    intro x hx
    simp only [minOf]
    rcases List.mem_cons.mp hx with rfl | hx
    · exact Nat.le_trans (ih _ _ (List.mem_cons_self ..)) (Nat.min_le_left _ _)
    · rcases List.mem_cons.mp hx with rfl | hx
      · exact Nat.le_trans (ih _ _ (List.mem_cons_self ..)) (Nat.min_le_right _ _)
      · exact ih _ _ (List.mem_cons_of_mem _ hx)

/-- In Art. 7(2) proceedings the retained reading is at least as costly as any plausible
    reading. -/
theorem le_maxOf (a : Nat) (l : List Nat) : ∀ x ∈ a :: l, x ≤ maxOf a l := by
  induction l generalizing a with
  | nil => intro x hx; simp at hx; simp [maxOf, hx]
  | cons b l ih =>
    intro x hx
    simp only [maxOf]
    rcases List.mem_cons.mp hx with rfl | hx
    · exact Nat.le_trans (Nat.le_max_left _ _) (ih _ _ (List.mem_cons_self ..))
    · rcases List.mem_cons.mp hx with rfl | hx
      · exact Nat.le_trans (Nat.le_max_right _ _) (ih _ _ (List.mem_cons_self ..))
      · exact ih _ _ (List.mem_cons_of_mem _ hx)

/-- Contra proferentem: the reading retained for the consumer is never more costly than the one
    used in collective proceedings. -/
theorem individual_le_collective (a : Nat) (l : List Nat) :
    retainedReading .individual a l ≤ retainedReading .collective a l :=
  Nat.le_trans (minOf_le a l a (List.mem_cons_self ..)) (le_maxOf a l a (List.mem_cons_self ..))

/-- Gutiérrez Naranjo: any temporal limitation of restitution can only reduce it, so restitution
    in full is the floor. -/
theorem restitutionFrom_le (cutoff : Date) (ps : List Payment) :
    restitutionFrom cutoff ps ≤ restitution ps := by
  induction ps with
  | nil => simp [restitutionFrom, restitution, total]
  | cons q ps ih =>
    simp only [restitution, total, restitutionFrom] at *
    split <;> omega

/-- A cut-off date earlier than every payment does not limit restitution. -/
theorem restitutionFrom_early (cutoff : Date) (ps : List Payment)
    (h : ∀ q ∈ ps, cutoff ≤ q.date) : restitutionFrom cutoff ps = restitution ps := by
  induction ps with
  | nil => rfl
  | cons q ps ih =>
    simp only [restitutionFrom, restitution, total] at *
    have hq := h q (List.mem_cons_self ..)
    rw [ih (fun r hr => h r (List.mem_cons_of_mem _ hr))]
    simp [hq]

/-- Raiffeisen Bank and BCP: a limitation period running from the consumer's knowledge is never
    shorter than one running from the conclusion of the contract (knowledge comes after
    conclusion). -/
theorem knowledge_start_favours_consumer {conclusion knowledge claim : Date}
    (hc : conclusion.Valid) (hk : knowledge.Valid) (hle : conclusion ≤ knowledge) (years : Nat)
    (h : restitutionInTime conclusion claim years = true) :
    restitutionInTime knowledge claim years = true := by
  simp only [restitutionInTime, decide_eq_true_eq] at *
  have hkey := Date.key_le_of_toDays_le hc hk hle
  have := Date.toDays_le_of_key_le (Date.addMonths_valid hc _) (Date.addMonths_valid hk _)
    (Date.addMonths_key_mono hc hk hkey (12 * years))
  exact Nat.le_trans h this

/-- Ex officio review: when the court has the necessary elements, the consumer's failure to plead
    unfairness does not relieve it of the examination (Océano, Mostaza Claro, Pannon), except in
    the enforcement of a final award where national law provides no comparable review
    (Asturcom). -/
theorem ex_officio (pr : Procedure) (he : pr.elementsAvailable = true)
    (hf : pr.forum ≠ .awardEnforcement) : mustExamine pr = true := by
  cases h : pr.forum <;> simp_all [mustExamine]

/-- Art. 8b(4): a maximum of 4 % of turnover complies. -/
theorem four_percent_complies (t : Nat) :
    compliantMaximum ⟨true, some t⟩ ((4 * t + 99) / 100) = true := by
  simp [compliantMaximum]; omega

/-- `minimumMaximum` is the smallest compliant maximum. -/
theorem minimumMaximum_least (c : PenaltyCase) (m f : Nat) (hf : minimumMaximum c = some f) :
    compliantMaximum c m = true ↔ f ≤ m := by
  unfold minimumMaximum at hf
  unfold compliantMaximum
  cases c with
  | mk art t =>
    cases art <;> simp at hf
    cases t <;> simp at hf ⊢ <;> omega

/-- Compliance is monotone: a higher national maximum still complies. -/
theorem compliant_mono (c : PenaltyCase) {m m' : Nat} (hm : m ≤ m')
    (h : compliantMaximum c m = true) : compliantMaximum c m' = true := by
  cases c with
  | mk art t =>
    cases art <;> cases t <;> simp_all [compliantMaximum] <;> omega

/-- The turnover-based floor exceeds the EUR 2 million fallback exactly when turnover in the
    Member States concerned exceeds EUR 50 million: the fallback is not a cap. -/
theorem floor_vs_fallback (t : Nat) :
    fallbackFloor < (4 * t + 99) / 100 ↔ 50000000 < t := by
  unfold fallbackFloor; omega

/-- Art. 11 of 31993L0013: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art11Addressees : List String := ["Member States"]

/-! ## Collective actions, information, report and transposition (Arts. 7, 8a, 9 and 10) -/

/-- Art. 7(2), (3): a collective action on terms drawn up for general use: the claimant has a
    legitimate interest under national law, and the defendants are one or more traders of the
    same sector, or their associations, using or recommending the same or similar terms. -/
structure CollectiveAction where
  claimantLegitimateInterest : Bool
  termsForGeneralUse : Bool
  /-- Defendants: (sector, uses or recommends the terms). -/
  defendants : List (Nat × Bool)
  deriving DecidableEq, Repr

/-- Art. 7(2), (3): admissible when the claimant has standing, the terms are for general use and
    the defendants (separately or jointly) are all of one sector and all use or recommend the
    terms. -/
def CollectiveAction.admissible (a : CollectiveAction) : Bool :=
  a.claimantLegitimateInterest && a.termsForGeneralUse && !a.defendants.isEmpty &&
    a.defendants.all (fun d => d.2 && d.1 == (a.defendants.head?.map (·.1)).getD d.1)

/-- Art. 7(3): two traders of different sectors cannot be sued jointly. -/
theorem joint_needs_same_sector :
    (CollectiveAction.mk true true [(1, true), (2, true)]).admissible = false := by decide

/-- Art. 7(3): an association recommending the terms can be a defendant with traders. -/
theorem association_with_traders :
    (CollectiveAction.mk true true [(1, true), (1, true)]).admissible = true := by decide

/-- Art. 8a(1): what a Member State that adopts stricter provisions under Art. 8 notifies. -/
structure StricterProvisions where
  extendsToNegotiatedTermsOrPrice : Bool
  containsListsOfUnfairTerms : Bool
  deriving DecidableEq, Repr

/-- Art. 8a(1): any provision adopted under Art. 8, and any later change, is notified (the two
    indents are examples, "in particular"). -/
def mustInform (adoptedUnderArt8 : Bool) (_ : StricterProvisions) : Bool := adoptedUnderArt8

/-- Art. 8a(2), (3): the Commission makes the information easily accessible (a dedicated
    website), forwards it to the other Member States and Parliament and consults stakeholders. -/
def commissionFollowUp (accessible forwarded consulted : Bool) : Bool :=
  accessible && forwarded && consulted

/-- Art. 10(1): the transposition deadline. -/
def transpositionDeadline : Date := ⟨1994, 12, 31⟩

/-- Art. 9: the Commission's report five years at the latest after 31 December 1994. -/
def reportDeadline : Date := ⟨1999, 12, 31⟩

theorem report_five_years : reportDeadline = transpositionDeadline.addMonths 60 := by decide

/-- Art. 10(2), (3): national measures refer to the Directive and their main provisions are
    communicated to the Commission. -/
def transpositionInOrder (inForceBy : Date) (referenceMade mainProvisionsCommunicated : Bool) :
    Bool :=
  decide (inForceBy ≤ transpositionDeadline) && referenceMade && mainProvisionsCommunicated

end EuLaw.Consumer.UnfairTerms
