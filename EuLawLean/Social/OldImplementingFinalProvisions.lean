import EuLawLean.Social.OldImplementingProvisions
import EuLawLean.Social.OldCoordinationPrinciples
import EuLawLean.Social.ImplementingFinalProvisions

/-!
# Miscellaneous, transitional and final provisions of Regulation (EEC) No 574/72

Source: Regulation (EEC) No 574/72 of the Council of 21 March 1972 laying down the procedure for
implementing Regulation (EEC) No 1408/71, OJ L 74, 27.3.1972, p. 1, CELEX 31972R0574, Title VI
"Miscellaneous provisions" (Arts. 108 to 116), Title VIa "Provisions governing electronic data
processing" (Arts. 117 to 117c) and Title VII "Transitional and final provisions" (Arts. 118 to
122). Version used: the last consolidated text, `01972R0574-20090302`, retrieved from CELLAR on
13 December 2026, compared with the French text of the same consolidation. The provisions are those
of the consolidated version of Regulation (EC) No 118/97 (the base `B`), with Title VIa inserted by
Regulation (EC) No 1290/97 (`M1`) and Art. 117(1) as amended by Regulation (EC) No 631/2004
(`M10`), Art. 120 as replaced by Regulation (EC) No 307/1999 (`M4`) and Art. 122 as replaced by
Regulation (EC) No 1399/1999 (`M5`). "The Regulation" means Regulation (EEC) No 1408/71. Titles I
to III are in `EuLawLean/Social/OldImplementingProvisions.lean`.

Regulation 574/72 applies when Regulation 1408/71 does (`OldPensionCoordination.governing`); its
repeal and residual application are modelled in `ImplementingFinalProvisions` (Art. 96 of
Regulation 987/2009, `reg574Applies`). The successor rules are Arts. 6, 8, 9, 21(2), 71 to 85, 87,
92 and 94 of Regulation 987/2009, modelled in `ImplementingGeneralProvisions`,
`ApplicableLegislationProcedure`, `RecoveryAndOffsetting`, `CrossBorderRecovery`,
`ImplementingFinalProvisions` and `PensionProcedure`.

## What is modelled

1. Art. 108: proof of the status of seasonal worker, with the definition of Art. 1(c) of 1408/71
   (`OldCoordinationPrinciples.SeasonalFacts`).
2. Art. 109: payment of contributions by the employed person for an employer with no place of
   business in the State of employment.
3. Arts. 110 to 112: the good offices of the institution of residence, the deduction of
   overpayments from pension arrears and from other payments, the deduction of assistance, and the
   overpayments that remain finally chargeable (Case 199/88 Cabras).
4. Art. 113: refunds and debits for benefits in kind provided to persons employed in international
   transport.
5. Art. 114: provisional benefits in a dispute on the applicable legislation or the institution.
6. Art. 115: the procedure of a medical examination carried out for another Member State.
7. Arts. 116 and 121: agreements recorded in Annex 5 and agreements in force on 30 September 1972.
8. Arts. 117 to 117c: who does what in electronic data processing, and the prior opinion of the
   Technical Commission.
9. Arts. 118 to 119a: double award and reassessment for contingencies before 1 October 1972,
   1 July 1982 and 1 January 1987, and the revision of pensions awarded before 1 January 1987.
10. Art. 120: application to students, except Arts. 10 and 10a.
11. Art. 122: amendment of the Annexes.

## Differences from Regulation 987/2009, proved below or shown in the tests

* Art. 109 looks at the State of employment, Art. 21(2) of 987/2009 at the competent State: a
  posted worker can take over the payment of contributions under 574/72 only, a worker employed in
  a non-competent State by an employer established there under 987/2009 only (`art109_differs`;
  the same where the person works in the competent State, `art109_agrees`).
* Art. 111(1) recovers a pension overpayment from arrears without a time limit and passes the
  remainder to the general deduction of para. 2; Art. 72(2) of 987/2009 uses arrears only and only
  if the creditor answers within two months (`art111_ge_art72_2`, `art111Pension_eq`). Arts.
  111(2) and (3) are Arts. 72(1) and (3) (the same functions).
