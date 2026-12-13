import EuLawLean.Health.CentralisedScope
import EuLawLean.Health.Authorisation
import EuLawLean.Health.Protection
import EuLawLean.Health.Orphan
import EuLawLean.Health.SPC

/-!
# Tests: medicinal products law with product timelines

The products are illustrative, with timelines typical of centrally authorised products
(patent filed 7 to 8 years before the MA, about 330 days of procedure with clock stops).
-/

namespace EuLaw.Health.Tests

open EuLaw.Time EuLaw.Health

/-! ## Regime and dates of the package -/

#guard packagePublished.addDays 20 == packageInForce
#guard regimeOf ⟨2026, 12, 10⟩ == .old
#guard regimeOf ⟨2028, 12, 23⟩ == .old
#guard regimeOf ⟨2028, 12, 24⟩ == .new

/-! ## Product A: monoclonal antibody for cancer, old regime

Patent filed 15 June 2009; MA application validated 24 March 2016; MA notified 20 February 2017;
new indication with significant clinical benefit authorised 10 May 2020. -/

def productA : Scope.Product :=
  { recombinant := true, substanceFirstAuthorised := none, indications := [.cancer] }

#guard Scope.access productA ⟨2016, 3, 24⟩ == .mandatory
-- Same product filed after 24 December 2028: still mandatory (new Annex I points 1 and 3).
#guard Scope.access productA ⟨2029, 1, 15⟩ == .mandatory

-- CHMP: 210 days plus 120 days of clock stop; Commission: 67 days.
#guard Authorisation.chmpDeadline .old ⟨2016, 3, 24⟩ 120 false == ⟨2017, 2, 17⟩
#guard Authorisation.standardDecisionEstimate .old ⟨2017, 1, 26⟩ 0 == ⟨2017, 4, 3⟩
-- Same procedure under the new law, with a 22-day Standing Committee period.
#guard Authorisation.chmpDeadline .new ⟨2029, 3, 24⟩ 120 false == ⟨2030, 1, 18⟩
#guard Authorisation.commissionDays .new 22 == 58

def refA : Protection.Reference :=
  { initialMA := ⟨2017, 2, 20⟩, submitted := ⟨2016, 3, 10⟩,
    significantNewIndication := some ⟨2020, 5, 10⟩ }

#guard Protection.dataEnd refA == ⟨2025, 2, 20⟩
#guard Protection.marketEnd refA == ⟨2028, 2, 20⟩          -- 8 + 2 + 1
#guard Protection.mayFileGeneric refA ⟨2025, 2, 20⟩
#guard !Protection.mayFileGeneric refA ⟨2025, 2, 19⟩
#guard !Protection.mayPlaceGeneric refA ⟨2028, 2, 19⟩
#guard Protection.mayPlaceGeneric refA ⟨2028, 2, 20⟩
-- An indication obtained after the eighth year gives no extra year.
#guard Protection.marketEnd { refA with significantNewIndication := some ⟨2025, 3, 1⟩ } ==
  ⟨2027, 2, 20⟩

-- SPC: 7 years 8 months between filing and MA: SPC of 2 years 8 months, ending 15 years after
-- the MA; 6 more months with the paediatric extension.
def spcA : SPC.Case := { filing := ⟨2009, 6, 15⟩, firstMA := ⟨2017, 2, 20⟩ }
#guard spcA.patentExpiry == ⟨2029, 6, 15⟩
#guard spcA.spcExpiry == some ⟨2032, 2, 20⟩
#guard { spcA with paediatric := true }.spcExpiry == some ⟨2032, 8, 20⟩
#guard SPC.spcMonths 92 == 32
-- Fast development (MA 11 years after filing): the 5-year cap bites.
#guard { spcA with firstMA := ⟨2020, 7, 1⟩ }.spcExpiry == some ⟨2034, 6, 15⟩
-- MA within 5 years of filing: no SPC.
#guard { spcA with firstMA := ⟨2014, 3, 1⟩ }.spcExpiry == none
-- C-125/10: MA 4 years 9 months after filing, paediatric extension: negative SPC of -3 months,
-- protection 3 months beyond the patent.
#guard { spcA with firstMA := ⟨2014, 3, 15⟩, paediatric := true }.spcExpiry ==
    some ⟨2029, 9, 15⟩

