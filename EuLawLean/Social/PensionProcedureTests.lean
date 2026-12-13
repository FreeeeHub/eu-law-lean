import EuLawLean.Social.PensionProcedure

/-!
# Tests: pension procedure of Regulation (EC) No 987/2009 (Arts. 12(3) to (6), 43 to 53, 94)

Concrete cases checked at build time. Amounts are illustrative monthly amounts in euros, not
actual national figures; periods are in months. "Basic Regulation" means Regulation (EC)
No 883/2004.
-/

namespace EuLaw.Social.PensionProcedureTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.PensionProcedure
open EuLaw.Institutions.Languages

/-! ## Art. 12(3) to (6): coinciding periods -/

def noContext : CompulsoryAround := { lastBefore := none, firstAfter := none }

-- Para. 3: a year of compulsory insurance in Germany coincides with voluntary insurance kept up
-- in France: only the German period counts, in either order.
#guard takenIntoAccountBy { state := .DE, kind := .compulsory }
  { state := .FR, kind := .voluntary } noContext == some .DE
#guard takenIntoAccountBy { state := .FR, kind := .voluntary }
  { state := .DE, kind := .compulsory } noContext == some .DE
-- Para. 4: a period of insurance in Belgium coincides with an equivalent period in Italy.
#guard takenIntoAccountBy { state := .IT, kind := .equivalent }
  { state := .BE, kind := .compulsory } noContext == some .BE
-- Para. 4 also puts voluntary insurance before an equivalent period.
#guard takenIntoAccountBy { state := .BE, kind := .voluntary }
  { state := .IT, kind := .equivalent } noContext == some .BE
-- Para. 5: a period equivalent in Italy and in Spain goes to the Member State of the last
-- compulsory insurance before it, here Spain.
#guard takenIntoAccountBy { state := .IT, kind := .equivalent }
  { state := .ES, kind := .equivalent } { lastBefore := some .ES, firstAfter := some .IT }
  == some .ES
-- Failing any compulsory insurance before, to that of the first one after, here Italy.
#guard takenIntoAccountBy { state := .IT, kind := .equivalent }
  { state := .ES, kind := .equivalent } { lastBefore := none, firstAfter := some .IT }
  == some .IT
-- Two compulsory periods, or two voluntary periods: no rule in these paragraphs.
#guard takenIntoAccountBy { state := .DE, kind := .compulsory }
  { state := .FR, kind := .compulsory } noContext == none
#guard takenIntoAccountBy { state := .DE, kind := .voluntary }
  { state := .FR, kind := .voluntary } noContext == none
-- Para. 6: six months that would coincide, counted only if their time can be determined.
#guard overlapCounted true 6 == 6
#guard overlapCounted false 6 == 0

/-! ## Art. 43(2): voluntary insurance left out under Art. 12(3) -/

-- France: 240 months of compulsory insurance out of 420 in total, theoretical amount 1400, and
-- 12 months of voluntary insurance that coincided with German compulsory insurance, worth 40
-- under French law. Pro rata 1400 * 240 / 420 = 800, increased to 840.
#guard proRata 1400 240 420 == 800
#guard proRataWithVoluntary 1400 240 420 40 == 840
#guard proRataWithVoluntary 1400 240 420 0 == 800

/-! ## Art. 44: child-raising periods -/

-- A worker insured in Germany moves to France and stops working when the child is born. France,
-- competent as the State of residence, credits child-raising periods: France takes them.
def creditedInFrance : ChildRaising :=
  { competent := .FR, competentCredits := true, activityState := some .DE }
#guard childRaisingState creditedInFrance == some .FR

-- The same move to a Member State whose legislation takes no child-raising period into account:
-- Germany, where the person worked when the period started, remains responsible (para. 2).
def notCredited : ChildRaising :=
  { competent := .NL, competentCredits := false, activityState := some .DE }
#guard childRaisingState notCredited == some .DE

-- Para. 3: the person takes up work in the Netherlands: Germany is no longer responsible.
#guard childRaisingState { notCredited with subjectElsewhereByActivity := true } == none

