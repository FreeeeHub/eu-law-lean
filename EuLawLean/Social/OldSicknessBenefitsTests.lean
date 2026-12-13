import EuLawLean.Social.OldSicknessBenefits

/-!
# Tests: sickness and maternity benefits under Regulation (EEC) No 1408/71 (Arts. 18 to 36)

Concrete cases checked at build time. Amounts are illustrative amounts in euros, periods are
illustrative numbers of months or days, and dates are illustrative; none is a national figure.
Which benefits are on the lists of the Administrative Commission, which States have a
residence-based scheme or a miners' scheme, and the maximum periods are illustrative inputs, not
statements about national legislation. The comparisons with Regulation 883/2004 are made on
12 December 2026.
-/

namespace EuLaw.Social.OldSicknessBenefitsTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social EuLaw.Social.OldSicknessBenefits

def dec2026 : Date := ⟨2026, 12, 12⟩

/-! ## When the Chapter governs -/

-- Between Member States: until 30 April 2010. Switzerland: until 31 March 2012.
#guard governs .union ⟨2009, 6, 1⟩
#guard !governs .union ⟨2010, 5, 1⟩
#guard governs .swiss ⟨2011, 3, 1⟩
#guard !governs .swiss ⟨2012, 4, 1⟩

/-! ## Art. 18: aggregation -/

-- Four months in Belgium and two in France; the French condition of six months is satisfied with
-- aggregation for the acquisition of the right, but the duration of the right rests on the two
-- French months alone (Art. 18(1) does not name the duration; Art. 6 of 883/2004 does).
def spells : List Spell := [⟨.BE, 4⟩, ⟨.FR, 2⟩]
#guard satisfied18 .acquisition .FR 6 spells
#guard satisfied18 .recovery .FR 6 spells
#guard !satisfied18 .duration .FR 6 spells
#guard satisfied18 .duration .FR 2 spells

-- Art. 18(2): a seasonal worker last insured on 31 October 2008. Four months without insurance
-- run from 1 November 2008 to 28 February 2009: insurance resumed on 1 March 2009 keeps the
-- earlier periods even if the competent legislation allows a shorter break; on 2 March 2009 it
-- does not. Regulation 883/2004 leaves it to the competent legislation.
#guard withinFourMonths ⟨2008, 10, 31⟩ ⟨2009, 3, 1⟩
#guard !withinFourMonths ⟨2008, 10, 31⟩ ⟨2009, 3, 2⟩
#guard keptBeforeBreak true false ⟨2008, 10, 31⟩ ⟨2009, 3, 1⟩
#guard !keptBeforeBreak false false ⟨2008, 10, 31⟩ ⟨2009, 3, 1⟩
#guard !keptBeforeBreak883 false
-- From the middle of a month: last insured 15 March, resumed on 16 July.
#guard withinFourMonths ⟨2007, 3, 15⟩ ⟨2007, 7, 16⟩
#guard !withinFourMonths ⟨2007, 3, 15⟩ ⟨2007, 7, 17⟩
-- The two readings agree in both cases above.
#guard withinFourMonths ⟨2008, 10, 31⟩ ⟨2009, 3, 1⟩ .calendar
#guard !withinFourMonths ⟨2008, 10, 31⟩ ⟨2009, 3, 2⟩ .calendar
#guard withinFourMonths ⟨2007, 3, 15⟩ ⟨2007, 7, 16⟩ .calendar
-- They differ after 30 November 2008. Under Regulation 1182/71 the four months end on
-- 30 March 2009, the day with the same date as the last day of insurance, so insurance must
-- resume on 31 March. Counting four calendar months from 1 December, they end on 31 March 2009,
-- and resuming on 1 April 2009 is in time.
#guard withinFourMonths ⟨2008, 11, 30⟩ ⟨2009, 3, 31⟩
#guard !withinFourMonths ⟨2008, 11, 30⟩ ⟨2009, 4, 1⟩
#guard withinFourMonths ⟨2008, 11, 30⟩ ⟨2009, 4, 1⟩ .calendar
#guard !withinFourMonths ⟨2008, 11, 30⟩ ⟨2009, 4, 2⟩ .calendar
-- Last insured on 28 February 2009. Under Regulation 1182/71 the four months end on 28 June, so
-- insurance must resume by 29 June. Under the calendar reading they end on 30 June, so resuming
-- by 1 July is in time.
#guard withinFourMonths ⟨2009, 2, 28⟩ ⟨2009, 6, 29⟩
#guard !withinFourMonths ⟨2009, 2, 28⟩ ⟨2009, 7, 1⟩
#guard withinFourMonths ⟨2009, 2, 28⟩ ⟨2009, 7, 1⟩ .calendar