* Art. 114 gives provisional benefits under the legislation of the place of residence even in a
  dispute on the applicable legislation, where Art. 6(1) of 987/2009 makes the person subject
  provisionally to a legislation by an order of priority (`art114_vs_art6_1`); in a dispute on the
  institution the rule is that of Art. 6(2) (`art114_eq_art6_2`).
* Art. 119a(4) gives one year for a request for revision with effect from 1 January 1987, where
  Art. 87(6) of 883/2004 gives two years from its date of application (`one_year_not_two`).
* Art. 112 (irrecoverable overpayments finally chargeable to the institution) has no counterpart
  in the text of Regulation 987/2009.
* Same result: the double award of Arts. 118(1), 119(1) and 119a(1) is that of Art. 94(1) of
  987/2009 (`transitional`, reusing `PensionProcedure`), and so is the reassessment without
  reduction of Arts. 118(2), 119(2) and 119a(2) (`reassessment_no_reduction`); the agreements of
  Art. 121(2) continue under Art. 9(3) of 987/2009 if listed in its Annex 1 (`agreement_chain`); the
  examining institution of Art. 115 is that of Art. 87(1) of 987/2009 (`examining_state`).

Arithmetic: amounts in natural numbers (for example cents).

## Case law

Operative part read on CELLAR on 13 December 2026: Case 199/88 Cabras, 21 March 1990 (Art. 112 as
codified by Regulation (EEC) No 2001/83), point 2: where a recalculation under Art. 51(2) of 1408/71
reduces the benefit of one institution and the other institution holds no arrears, Art. 112 does not
oblige the first institution to bear the overpayment; grounds, paras. 41 to 43: Art. 111 is only an
option, the institution may recover directly from the recipient, and the lack of arrears does not
make recovery impossible. No other judgment in the CELLAR metadata of 31972R0574 interprets
Arts. 108 to 122; Case C-250/13 Wagener interprets Art. 107(6), outside this module.

## Assumptions (also stated at each definition)

* Art. 108: a certificate replaces the stamped contract only where no seasonal contract was
  concluded in the State of work.
* Art. 111(1): what cannot be deducted from the arrears is deducted under para. 2 only if the
  legislation of the creditor allows the request; the limits of the legislation of the paying
  institution are an input (`RecoveryAndOffsetting.Means`).
* Art. 112: recovery is impossible only if neither deduction nor direct recovery is possible
  (Cabras); the route of the payment (directly or through another institution) does not matter.
* Arts. 116 and 121: an agreement not entered in Annex 5 has no effect under the implementing
  Regulation; an agreement of Art. 121(2) must have been in force on 30 September 1972.
* Arts. 118 and 119: the date of implementation in a Member State, if later than 1 October 1972 or
  1 July 1982, is an input.
* Art. 119a(2): "without prejudice to the provisions of Article 3" refers to Art. 3 of
  Regulation (EEC) No 3811/86 (CELEX 31986R3811, read on CELLAR), which inserted Art. 119a and
  protects rights acquired before 1 January 1987; read with it, the reassessment does not reduce
  the amount awarded, as under Arts. 118(2) and 119(2).
* Art. 119a(4): the year runs under Regulation (EEC, Euratom) No 1182/71, as for the two years of
  Art. 87(6) of 883/2004 in `OldPensionCoordination`; the date of entitlement after 1 January 1987
  is an input.

## Not modelled

The content of Annex 5 (agreements), Annex 10 (designated bodies) and the Audit Board's statement
(Art. 113(3)); the presumptions of Arts. 20(1) (deleted) and 62(1) to which Art. 113 refers (Art.
62, accidents at work, belongs to another package on Title IV, Chapter 4); the procedures of Art. 87
of Regulation 1408/71; the data protection rules of Art. 117b(1); the content of the architecture
rules and of the decisions of the Administrative Commission; the rest of Regulation (EEC) No
3811/86, whose effect on Art. 15(1)(a) is in `OldPensionProcedure`.
-/

namespace EuLaw.Social.OldImplementingFinalProvisions

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Seasonal workers (Art. 108) -/

/-- Art. 108: the evidence an employed person produces to prove seasonal work. -/
inductive SeasonalEvidence where
  /-- The contract of employment stamped by the employment services of the Member State of
      work. -/
  | stampedContract
  /-- The certificate of the institution of the country of employment, issued on a claim for
      benefits on the information supplied by the person. -/
  | certificate
  | none
  deriving DecidableEq, Repr