-- Case C-576/20: the person had already stopped working when the child-raising started, so
-- Art. 44(2) designates no Member State; having worked and paid contributions only in Austria
-- before and after, Austria takes the periods into account under Art. 21 TFEU.
def stoppedBefore : ChildRaising :=
  { competent := .BE, competentCredits := false, activityState := none,
    exclusiveBeforeAndAfter := some .AT }
#guard childRaisingState stoppedBefore == none
#guard childRaisingStateArt21 stoppedBefore == some .AT
-- Without insurance in a single Member State before and after, nobody is designated.
#guard childRaisingStateArt21 { stoppedBefore with exclusiveBeforeAndAfter := none } == none
-- Art. 21 TFEU does not displace the Member State that Art. 44 designates.
#guard childRaisingStateArt21 { notCredited with exclusiveBeforeAndAfter := some .AT }
  == some .DE

/-! ## Arts. 45 to 47: a career in Italy, then Spain, then Germany -/

-- Residence in Spain, claim submitted there: Spain is the contact institution.
def claimInSpain : Claim :=
  { residence := .ES, subjectTo := [.IT, .ES, .DE], submittedTo := .ES }
#guard lastLegislation claimInSpain == some .DE
#guard admissibleInstitution claimInSpain
#guard contactInstitution claimInSpain == some .ES
#guard formalitiesOf claimInSpain == .ES
#guard institutionsConcerned claimInSpain == [.IT, .ES, .DE]
#guard claimSentTo claimInSpain == [.IT, .DE]

-- Claim submitted in Germany, the last Member State whose legislation was applicable.
#guard contactInstitution { claimInSpain with submittedTo := .DE } == some .DE
-- Italy is neither the place of residence nor the last Member State: not an Art. 45(4) claim.
#guard !admissibleInstitution { claimInSpain with submittedTo := .IT }
#guard contactInstitution { claimInSpain with submittedTo := .IT } == none

-- Retirement in Portugal, where the person was never insured: the Portuguese institution
-- forwards the claim to Germany, which is the contact institution (Art. 47(1)).
def claimInPortugal : Claim :=
  { residence := .PT, subjectTo := [.IT, .ES, .DE], submittedTo := .PT }
#guard admissibleInstitution claimInPortugal
#guard !everSubjectTo claimInPortugal .PT
#guard contactInstitution claimInPortugal == some .DE
#guard claimSentTo claimInPortugal == [.IT, .ES]
-- A State of insurance that appears twice in the career is one institution concerned.
#guard institutionsConcerned { claimInSpain with subjectTo := [.IT, .ES, .IT, .DE] }
  == [.ES, .IT, .DE]

-- Art. 45(5) and (6): claim of 2 March 2026. The date holds in every institution; for the
-- Italian periods that the claimant only notified on 15 September 2026, despite having been
-- asked, the Italian institution takes that date, unless its legislation is more favourable.
def claimDate : Date := ⟨2026, 3, 2⟩
def completed : Date := ⟨2026, 9, 15⟩
#guard submissionDate claimDate none false == claimDate
#guard submissionDate claimDate (some completed) false == completed
#guard submissionDate claimDate (some completed) true == claimDate

-- Art. 45(1) and (2): type A invalidity claim, incapacity under Irish legislation, residence in
-- France; sickness benefits in cash ended on 30 June 2026.
#guard typeAInstitution .IE .FR .FR == some .IE
#guard typeAInstitution .IE .FR .IE == some .IE
#guard typeAInstitution .IE .FR .DE == none
#guard typeASubmissionDate claimDate (some ⟨2026, 6, 30⟩) == ⟨2026, 6, 30⟩
#guard typeASubmissionDate claimDate none == claimDate
-- Art. 47(3): Arts. 48 to 52 do not apply to such a claim.
#guard !investigationRulesApply true
#guard investigationRulesApply false

-- Art. 46(2): deferment stated for Germany only.
#guard defermentRequested [.DE] .DE
#guard !defermentRequested [.DE] .ES
-- Art. 46(3): withdrawing the Spanish claim leaves the Italian and German claims pending.
#guard afterWithdrawal [.IT, .ES, .DE] .ES == [.IT, .DE]