-- Effective protection of product A: the latest of market protection and SPC.
#guard Date.later (Protection.marketEnd refA) spcA.protectionEnd == ⟨2032, 2, 20⟩

/-! ## Re-examination, urgency and referral (Reg 726/2004, Art. 9 and Art. 10,
  and prospective Reg 2026/2648, Art. 13 and Art. 14). -/

section
open Authorisation

-- Both applicant deadlines fall on working days. Moving the notice does not move the
-- grounds deadline. Earlier receipt of the grounds advances the committee's own deadline.
private def timely : ReExamination := ⟨⟨2026, 1, 5⟩, ⟨2026, 1, 20⟩, ⟨2026, 3, 6⟩⟩
#guard timely.inTime .old []
#guard timely.reviewDue .old [] == some ⟨2026, 5, 5⟩
#guard { timely with notice := ⟨2026, 1, 21⟩ }.reviewDue .old [] == none
#guard { timely with grounds := ⟨2026, 3, 7⟩ }.reviewDue .old [] == none
#guard { timely with grounds := ⟨2026, 2, 27⟩ }.reviewDue .old [] == some ⟨2026, 4, 28⟩
#guard !{ timely with notice := ⟨2026, 1, 4⟩ }.inTime .old []
#guard !{ timely with grounds := ⟨2026, 1, 19⟩ }.inTime .old []

-- Prospective clock. The 60th day is Sunday 4 March 2029.
private def prospective : ReExamination := ⟨⟨2029, 1, 3⟩, ⟨2029, 1, 15⟩, ⟨2029, 3, 5⟩⟩
#guard prospective.inTime .new []
#guard !{ prospective with notice := ⟨2029, 1, 16⟩ }.inTime .new []
#guard !{ prospective with grounds := ⟨2029, 3, 6⟩ }.inTime .new []
#guard { prospective with grounds := ⟨2029, 3, 6⟩ }.inTime .new [⟨2029, 3, 5⟩]

#guard observationWindowAllowed 22 false false
#guard observationWindowAllowed 22 true false
#guard !observationWindowAllowed 23 true true
#guard !observationWindowAllowed 21 false true
#guard observationWindowAllowed 5 true false
#guard !observationWindowAllowed 4 true false
#guard observationWindowAllowed 4 true true
#guard !observationWindowAllowed 0 true true

-- The final CHMP opinion alone cannot start the Commission's final 15 days.
#guard (Stage.transmission ⟨2026, 1, 5⟩).due .old [] == some ⟨2026, 1, 20⟩
#guard standardDecisionEstimate .old ⟨2026, 1, 5⟩ 0 == ⟨2026, 3, 13⟩
#guard Stage.beforeCommitteeOpinion.due .old [] == none
#guard Stage.referred.due .old [] == none
-- After referral, an opinion obtained on 10 April triggers 15 days ending on Saturday
-- 25 April, rolled to Monday or, with the supplied holiday, Tuesday.
#guard (Stage.decision ⟨2026, 4, 10⟩).due .old [] == some ⟨2026, 4, 27⟩
#guard (Stage.decision ⟨2026, 4, 10⟩).due .old [⟨2026, 4, 27⟩] == some ⟨2026, 4, 28⟩
-- New Art. 14(3). A reply on 3 January restarts the draft clock, not the final one.
#guard Stage.referred.due .new [] == none
#guard (Stage.draft ⟨2029, 1, 3⟩).due .new [] == some ⟨2029, 1, 15⟩
#guard (Stage.decision ⟨2029, 2, 1⟩).due .new [] == some ⟨2029, 2, 13⟩
end

/-! ## Product B: new active substance for hypertension, new regime

Application 1 February 2029, MA 15 March 2030. -/

def productB : Scope.Product := { substanceFirstAuthorised := none, indications := [.other] }
#guard Scope.access productB ⟨2026, 12, 10⟩ == .optional
#guard Scope.access productB ⟨2029, 2, 1⟩ == .mandatory   -- new Annex I point 3