/-- Art. 108: the seasonal nature of the work is proved by the stamped contract where a seasonal
    contract was concluded in the Member State of work; otherwise by the certificate of the
    institution of that State. -/
def seasonalWorkProven (contractConcludedThere : Bool) : SeasonalEvidence → Bool
  | .stampedContract => contractConcludedThere
  | .certificate => !contractConcludedThere
  | .none => false

/-- Art. 108 with Art. 1(c) of Regulation 1408/71 (`OldCoordinationPrinciples.SeasonalFacts`):
    the status of seasonal worker is established when the facts of Art. 1(c) hold and the seasonal
    nature of the work is proved as Art. 108 requires. -/
def seasonalStatus (s : OldCoordinationPrinciples.SeasonalFacts) (contractConcludedThere : Bool)
    (e : SeasonalEvidence) : Bool :=
  s.seasonal && seasonalWorkProven contractConcludedThere e

/-- Art. 108 cannot extend Art. 1(c): work for more than eight months is not seasonal whatever
    the evidence. -/
theorem evidence_not_enough (s : OldCoordinationPrinciples.SeasonalFacts) (c : Bool)
    (e : SeasonalEvidence) (h : 8 < s.months) : seasonalStatus s c e = false := by
  simp [seasonalStatus, OldCoordinationPrinciples.not_seasonal_over_eight s h]

/-! ## Payment of contributions by the employed person (Art. 109) -/

/-- An employment, for Art. 109 and Art. 21(2) of Regulation 987/2009. -/
structure Employment109 where
  /-- The Member State in whose territory the employed person is employed. -/
  employmentState : MemberState
  /-- The Member State whose legislation applies. -/
  competent : MemberState
  /-- The Member States where the employer has a place of business. -/
  placesOfBusiness : List MemberState
  deriving DecidableEq, Repr

/-- Art. 109: an employer with no place of business in the Member State in whose territory the
    employed person is employed may agree with the employed person that the latter assumes the
    employer's obligations as to the payment of contributions; the employer notifies the competent
    institution (or the designated institution) of the arrangement. -/
def arrangement109 (e : Employment109) : Bool := !e.placesOfBusiness.contains e.employmentState

/-- Art. 21(2) of Regulation 987/2009: the same arrangement, for an employer with no place of
    business in the Member State whose legislation is applicable. -/
def arrangement987 (e : Employment109) : Bool := !e.placesOfBusiness.contains e.competent

/-- Art. 21(2) of Regulation 987/2009 in the terms of `ApplicableLegislationProcedure.payer`. -/
theorem arrangement987_payer (e : Employment109) (seat : MemberState) :
    ApplicableLegislationProcedure.payer ⟨seat, e.placesOfBusiness.contains e.competent⟩ true =
      (if arrangement987 e then .employeeOnBehalf else .employer) := by
  unfold arrangement987
  cases e.placesOfBusiness.contains e.competent <;> rfl

/-- Arts. 109 and 21(2) agree when the person works in the competent Member State. -/
theorem art109_agrees (e : Employment109) (h : e.employmentState = e.competent) :
    arrangement109 e = arrangement987 e := by
  simp [arrangement109, arrangement987, h]

/-- Art. 109 against Art. 21(2): the reference State differs. A worker posted from Germany to
    France by an employer established only in Germany, German legislation remaining applicable:
    the arrangement is possible under 574/72 (no place of business in France), not under 987/2009
    (a place of business in the competent State). The other way round, a person residing and
    partly working in Belgium, subject to Belgian legislation, employed in Luxembourg by an
    undertaking established only there. -/
theorem art109_differs :
    arrangement109 ⟨.FR, .DE, [.DE]⟩ = true ∧ arrangement987 ⟨.FR, .DE, [.DE]⟩ = false ∧
      arrangement109 ⟨.LU, .BE, [.LU]⟩ = false ∧ arrangement987 ⟨.LU, .BE, [.LU]⟩ = true := by
  decide

/-! ## Overpayments (Arts. 110 to 112) -/

/-- Art. 110: where the institution that provided benefits takes action against a person who
    received benefits not due, the institution of the place of residence of that person (or the
    institution designated by the competent authority of the Member State of residence) lends its
    good offices. The Member State whose institution helps; `none` if the person resides in the
    creditor's own State. Arts. 75 to 85 of Regulation 987/2009 replace the good offices by
    requests for information, notification and recovery (`CrossBorderRecovery`). -/