/-! ## Arts. 19, 21(1) and 22: a worker insured in Germany who resides in Poland -/

-- Not a frontier worker: he returns to Poland once a month.
def worker : Case := { competent := .DE, residence := .PL, place := .PL }

-- Art. 19(1)(a): benefits in kind in Poland, by the Polish institution under Polish legislation,
-- on behalf of the German institution. The same allocation as Art. 17 of 883/2004.
#guard benefitsInKind worker == some ⟨.art19, .PL, .PL, .DE, none⟩
#guard (benefitsInKind worker).map Provision.triple ==
  (SicknessBenefits.benefitsInKind (worker.to883 dec2026)).map triple883
-- Art. 21(1): in Germany, for scheduled treatment, without authorisation.
#guard benefitsInKind { worker with place := .DE, purpose := .treatment }
  == some ⟨.art21, .DE, .DE, .DE, none⟩
-- Art. 22(1)(a): taken ill on holiday in Spain; the length of the period is governed by German
-- legislation (Art. 22(1)(i)).
#guard benefitsInKind { worker with place := .ES } == some ⟨.art22, .ES, .ES, .DE, some .DE⟩
#guard (benefitsInKind { worker with place := .ES }).map Provision.triple ==
  (SicknessBenefits.benefitsInKind (Case.to883 { worker with place := .ES } dec2026)).map triple883
-- Art. 22(1a): a benefit on the list (illustrative) needs a prior agreement with the provider.
#guard benefitsInKind { worker with place := .ES, priorAgreementListed := true } == none
#guard benefitsInKind
    { worker with place := .ES, priorAgreementListed := true, priorAgreement := true }
  == some ⟨.art22, .ES, .ES, .DE, some .DE⟩
-- Art. 22(1)(c): scheduled treatment in Austria needs an authorisation.
#guard benefitsInKind { worker with place := .AT, purpose := .treatment } == none
#guard benefitsInKind { worker with place := .AT, purpose := .treatment, authorised := true }
  == some ⟨.art22, .AT, .AT, .DE, some .DE⟩
-- Art. 36(1): Spain claims a full refund from Germany on actual expenditure of 1 200 euros.
#guard (benefitsInKind { worker with place := .ES }).bind
  (fun p => claim36 p .actualExpenditure 1200) == some (.ES, .DE, 1200)
#guard (benefitsInKind { worker with place := .ES }).bind
  (fun p => claim36 p .waived 1200) == some (.ES, .DE, 0)
-- No refund for benefits provided by the competent institution in Germany.
#guard (benefitsInKind { worker with place := .DE }).bind
  (fun p => claim36 p .actualExpenditure 1200) == none

/-! ## Art. 20: a frontier worker who works in Luxembourg and lives in France -/

def frontier : Case := { competent := .LU, residence := .FR, place := .FR, frontierWorker := true }
def frontierFamily : Case :=
  { frontier with role := .familyMember, place := .LU, purpose := .treatment }

#guard benefitsInKind frontier == some ⟨.art19, .FR, .FR, .LU, none⟩
#guard benefitsInKind { frontier with place := .LU } == some ⟨.art20, .LU, .LU, .LU, none⟩
-- A member of his family: in Luxembourg only in an urgent case, under an agreement between the
-- States or with a prior authorisation.
#guard benefitsInKind frontierFamily == none
#guard benefitsInKind { frontierFamily with urgent := true } == some ⟨.art20, .LU, .LU, .LU, none⟩
#guard benefitsInKind { frontierFamily with interStateAgreement := true }
  == some ⟨.art20, .LU, .LU, .LU, none⟩