def refB : Protection.Reference := { initialMA := ⟨2030, 3, 15⟩, submitted := ⟨2029, 2, 1⟩ }
#guard Protection.dataEnd refB == ⟨2038, 3, 15⟩
#guard Protection.marketEnd refB == ⟨2039, 3, 15⟩           -- 8 + 1
#guard Protection.marketEnd { refB with art84_1 := true } == ⟨2040, 3, 15⟩
def refBmax : Protection.Reference :=
  { refB with art84_1 := true, significantNewIndication := some ⟨2036, 1, 10⟩ }
#guard Protection.marketEnd refBmax == ⟨2041, 3, 15⟩                 -- 8 + 1 + 1 + 1
#guard Protection.marketEnd { refBmax with voucher := true } == ⟨2042, 3, 15⟩   -- 9 + 3
-- Art. 84(1) grounds: new active substance, comparator, filed first in the EU.
#guard ({ newActiveSubstance := true, comparator := true, filedFirstInEU := true } :
  Protection.Art84Grounds).met
-- A conditional MA for an unmet need not converted within four years: no extension.
#guard !({ unmetNeed := true, conditional := true } : Protection.Art84Grounds).met

-- Art. 222(2): a product authorised on 1 June 2027 (old regime) whose holder failed an
-- Art. 59 request: generics may enter after 8 years in that Member State.
def refC : Protection.Reference := { initialMA := ⟨2027, 6, 1⟩, submitted := ⟨2026, 9, 1⟩ }
#guard Protection.marketEndIn refC true == ⟨2035, 6, 1⟩
#guard Protection.marketEndIn refC false == ⟨2037, 6, 1⟩
#guard Protection.marketEndIn refA true == Protection.marketEnd refA

-- Product authorised on a 29 February: anniversaries fall on 28 February.
#guard Protection.dataEnd { refB with initialMA := ⟨2032, 2, 29⟩ } == ⟨2040, 2, 29⟩
#guard Protection.marketEnd { refB with initialMA := ⟨2032, 2, 29⟩ } == ⟨2041, 2, 28⟩

/-! ## Art. 10(1) of Directive 2001/83. Timing and other Member States -/

section
open Protection

-- An earlier date cannot extend the period. Under the existing filing convention,
-- the first date on which reliance is allowed is already outside the protected window.
private def premature : Reference := { refA with significantNewIndication := some ⟨2017, 2, 19⟩ }
#guard !indicationInTime premature
#guard !indicationWindow premature true
#guard marketMonths premature == 120
#guard marketMonths { refA with significantNewIndication := some ⟨2025, 2, 19⟩ } == 132
private def onAnniversary : Reference := { refA with significantNewIndication := some (dataEnd refA) }
#guard mayFileGeneric onAnniversary ⟨2025, 2, 20⟩
#guard !indicationInTime onAnniversary
#guard indicationWindow onAnniversary true
#guard marketMonths onAnniversary == 120
#guard !indicationWindow { refA with significantNewIndication := some ⟨2025, 2, 21⟩ } true

-- New Art. 83(1) and Art. 84(2). A voucher moves the end, not the beginning.
private def extraYear : Reference :=
  { refB with voucher := true, significantNewIndication := some ⟨2038, 3, 15⟩ }
#guard indicationInTime extraYear
#guard !indicationInTime { extraYear with voucher := false }
#guard !indicationInTime { extraYear with significantNewIndication := some ⟨2030, 3, 14⟩ }
#guard !indicationInTime { extraYear with significantNewIndication := some ⟨2039, 3, 15⟩ }

-- The other authority receives the request on 31 January. February 2026 ends
-- on Saturday, so the one-month limit ends on Monday or the next working day.
private def foreignFiling : CrossBorderFiling := ⟨false, true, some ⟨2026, 1, 31⟩⟩
#guard foreignFiling.identificationMet
#guard !{ foreignFiling with otherStateNamed := false }.identificationMet
#guard { foreignFiling with otherStateNamed := false, authorisedInFilingState := true }.identificationMet
#guard foreignFiling.confirmationDue [] == some ⟨2026, 3, 2⟩
#guard foreignFiling.confirmationDue [⟨2026, 3, 2⟩] == some ⟨2026, 3, 3⟩
#guard { foreignFiling with otherStateNamed := false }.confirmationDue [] == some ⟨2026, 3, 2⟩
#guard { foreignFiling with authorisedInFilingState := true }.confirmationDue [] == none
#guard { foreignFiling with requestReceived := none }.confirmationDue [] == none
#guard { foreignFiling with requestReceived := some ⟨2024, 1, 31⟩ }.confirmationDue [] ==
  some ⟨2024, 2, 29⟩