def goodOffices (creditor residence : MemberState) : Option MemberState :=
  if creditor = residence then none else some residence

/-- Art. 111(1) and (2): an institution that overpaid invalidity, old-age or survivors' benefits
    when awarding or reviewing them under Chapter 3 of Title III of Regulation 1408/71 may ask the
    institution of another Member State paying corresponding benefits to deduct the overpayment
    from the arrears it pays; what cannot be deducted from the arrears follows para. 2, a deduction
    from the amounts it pays, if the legislation of the creditor allows the request
    (`requestAllowed`) and within the limits of the legislation of the paying institution
    (`RecoveryAndOffsetting.Means`, reused). The amount transferred to the creditor. -/
def art111Pension (requestAllowed : Bool) (undue : Nat) (m : RecoveryAndOffsetting.Means) :
    Nat :=
  min undue m.arrears + (if requestAllowed then min (undue - m.arrears) m.ongoingDeductible else 0)

/-- Art. 111(2): any other overpayment, deducted from the amounts the other institution pays,
    under the conditions and within the limits of both legislations. The same rule as Art. 72(1)
    of Regulation 987/2009 (`RecoveryAndOffsetting.art72_1Deduction`). -/
def art111_2 (requestAllowed : Bool) (undue : Nat) (m : RecoveryAndOffsetting.Means) : Nat :=
  RecoveryAndOffsetting.art72_1Deduction requestAllowed undue m

/-- Art. 111(3): a body that gave assistance during a period of entitlement to benefits under the
    legislation of another Member State, and is legally entitled to reclaim those benefits, may
    ask for the deduction of the assistance; for a family member, from the amounts paid for that
    family member. The same rule as Art. 72(3) of Regulation 987/2009. -/
def art111_3 (entitledToReclaim concurrentEntitlement : Bool) (assistance : Nat)
    (m : RecoveryAndOffsetting.Means) : Nat :=
  RecoveryAndOffsetting.art72_3Deduction entitledToReclaim concurrentEntitlement assistance m

/-- Art. 111(1) and (2) together: when the creditor's legislation allows the request, a pension
    overpayment is recovered from arrears and ongoing payments as far as they go, as any other
    overpayment. -/
theorem art111Pension_eq (undue : Nat) (m : RecoveryAndOffsetting.Means) :
    art111Pension true undue m = RecoveryAndOffsetting.offsetAmount undue m := by
  simp only [art111Pension, RecoveryAndOffsetting.offsetAmount, ↓reduceIte]
  omega

/-- Art. 111(1) against Art. 72(2) of Regulation 987/2009: 574/72 never recovers less from a
    pension overpayment. Art. 72(2) uses arrears only, and only if the creditor communicates the
    amount within two months; Art. 111(1) has no time limit and passes the remainder to para. 2. -/
theorem art111_ge_art72_2 (hol : List Date) (c : RecoveryAndOffsetting.PensionArrearsCase)
    (r : Bool) (o : Nat) :
    c.transferred hol ≤ art111Pension r c.undue ⟨c.arrears, o⟩ := by
  simp only [RecoveryAndOffsetting.PensionArrearsCase.transferred, art111Pension]
  split <;> omega

/-- Art. 112: an overpayment, made directly or through another institution. -/
structure Overpayment where
  /-- Recovery by deduction under Art. 111 is possible. -/
  offsetPossible : Bool
  /-- Recovery from the recipient under the legislation of the institution is possible (Case
      199/88 Cabras: Art. 111 is only an option, and the institution may recover directly). -/
  directRecoveryPossible : Bool
  /-- The payment not due results from fraud. -/
  fraud : Bool
  deriving DecidableEq, Repr

/-- Art. 112: where recovery has become impossible, the amounts remain finally chargeable to the
    institution that made the payment, save where it results from fraud. Recovery is impossible
    only if neither deduction nor direct recovery is possible (Cabras: the lack of arrears in
    another Member State does not make recovery impossible). -/
def finallyChargeable (o : Overpayment) : Bool :=
  !o.offsetPossible && !o.directRecoveryPossible && !o.fraud

