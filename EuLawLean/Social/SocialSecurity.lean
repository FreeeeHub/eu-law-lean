import EuLawLean.Time.Calendar

/-!
# Coordination of social security systems: Regulations (EC) No 883/2004 and 987/2009

Sources, retrieved from CELLAR on 10 December 2026:
* Regulation (EC) No 883/2004 (the basic Regulation), consolidated text `02004R0883-20261101`,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02004R0883-20261101>;
* Regulation (EC) No 987/2009 (the implementing Regulation), consolidated text
  `02009R0987-20261101`;
* the previous consolidated versions `02004R0883-20190731` and `02009R0987-20180101`, for the
  provisions whose amended version does not yet apply;
* Regulation (EU) 2026/2359 of the European Parliament and of the Council of 7 October 2026
  amending both Regulations (OJ L, 2026/2359, 27.10.2026), the outcome of the Commission proposal
  COM(2016) 815 of 13 December 2016. Provisional trilogue agreements of March 2019 and December
  2021 failed to obtain a qualified majority in Coreper; the file was concluded in 2026
  (Parliament position 7 July 2026, Council decision 28 September 2026). It entered into force on
  1 November 2026 (Art. 3: first day of the month following publication), but most of its
  substantive changes apply later, under the new Art. 91 of 883/2004 and Art. 97 of 987/2009:
  - from 1 November 2026: Art. 11(5) (flight crew, home base), Art. 50(2), Art. 72(ea),
    Arts. 75a and 86, Art. 87a(2) (deleted), Arts. 87b to 88c, most Annexes; in 987/2009 e.g.
    Art. 1(2) (definition of fraud), Art. 65, Art. 87a;
  - from 1 January 2027: Art. 64 of 987/2009 (monthly fixed amounts for the reimbursement of
    benefits in kind; Art. 97, second paragraph, point (3), of 987/2009);
  - from 2 November 2028: Art. 11(2), Art. 12 (posting), Art. 13(4a) and (5), Arts. 60a to 63,
    64(1)(c) and (3) (export of unemployment benefits: six months instead of three), 64a, 65
    (unemployed persons who resided in another Member State) and the deletion of Art. 65a; in
    987/2009 Art. 14(1), (1a), (3), (5a), (10), (12), Art. 15 (prior notification of postings)
    and Art. 16(1), (2), (3) and (5);
  - Luxembourg: for persons for whom Luxembourg was the competent Member State during their last
    activity, Arts. 65, 65a and 86 in the version in force before 1 November 2026 apply until
    2 November 2031, which Luxembourg may prolong until 2 November 2033.
  So on 10 December 2026 the posting and frontier-worker unemployment rules still in application
  are those resulting from Regulation (EU) No 465/2012; the model computes both versions and
  selects one from the date of the situation for applicable legislation, except Art. 12, from
  the date on which the person was sent (Art. 87b(4), third subparagraph), and from the date of
  the claim for unemployment benefits (Art. 87b(6)).

## Telework

Framework Agreement on the application of Article 16(1) of Regulation (EC) No 883/2004 in cases
of habitual cross-border telework, in force from 1 July 2023, concluded for five years and
automatically extended each time for another five years (Art. 6(2)); Belgium is the depository
State, <https://socialsecurity.belgium.be/en/internationally-active/cross-border-telework-eu-eea-and-switzerland>
(signatory list read on 10 December 2026: 23 States, the latest Estonia from 1 February 2026).
Art. 3: upon request, a person covered by Art. 2 is subject to the legislation of the State of
the employer's registered office or place of business, provided that the cross-border telework in
the State of residence is less than 50 % of the total working time. Art. 2: residence in a
signatory State, employer(s) with registered office or place of business in only one other
signatory State, persons to whom the legislation of the State of residence would apply under
Art. 13(1)(a); not covered: persons who habitually pursue an activity other than cross-border
telework in the State of residence, or an activity in a third State, or who are self-employed.

## What is modelled

1. Applicable legislation (Title II): Art. 11(1) single legislation, Art. 11(3)(a), (b), (d)
   and (e), Art. 12 (both versions, with Art. 14(1), (1a), (2), (3) of 987/2009), Art. 13(1) to
   (4a), Art. 14(8) of 987/2009 (25 % indicator), Art. 16(1) individual agreements and the
   telework Framework Agreement; the rest of Art. 14 of 987/2009: activities in two or more
   States simultaneously or in alternation (paras. 5, 6), the registered office or place of
   business and, until 1 November 2028, the home base of flight crew (para. 5a, both versions),
   marginal activities (para. 5b), posting or multi-State activity by duration (para. 7), the
   12-month projection and, from 2 November 2028, the 24-month maximum and reassessment
   (para. 10), employers established outside the Union (para. 11), residence outside the Union
   from 2 November 2028 (para. 12).
2. Old-age pensions: Art. 6 aggregation, Art. 52 independent and pro rata benefit, Art. 57
   periods of less than one year.
3. Unemployment: Art. 64(1)(c) export period, Art. 65 (both versions), Art. 65a(1) and (2) of the
   previous text and the reimbursement under the current Art. 65(6) and (7).

Arithmetic: shares are whole percentages of working time or remuneration; periods are whole
months; amounts are natural numbers (for example cents). The pro rata benefit is
`theoretical * own / total`, rounded down (the Regulation sets no rounding rule; national rounding
rules are not modelled).

Assumptions (also stated at each definition):
* Art. 14(8) of 987/2009 makes the 25 % threshold an indicator within an overall assessment. Here a
  substantial part is pursued in a State when its share of working time or its share of
  remuneration reaches 25 % (either indicator suffices).
* Marginal activities (Art. 14(5b) of 987/2009) are assumed already removed from the input.
* An individual Art. 16(1) agreement, when given, prevails over everything else; a civil servant
  is subject to the administration's State (Art. 11(3)(b), Art. 13(4)).
* A posting that does not qualify under Art. 12 leaves the person subject to the host State
  (Art. 11(3)(a)): the person is assumed to work only there during the posting.
* Art. 57(2) makes the other institutions take the short periods of a relieved institution
  into account "for the purposes of Article 52(1)(b)(i)" (the theoretical amount); read a
  contrario, as Art. 48(2) of Regulation (EEC) No 1408/71 said expressly, they are left out of
  the ratio of Art. 52(1)(b)(ii) (`ratioTotal`), although that point speaks of the periods
  completed under the legislations of "all the Member States concerned".
* Art. 87b(4), third subparagraph, keeps the old Art. 12 for persons sent before 2 November
  2028; the old Art. 14(1) to (3) of 987/2009, which implement it, are assumed to follow it.