-- Art. 47(7): eight months in Austria fall under Art. 57 of the basic Regulation.
#guard shortPeriodsToReport
  [{ state := .IT, periods := 240, independent := some 760, theoretical := 1400 },
   { state := .AT, periods := 8, independent := none, theoretical := 1300 }]
#guard !shortPeriodsToReport
  [{ state := .IT, periods := 240, independent := some 760, theoretical := 1400 }]

/-! ## Art. 48: summary and review -/

def decisionIT : Decision := { state := .IT, specifiesRemedies := true, notifiedToContact := true }
def decisionDE : Decision := { state := .DE, specifiesRemedies := true, notifiedToContact := true }
def decisionES : Decision := { state := .ES, specifiesRemedies := true, notifiedToContact := false }

#guard decisionInOrder decisionIT
#guard !decisionInOrder { decisionIT with specifiesRemedies := false }
-- The Spanish decision has not reached the contact institution: no summary yet.
#guard !summaryDue [.IT, .ES, .DE] [decisionIT, decisionDE, decisionES]
#guard !summaryDue [.IT, .ES, .DE] [decisionIT, decisionDE]
#guard summaryDue [.IT, .ES, .DE]
  [decisionIT, decisionDE, { decisionES with notifiedToContact := true }]

-- The claimant may ask for the summary in any official language: Irish from 1 January 2007.
#guard languageMayBeRequested .fr ⟨2026, 12, 12⟩
#guard languageMayBeRequested .ga ⟨2026, 12, 12⟩
#guard !languageMayBeRequested .ga ⟨2006, 12, 31⟩

-- Review: summary received on 4 January 2027, national time limit of 30 days, which runs from
-- that date and not from the earlier national decisions.
def received : Date := ⟨2027, 1, 4⟩
#guard reviewInTime received received 30
#guard reviewInTime received ⟨2027, 2, 3⟩ 30
#guard !reviewInTime received ⟨2027, 2, 4⟩ 30
#guard !reviewInTime received ⟨2026, 12, 20⟩ 30

/-! ## Arts. 50 and 51: provisional payments and settlement -/

-- Independent benefit of 760 established, investigation still running elsewhere: paid without
-- delay, provisionally if the amount might still change.
#guard independentPayment (some 760) true == some (760, .provisional)
#guard independentPayment (some 760) false == some (760, .definitive)
#guard independentPayment none true == none
-- Advance where a pro rata benefit of about 800 is evident.
#guard advancePayment (some 800) == 800
#guard advancePayment none == 0
#guard interimAmount (some 760) none == 760
#guard interimAmount none (some 800) == 800
#guard interimAmount (some 760) (some 800) == 800
#guard interimAmount none none == 0
#guard provisionalNoticeDue (some 760) true none
#guard !provisionalNoticeDue (some 760) false none
#guard provisionalNoticeDue none false (some 800)

-- Definitive amount 800 after 760 paid: 40 of arrears per month. Definitive amount 785 after an
-- advance of 800: 15 overpaid.
#guard arrears 800 760 == 40
#guard overpaid 800 760 == 0
#guard arrears 785 800 == 0
#guard overpaid 785 800 == 15

-- Art. 51: a new calculation under Art. 50(4) of the basic Regulation is handled the same way.
#guard interimDuringNewCalculation .art50_4 (some 760) (some 800) == 800
#guard informationDue (.newCalculation .art59_1)
#guard informationDue .withdrawal
#guard informationDue .suspension
#guard !informationDue .revaluation
#guard institutionsToInform .ES [.IT, .ES, .DE] .suspension == [.IT, .DE]
#guard institutionsToInform .ES [.IT, .ES, .DE] .revaluation == []

/-! ## Art. 53(1): national rules see national periods only -/

def career : List PensionClaim :=
  [{ state := .IT, periods := 240, independent := some 760, theoretical := 1400 },
   { state := .ES, periods := 180, independent := some 500, theoretical := 1200 }]