/-- Case 199/88 Cabras, point 2: an institution that overpaid during a recalculation, where the
    other institution holds no arrears, does not bear the overpayment if it can recover it from
    the recipient. -/
theorem cabras (fraud : Bool) : finallyChargeable ⟨false, true, fraud⟩ = false := by
  simp [finallyChargeable]

/-- Art. 112: a fraudulent payment never remains finally chargeable to the institution. -/
theorem fraud_not_chargeable (o : Overpayment) (h : o.fraud = true) :
    finallyChargeable o = false := by
  simp [finallyChargeable, h]

/-! ## International transport (Art. 113) -/

/-- Art. 113: benefits in kind provided to a person employed in international transport. -/
inductive TransportCase where
  /-- Para. 1: provided by the institution of the place of stay on the presumption of
      Art. 20(1) or 62(1) of the implementing Regulation, the competent institution not
      recognising the right. -/
  | rightNotRecognised
  /-- Para. 2: provided on presentation of the certified statement of Art. 20(1) or 62(1) to a
      person who had not applied before to the institution of the place of stay and is not
      entitled. -/
  | certifiedStatement
  deriving DecidableEq, Repr

/-- The institution that refunds the institution of the place of stay. -/
inductive Refunder where
  | competentInstitution
  /-- The institution shown as competent in the certified statement, or another institution
      designated by the competent authority. -/
  | shownCompetentOrDesignated
  deriving DecidableEq, Repr

/-- Art. 113(1) and (2): who refunds. Para. 3: the same institution debits the recipient with the
    value of the benefits not due and notifies the debit to the Audit Board. -/
def refunder113 : TransportCase → Refunder
  | .rightNotRecognised => .competentInstitution
  | .certifiedStatement => .shownCompetentOrDesignated

/-- Art. 113(1) to (3): the institution of the place of stay is always refunded in full and the
    recipient debited with the same amount. The amounts (refund, debit). -/
def settle113 (value : Nat) : Nat × Nat := (value, value)

/-! ## Provisional benefits in a dispute (Art. 114) -/

/-- Art. 114: the subject of the dispute between the institutions or authorities of two or more
    Member States. -/
inductive DisputeSubject where
  /-- Which legislation applies under Title II of Regulation 1408/71. -/
  | legislation
  /-- Which institution should provide the benefits. -/
  | institution
  deriving DecidableEq, Repr

/-- A dispute under Art. 114. -/
structure Dispute114 where
  subject : DisputeSubject
  concerned : List MemberState
  residence : MemberState
  /-- The Member State of the institution to which the claim was first submitted. -/
  firstSubmitted : MemberState
  /-- The person could claim benefits if there were no dispute. -/
  entitledAbsentDispute : Bool
  deriving DecidableEq, Repr

/-- Art. 114: the person provisionally receives the benefits of the legislation of the institution
    of the place of residence or, if not residing in one of the Member States concerned, of the
    institution to which the claim was first submitted, whatever the subject of the dispute. -/
def art114 (d : Dispute114) : Option MemberState :=
  if d.entitledAbsentDispute then
    some (if d.residence ∈ d.concerned then d.residence else d.firstSubmitted)
  else none

/-- Art. 114 and Art. 6(2) of Regulation 987/2009 give the same provisional benefits
    (`ImplementingGeneralProvisions.provisionalBenefits`). -/
theorem art114_eq_art6_2 (d : Dispute114) :
    art114 d = ImplementingGeneralProvisions.provisionalBenefits
      ⟨d.concerned, d.residence, d.firstSubmitted, d.entitledAbsentDispute⟩ := rfl

/-- Art. 114 against Art. 6(1) of Regulation 987/2009 in a dispute on the applicable legislation:
    a person residing in France and working only in Luxembourg, France and Luxembourg disagreeing.
    Under 574/72 the person provisionally receives French benefits (residence); under 987/2009 the
    person is provisionally subject to Luxembourg legislation (Art. 6(1)(a), the only State of
    activity). -/
theorem art114_vs_art6_1 :
    art114 ⟨.legislation, [.FR, .LU], .FR, .LU, true⟩ = some .FR ∧
      ImplementingGeneralProvisions.provisionalLegislation ⟨[.FR, .LU], .FR, [.LU], .LU⟩ =
        .LU := by
  decide

/-! ## Medical examinations (Art. 115) -/