* The old Art. 14(1) of 987/2009 ("immediately before the start of his employment, ... already
  subject to the legislation") is read with the Practical Guide on applicable legislation as at
  least one month; the new text says three months.
* Art. 14(1a) of 987/2009 (new): a run of postings to the same State with interruptions of no
  longer than two months may not exceed 24 months; an interruption of at least two months starts a
  new run (where the text overlaps, "at least two months have elapsed" is applied).
* Art. 14(5a) of 987/2009: where the places of essential decisions and central administration are
  in a single State, that State is the seat; otherwise the overall assessment of the new second
  subparagraph decides (an input), and the earlier text gives no answer.
* Art. 14(10) of 987/2009: the version is that applicable on the date from which the
  determination applies; the projection window runs from the first day of the following month.
* Art. 14(11) and (12) of 987/2009: "outside the territory of the Union" means outside the States
  applying the Regulations; the "major part" of the working time is the largest share, and a tie
  gives no answer.

Not modelled: Art. 11(2), (4) and (5) (cash benefits, vessels, flight crew), the overall
assessments of Art. 14(5a), (7) and (9) of 987/2009 and the list of marginal activities
(inputs), Art. 16(2), Art. 65a(3) of the previous text (export with extension up to the end of
entitlement) and the specific Danish, Luxembourg and other national rules in the Annexes. The
transitional period of Art. 87b(4), first and second subparagraphs, is in
`EuLawLean/Social/CoordinationPrinciples.lean` (see `applicableLegislation`).

Other parts of the two Regulations are modelled in other modules of `EuLawLean/Social/`:
* Regulation 883/2004: Art. 1 and Art. 15 in `CoordinationDefinitions`; Arts. 2 to 5, 7 to 10,
  14, 66 and 87 to 87b in `CoordinationPrinciples`; sickness benefits in `SicknessBenefits`
  (Arts. 17 to 21 and 31 to 35) and `PensionersSickness` (Arts. 22 to 30); invalidity in
  `Invalidity`; accidents at work and death grants in `AccidentsAtWork`; the rest of the
  pensions chapter (Arts. 50, 52(2), (4) and (5), 53 to 56, 57(4), 58 and 59) in
  `PensionCoordination` and `PensionSpecialSchemes`; Arts. 60a to 64a (aggregation, competence,
  reference salary, residence rules and the rest of Art. 64) in `UnemploymentBenefits`; family
  benefits and special non-contributory cash benefits in `FamilyBenefits`; Title IV and
  Arts. 88 to 91 in `AdministrativeCommission`; Title V in `CoordinationCooperation`.
* Regulation 987/2009: Title I in `ImplementingGeneralProvisions` (Art. 12(3) to (6) in
  `PensionProcedure`, Art. 13 in `PeriodConversion`); Title II (Arts. 15 to 21,
  procedures and A1 attestations) in `ApplicableLegislationProcedure`; Title III in
  `SicknessProcedure`, `AccidentsProcedure`, `PensionProcedure` and
  `UnemploymentFamilyProcedure`; Title IV in `Reimbursements`, `RecoveryAndOffsetting` and
  `CrossBorderRecovery`; Title V in `ImplementingFinalProvisions`.
-/

namespace EuLaw.Social.SocialSecurity

open EuLaw.Time

/-! ## States and versions -/

/-- The States applying the Regulations: the 27 Member States, the EEA EFTA States (EEA Agreement,
    Annex VI) and Switzerland (Agreement on the free movement of persons). Greece is `EL`. -/
inductive MemberState where
  | AT | BE | BG | HR | CY | CZ | DK | EE | FI | FR | DE | EL | HU | IE | IT | LV | LT | LU
  | MT | NL | PL | PT | RO | SK | SI | ES | SE | IS | LI | NO | CH
  deriving DecidableEq, Repr

/-- Which version of the provisions amended by Regulation (EU) 2026/2359 with application from
    2 November 2028 is applicable. -/
inductive Version where
  /-- The text resulting from Regulation (EU) No 465/2012, applicable until 1 November 2028. -/
  | current
  /-- The text as amended by Regulation (EU) 2026/2359, applicable from 2 November 2028. -/
  | reformed
  deriving DecidableEq, Repr

/-- Art. 91, third paragraph, point (2), of 883/2004 and Art. 97, second paragraph, point (2),
    of 987/2009: 2 November 2028. -/
def reformDate : Date := ⟨2028, 11, 2⟩

/-- The version applicable on a given date. -/
def versionOn (d : Date) : Version :=
  if reformDate ≤ d then .reformed else .current

/-! ## Applicable legislation (Title II) -/

/-- An activity as an employed person. -/
structure Employment where
  /-- The State where the activity is pursued (for telework: where the person works). -/
  state : MemberState
  /-- The State of the registered office or place of business of the employer. -/
  employerSeat : MemberState
  /-- Share of the person's total working time, in percent. -/
  timeShare : Nat
  /-- Share of the person's total remuneration, in percent. -/
  payShare : Nat
  /-- Cross-border telework within the meaning of Art. 1(c) of the Framework Agreement. -/
  telework : Bool := false
  deriving DecidableEq, Repr

/-- An activity as a self-employed person. -/
structure SelfEmployment where
  state : MemberState
  /-- Share of the activity (Art. 14(8)(b) of 987/2009: turnover, working time, number of
      services rendered and/or income), in percent. -/
  share : Nat
  deriving DecidableEq, Repr

/-- Art. 12: a posting (employed person, para. 1) or a temporary activity of a self-employed
    person (para. 2). -/
structure Posting where
  sending : MemberState
  host : MemberState
  /-- Art. 12(2) instead of Art. 12(1). -/
  selfEmployed : Bool := false
  /-- Art. 12(1) and Art. 14(2) of 987/2009: the employer normally carries out (ordinarily
      performs substantial) activities in the sending State; Art. 12(2) and Art. 14(3): the
      self-employed person normally pursues the activity there, and goes to pursue a similar
      activity (Art. 14(4)). -/
  normallyActive : Bool := true
  /-- The anticipated duration of the work, in months. -/
  anticipatedMonths : Nat
  /-- The person replaces another posted person (or, from 2028, a self-employed person under
      Art. 12(2)). -/
  replacing : Bool := false
  /-- Months already completed in the host State by the person or persons replaced
      (Art. 12(3), new). -/
  replacedMonths : Nat := 0
  /-- Art. 14(1) of 987/2009: the person was recruited with a view to being posted. -/
  recruitedForPosting : Bool := false
  /-- Months immediately before the posting during which the person was subject to the
      legislation of the sending State (recruited employee, Art. 14(1)) or pursued the
      self-employed activity there (Art. 14(3), new). -/
  priorMonths : Nat := 0
  /-- Art. 14(1a) of 987/2009 (new): months already completed in the host State in the current
      run of postings, and the interruption since the end of that run, in months. -/
  previousRunMonths : Nat := 0
  gapMonths : Nat := 0
  /-- Art. 87b(4), third subparagraph: the date on which the employed person was sent, or the
      self-employed person went to pursue the activity, in the host State. It selects the version
      of Art. 12 (`postingVersion`); `none` stands for the date of the situation. -/
  sentOn : Option Date := none
  deriving DecidableEq, Repr

/-- A person's situation at a given date. -/
structure Situation where
  date : Date
  residence : MemberState
  employments : List Employment := []
  selfEmployments : List SelfEmployment := []
  /-- Art. 13(2)(b) and Art. 14(9) of 987/2009: the centre of interest of the self-employed
      activities, if established. -/
  centreOfInterest : Option MemberState := none
  /-- Art. 11(3)(b), Art. 13(4): the State of the administration employing a civil servant. -/
  civilServant : Option MemberState := none
  /-- Art. 11(3)(d): the State calling the person up for military or civilian service. -/
  militaryService : Option MemberState := none
  /-- Art. 13(4a) (new): the State paying unemployment benefits to a person who works. -/
  unemploymentBenefitFrom : Option MemberState := none
  posting : Option Posting := none
  /-- A request under Art. 3 of the telework Framework Agreement (employer and employee). -/
  teleworkRequest : Bool := false
  /-- An individual agreement under Art. 16(1) designating the given State. -/
  art16Agreement : Option MemberState := none
  deriving Repr

/-- Signatory States of the telework Framework Agreement with the date from which it applies to
    them (depository list, read on 10 December 2026). -/
def teleworkSignatories : List (MemberState × Date) :=
  [(.AT, ⟨2023, 7, 1⟩), (.BE, ⟨2023, 7, 1⟩), (.HR, ⟨2023, 7, 1⟩), (.CZ, ⟨2023, 7, 1⟩),
   (.EE, ⟨2026, 2, 1⟩), (.FI, ⟨2023, 7, 1⟩), (.FR, ⟨2023, 7, 1⟩), (.DE, ⟨2023, 7, 1⟩),
   (.IE, ⟨2024, 6, 1⟩), (.IT, ⟨2024, 1, 1⟩), (.LI, ⟨2023, 7, 1⟩), (.LT, ⟨2024, 5, 1⟩),
   (.LU, ⟨2023, 7, 1⟩), (.MT, ⟨2023, 7, 1⟩), (.NL, ⟨2023, 7, 1⟩), (.NO, ⟨2023, 7, 1⟩),
   (.PL, ⟨2023, 7, 1⟩), (.PT, ⟨2023, 7, 1⟩), (.SK, ⟨2023, 7, 1⟩), (.SI, ⟨2023, 9, 1⟩),
   (.ES, ⟨2023, 7, 1⟩), (.SE, ⟨2023, 7, 1⟩), (.CH, ⟨2023, 7, 1⟩)]

/-- The Framework Agreement applies to the State on the date. -/
def teleworkSignatory (s : MemberState) (d : Date) : Bool :=
  teleworkSignatories.any fun (t, start) => t == s && decide (start ≤ d)

/-- Remove duplicates, keeping the last occurrence of each Member State
    (`dedup [.FR, .DE, .FR] = [.DE, .FR]`). -/
def dedup : List MemberState → List MemberState
  | [] => []
  | s :: l => if s ∈ dedup l then dedup l else s :: dedup l

/-- Total working-time share of the employments pursued in a State, in percent. -/
def timeIn (s : MemberState) : List Employment → Nat
  | [] => 0
  | e :: l => (if e.state = s then e.timeShare else 0) + timeIn s l

/-- Total remuneration share of the employments pursued in a State, in percent. -/
def payIn (s : MemberState) : List Employment → Nat
  | [] => 0
  | e :: l => (if e.state = s then e.payShare else 0) + payIn s l

/-- Total share of the self-employed activities pursued in a State, in percent. -/
def selfIn (s : MemberState) : List SelfEmployment → Nat
  | [] => 0
  | e :: l => (if e.state = s then e.share else 0) + selfIn s l

/-- Art. 14(8) of 987/2009: the 25 % indicator. -/
def substantialThreshold : Nat := 25

/-- Art. 13(1), Art. 14(8)(a) of 987/2009: a substantial part of the employed activity is
    pursued in the State (assumption: working time or remuneration reaches 25 %). -/
def substantialEmployed (s : MemberState) (l : List Employment) : Bool :=
  decide (substantialThreshold ≤ timeIn s l) || decide (substantialThreshold ≤ payIn s l)

/-- Art. 13(1)(b): the rule of the employers' registered office or place of business.
    (i) one employer, (ii) several employers with seats in one State: that State;
    (iii) seats in two States, one of which is the State of residence: the other State;
    (iv) seats in at least two States other than the State of residence: the State of
    residence. -/
def seatRule (residence : MemberState) (seats : List MemberState) : MemberState :=
  match dedup seats with
  | [s] => s
  | ds =>
    match ds.filter (· ≠ residence) with
    | [s] => s
    | _ => residence

/-- Art. 13(1): a person normally employed in two or more Member States. -/
def art13_1 (residence : MemberState) (l : List Employment) : MemberState :=
  if substantialEmployed residence l then residence
  else seatRule residence (l.map (·.employerSeat))

/-- The State with the largest share of self-employed activity (first one in case of a tie);
    used for the centre of interest when it is not given. -/
def largestShare : List SelfEmployment → Option MemberState
  | [] => none
  | e :: l =>
    match largestShare l with
    | none => some e.state
    | some s => if selfIn s (e :: l) ≤ selfIn e.state (e :: l) then some e.state else some s

/-- Art. 13(2): a person normally self-employed in two or more Member States: the State of
    residence if a substantial part (Art. 14(8)(b) of 987/2009: 25 % indicator) is pursued there,
    otherwise the centre of interest (Art. 14(9)). -/
def art13_2 (residence : MemberState) (centre : Option MemberState)
    (l : List SelfEmployment) : MemberState :=
  if substantialThreshold ≤ selfIn residence l then residence
  else (centre <|> largestShare l).getD residence

/-- Art. 12 as applicable until 1 November 2028 (with Art. 14(1) to (3) of 987/2009 in the
    version before Regulation 2026/2359). -/
def postingQualifiesCurrent (p : Posting) : Bool :=
  p.sending != p.host && p.normallyActive && decide (p.anticipatedMonths ≤ 24) &&
  (p.selfEmployed || !p.replacing) &&
  (p.selfEmployed || !p.recruitedForPosting || decide (1 ≤ p.priorMonths))

/-- Art. 12 as amended by Regulation 2026/2359, applicable from 2 November 2028, with the new
    Art. 14(1), (1a) and (3) of 987/2009. -/
def postingQualifiesReformed (p : Posting) : Bool :=
  p.sending != p.host && p.normallyActive && decide (p.anticipatedMonths ≤ 24) &&
  -- Art. 12(3): a replacement is allowed if the total duration does not exceed 24 months.
  (!p.replacing || decide (p.replacedMonths + p.anticipatedMonths ≤ 24)) &&
  -- Art. 14(1) (employees recruited for posting) and Art. 14(3) (self-employed): 3 months.
  (if p.selfEmployed then decide (3 ≤ p.priorMonths)
   else !p.recruitedForPosting || decide (3 ≤ p.priorMonths)) &&
  -- Art. 14(1a): 24 months in a run, then two months' interruption.
  (decide (2 ≤ p.gapMonths) || decide (p.previousRunMonths + p.anticipatedMonths ≤ 24))

/-- Art. 12 in the given version. -/
def postingQualifies : Version → Posting → Bool
  | .current => postingQualifiesCurrent
  | .reformed => postingQualifiesReformed

/-- Art. 87b(4), third subparagraph, and Art. 91, third paragraph, point (2)(e): the version of
    Art. 12 for a posting assessed on `d`, selected by the date on which the person was sent
    (`sentOn`, by default `d`): "Article 12, in the version in force before 1 November 2026, shall
    continue to apply to employed persons who are sent to, or self-employed persons who pursue a
    similar activity in, another Member State before 2 November 2028". Assumption: Art. 14(1) to
    (3) of 987/2009, which implement Art. 12, follow the same version (987/2009 has no
    transitional rule of its own for them). -/
def postingVersion (d : Date) (p : Posting) : Version := versionOn (p.sentOn.getD d)

/-- The State of the employer's seat if all employments share it. -/
def commonSeat : List Employment → Option MemberState
  | [] => none
  | e :: l => if l.all (·.employerSeat == e.employerSeat) then some e.employerSeat else none

/-- Telework Framework Agreement, Arts. 2 and 3: the State of the employer's seat, if the
    agreement applies and a request was made. -/
def teleworkAgreement (s : Situation) : Option MemberState :=
  match commonSeat s.employments with
  | none => none
  | some seat =>
    if s.teleworkRequest && seat != s.residence && s.selfEmployments.isEmpty &&
        teleworkSignatory s.residence s.date && teleworkSignatory seat s.date &&
        s.employments.all (fun e => e.state == s.residence || e.state == seat) &&
        s.employments.all (fun e => e.state != s.residence || e.telework) &&
        decide (timeIn s.residence s.employments < 50) &&
        -- Art. 2(2): the State of residence would otherwise apply under Art. 13(1)(a).
        substantialEmployed s.residence s.employments
    then some seat else none

/-- The activity rules: Art. 11(3)(a) and (e), Art. 13(1) to (3). -/
def activityRule (s : Situation) : MemberState :=
  match dedup (s.employments.map (·.state)) with
  | [] =>
    match dedup (s.selfEmployments.map (·.state)) with
    | [] => s.residence                                  -- Art. 11(3)(e)
    | [st] => st                                         -- Art. 11(3)(a)
    | _ => art13_2 s.residence s.centreOfInterest s.selfEmployments
  | [st] => st                                           -- Art. 11(3)(a), Art. 13(3)
  | _ => art13_1 s.residence s.employments               -- Art. 13(1), Art. 13(3)

/-- Title II: the Member State whose legislation applies (Art. 11(1): a single one), under the
    rules of Title II in application on the date of the situation (for Art. 12, on the date of
    sending, `postingVersion`). Not applied here: the transitional period of Art. 87b(4), first and
    second subparagraphs, under which, where the rules applicable from 2 November 2028 designate
    another legislation, "the legislation applicable before that date shall continue to apply for
    a transitional period lasting for as long as the situation remains unchanged", ending "in any
    event" on 2 November 2036, unless the person requests otherwise. It needs the legislation
    applicable before that date, the date of any change and the request, and is modelled by
    `CoordinationPrinciples.transition87b`, whose `current` is the result of this function; that
    module imports this one, not the reverse. The period does not apply to Art. 12 (third
    subparagraph), which `postingVersion` handles. -/
def applicableLegislation (s : Situation) : MemberState :=
  match s.art16Agreement with
  | some m => m                                          -- Art. 16(1)
  | none =>
  match s.civilServant with
  | some a => a                                          -- Art. 11(3)(b), Art. 13(4)
  | none =>
  match s.militaryService with
  | some m => m                                          -- Art. 11(3)(d)
  | none =>
  match versionOn s.date, s.unemploymentBenefitFrom with
  | .reformed, some u => u                               -- Art. 13(4a), from 2028
  | _, _ =>
  match s.posting with
  | some p =>                                            -- Art. 12, Art. 87b(4)
    if postingQualifies (postingVersion s.date p) p then p.sending else p.host
  | none =>
  match teleworkAgreement s with
  | some seat => seat                                    -- Art. 16(1), Framework Agreement
  | none => activityRule s

/-- Art. 11(1): the person is subject to the legislation of the given State. -/
def SubjectTo (s : Situation) (m : MemberState) : Prop := applicableLegislation s = m

/-! ### Theorems on applicable legislation -/

/-- Art. 11(1): persons are subject to the legislation of a single Member State only. -/
theorem single_legislation (s : Situation) (a b : MemberState)
    (ha : SubjectTo s a) (hb : SubjectTo s b) : a = b := by
  unfold SubjectTo at ha hb; rw [← ha, ← hb]

/-- Art. 11(1): there always is an applicable legislation. -/
theorem legislation_exists (s : Situation) : ∃ m, SubjectTo s m := ⟨_, rfl⟩

/-- Art. 12: a qualifying posting keeps the person under the legislation of the sending State
    (absent an Art. 16 agreement, civil service, military service and unemployment benefits). -/
theorem posting_keeps_sending (s : Situation) (p : Posting)
    (h16 : s.art16Agreement = none) (hc : s.civilServant = none) (hm : s.militaryService = none)
    (hu : s.unemploymentBenefitFrom = none) (hp : s.posting = some p)
    (hq : postingQualifies (postingVersion s.date p) p = true) :
    applicableLegislation s = p.sending := by
  unfold applicableLegislation
  rw [h16, hc, hm, hu, hp]
  cases hv : versionOn s.date <;> simp_all

/-- Art. 87b(4), third subparagraph: a person sent before 2 November 2028 stays under the old
    Art. 12 on every later date. -/
theorem posting_sent_before_reform (d s : Date) (p : Posting) (hs : p.sentOn = some s)
    (h : ¬ reformDate ≤ s) :
    postingQualifies (postingVersion d p) p = postingQualifiesCurrent p := by
  simp [postingVersion, versionOn, hs, h, postingQualifies]

/-- Art. 12(1) and (2): an anticipated duration over 24 months never qualifies, in either
    version. -/
theorem posting_over_24 (v : Version) (p : Posting) (h : 24 < p.anticipatedMonths) :
    postingQualifies v p = false := by
  have : ¬ p.anticipatedMonths ≤ 24 := by omega
  cases v <;> simp [postingQualifies, postingQualifiesCurrent, postingQualifiesReformed, this]

/-- Art. 12(1): an employee of an employer normally active in the sending State, posted for at
    most 24 months, not replacing anyone and not recruited for the posting, qualifies under the
    current text. -/
theorem posting_le_24_current (p : Posting) (hd : p.sending ≠ p.host) (hn : p.normallyActive)
    (h : p.anticipatedMonths ≤ 24) (hr : p.replacing = false)
    (hrec : p.recruitedForPosting = false) :
    postingQualifies .current p = true := by
  simp [postingQualifies, postingQualifiesCurrent, hd, hn, h, hr, hrec]

/-- The same posting also qualifies under the reformed text, if it is not part of a run of
    postings to the host State exceeding 24 months (Art. 14(1a) of 987/2009, new). -/
theorem posting_le_24_reformed (p : Posting) (hd : p.sending ≠ p.host) (hn : p.normallyActive)
    (h : p.previousRunMonths + p.anticipatedMonths ≤ 24) (hr : p.replacing = false)
    (hs : p.selfEmployed = false) (hrec : p.recruitedForPosting = false) :
    postingQualifies .reformed p = true := by
  have h' : p.anticipatedMonths ≤ 24 := by omega
  simp [postingQualifies, postingQualifiesReformed, hd, hn, h, h', hr, hs, hrec]

/-- Art. 13(1)(a): with at least 25 % of working time in the State of residence, the State of
    residence applies. -/
theorem art13_1_residence_of_time (r : MemberState) (l : List Employment)
    (h : 25 ≤ timeIn r l) : art13_1 r l = r := by
  simp [art13_1, substantialEmployed, substantialThreshold, h]

/-- Art. 13(1)(a): the same with at least 25 % of remuneration. -/
theorem art13_1_residence_of_pay (r : MemberState) (l : List Employment)
    (h : 25 ≤ payIn r l) : art13_1 r l = r := by
  simp [art13_1, substantialEmployed, substantialThreshold, h]

theorem dedup_replicate (s : MemberState) (n : Nat) :
    dedup (List.replicate (n + 1) s) = [s] := by
  induction n with
  | zero => simp [dedup]
  | succ n ih =>
    rw [List.replicate_succ, dedup, ih]; simp

theorem map_seat_eq_replicate (l : List Employment) (s : MemberState)
    (h : ∀ e ∈ l, e.employerSeat = s) : l.map (·.employerSeat) = List.replicate l.length s := by
  induction l with
  | nil => rfl
  | cons e l ih =>
    simp only [List.map_cons, List.length_cons, List.replicate_succ]
    rw [h e (by simp), ih (fun x hx => h x (by simp [hx]))]

/-- Art. 13(1)(b)(i) and (ii): below 25 % of working time and of remuneration in the State of
    residence, a person whose employers all have their seat in one State is subject to that
    State. -/
theorem art13_1_seat (r s : MemberState) (l : List Employment) (hne : l ≠ [])
    (ht : timeIn r l < 25) (hp : payIn r l < 25) (hs : ∀ e ∈ l, e.employerSeat = s) :
    art13_1 r l = s := by
  have hn : ¬ 25 ≤ timeIn r l := by omega
  have hn' : ¬ 25 ≤ payIn r l := by omega
  obtain ⟨n, hn2⟩ : ∃ n, l.length = n + 1 := by
    cases l with
    | nil => exact absurd rfl hne
    | cons _ l => exact ⟨l.length, rfl⟩
  simp only [art13_1, substantialEmployed, substantialThreshold, hn, hn', decide_false,
    Bool.or_false, Bool.false_eq_true, ↓reduceIte, seatRule]
  rw [map_seat_eq_replicate l s hs, hn2, dedup_replicate]

/-- Art. 13(1), 25 % threshold: whether the State of residence applies depends, for a person
    whose employers all have their seat in another State, only on reaching 25 % of working time
    or remuneration in the State of residence. -/
theorem art13_1_threshold (r s : MemberState) (l : List Employment) (hne : l ≠ [])
    (hrs : r ≠ s) (hs : ∀ e ∈ l, e.employerSeat = s) :
    art13_1 r l = r ↔ (25 ≤ timeIn r l ∨ 25 ≤ payIn r l) := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hc
    have : art13_1 r l = s := art13_1_seat r s l hne (by omega) (by omega) hs
    exact hrs (h.symm.trans this)
  · intro h
    cases h with
    | inl h => exact art13_1_residence_of_time r l h
    | inr h => exact art13_1_residence_of_pay r l h

/-- Framework Agreement, Art. 3: the agreement only displaces the State of residence when
    telework there is below 50 % of the total working time. -/
theorem telework_lt_50 (s : Situation) (seat : MemberState)
    (h : teleworkAgreement s = some seat) : timeIn s.residence s.employments < 50 := by
  unfold teleworkAgreement at h
  split at h
  · simp at h
  · split at h
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      exact hc.1.2
    · simp at h

/-- Framework Agreement: without a request, the agreement never applies. -/
theorem telework_needs_request (s : Situation) (h : s.teleworkRequest = false) :
    teleworkAgreement s = none := by
  unfold teleworkAgreement
  split
  · rfl
  · simp [h]

/-! ### Details relating to Arts. 12 and 13 (Art. 14 of 987/2009) -/

/-! Art. 14(1) to (4) of 987/2009 are part of `postingQualifies`. The definitions below complete
Art. 14 for Art. 13 of the basic Regulation. Under Art. 97, second paragraph, point (2)(b), of
987/2009, Art. 14(1), (1a), (3), (5a), (10) and (12) in the version in force from 1 November 2026
apply from 2 November 2028; until then the version of `02009R0987-20180101` applies. -/

/-- Art. 14(5) and (6) of 987/2009: the employed activities of the list are pursued in two or
    more Member States, simultaneously or in alternation, for the same or for various
    undertakings or employers (para. 5); the same for self-employed activities, whatever their
    nature (para. 6). The shares of `Employment` and `SelfEmployment` cover both simultaneous and
    alternating activities. -/
def normallyMultiState (l : List MemberState) : Bool := decide (2 ≤ (dedup l).length)

/-- Art. 14(5): two activities in alternation for the same employer, one in each of two Member
    States, are a multi-State activity. -/
theorem alternation_multiState (a b : MemberState) (h : a ≠ b) :
    normallyMultiState [a, b] = true := by
  simp [normallyMultiState, dedup, h]

/-- Art. 14(7) of 987/2009: the rule that governs an activity pursued in one or more other
    Member States. -/
inductive TitleIIRule where
  /-- Art. 12 of the basic Regulation: posting or temporary self-employed activity. -/
  | posting
  /-- Art. 13 of the basic Regulation: activity normally pursued in two or more Member States. -/
  | multiState
  deriving DecidableEq, Repr

/-- Art. 14(7) of 987/2009: to distinguish the activities of paras. 5 and 6 from the situations of
    Art. 12(1) and (2) of the basic Regulation, the duration of the activity in the other Member
    State or States is decisive: an ad hoc or temporary activity falls under Art. 12, a permanent
    one under Art. 13. Whether it is permanent results from an overall assessment of all the
    relevant facts, in particular the place of work in the employment contract (an input). -/
def art14_7Rule (permanent : Bool) : TitleIIRule := if permanent then .multiState else .posting

/-- Art. 14(5b) of 987/2009: marginal activities are disregarded for the purposes of Art. 13 of
    the basic Regulation (which activities are marginal is an input: the Regulation has no
    figure). The second sentence, the procedure of Art. 16 of 987/2009 for every case under
    Art. 13, is in `EuLawLean/Social/ApplicableLegislationProcedure.lean`. -/
def withoutMarginal (marginal : Employment → Bool) (l : List Employment) : List Employment :=
  l.filter fun e => !marginal e

/-- Art. 14(5b): Art. 13(1) applied to the activities that are not marginal. -/
def art13_1Marginal (marginal : Employment → Bool) (residence : MemberState)
    (l : List Employment) : MemberState :=
  art13_1 residence (withoutMarginal marginal l)

/-- Art. 14(5b): adding a marginal activity never changes the applicable legislation. -/
theorem marginal_ignored (marginal : Employment → Bool) (r : MemberState) (e : Employment)
    (l : List Employment) (h : marginal e = true) :
    art13_1Marginal marginal r (e :: l) = art13_1Marginal marginal r l := by
  simp [art13_1Marginal, withoutMarginal, h]

/-- Art. 14(5a) of 987/2009: a place of an undertaking. -/
structure BusinessPlace where
  state : MemberState
  /-- The essential decisions of the undertaking are adopted there. -/
  essentialDecisions : Bool
  /-- The functions of its central administration are carried out there. -/
  centralAdministration : Bool
  deriving DecidableEq, Repr

/-- Art. 14(5a), first subparagraph, of 987/2009 (both versions): for Title II of the basic
    Regulation, the registered office or place of business is the one where the essential
    decisions of the undertaking are adopted and where the functions of its central
    administration are carried out. The result is the `employerSeat` of an `Employment`.
    Assumption: where the places meeting both conditions are in a single Member State, that State
    is the seat. Otherwise, in the version applicable from 2 November 2028 (second subparagraph),
    the seat is identified by an overall assessment of the relevant factors, each given due
    weight (`assessment`, an input; the Administrative Commission lays down the detailed
    arrangements); the earlier version gives no method: `none`. -/
def art14SeatOf (v : Version) (places : List BusinessPlace) (assessment : Option MemberState) :
    Option MemberState :=
  match dedup ((places.filter fun p => p.essentialDecisions && p.centralAdministration).map
      (·.state)) with
  | [s] => some s
  | _ => match v with
    | .current => none
    | .reformed => assessment

/-- Art. 14(5a): a letterbox office where neither the essential decisions nor the central
    administration take place is not the seat, even if registered as such. -/
theorem letterbox_not_seat (v : Version) (box real : MemberState) (a : Option MemberState) :
    art14SeatOf v [⟨box, false, false⟩, ⟨real, true, true⟩] a = some real := by
  cases v <;> simp [art14SeatOf, dedup]

/-- Old Art. 14(5a), second subparagraph, of 987/2009, applicable until 1 November 2028: an
    employed flight crew or cabin crew member normally pursuing air passenger or freight
    services in two or more Member States is subject, for Art. 13(1) of the basic Regulation, to
    the legislation of the Member State of the home base (Annex III to Regulation (EEC)
    No 3922/91). The new Art. 14(5a) drops the rule. Art. 11(5) of the basic Regulation (not
    modelled here) has since Regulation (EU) No 465/2012 deemed such an activity to be pursued in
    the State of the home base; only its reference changed on 1 November 2026 (Annex III, Subpart
    FTL, to Regulation (EU) No 965/2012, instead of Regulation 3922/91). The two rules coexist
    until 1 November 2028 and designate the same State. Returns `none` where the paragraph does
    not apply. -/
def flightCrewHomeBase (v : Version) (multiState : Bool) (homeBase : MemberState) :
    Option MemberState :=
  match v with
  | .current => if multiState then some homeBase else none
  | .reformed => none

/-- With every flight deemed to be pursued at the home base (Art. 11(5) of the basic Regulation),
    the activity rule designates the home base, which is what the old Art. 14(5a), second
    subparagraph, of 987/2009 gave: the two texts agree. -/
theorem flight_crew_same_outcome (s : Situation) (b : MemberState) (n : Nat)
    (hl : s.employments.map (·.state) = List.replicate (n + 1) b) :
    activityRule s = b := by
  simp [activityRule, hl, dedup_replicate]

/-- Art. 14(10) of 987/2009 (both versions): the number of following calendar months whose
    projected situation is taken into account. -/
def art14ProjectionMonths : Nat := 12

/-- Art. 14(10): the projection covers the following 12 calendar months. Assumption: from the
    first day of the month after the determination to the last day of the twelfth month. -/
def projectionWindowStart (made : Date) : Date := (⟨made.year, made.month, 1⟩ : Date).addMonths 1

/-- Art. 14(10): the last day of the projection window. -/
def projectionWindowEnd (made : Date) : Date :=
  let m := (⟨made.year, made.month, 1⟩ : Date).addMonths art14ProjectionMonths
  ⟨m.year, m.month, daysInMonth m.year m.month⟩

/-- Art. 14(10) of 987/2009 as applicable from 2 November 2028: a determination of the applicable
    legislation under Art. 13 of the basic Regulation applies for a maximum of 24 months. -/
def art14MaxMonths : Nat := 24

/-- Art. 14(10), second subparagraph (new): once the period of 24 months has elapsed, the
    applicable legislation is reassessed in the light of the person's situation. The earlier
    Art. 14(10) only required the 12-month projection, for paras. 8 and 9, and set no maximum.
    Assumption: the version is that applicable on the date from which the determination applies
    (`from`); a determination applying from before 2 November 2028 has no maximum duration. The
    24 months end on the day before the same date 24 months later. -/
def determinationReassessmentDue («from» on : Date) : Bool :=
  versionOn «from» == .reformed && decide («from».addMonths art14MaxMonths ≤ on)

/-- Art. 14(10): no reassessment is due within the 24 months. -/
theorem no_reassessment_within_24 («from» on : Date) (h : on < «from».addMonths art14MaxMonths) :
    determinationReassessmentDue «from» on = false := by
  have : ¬ «from».addMonths art14MaxMonths ≤ on := fun h' =>
    absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [determinationReassessmentDue, this]

/-- Art. 14(11) of 987/2009: a person who pursues an activity as an employed person in two or
    more Member States on behalf of an employer established outside the territory of the Union,
    and who resides in a Member State without pursuing a substantial activity there, is subject
    to the legislation of the Member State of residence. Assumption: "outside the territory of
    the Union" means outside the States applying the Regulations (`MemberState`). `none` where
    the paragraph does not apply. -/
def art14_11 (residence : MemberState) (l : List Employment) (employerOutsideUnion : Bool) :
    Option MemberState :=
  if employerOutsideUnion && normallyMultiState (l.map (·.state)) &&
      !substantialEmployed residence l then some residence
  else none

/-- Art. 13(1) of the basic Regulation with Art. 14(11) of 987/2009: the `employerSeat` of the
    employments is meaningless for an employer established outside the Union. -/
def art13_1NonEU (residence : MemberState) (l : List Employment) (employerOutsideUnion : Bool) :
    MemberState :=
  (art14_11 residence l employerOutsideUnion).getD (art13_1 residence l)

/-- Art. 13(1)(a) and Art. 14(11): with an employer established outside the Union, a person
    employed in two or more Member States is always subject to the legislation of the State of
    residence, with or without a substantial activity there. -/
theorem nonEU_employer_residence (r : MemberState) (l : List Employment)
    (hm : normallyMultiState (l.map (·.state)) = true) : art13_1NonEU r l true = r := by
  unfold art13_1NonEU art14_11
  cases hs : substantialEmployed r l
  · simp [hm]
  · simp [hm, hs, art13_1]

/-- Total working time of the activities pursued in a State. -/
def workingTimeIn (s : MemberState) : List (MemberState × Nat) → Nat
  | [] => 0
  | (t, h) :: l => (if t = s then h else 0) + workingTimeIn s l

/-- The States of activity whose working time is larger than that of every other State. -/
def majorCandidates (wt : List (MemberState × Nat)) : List MemberState :=
  (dedup (wt.map (·.1))).filter fun s => (dedup (wt.map (·.1))).all fun t =>
    t == s || decide (workingTimeIn t wt < workingTimeIn s wt)

/-- Art. 14(12) of 987/2009: the Member State where a person pursues the major part of the
    activities in terms of working time within the Union, from the working time of each employed
    or self-employed activity (an input: the `share` of a `SelfEmployment` need not be working
    time). Assumption: "major part" is the largest share, not necessarily more than half; in a
    tie for the largest share the text gives no answer: `none`. -/
def majorTimeState (wt : List (MemberState × Nat)) : Option MemberState :=
  match majorCandidates wt with
  | [s] => some s
  | _ => none

theorem mem_of_mem_dedup (s : MemberState) (l : List MemberState) (h : s ∈ dedup l) : s ∈ l := by
  induction l with
  | nil => simp [dedup] at h
  | cons a l ih =>
    unfold dedup at h
    split at h
    · exact List.mem_cons_of_mem _ (ih h)
    · cases h with
      | head => exact List.mem_cons_self
      | tail _ h => exact List.mem_cons_of_mem _ (ih h)

/-- Art. 14(12): the deemed residence is always a State where the person works. -/
theorem majorTimeState_works (wt : List (MemberState × Nat)) (r : MemberState)
    (h : majorTimeState wt = some r) : r ∈ wt.map (·.1) := by
  unfold majorTimeState at h
  split at h
  · rename_i s hs
    simp only [Option.some.injEq] at h
    subst h
    have hm : s ∈ majorCandidates wt := by rw [hs]; simp
    unfold majorCandidates at hm
    exact mem_of_mem_dedup _ _ (List.mem_filter.mp hm).1
  · simp at h

/-- Art. 14(12) of 987/2009, applicable from 2 November 2028: for a person who resides outside the
    territory of the Union and pursues activities as an employed or self-employed person in two or
    more Member States, the provisions on the determination of the applicable legislation apply
    mutatis mutandis, the residence being deemed to be in the Member State where the person
    pursues the major part of the activities in terms of working time within the Union
    (`workingTime`). `s.residence` is ignored. Before that date the paragraph does not exist:
    `none`. -/
def art14_12 (s : Situation) (workingTime : List (MemberState × Nat)) : Option MemberState :=
  match versionOn s.date with
  | .current => none
  | .reformed =>
    if normallyMultiState (s.employments.map (·.state) ++ s.selfEmployments.map (·.state)) then
      (majorTimeState workingTime).map fun r => applicableLegislation { s with residence := r }
    else none

/-- Art. 14(12) and Art. 97, second paragraph, point (2)(b), of 987/2009: no residence is deemed
    before 2 November 2028. -/
theorem art14_12_before_reform (s : Situation) (wt : List (MemberState × Nat))
    (h : s.date < reformDate) : art14_12 s wt = none := by
  have hn : ¬ reformDate ≤ s.date := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [art14_12, versionOn, hn]

/-! ## Old-age pensions: aggregation (Art. 6) and pro rata (Arts. 52 and 57) -/

/-- The claim against one Member State. Periods are in months. -/
structure PensionClaim where
  state : MemberState
  /-- Periods of insurance or residence completed under this legislation before the risk
      materialised (Art. 52(1)(b)(ii); Art. 57(1): those which qualify for, or directly
      increase, the benefit). -/
  periods : Nat
  /-- Art. 52(1)(a): the independent benefit, if the conditions are satisfied exclusively under
      national law; `none` otherwise. -/
  independent : Option Nat
  /-- Art. 52(1)(b)(i): the theoretical amount, as if all periods in all Member States had been
      completed under this legislation. -/
  theoretical : Nat
  deriving DecidableEq, Repr

/-- Sum of a list of natural numbers. -/
def total : List Nat → Nat
  | [] => 0
  | x :: l => x + total l

/-- Art. 6: the periods taken into account, those of all Member States, short periods included
    (Art. 57(2): "The competent institution of each of the Member States concerned shall take
    into account the periods referred to in paragraph 1, for the purposes of Article
    52(1)(b)(i)", that is for the theoretical amount, an input here). -/
def aggregated (cs : List PensionClaim) : Nat := total (cs.map (·.periods))

/-- Art. 6: a condition of a minimum period is satisfied with aggregation. -/
def qualifiesWithAggregation (minimum : Nat) (cs : List PensionClaim) : Bool :=
  decide (minimum ≤ aggregated cs)

/-- Art. 52(1)(b)(ii): the pro rata benefit, `theoretical * own / total`, rounded down. -/
def proRata (theoretical own totalPeriods : Nat) : Nat := theoretical * own / totalPeriods

/-- Art. 57(1): one year. -/
def oneYear : Nat := 12

/-- Art. 57(1): the institution is not required to provide benefits for periods of less than one
    year that do not by themselves give a right to benefit. -/
def relieved (c : PensionClaim) : Bool :=
  decide (c.periods < oneYear) && c.independent.isNone

/-- Art. 52(1)(b)(ii) with Art. 57(2): the total duration of the periods in the ratio of the
    pro rata benefit. Art. 57(2) makes the other institutions take the periods of less than one
    year of a relieved institution into account "for the purposes of Article 52(1)(b)(i)" only,
    that is for the theoretical amount; read a contrario (as Art. 48(2) of Regulation (EEC)
    No 1408/71 said expressly: "for the purposes of applying Article 46(2) excepting
    subparagraph (b)"), they are left out of the ratio, so the other States bear them. -/
def ratioTotal (cs : List PensionClaim) : Nat :=
  total ((cs.filter fun c => !relieved c).map (·.periods))

/-- Arts. 52(1) and (3) and 57(1): the amount due from one institution, the higher of the
    independent and the pro rata benefit, given the total duration of the periods in the ratio
    (`ratioTotal` in `awards`: Art. 57(2) leaves the periods of a relieved institution out of the
    ratio). -/
def award (c : PensionClaim) (totalPeriods : Nat) : Nat :=
  if relieved c then 0
  else max (c.independent.getD 0) (proRata c.theoretical c.periods totalPeriods)

/-- Arts. 52 and 57: the amount due from each Member State, the ratio resting on the periods of
    the institutions not relieved (`ratioTotal`, Art. 57(2)). If every institution is relieved
    under Art. 57(1), the last of them (the last claim in the list, assumed to be the last State
    whose conditions are satisfied) provides the benefit as if all periods had been completed
    under its legislation, that is its theoretical amount (Art. 57(3)). -/
def awards (cs : List PensionClaim) : List (MemberState × Nat) :=
  let t := ratioTotal cs
  if cs.all relieved then
    match cs.getLast? with
    | none => []
    | some last => cs.map fun c => (c.state, if c == last then c.theoretical else 0)
  else cs.map fun c => (c.state, award c t)

/-! ### Theorems on pensions -/

/-- Art. 52(1)(b)(ii): the pro rata benefit does not exceed the theoretical amount. -/
theorem proRata_le_theoretical (t own tot : Nat) (h : own ≤ tot) : proRata t own tot ≤ t := by
  unfold proRata
  rcases Nat.eq_zero_or_pos tot with h0 | hpos
  · simp [h0]
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm]; exact Nat.mul_le_mul_right t h

/-- The pro rata shares, before rounding, add up to the theoretical amount:
    `t * p₁ + ... + t * pₙ = t * (p₁ + ... + pₙ)`. -/
theorem unrounded_shares_sum (t : Nat) (ps : List Nat) :
    total (ps.map (t * ·)) = t * total ps := by
  induction ps with
  | nil => simp [total]
  | cons p ps ih => simp [total, ih, Nat.mul_add]

theorem shares_mul_le (t T : Nat) (ps : List Nat) :
    total (ps.map (proRata t · T)) * T ≤ t * total ps := by
  simp only [proRata]
  induction ps with
  | nil => simp [total]
  | cons p ps ih =>
    simp only [List.map_cons, total, Nat.add_mul, Nat.mul_add]
    have := Nat.div_mul_le_self (t * p) T
    omega

theorem shares_mul_gt (t T : Nat) (hT : 0 < T) (ps : List Nat) :
    t * total ps + ps.length ≤ T * (total (ps.map (proRata t · T)) + ps.length) := by
  simp only [proRata]
  induction ps with
  | nil => simp [total]
  | cons p ps ih =>
    simp only [List.map_cons, total, List.length_cons, Nat.mul_add, Nat.mul_one] at ih ⊢
    have h1 := Nat.div_add_mod (t * p) T
    have h2 := Nat.mod_lt (t * p) hT
    omega

/-- When several Member States compute pro rata shares of the same theoretical amount over the
    same aggregated periods, the rounded shares never add up to more than the theoretical
    amount. -/
theorem sum_shares_le (t : Nat) (ps : List Nat) (hT : 0 < total ps) :
    total (ps.map (proRata t · (total ps))) ≤ t := by
  have h := shares_mul_le t (total ps) ps
  exact Nat.le_of_mul_le_mul_right h hT

/-- ... and fall short of it by less than the number of Member States (one rounding unit per
    State at most). -/
theorem sum_shares_gt (t : Nat) (ps : List Nat) (hT : 0 < total ps) (hn : 0 < ps.length) :
    t < total (ps.map (proRata t · (total ps))) + ps.length := by
  have h := shares_mul_gt t (total ps) hT ps
  rw [Nat.mul_comm t] at h
  have : total ps * t < total ps * (total (ps.map (proRata t · (total ps))) + ps.length) := by
    omega
  exact Nat.lt_of_mul_lt_mul_left this

/-- Art. 52(3): the person receives at least the pro rata benefit from an institution that is not
    relieved under Art. 57(1). -/
theorem award_ge_proRata (c : PensionClaim) (t : Nat) (h : relieved c = false) :
    proRata c.theoretical c.periods t ≤ award c t := by
  simp only [award, h, Bool.false_eq_true, ↓reduceIte]
  exact Nat.le_max_right _ _

/-- Art. 52(3) and (4): where the independent benefit is at least the pro rata benefit, the
    person receives the independent benefit (the comparison is then superfluous). -/
theorem award_independent (c : PensionClaim) (t a : Nat) (h : c.independent = some a)
    (hge : proRata c.theoretical c.periods t ≤ a) : award c t = a := by
  have hr : relieved c = false := by simp [relieved, h]
  simp [award, hr, h, Nat.max_eq_left hge]

/-- Art. 57(1): periods of less than one year that give no right by themselves give no benefit
    from that institution. -/
theorem award_short (c : PensionClaim) (t : Nat) (h : c.periods < 12)
    (hi : c.independent = none) : award c t = 0 := by
  have : relieved c = true := by simp [relieved, oneYear, h, hi]
  simp [award, this]

/-- Art. 57(2): the ratio never rests on more periods than those aggregated under Art. 6. -/
theorem ratioTotal_le (cs : List PensionClaim) : ratioTotal cs ≤ aggregated cs := by
  unfold ratioTotal aggregated
  induction cs with
  | nil => simp [total]
  | cons c cs ih =>
    by_cases h : relieved c = true
    · simp only [List.filter_cons, h, Bool.not_true, Bool.false_eq_true, ↓reduceIte,
        List.map_cons, total]
      omega
    · simp only [List.filter_cons, h, Bool.not_false, ↓reduceIte, List.map_cons, total]
      omega

/-- Without a relieved institution, the ratio rests on all the aggregated periods, as before. -/
theorem ratioTotal_eq (cs : List PensionClaim) (h : ∀ c ∈ cs, relieved c = false) :
    ratioTotal cs = aggregated cs := by
  unfold ratioTotal aggregated
  rw [List.filter_eq_self.mpr]
  intro c hc
  simp [h c hc]

/-- Art. 57(2): leaving the short periods out of the ratio never lowers what an institution
    pays. -/
theorem award_ratioTotal_ge (c : PensionClaim) (cs : List PensionClaim) (h : 0 < ratioTotal cs) :
    award c (aggregated cs) ≤ award c (ratioTotal cs) := by
  unfold award
  split
  · exact Nat.le_refl _
  · refine Nat.max_le.mpr ⟨Nat.le_max_left _ _, Nat.le_trans ?_ (Nat.le_max_right _ _)⟩
    unfold proRata
    exact Nat.div_le_div_left (ratioTotal_le cs) h

/-- Art. 6: aggregation never makes a minimum-period condition harder to satisfy than the
    periods of one State alone. -/
theorem aggregation_monotone (minimum : Nat) (c : PensionClaim) (cs : List PensionClaim)
    (h : minimum ≤ c.periods) : qualifiesWithAggregation minimum (c :: cs) = true := by
  simp [qualifiesWithAggregation, aggregated, total]
  omega

/-! ## Unemployment (Arts. 64 and 65) -/

/-- Art. 64(1)(c): the period during which a wholly unemployed person going to another Member
    State to seek work retains benefits, in months, before any extension: three months under the
    text applicable until 1 November 2028 (extendable up to six), six months under the text as
    amended by Regulation (EU) 2026/2359, which applies from 2 November 2028 (Art. 91, third
    paragraph, point (2)(l); extendable until the end of entitlement); never longer than the
    (remaining) entitlement under the competent legislation. `d` is the date on which the claim
    for unemployment benefits was submitted: Title III, Chapter 6, in the version in force before
    1 November 2026, continues to apply to benefits claimed before 2 November 2028 (Art. 87b(6)). -/
def exportMonths (d : Date) (entitlementMonths : Nat) : Nat :=
  min entitlementMonths (match versionOn d with | .current => 3 | .reformed => 6)

/-- Art. 64(1)(c): the maximum period to which the competent services may extend it (at most
    six months under the text applicable until 1 November 2028, the end of entitlement under the
    amended text). -/
def exportMaxMonths (d : Date) (entitlementMonths : Nat) : Nat :=
  match versionOn d with
  | .current => min entitlementMonths 6
  | .reformed => entitlementMonths

/-- Degree of unemployment. -/
inductive Unemployment where
  | wholly
  /-- Partial or intermittent unemployment. -/
  | partially
  deriving DecidableEq, Repr

/-- A person who, during the last activity, resided in a Member State other than the competent
    one. -/
structure UnemployedPerson where
  date : Date
  /-- The date on which the claim for unemployment benefits was submitted (by default the date
      of the situation). It selects the version of Title III, Chapter 6 (Art. 87b(6)). -/
  claimDate : Date := date
  residence : MemberState
  /-- The competent Member State during the last activity. -/
  competent : MemberState
  kind : Unemployment
  /-- Art. 1(f): frontier worker (returned home daily or at least once a week). -/
  frontierWorker : Bool
  /-- Continues to reside in, or returns to, the State of residence. -/
  inResidence : Bool := true
  /-- Art. 65(2)(c), new: the longest uninterrupted period of insurance, employment or
      self-employment completed exclusively under the competent legislation, in weeks. -/
  uninterruptedWeeks : Nat := 0
  /-- Art. 65(2), third subparagraph, new: entitled under the competent legislation alone and
      chooses to register there. -/
  choosesCompetent : Bool := false
  /-- Art. 65(3), new, and previous Art. 65a(1): last activity self-employed and the State of
      residence notified that no self-employed are covered by its unemployment scheme. -/
  selfEmployedNoScheme : Bool := false
  /-- Art. 65(7), current: periods of activity in the competent State in the preceding 24
      months, in months. -/
  monthsInLast24 : Nat := 0
  /-- Luxembourg's notified prolongation of the transitional period to 2 November 2033. -/
  luxembourgProlonged : Bool := false
  deriving Repr

/-- Art. 91, third and fourth paragraphs, and Art. 87b(6): the version of Art. 65 applicable to
    the person, selected by the date of the claim. Title III, Chapter 6, in the version in force
    before 1 November 2026, continues to apply to benefits claimed before the relevant date of
    application: 2 November 2028, or, for persons for whom Luxembourg was the competent Member
    State during their last activity, the end of the Luxembourg period (2 November 2031, or
    2 November 2033 if prolonged). -/
def art65Version (u : UnemployedPerson) : Version :=
  if u.competent = .LU &&
      decide (u.claimDate ≤ (if u.luxembourgProlonged then ⟨2033, 11, 2⟩ else ⟨2031, 11, 2⟩))
  then .current else versionOn u.claimDate

/-- Art. 65(2)(c), new: 22 weeks. -/
def frontierWeeks : Nat := 22

/-- Art. 65 and, in the previous text, Art. 65a(2): the Member State whose institution provides
    the unemployment benefits. Previous Art. 65a(1) and (2): "a wholly unemployed person who, as
    a frontier worker, has most recently completed periods of insurance as a self-employed person
    ... in a Member State other than his/her Member State of residence and whose Member State of
    residence has submitted notification that there is no possibility for any category of
    self-employed persons to be covered by an unemployment benefits system" receives benefits
    from "the Member State to whose legislation he/she was last subject". -/
def unemploymentState (u : UnemployedPerson) : MemberState :=
  match u.kind with
  | .partially => u.competent                                   -- Art. 65(1), both versions
  | .wholly =>
    match art65Version u with
    | .current =>
      -- Art. 65a(1) and (2): self-employed frontier workers without a scheme in the State of
      -- residence: the State of last activity. Art. 65(2) and (5)(a): residence; non-frontier
      -- workers who do not return: the State of last activity (Art. 65(2), third sentence,
      -- read with Art. 64).
      if u.frontierWorker && u.selfEmployedNoScheme then u.competent
      else if u.frontierWorker || u.inResidence then u.residence else u.competent
    | .reformed =>
      if u.inResidence && decide (u.uninterruptedWeeks < frontierWeeks) &&
          !u.selfEmployedNoScheme && !u.choosesCompetent
      then u.residence                                         -- Art. 65(2)
      else u.competent                                         -- Art. 65(1), (3)

/-- Art. 65(6) and (7), current version: the months of benefits provided by the State of
    residence that the competent institution reimburses (3, or 5 with at least 12 months of
    activity in the preceding 24 months); none under the reformed text (Art. 65(6) and (7)
    deleted) or if the State of residence does not pay. -/
def reimbursementMonths (u : UnemployedPerson) : Nat :=
  if art65Version u = .current && u.kind == .wholly && unemploymentState u != u.competent then
    if 12 ≤ u.monthsInLast24 then 5 else 3
  else 0

/-- Art. 87b(6): the version of Art. 65 depends on the date of the claim, not on the date of the
    situation; benefits claimed before the reform keep the previous text afterwards. -/
theorem art65Version_claimDate (u : UnemployedPerson) (d : Date) :
    art65Version { u with date := d } = art65Version u := rfl

/-- Art. 65(1): partially or intermittently unemployed persons are paid by the competent
    Member State, in both versions. -/
theorem partial_competent (u : UnemployedPerson) (h : u.kind = .partially) :
    unemploymentState u = u.competent := by
  simp [unemploymentState, h]

/-- Art. 65(2), new: a wholly unemployed frontier worker who completed 22 uninterrupted weeks
    in the competent State is paid by that State. -/
theorem reformed_22_weeks (u : UnemployedPerson) (hv : art65Version u = .reformed)
    (hk : u.kind = .wholly) (hw : 22 ≤ u.uninterruptedWeeks) :
    unemploymentState u = u.competent := by
  have : ¬ u.uninterruptedWeeks < frontierWeeks := by unfold frontierWeeks; omega
  simp [unemploymentState, hv, hk, this]

/-- Art. 65(6) and (7): the reimbursement covers at most five months. -/
theorem reimbursement_le_5 (u : UnemployedPerson) : reimbursementMonths u ≤ 5 := by
  unfold reimbursementMonths
  split
  · split <;> omega
  · omega

end EuLaw.Social.SocialSecurity