#guard benefitsInKind { frontierFamily with authorised := true }
  == some ⟨.art20, .LU, .LU, .LU, none⟩
-- Under Art. 18 of 883/2004 on 12 December 2026, Luxembourg is not in Annex III: the family
-- receives the benefits in Luxembourg without authorisation.
#guard SicknessBenefits.benefitsInKind
  { (frontierFamily.to883 dec2026) with frontierFamilySameResidence := true }
  == some ⟨.art18, .LU, .LU, .LU⟩

/-! ## Arts. 19(2), 21(2) and 22(3): family residing in another State than the worker -/

-- The worker lives and works in Germany; his family lives in Poland.
def family : Case :=
  { role := .familyMember, competent := .DE, residence := .PL, place := .PL,
    insuredResidence := .DE }

-- Art. 19(2): benefits in Poland on behalf of the German institution.
#guard benefitsInKind family == some ⟨.art19, .PL, .PL, .DE, none⟩
-- Art. 21(2), second subparagraph: in Germany, by the German institution on behalf of the Polish
-- institution; under Art. 18(1) of 883/2004 at the expense of the German institution.
#guard benefitsInKind { family with place := .DE } == some ⟨.art21, .DE, .DE, .PL, none⟩
#guard (SicknessBenefits.benefitsInKind (Case.to883 { family with place := .DE } dec2026)).map
  triple883 == some (.DE, .DE, .DE)
-- Art. 22(3)(a): taken ill in Czechia, on behalf of the Polish institution, the period governed by
-- Polish legislation. Under 883/2004, with Poland not using fixed amounts (illustrative), on
-- behalf of the German institution.
#guard benefitsInKind { family with place := .CZ } == some ⟨.art22, .CZ, .CZ, .PL, some .PL⟩
#guard (SicknessBenefits.benefitsInKind (Case.to883 { family with place := .CZ } dec2026)).map
  triple883 == some (.CZ, .CZ, .DE)
-- Art. 22(3)(b): the Polish institution issues the authorisation for treatment.
#guard authorisingInstitution { family with place := .CZ, purpose := .treatment } == .PL
#guard SicknessBenefits.art20Payer (Case.to883 { family with place := .CZ, purpose := .treatment }
  dec2026) == .DE
-- Art. 19(2), first subparagraph: entitled in Poland through the spouse's insurance there, the
-- family member is a separate case.
#guard benefitsInKind { family with familyEntitledAtResidence := true } == none
-- Art. 19(2), second subparagraph, with a residence-based scheme in the State of residence
-- (illustrative): on behalf of the German institution, unless the spouse is active there.
#guard benefitsInKind { family with residenceSchemeUniversal := true }
  == some ⟨.art19, .PL, .PL, .DE, none⟩
#guard benefitsInKind
    { family with residenceSchemeUniversal := true, spouseActiveAtResidence := true }
  == some ⟨.national, .PL, .PL, .PL, none⟩
-- Art. 32(2) of 883/2004: a spouse receiving a pension from the State of residence is enough.
#guard SicknessBenefits.benefitsInKind
  { (family.to883 dec2026) with
      residenceStateBears := SicknessBenefits.residenceStateBears true true }
  == some ⟨.art17, .PL, .PL, .PL⟩

/-! ## Art. 34a: a student insured in France who studies and resides in Belgium -/

def student : Case := { category := .student, competent := .FR, residence := .BE, place := .BE }

#guard benefitsInKind student == some ⟨.art19, .BE, .BE, .FR, none⟩
#guard benefitsInKind { student with place := .NL } == some ⟨.art22, .NL, .NL, .FR, some .FR⟩
-- Arts. 20 and 21 are not extended to students.
#guard benefitsInKind { student with place := .FR } == none
#guard !applies .student .art22_1b

/-! ## Art. 22a: a national insured in the Netherlands outside Art. 2 -/

def insured : Case :=
  { category := .insuredNational, competent := .NL, residence := .NL, place := .ES }