/-- The procedure followed by the institution of the place of stay or residence. -/
inductive ExamProcedure where
  /-- The procedure of the legislation it administers. -/
  | ownLegislation
  /-- The procedure the competent institution indicates on request. -/
  | askCompetent
  deriving DecidableEq, Repr

/-- Art. 115: the institution of the place of stay or residence that carries out a medical
    examination under Art. 87 of Regulation 1408/71 follows the procedures of its own legislation;
    in their absence it asks the competent institution which procedures to apply. Art. 87(1) of
    Regulation 987/2009 keeps the first rule, adds that the debtor institution informs it of any
    special requirements, and has no fallback. -/
def art115 (ownProcedures : Bool) : ExamProcedure :=
  if ownProcedures then .ownLegislation else .askCompetent

/-- Art. 115: the examining Member State is the one of the place of stay or residence when it is
    not the competent one, as under Art. 87(1) of Regulation 987/2009
    (`ImplementingFinalProvisions.examiningState`, reused). -/
theorem examining_state (c : ImplementingFinalProvisions.Check) (s : MemberState)
    (h : ImplementingFinalProvisions.examiningState c = some s) : s = c.stayState :=
  (ImplementingFinalProvisions.examiningState_other c s h).1

/-! ## Agreements of Annex 5 (Arts. 116 and 121) -/

/-- Art. 121(2): the day preceding 1 October 1972. -/
def dayBefore1October1972 : Date := ⟨1972, 9, 30⟩

/-- Arts. 116 and 121: an agreement between Member States or their competent authorities. -/
inductive Agreement where
  /-- Art. 116(1): an agreement under Art. 92(2) of Regulation 1408/71 (recovery of
      contributions), to be entered in Annex 5. -/
  | contributions
  /-- Art. 116(2): an agreement for the implementation of Art. 51 of Regulation 1408/71,
      concluded before. -/
  | revalorisation
  /-- Art. 121(1): an agreement supplementing the administrative procedure. -/
  | supplementary
  /-- Art. 121(2): a similar agreement in force on 30 September 1972 (with the date from which it
      was in force). -/
  | preexisting (inForceFrom : Date)
  deriving DecidableEq, Repr

/-- Arts. 116 and 121: the agreement applies under the implementing Regulation if it is entered
    in Annex 5; an agreement of Art. 121(2) must also have been in force on 30 September 1972.
    Assumption: an agreement of Art. 116(1) or Art. 121(1) not yet entered in Annex 5 has no effect
    under the implementing Regulation (the text says it "shall be entered", "are listed"). -/
def agreementApplies (a : Agreement) (inAnnex5 : Bool) : Bool :=
  match a with
  | .preexisting f => decide (f ≤ dayBefore1October1972) && inAnnex5
  | _ => inAnnex5

/-- Art. 121(2) and Art. 9(3) of Regulation 987/2009
    (`ImplementingGeneralProvisions.oldAgreementContinues`): an agreement in force since before
    1 October 1972 and listed in Annex 5 to 574/72 and in Annex 1 to 987/2009 runs on under both
    Regulations. -/
theorem agreement_chain (f : Date) (hf : f ≤ dayBefore1October1972) :
    agreementApplies (.preexisting f) true = true ∧
      ImplementingGeneralProvisions.oldAgreementContinues f true true = true := by
  have h2 : f ≤ ImplementingGeneralProvisions.dayBeforeEntryIntoForce :=
    Nat.le_trans hf (by decide)
  simp [agreementApplies, ImplementingGeneralProvisions.oldAgreementContinues, hf, h2]

/-! ## Electronic data processing (Arts. 117 to 117c) -/

/-- The bodies of Title VIa. -/
inductive Actor where
  | administrativeCommission
  | technicalCommission
  | memberStates
  | europeanCommission
  deriving DecidableEq, Repr