#guard periodsForNationalRules .IT career == 240
#guard periodsForNationalRules .ES career == 180
#guard periodsForNationalRules .FR career == 0
#guard aggregated career == 420

/-! ## Art. 49: who decides on the degree of invalidity -/

-- The legislations of Belgium, France and Italy are those between which Annex VII to the basic
-- Regulation acknowledges a concordance; the list is an input of the definitions.
def inAnnexVII (s : MemberState) : Bool := s == .BE || s == .FR || s == .IT
def everywhere (_ : MemberState) : Bool := true

-- Career in Italy, then France, then Belgium; claim in Belgium: the Belgian contact institution
-- decides.
#guard decidingInstitution inAnnexVII everywhere .BE [.IT, .FR, .BE] == some .BE
-- Not eligible in Belgium: the matter goes to the last Member State of the career (Belgium
-- again), then to the first one, Italy.
#guard decidingInstitution inAnnexVII (fun s => s != .BE) .BE [.IT, .FR, .BE] == some .IT
-- Contact institution in Germany, outside Annex VII: the institution of the last legislation of
-- the Annex to which the claimant was subject, France.
#guard firstAuthorised inAnnexVII .DE [.IT, .FR, .DE] == some .FR
#guard decidingInstitution inAnnexVII everywhere .DE [.IT, .FR, .DE] == some .FR
-- A career in Germany and Austria only: no binding decision, each institution examines.
#guard decidingInstitution inAnnexVII everywhere .DE [.AT, .DE] == none
#guard ownExaminationAllowed false
#guard !ownExaminationAllowed true

/-! ## Art. 52: measures to accelerate the pension calculation -/

#guard changedLegislation [.IT, .ES, .DE]
#guard !changedLegislation [.FR]
#guard !changedLegislation [.FR, .FR]
#guard firstIdentification [.IT, .ES, .DE] == some .IT
-- Minimum pension age 62 (744 months), information due two years ahead: from the age of 60.
#guard !advanceInformationDue 708 744 24
#guard advanceInformationDue 720 744 24
#guard advanceInformationDue 750 744 24
-- Art. 52(1)(a): a career in Italy, Spain and Germany; the identification numbers were not
-- matched, but the person can consult them online in each State: the duty is met.
#guard identificationMet [.IT, .ES, .DE] false true
#guard !identificationMet [.IT, .ES, .DE] false false
#guard identificationMet [.FR] false false
-- Art. 52(1)(b): at 61 the information is due; neither exchanged nor accessible: not met.
#guard !advanceInformationMet [.IT, .DE] true false false
#guard advanceInformationMet [.IT, .DE] true false true

/-! ## Art. 94: pensions around 1 May 2010 -/

#guard entryIntoForce == ⟨2010, 5, 1⟩
-- Contingency on 10 January 2010, pension not yet awarded on 1 May 2010 and due from February:
-- a double award.
#guard doubleAward entryIntoForce ⟨2010, 1, 10⟩ false true
#guard !doubleAward entryIntoForce ⟨2010, 1, 10⟩ true true
#guard !doubleAward entryIntoForce ⟨2010, 6, 1⟩ false true
-- 780 under Regulation 1408/71 and 800 under the basic Regulation: 780 for March 2010, 800 from
-- May 2010. With 820 and 800 the person keeps 820.
#guard transitionalAmount entryIntoForce ⟨2010, 3, 1⟩ 780 800 == 780
#guard transitionalAmount entryIntoForce ⟨2010, 5, 1⟩ 780 800 == 800
#guard transitionalAmount entryIntoForce ⟨2010, 5, 1⟩ 820 800 == 820
-- Para. 2: a later claim triggers the reassessment of a pension awarded earlier for the same
-- contingency, never downwards.
#guard reassessmentDue entryIntoForce ⟨2012, 9, 3⟩ true
#guard !reassessmentDue entryIntoForce ⟨2012, 9, 3⟩ false
#guard !reassessmentDue entryIntoForce ⟨2010, 4, 30⟩ true
#guard reassessed 700 760 == 760
#guard reassessed 700 650 == 700

end EuLaw.Social.PensionProcedureTests
