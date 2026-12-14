import EuLawLean.Social.OldPensionProcedure

/-!
# Tests: aggregation of periods and pensions procedure under Regulation (EEC) No 574/72

Concrete cases checked at build time. Periods are in the units named; amounts are illustrative
monthly amounts in euros, not actual national figures; minimum periods, time limits and dates
stand for conditions of national law and are not taken from any legislation. The figures of the
case of Galati are those of the judgment (27 German months, 142 Italian weeks, 60 months
required), used only to show the arithmetic of the conversion.
-/

namespace EuLaw.Social.OldPensionProcedureTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.OldPensionProcedure

/-! ## When Regulation 574/72 applies -/

-- It applies where 1408/71 does: between Member States until 30 April 2010, and with Switzerland
-- until 31 March 2012 (`OldPensionCoordination.governing`).
#guard OldPensionCoordination.governing .union ⟨2010, 4, 30⟩ == .reg1408
#guard OldPensionCoordination.governing .swiss ⟨2011, 6, 1⟩ == .reg1408

/-! ## Coinciding periods (Art. 15(1)) -/

def deCompulsory : PensionProcedure.CoincidingPeriod := { state := .DE, kind := .compulsory }
def itVoluntary : PensionProcedure.CoincidingPeriod := { state := .IT, kind := .voluntary }
def frCompulsory : PensionProcedure.CoincidingPeriod := { state := .FR, kind := .compulsory }
def noContext : PensionProcedure.CompulsoryAround := { lastBefore := none, firstAfter := none }

-- Art. 15(1)(b): German compulsory insurance and Italian voluntary insurance in the same months:
-- only the German period counts, as under Art. 12(3) of 987/2009.
#guard countedBy15 deCompulsory itVoluntary noContext false == [.DE]
#guard PensionProcedure.takenIntoAccountBy deCompulsory itVoluntary noContext == some .DE
-- Art. 15(1)(a), second subparagraph: an employed person in Germany who is also self-employed in
-- France and subject to both legislations (Art. 14c(b) of 1408/71): both periods count.
#guard countedBy15 deCompulsory frCompulsory noContext true == [.DE, .FR]
-- 987/2009 has no such case: neither period is designated.
#guard PensionProcedure.takenIntoAccountBy deCompulsory frCompulsory noContext == none

/-! ## Periods within a time limit (Art. 15(1)(f)) -/

-- The legislation counts certain periods only within the 36 months before the contingency.
-- A Belgian employment of 12 months ended 40 months before: outside the time limit.
def beEmployment : ForeignSpell := { endsBefore := 40, months := 12 }
#guard countedWithinLimit 36 [beEmployment] == 0
-- A Dutch period of 6 months, ended 10 months before, which under Dutch law only suspends the
-- time limit: the limit becomes 42 months, and the last 2 months of the Belgian employment count.
def nlSuspension : ForeignSpell := { endsBefore := 10, months := 6, onlySuspends := true }
#guard extendedLimit 36 [beEmployment, nlSuspension] == 42
#guard countedWithinLimit 36 [beEmployment, nlSuspension] == 2
-- Case C-322/95 Iurlaro: German unemployment that also counts for the amount does not only
-- suspend the limit, so there is no extension; it counts as a period within the limit instead.
def deUnemployment : ForeignSpell := { endsBefore := 10, months := 6 }
#guard extendedLimit 36 [beEmployment, deUnemployment] == 36
#guard countedWithinLimit 36 [beEmployment, deUnemployment] == 6

/-! ## Conversion of periods (Art. 15(3)) -/

-- The table follows the person: a self-employed person has the six-day table.
#guard Activity.selfEmployed.scheme == .six
#guard (Activity.employed .five).scheme == .five