/-- The tasks of Title VIa. -/
inductive Task where
  /-- Art. 117(1): adapting the models of documents, routing channels and transmission
      procedures to new data processing techniques. -/
  | adaptModels
  /-- Art. 117(2): ensuring the general application of the adapted models and procedures. -/
  | ensureApplication
  /-- Art. 117a(1), first subparagraph: furthering the use of telematic services. -/
  | furtherTelematics
  /-- Art. 117a(1), second subparagraph: supporting activities of common interest. -/
  | supportCommonInterest
  /-- Art. 117a(2): adopting the common architecture rules (security, standards). -/
  | architectureRules
  /-- Art. 117b(1): managing a Member State's own part of the telematic services, under the
      Community rules on the protection of personal data. -/
  | manageOwnPart
  /-- Art. 117b(2): laying down the operation of the common part. -/
  | operateCommonPart
  /-- Art. 117c(1): setting up the Technical Commission and its methods and composition. -/
  | setUpTechnicalCommission
  /-- Art. 117c(2): gathering documents, studies, reports and opinions, other tasks referred. -/
  | technicalWork
  deriving DecidableEq, Repr

/-- Title VIa: who does what. -/
def responsible : Task → Actor
  | .adaptModels | .ensureApplication | .architectureRules | .operateCommonPart
  | .setUpTechnicalCommission => .administrativeCommission
  | .furtherTelematics | .manageOwnPart => .memberStates
  | .supportCommonInterest => .europeanCommission
  | .technicalWork => .technicalCommission

/-- Art. 117c(1): the Technical Commission delivers reports and a reasoned opinion before the
    decisions taken pursuant to Arts. 117, 117a and 117b; Art. 117(1) and 117a(2) add that the
    Administrative Commission acts on its proposals. The decisions concerned. -/
def needsTechnicalOpinion : Task → Bool
  | .adaptModels | .ensureApplication | .architectureRules | .operateCommonPart => true
  | _ => false

/-- Art. 117c(1): a decision of the Administrative Commission under Title VIa is properly taken
    only after the reasoned opinion of the Technical Commission. -/
def decisionProper (t : Task) (opinionDelivered : Bool) : Bool :=
  !needsTechnicalOpinion t || opinionDelivered

/-- Art. 117c(1): every decision that needs the opinion of the Technical Commission is one of the
    Administrative Commission. -/
theorem opinion_for_commission (t : Task) (h : needsTechnicalOpinion t = true) :
    responsible t = .administrativeCommission := by
  cases t <;> simp_all [needsTechnicalOpinion, responsible]

/-! ## Transitional provisions for pensions (Arts. 118 to 119a) -/

/-- Art. 118: 1 October 1972, the date of implementation for employed persons (the later date of
    implementation in a Member State is an input of the functions below). -/
def employedDate : Date := ⟨1972, 10, 1⟩

/-- Art. 119: 1 July 1982, the date of implementation for self-employed persons (Regulation (EEC)
    No 1390/81). -/
def selfEmployedDate : Date := ⟨1982, 7, 1⟩

/-- Art. 119a: 1 January 1987, the date from which the last part of Art. 15(1)(a) (Regulation
    (EEC) No 3811/86) applies. -/
def date3811 : Date := ⟨1987, 1, 1⟩

/-- Arts. 118(1), 119(1) and 119a(1): a claim for a contingency that arose before the date
    `inForce`, not awarded before it, for benefits due for an earlier period, gives rise to a
    double award: before that date under the Regulation (or the agreements between the Member
    States) in its previous form, from that date under the Regulation, the person keeping the
    previous amount if higher. The rule is the one of Art. 94(1) of Regulation 987/2009, reused
    (`PensionProcedure.doubleAward` and `PensionProcedure.transitionalAmount`). The monthly amount
    due. `none`: no double award. -/
def transitional (inForce contingency month : Date) (awardedBefore benefitsDueBefore : Bool)
    (previousRules newRules : Nat) : Option Nat :=
  if PensionProcedure.doubleAward inForce contingency awardedBefore benefitsDueBefore then
    some (PensionProcedure.transitionalAmount inForce month previousRules newRules)
  else none

/-- Arts. 118(1) and 119(1): the double award never lowers the pension below the previous
    rules. -/
theorem transitional_no_loss (i c m : Date) (a b : Bool) (o n x : Nat)
    (h : transitional i c m a b o n = some x) : o ≤ x := by
  unfold transitional at h
  split at h
  · cases h; exact PensionProcedure.transitional_no_loss i m o n
  · cases h