end

/-! ## Orphan products -/

-- Old regime: MA 1 September 2020.
def orphanOld : Orphan.OrphanMA := { firstOrphanMA := ⟨2020, 9, 1⟩, submitted := ⟨2019, 10, 1⟩ }
#guard Orphan.exclusivityEnd orphanOld == ⟨2030, 9, 1⟩
#guard Orphan.exclusivityEnd { orphanOld with pipCompleted := true } == ⟨2032, 9, 1⟩
#guard Orphan.exclusivityEnd { orphanOld with reduced := true } == ⟨2026, 9, 1⟩
-- No application for a similar product is accepted before the end (old Art. 8(1)).
#guard !Orphan.similarMayApply orphanOld {} ⟨2029, 9, 1⟩
#guard Orphan.similarMayApply orphanOld { clinicallySuperior := true } ⟨2025, 1, 1⟩

-- New regime: standard orphan, MA 10 January 2030, two new orphan indications in time, a third
-- one is not counted.
def orphanNew : Orphan.OrphanMA :=
  { firstOrphanMA := ⟨2030, 1, 10⟩, submitted := ⟨2029, 1, 10⟩,
    newOrphanIndications := [⟨2033, 5, 1⟩, ⟨2037, 6, 1⟩, ⟨2038, 1, 1⟩] }
#guard Orphan.exclusivityEnd { orphanNew with newOrphanIndications := [] } == ⟨2039, 1, 10⟩
#guard Orphan.exclusivityEnd orphanNew == ⟨2041, 1, 10⟩
-- An indication obtained less than two years before the end does not count.
#guard Orphan.exclusivityEnd { orphanNew with newOrphanIndications := [⟨2037, 3, 1⟩] } ==
  ⟨2039, 1, 10⟩
def orphanBreakthrough : Orphan.OrphanMA :=
  { orphanNew with category := .breakthrough, newOrphanIndications := [] }
#guard Orphan.exclusivityEnd orphanBreakthrough == ⟨2041, 1, 10⟩
#guard Orphan.exclusivityEnd { orphanNew with category := .wellEstablishedUse } == ⟨2034, 1, 10⟩
-- Art. 73(6): with less than two years left, a similar product may file (end 10 January 2039).
#guard Orphan.similarMayApply { orphanNew with newOrphanIndications := [] } {} ⟨2037, 3, 1⟩
#guard !Orphan.similarMayApply { orphanNew with newOrphanIndications := [] } {} ⟨2036, 12, 1⟩
-- ... but it may not take effect before the end.
#guard !Orphan.similarMayBeAuthorised { orphanNew with newOrphanIndications := [] } {}
  ⟨2038, 6, 1⟩

-- Generic of an orphan reference (old regime, MA 1 September 2020): market protection and
-- exclusivity both end on 1 September 2030; with a completed PIP, exclusivity governs.
def refOrphan : Protection.Reference :=
  { initialMA := ⟨2020, 9, 1⟩, submitted := ⟨2019, 10, 1⟩ }
#guard Orphan.genericEntry refOrphan orphanOld == ⟨2030, 9, 1⟩
#guard Orphan.genericEntry refOrphan { orphanOld with pipCompleted := true } == ⟨2032, 9, 1⟩
-- Precedence: a similar product with a full dossier is barred by exclusivity in 2028, though no
-- data protection issue arises for it.
#guard !Orphan.similarMayBeAuthorised orphanOld {} ⟨2028, 1, 1⟩
-- Old law: orphans get no SPC paediatric extension.
#guard { spcA with paediatric := true, orphanOld := true }.spcExpiry == some ⟨2032, 2, 20⟩

/-! ## Validity, renewal, sunset clause -/

-- Old law: MA of 2 May 2019, valid until 2 May 2024; renewal filed 15 July 2023 (in time:
-- 9 months before is 2 August 2023), unlimited.
def maOld : Authorisation.MA :=
  { granted := ⟨2019, 5, 2⟩, regime := .old, renewals := [(⟨2023, 7, 15⟩, .unlimited)] }