-- Case 33/75 Galati: 142 Italian weeks of a six-day week are 852 days, 32.77 months of 26 days.
-- Rounded up (last subparagraph), 33 months: with 27 German months, the 60 months are reached.
#guard convert574 .six .down .weeks .months 142 == 33
#guard 27 + convert574 .six .down .weeks .months 142 == 60
-- Without the rounding up the 1972 text did not state, 32 months, and 59 months in all.
#guard 852 / 26 == 32
-- Same result under 987/2009 for a six-day week.
#guard PeriodConversion.convert .weeks .months 142 == 33

-- A five-day worker: 22 weeks are 110 days, exactly 5 months; 987/2009 gives 6.
#guard convert574 .five .down .weeks .months 22 == 5
#guard PeriodConversion.convert .weeks .months 22 == 6
-- A seven-day worker: 13 weeks are 91 days, 4 months once rounded up; 987/2009 gives 3.
#guard convert574 .seven .down .weeks .months 13 == 4
#guard PeriodConversion.convert .weeks .months 13 == 3
-- 13 weeks are one quarter in every table (point (iv)), although 13 five-day weeks are 65 days
-- and a quarter is 66 days.
#guard convert574 .five .down .weeks .quarters 13 == 1
#guard convert574 .five .down .days .quarters 65 == 0
#guard convert574 .five .up .days .quarters 65 == 1

-- A full year of a five-day worker, 52 weeks, is 260 days under 574/72 and 264 under 987/2009.
#guard convertYear574 .five .down .weeks .days 52 == 260
#guard PeriodConversion.convertYear .weeks (.days .five) 52 == 264

-- Hours: 1,600 hours of a five-day worker (9 hours a day) are 177.8 days, 177 or 178 days
-- depending on the rounding of the converting legislation, and 8.08 months, so 9 months.
#guard convert574 .five .down .hours .days 1600 == 177
#guard convert574 .five .up .hours .days 1600 == 178
#guard convert574 .five .down .hours .months 1600 == 9

-- The yearly ceiling: 320 days of a six-day week in one year would be 54 weeks; capped at 52.
#guard convert574 .six .up .days .weeks 320 == 54
#guard convertYear574 .six .up .days .weeks 320 == 52
-- Two years given separately: each within its ceiling.
#guard convertYearly574 .six .up .days .weeks [320, 156] == 78

/-! ## Claims (Arts. 35 to 37) -/

-- Art. 35(1), Case C-287/92 Toosey: an invalidity claim (Art. 39 of 1408/71) lodged with the
-- Irish institution of residence goes to the Dutch institution of the State of the incapacity.
#guard institution35 .NL .IE .IE == some .NL
-- Sickness cash benefits ceased on 31 March 2008: that date is the date of the claim.
#guard date35 ⟨2008, 6, 2⟩ (some ⟨2008, 3, 31⟩) == ⟨2008, 3, 31⟩

-- A career in Italy, France and Germany (last); the claimant resides in France.
def career : List MemberState := [.IT, .FR, .DE]
def atResidence : Claim574 :=
  { residence := .inState .FR, subjectTo := career, submittedTo := .FR, date := ⟨2009, 9, 1⟩ }
-- Art. 36(1): the French institution of residence investigates, as the contact institution of
-- 987/2009 would.
#guard investigating574 atResidence == some .FR
#guard PensionProcedure.contactInstitution (atResidence.to987 .FR) == some .FR
-- Art. 41(2): it notifies the Italian and German institutions.
#guard notifiedTo41 atResidence == [.IT, .DE]
-- The same claimant writes to the German institution of the last State: Art. 36 gives him no
-- such choice (the claim stays valid under Art. 36(4), Picard), 987/2009 does.
def atLastState : Claim574 := { atResidence with submittedTo := .DE }
#guard investigating574 atLastState == none
#guard PensionProcedure.contactInstitution (atLastState.to987 .FR) == some .DE
-- Art. 36(1) and (2): a claimant residing in Spain, never subject to Spanish legislation: a claim
-- lodged in Spain is forwarded to Germany, or he may write to Germany directly.
def inSpain : Claim574 := { atResidence with residence := .inState .ES, submittedTo := .ES }
#guard investigating574 inSpain == some .DE
#guard investigating574 { inSpain with submittedTo := .DE } == some .DE
-- Art. 36(3): a claimant residing in a third country writes to the Italian institution of his
-- State of nationality; it forwards the claim to Germany.
def abroad : Claim574 :=
  { atResidence with residence := .outside, submittedTo := .IT, nationality := some .IT }