#guard benefitsInKind insured == some ⟨.art22, .ES, .ES, .NL, some .NL⟩
#guard benefitsInKind { insured with place := .NL } == some ⟨.national, .NL, .NL, .NL, none⟩
-- Not for a person who is not a national of a Member State.
#guard benefitsInKind { insured with national := false } == none
-- A member of the family must reside with the insured person.
#guard benefitsInKind { insured with role := .familyMember }
  == some ⟨.art22, .ES, .ES, .NL, some .NL⟩
#guard benefitsInKind { insured with role := .familyMember, residence := .BE } == none

/-! ## Art. 22(1)(b): transfer of residence during sickness -/

-- A worker insured and resident in Germany, on sickness benefit, moves to Poland.
#guard transfer { competent := .DE, newResidence := .PL } == none
#guard transfer { competent := .DE, newResidence := .PL, authorised := true }
  == some ⟨.art22, .PL, .PL, .DE, some .DE⟩
-- Under Art. 17 of 883/2004 he receives the benefits in Poland without authorisation.
#guard SicknessBenefits.benefitsInKind
    { date := dec2026, competent := .DE, residence := .PL, place := .PL }
  == some ⟨.art17, .PL, .PL, .DE⟩
-- Art. 22(2), first subparagraph: refused only if the move is prejudicial to his health.
#guard mustAuthoriseTransfer false
#guard !mustAuthoriseTransfer true
-- Art. 21(4): a move to the competent State needs no authorisation.
#guard transfer { competent := .DE, newResidence := .DE } == some ⟨.art21, .DE, .DE, .DE, none⟩

/-! ## Art. 22(2), second subparagraph, and the case law -/

-- A hip replacement in the basket of the State of residence; medically justifiable limit 90 days;
-- one hospital needs 200 days, the other cannot provide it.
def hip : SicknessBenefits.Request :=
  { inBasket := true, limitDays := 90, establishments := [some 200, none] }
#guard mustGrant22 .worker hip
#guard mustGrant22 .student hip
-- Art. 22a does not extend Art. 22(2).
#guard !mustGrant22 .insuredNational hip
-- A hospital able to operate within 60 days: the authorisation may be refused (C-56/01 Inizan).
#guard !mustGrant22 .worker { hip with establishments := [some 60, some 200] }
-- C-372/04 Watts, point 3: medical services and the stay in hospital, not travel.
#guard coveredBy22 .hospitalStay
#guard !coveredBy22 .travel
#guard ancillaryReimbursed .travel true
#guard !ancillaryReimbursed .travel false
-- C-368/98 Vanbraekel: after an unfounded refusal, 800 euros under the legislation of the State
-- of treatment, a cover of 1 000 euros at home and an invoice of 1 500 euros: 1 000 euros, not
-- the whole invoice (point 2: Art. 36 gives no right to all the costs).
#guard SicknessBenefits.reimbursementAfterRefusal 800 1000 1500 == 1000
-- C-145/03 Keller: vital urgency, covered in the State of stay and in the competent State.
#guard keller ⟨true, true, true, true⟩ == (true, true, false)
#guard keller ⟨true, true, true, false⟩ == (false, false, true)
#guard keller ⟨true, false, true, true⟩ == (false, false, false)

/-! ## Cash benefits (Arts. 19(1)(b), 22(1)(ii) and 25(2)) and their calculation (Art. 23) -/

#guard cashBenefits .DE .PL false false == ⟨.DE, .DE, .DE⟩
#guard cashBenefits .DE .PL true false == ⟨.PL, .DE, .DE⟩
-- Art. 25(2): a wholly unemployed frontier worker residing in France.
#guard cashBenefits .LU .FR false true == ⟨.FR, .FR, .FR⟩

-- Art. 23(1): monthly earnings of 3 000, 3 000 and 2 400 euros in Germany, 5 000 euros in Austria
-- within the reference period: the average is 2 800 euros.
def earnings : List SicknessBenefits.IncomePeriod :=
  [⟨.DE, 1, 3000⟩, ⟨.DE, 2, 3000⟩, ⟨.AT, 3, 5000⟩, ⟨.DE, 4, 2400⟩]