#guard maOld.expiry == (none, true)
#guard (Authorisation.MA.expiry { maOld with renewals := [] }) == (some ⟨2024, 5, 2⟩, true)
-- Renewal filed too late (1 October 2023).
#guard (Authorisation.MA.expiry { maOld with renewals := [(⟨2023, 10, 1⟩, .unlimited)] }).2 ==
    false
-- Additional five-year renewal on pharmacovigilance grounds, then unlimited.
#guard Authorisation.MA.expiry { maOld with renewals := [(⟨2023, 7, 15⟩, .fiveYears)] } ==
    (some ⟨2029, 5, 2⟩, true)
#guard Authorisation.MA.expiry { maOld with
  renewals := [(⟨2023, 7, 15⟩, .fiveYears), (⟨2028, 6, 1⟩, .unlimited)] } == (none, true)
-- Old MA expiring after 24 December 2028: no five-year renewal any more (Art. 221(7)).
def maTransition : Authorisation.MA :=
  { granted := ⟨2024, 3, 1⟩, regime := .old, renewals := [(⟨2028, 5, 1⟩, .fiveYears)] }
#guard maTransition.expiry.2 == false
-- New law, validity limited to five years on safety grounds.
def maNewLimited : Authorisation.MA :=
  { granted := ⟨2030, 3, 15⟩, regime := .new, limitedToFive := true }
#guard maNewLimited.expiry.1 == some ⟨2035, 3, 15⟩

-- Sunset clause: MA of 10 April 2021, never placed on the market.
#guard Authorisation.sunset .old ⟨2021, 4, 10⟩ { firstPlaced := none } == some ⟨2024, 4, 10⟩
-- Placed on 1 January 2022, withdrawn from 1 June 2023 and never back: lapses 1 June 2026.
#guard Authorisation.sunset .old ⟨2021, 4, 10⟩
  { firstPlaced := some ⟨2022, 1, 1⟩, absences := [(⟨2023, 6, 1⟩, none)] } ==
    some ⟨2026, 6, 1⟩
-- Back on the market after 2 years and 11 months: still valid.
#guard Authorisation.sunset .old ⟨2021, 4, 10⟩
  { firstPlaced := some ⟨2022, 1, 1⟩, absences := [(⟨2023, 6, 1⟩, some ⟨2026, 5, 1⟩)] } == none
-- Exemption on public health grounds.
#guard Authorisation.sunset .old ⟨2021, 4, 10⟩ { firstPlaced := none, exempted := true } == none
-- New law: no sunset clause.
#guard Authorisation.sunset .new ⟨2030, 4, 10⟩ { firstPlaced := none } == none

/-! ## Scope details -/

-- Substance first authorised in 2010, cancer indication: mandatory in both regimes (old point 3,
-- new point 4).
def productD : Scope.Product :=
  { substanceFirstAuthorised := some ⟨2010, 1, 1⟩, indications := [.cancer] }
#guard Scope.access productD ⟨2026, 12, 10⟩ == .mandatory
#guard Scope.access productD ⟨2030, 1, 1⟩ == .mandatory
-- Viral disease: listed only from 20 May 2008.
#guard Scope.access { productD with indications := [.viral] } ⟨2007, 1, 1⟩ == .optional
#guard Scope.access { productD with indications := [.viral] } ⟨2009, 1, 1⟩ == .mandatory
-- Old substance (1990), generic of a centrally authorised product: optional.
def genericOfCentral : Scope.Product :=
  { substanceFirstAuthorised := some ⟨1990, 1, 1⟩, refersToCentralReference := true }
#guard Scope.access genericOfCentral ⟨2026, 12, 10⟩ == .optional
-- New law: allergen with a new substance is not in point 3.
#guard Scope.access { substanceFirstAuthorised := none, allergen := true } ⟨2030, 1, 1⟩ ==
  .optional
-- New law: priority antimicrobial and paediatric use MA are mandatory.
def antimicrobial : Scope.Product :=
  { substanceFirstAuthorised := some ⟨1990, 1, 1⟩, priorityAntimicrobial := true }
#guard Scope.access antimicrobial ⟨2030, 1, 1⟩ == .mandatory
#guard Scope.access antimicrobial ⟨2026, 12, 10⟩ == .excluded

end EuLaw.Health.Tests