#guard investigating574 abroad == some .DE
-- Art. 37(a): the claim follows the forms of the residence State (para. 1), of the last State
-- otherwise.
#guard formOf574 atResidence == some .FR
#guard formOf574 abroad == some .DE
-- The date: the claimant did not disclose his Italian periods and completed the claim on
-- 15 January 2010: under 574/72 the date stays 1 September 2009 for the Italian institution;
-- under Art. 45(6) of 987/2009 it would be 15 January 2010.
#guard claimDate574 atResidence .IT == ⟨2009, 9, 1⟩
#guard PensionProcedure.submissionDate ⟨2009, 9, 1⟩ (some ⟨2010, 1, 15⟩) false == ⟨2010, 1, 15⟩
-- Art. 36(4): concurrent award under the legislations whose conditions are satisfied, except
-- the one under which postponement is asked (Germany).
def legislations : List PensionCoordination.Legislation :=
  [{ state := .IT, conditionsSatisfied := true }, { state := .FR, conditionsSatisfied := false },
    { state := .DE, conditionsSatisfied := true, deferred := true }]
#guard concurrentAward legislations == [.IT]

-- Art. 38: a spouse living in Portugal, evidenced, under a legislation requiring the same roof:
-- counted if the regular transmission of earnings is proved.
def spouseInPortugal : FamilyMember38 :=
  { residesElsewhere := true, evidenced := true, sameRoofRequired := true }
#guard counted38 { spouseInPortugal with regularTransmission := true }
#guard !counted38 spouseInPortugal

/-! ## Investigation and degree of invalidity (Arts. 43 and 44) -/

-- Art. 43(2): the only other institution enters periods, own amount and pro rata amounts; it may
-- return the first two at once if the pro rata calculation takes appreciably longer.
#guard supportingDocumentsNeeded42 false
#guard !supportingDocumentsNeeded42 true
#guard firstReturn43 false true false false == [.periods, .ownAmount, .proRataAmounts]
#guard firstReturn43 false true true true == [.periods, .ownAmount]
-- Art. 43(3): one of several other institutions enters its periods first.
#guard firstReturn43 false false false false == [.periods]

-- Art. 44: the French investigating institution, whose conditions are met, decides on the degree
-- of invalidity. Under Art. 49(1) of 987/2009, if France were not in Annex VII and Belgium were,
-- the Belgian institution would decide (the Annexes here are illustrative).
def eligibleAll : MemberState → Bool := fun _ => true
def onlyBelgiumInAnnex : MemberState → Bool := fun s => s == .BE
#guard decidingInstitution44 eligibleAll .FR [.BE, .FR] == some .FR
#guard PensionProcedure.decidingInstitution onlyBelgiumInAnnex eligibleAll .FR [.BE, .FR] ==
  some .BE
-- Art. 44(2): France's other conditions not met: the last State decides.
#guard decidingInstitution44 (fun s => s != .FR) .FR [.BE, .IT] == some .IT

/-! ## Provisional payments (Art. 45) -/