/-- Arts. 118(2), 119(2) and 119a(2): a claim submitted from the date gives rise to the automatic
    reassessment, under the Regulation, of the benefits awarded for the same contingency before it
    by the institutions of other Member States. Arts. 118(2) and 119(2) say that the reassessment
    may not reduce the amount awarded. Art. 119a(2) instead reserves "the provisions of
    Article 3", that is Art. 3 of Regulation (EEC) No 3811/86, which inserted Art. 119a: that
    Regulation "shall not prejudice rights acquired before it entered into force by virtue of
    Regulations (EEC) No 1408/71 and (EEC) No 574/72". Read so, the three paragraphs give the same
    result, that of Art. 94(2) of Regulation 987/2009 (`PensionProcedure.reassessed`, reused). -/
def reassessed (awarded underRegulation : Nat) : Nat :=
  PensionProcedure.reassessed awarded underRegulation

/-- Arts. 118(2), 119(2) and 119a(2): the reassessment never reduces the amount awarded. -/
theorem reassessment_no_reduction (a n : Nat) : a ≤ reassessed a n :=
  PensionProcedure.reassessed_no_reduction a n

/-- Art. 119a(4): the end of the year from 1 January 1987 for the request of Art. 119a(3)
    (Regulation 1182/71, as for Art. 87(6) of 883/2004 in `OldPensionCoordination.reviewDeadline`,
    assumption). -/
def revisionDeadline (hol : List Date) : Date := Reg1182_71.periodEndDate hol date3811 (.years 1)

/-- Art. 119a(3) to (5): the effect of a request to revise a pension awarded before 1 January 1987
    in the light of Regulation 3811/86. Within one year: rights from 1 January 1987, or from the
    date of entitlement to the pension if later, without forfeiture or limitation. Later: from the
    date of the request, national rules on forfeiture and limitation applying, unless more
    favourable national provisions (`OldPensionCoordination.lateReviewFrom`, reused). The type of
    the request and of the effect are those of Art. 87(5) to (7) of Regulation 883/2004. -/
def revision119a (hol : List Date) (r : OldPensionCoordination.ReviewRequest) (entitlement : Date) :
    Option ThirdCountryNationalsSS.Effect :=
  if !r.pensionBefore then none
  else if r.lodged.toDays ≤ (revisionDeadline hol).toDays then
    some ⟨if date3811 < entitlement then entitlement else date3811, false⟩
  else some ⟨OldPensionCoordination.lateReviewFrom date3811 r, true⟩

/-- Art. 119a(4) and (5) against Art. 87(6) and (7) of Regulation 883/2004
    (`OldPensionCoordination.reviewEffect`): the same structure with one year instead of two. A
    request lodged on 1 June 1988 is late under Art. 119a, but would be in time under a two-year
    rule from the same date. -/
theorem one_year_not_two :
    let r : OldPensionCoordination.ReviewRequest := ⟨true, ⟨1988, 6, 1⟩, none⟩
    revision119a [] r ⟨1980, 1, 1⟩ = some ⟨⟨1988, 6, 1⟩, true⟩ ∧
      OldPensionCoordination.reviewEffect [] date3811 r = some ⟨date3811, false⟩ := by
  decide

/-! ## Students and the Annexes (Arts. 120 and 122) -/

/-- Art. 120: the implementing Regulation applies by analogy to students, where appropriate, with
    the exception of Arts. 10 and 10a. -/
def appliesToStudents (article : String) : Bool := !(["10", "10a"].contains article)

/-- Art. 120 is consistent with Chapter 7 of Regulation 1408/71: a student has no right under
    Art. 73 (`OldFamilyBenefits.art73Applies`), and the overlap rules of Arts. 10 and 10a that
    implement it do not apply to him. -/
theorem students_no_family_overlap :
    appliesToStudents "10" = false ∧ appliesToStudents "10a" = false ∧
      OldFamilyBenefits.art73Applies .student = false := by
  decide

/-- Art. 122: the Annexes are amended by a Commission Regulation at the request of the Member
    State or Member States concerned or their competent authorities, after the unanimous opinion of
    the Administrative Commission. Art. 92 of Regulation 987/2009 instead allowed the amendment of
    its Annexes 1 to 5 at the request of the Administrative Commission, until its deletion on
    1 November 2026. -/
def annexAmendmentProper (requestedByMemberStates unanimousOpinion : Bool) : Bool :=
  requestedByMemberStates && unanimousOpinion

end EuLaw.Social.OldImplementingFinalProvisions