#guard average23 .DE 1 4 earnings == some 2800
-- Art. 23(2a): a reference period entirely spent in Austria gives no German average.
#guard average23 .DE 3 3 earnings == none
-- Art. 23(3): three members of the family, two of them in Poland, all counted.
#guard familyCount23 [.DE, .PL, .PL] == 3
#guard residentCount .DE [.DE, .PL, .PL] == 1

/-! ## Art. 24: substantial benefits in kind -/

-- A prosthesis granted by the French institution on 10 January 2008; the person becomes insured
-- in Belgium on 1 March 2008 and receives it on 1 May 2008: at the expense of France.
def prosthesis : SicknessBenefits.SubstantialBenefit :=
  { listed := true, recognisedBy := .FR, recognised := ⟨2008, 1, 10⟩,
    newInsurance := ⟨2008, 3, 1⟩, awarded := ⟨2008, 5, 1⟩ }
#guard substantialPayer24 prosthesis .BE == .FR
#guard substantialPayer24 { prosthesis with recognised := ⟨2008, 4, 1⟩ } .BE == .BE

/-! ## Arts. 25 and 25a: unemployed persons -/

-- A person on German unemployment benefit seeking work in the Netherlands, the period of
-- Art. 69(1)(c) ending on 30 June 2009.
def seeker : JobSeeker :=
  { competent := .DE, place := .NL, date := ⟨2009, 5, 10⟩, art69End := ⟨2009, 6, 30⟩ }
#guard art25_1 seeker == some ⟨.art25, .NL, .NL, .DE, none⟩
#guard art25_1 { seeker with date := ⟨2009, 7, 5⟩ } == none
-- Art. 25(4): force majeure, extension requested to 31 July, the German limit is 20 July.
#guard periodEnd25 { seeker with extension := some ⟨2009, 7, 31⟩, nationalLimit := ⟨2009, 7, 20⟩ }
  == ⟨2009, 7, 20⟩
#guard art25_1
    { seeker with date := ⟨2009, 7, 15⟩, extension := some ⟨2009, 7, 31⟩,
                  nationalLimit := ⟨2009, 7, 20⟩ }
  == some ⟨.art25, .NL, .NL, .DE, none⟩
-- Art. 25(1)(b): no unemployment benefit during cash sickness benefit.
#guard unemploymentPaid true 900 == 0
#guard unemploymentPaid false 900 == 900
-- Art. 25(2): the State of residence provides and bears; the same as under 883/2004.
#guard (art25_2 .FR).triple == (.FR, .FR, .FR)
-- Art. 25(3): the family of a person on German unemployment benefit, residing in Poland.
#guard art25_3 .DE .PL true == some ⟨.art25, .PL, .PL, .DE, none⟩
-- Art. 25a: a contribution of 40 euros deducted under Art. 25(2) only.
#guard deduction25a true true 40 == 40
#guard deduction25a false true 40 == 0

/-! ## Art. 35 -/

-- Illustrative schemes, numbered 1 to 3. In the first State the steel workers are in the
-- general scheme (1) and there is a miners' scheme (3). A miner goes to an institution that
-- administers the miners' scheme: Art. 35(1) designates it, Art. 23 of Regulation 987/2009 the
-- general scheme. With any other institution, or for someone who is not a miner, both rules give
-- the general scheme.
def schemesA : Schemes := { steelManualWorkers := 1, generalEmployed := 1, miners := some 3 }
#guard scheme35 schemesA true true == 3
#guard scheme987 schemesA == 1
#guard scheme35 schemesA true false == 1
#guard scheme35 schemesA false true == 1
-- In the second State the steel workers have a scheme of their own (2): the rules differ.
def schemesB : Schemes := { steelManualWorkers := 2, generalEmployed := 1 }
#guard scheme35 schemesB false true == 2
#guard scheme987 schemesB == 1
-- Art. 35(3): a national condition on the origin of the illness does not apply.
#guard entitled35 true true false
#guard !entitled35 false true false
-- Art. 35(4): a maximum of 182 days, 30 days already here and 60 days in another Member State.
#guard remaining35 182 30 60 true == 92
#guard remaining35 182 30 60 false == 152

end EuLaw.Social.OldSicknessBenefitsTests