-- The French investigating institution owes nothing without foreign periods; the Italian and
-- German institutions each owe a benefit on their own periods, Italy having reported first.
def frPos : Position45 := { state := .FR, ownRight := none }
def itPos : Position45 := { state := .IT, ownRight := some 320 }
def dePos : Position45 := { state := .DE, ownRight := some 410 }
-- Art. 45(3): only Italy pays, 320, provisionally.
#guard provisional45 frPos [itPos, dePos] (some 900) == .benefit .IT 320
-- Art. 50 of 987/2009: Italy and Germany pay their independent benefits, France an advance on
-- its probable pro rata benefit of 250.
#guard payers987 [(frPos, some 250), (itPos, none), (dePos, none)] == [.FR, .IT, .DE]
-- Art. 45(5): with no right on own periods anywhere, France pays a recoverable advance.
#guard provisional45 frPos [{ itPos with ownRight := none }] (some 900) == .advance .FR 900
-- Art. 45(4): not open to appeal.
#guard notice45.appealOpen == false
-- Case 111/80 Fanara: 3,000 paid provisionally, 3,500 of arrears received: the institution keeps
-- 3,000 and the claimant receives 500.
#guard retainedFromArrears 3000 3500 == 3000
#guard arrearsToClaimant 3000 3500 == 500

/-! ## Voluntary insurance (Arts. 46 and 47) -/

-- Art. 46: theoretical amount 1,200, 120 months here out of 360, pro rata 400, plus 60 for
-- voluntary months left out under Art. 15(1)(b): 460, compared with an independent benefit of 430.
#guard award46 (some 430) 1200 120 360 60 == 460
-- Art. 47: a foreign benefit of 700 of which 100 rests on voluntary periods: 600 taken into
-- account by a rule that counts foreign benefits.
#guard taken47 { countsForeign := true } 700 100 == 600

/-! ## Decisions and acceleration (Arts. 48 to 50) -/

-- Art. 48(1): a Portuguese claimant receives the summary in Portuguese; under 987/2009 a German
-- institution sends it in German unless he asks.
#guard summaryLanguage574 .pt == .pt
#guard summaryLanguage987 .de none == .de
-- Art. 48(1): a decision of 1 March 2009, statement received on 2 June 2009, national period of
-- 60 days: an appeal on 30 July 2009 is in time.
#guard appealInTime48 ⟨2009, 3, 1⟩ ⟨2009, 6, 2⟩ ⟨2009, 7, 30⟩ 60
#guard !appealInTime48 ⟨2009, 3, 1⟩ ⟨2009, 6, 2⟩ ⟨2009, 8, 2⟩ 60
-- Art. 50(1)(b): pensionable age 65 (780 months); at 64 years and 1 month a requested history is
-- due.
#guard historyDue50 true 769 780
-- Art. 50(1)(a)(iv): a refugee first insured in Belgium who starts work in the Netherlands.
#guard registrationInfoDue none true .BE .NL

/-! ## Checks and payment (Arts. 51 to 59) -/

-- Art. 51(1): a Belgian invalidity pensioner residing in the Netherlands is checked by the Dutch
-- institution; Voeten and Beckers: the Belgian institution checks him itself only after asking
-- it, or on his free waiver.
#guard checkingInstitution51 .BE .NL == some .NL
#guard checkingInstitution51 .BE .BE == none
#guard !ownCheckAllowed51 false false
#guard ownCheckAllowed51 false true

-- Arts. 54 and 55: benefits due on 31 March 2008: the schedule must arrive by 11 March, the
-- funds are paid on 21 March.
#guard scheduleInTime54 ⟨2008, 3, 31⟩ ⟨2008, 3, 11⟩
#guard !scheduleInTime54 ⟨2008, 3, 31⟩ ⟨2008, 3, 12⟩
#guard fundsDate55 ⟨2008, 3, 31⟩ == ⟨2008, 3, 21⟩
-- Art. 57(4): 5,000 paid in, 4,600 paid out; the next schedule of 5,000 needs only 4,600.
#guard nextTransfer57 5000 5000 4600 == 4600
-- Art. 56(2): a transfer of residence stops payment by the paying body.
#guard !continuePayment56 false true
-- Art. 59, Scaletta: transfer in month 10, notice in month 14, conditions met throughout: the
-- four months are due; with the conditions not met in month 12, three.
#guard monthsDue59 (fun _ => true) 10 14 == 4
#guard monthsDue59 (fun k => k != 12) 10 14 == 3

end EuLaw.Social.OldPensionProcedureTests
