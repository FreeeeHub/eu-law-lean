import EuLawLean.Social.ApplicableLegislationProcedure

/-!
# Tests: procedures for the applicable legislation of Regulation (EC) No 987/2009 (Arts. 15 to 21)

Concrete cases checked at build time. Weekdays: 8 January 2029 and 12 March 2029 are Mondays,
12 May 2029 is a Saturday. No public holidays unless stated.
-/

namespace EuLaw.Social.ApplicableLegislationProcedureTests

open EuLaw.Time EuLaw.Social.SocialSecurity EuLaw.Social.ImplementingGeneralProvisions
open EuLaw.Social.ApplicableLegislationProcedure

/-! ## Art. 15: information and attestation -/

def servicesTrip : Trip := { limitedInTime := true, businessInterest := true, purpose := .services }
def conference : Trip := { servicesTrip with purpose := .eventOrConference }

-- A technician posted from Portugal to France for ten days of installation work.
def installation : CrossBorderActivity :=
  { basis := .posting, start := ⟨2029, 3, 5⟩, trip := servicesTrip, daysOfWork := 10 }

-- From 2 November 2028: inform before the start and request the attestation.
#guard informationTiming installation == .beforeStart
#guard mustRequestAttestation installation == true
-- The same posting in 2027: old Art. 15(1), whenever possible in advance, no request needed.
#guard informationTiming { installation with start := ⟨2027, 3, 1⟩ } == .wheneverPossible
#guard mustRequestAttestation { installation with start := ⟨2027, 3, 1⟩ } == false
-- Two consecutive days of maintenance work: exempt (Art. 15(1b), second subparagraph).
#guard informationTiming { installation with daysOfWork := 2 } == .notRequired
-- Two days that are not consecutive: not exempt under the reading adopted.
#guard informationTiming { installation with daysOfWork := 2, consecutive := false }
  == .beforeStart
-- The same two days on a building site (Annex 6): not exempt.
#guard informationTiming { installation with daysOfWork := 2, construction := true }
  == .beforeStart
-- A conference of four days: a business trip, exempt, even in construction.
def siteConference : CrossBorderActivity :=
  { installation with trip := conference, daysOfWork := 4, construction := true }
#guard informationTiming siteConference == .notRequired
-- The same conference in 2027: still to be notified (old Art. 15(1)).
#guard informationTiming { installation with trip := conference, start := ⟨2027, 5, 10⟩ }
  == .wheneverPossible
-- A civil servant sent on a mission of ten days: whenever possible before the start.
#guard informationTiming { installation with basis := .civilServant } == .wheneverPossible
-- A seafarer on a vessel flying another flag: whenever possible in advance, no exemption.
#guard informationTiming { installation with basis := .vessel, daysOfWork := 1 }
  == .wheneverPossible

-- Art. 15(1a): no immediate attestation, an automatic acknowledgement.
#guard response .reformed false == .acknowledgement
#guard response .reformed true == .attestation
#guard response .current false == .attestation
-- Art. 15(1c): the labour inspectorate asks for evidence on site.
#guard evidenceSuffices installation .acknowledgement == true
#guard evidenceSuffices installation .exemption == false
#guard evidenceSuffices { installation with daysOfWork := 3 } .exemption == true
#guard evidenceSuffices installation .nothing == false

/-! ## Art. 16: activity in two or more Member States -/

-- A person living in Belgium works in Belgium (15 %) and Luxembourg; the Belgian institution
-- determines Luxembourg legislation and informs Luxembourg on Monday 12 March 2029. Two months
-- end on Saturday 12 May, so on Monday 14 May 2029 (Reg 1182/71 Art. 3(4)).
def multi : MultiStateCase :=
  { residence := .BE, activityStates := [.BE, .LU], employerStates := [.LU], determined := .LU,
    informedOn := ⟨2029, 3, 12⟩, firstRequested := .LU }
#guard acceptanceEnd multi == (⟨2029, 5, 14⟩ : Date).toDays
#guard status multi (⟨2029, 4, 1⟩ : Date).toDays == .provisional .LU
#guard status multi (⟨2029, 5, 14⟩ : Date).toDays == .provisional .LU
#guard status multi (⟨2029, 5, 15⟩ : Date).toDays == .definitive .LU
-- Luxembourg objects on 14 May: in time; from then on the matter is disputed.
#guard status { multi with objectionOn := some ⟨2029, 5, 14⟩ } (⟨2029, 5, 10⟩ : Date).toDays
  == .provisional .LU
#guard status { multi with objectionOn := some ⟨2029, 5, 14⟩ } (⟨2029, 6, 1⟩ : Date).toDays
  == .disputed .LU
-- Under the other reading (Art. 6(1)(b)) Belgium would apply meanwhile.
#guard disputeLegislationArt6 multi == .BE
-- An objection on 15 May is late: the determination is definitive.
#guard status { multi with objectionOn := some ⟨2029, 5, 15⟩ } (⟨2029, 6, 1⟩ : Date).toDays
  == .definitive .LU
-- Common agreement on Belgian legislation under para. 4.
#guard status { multi with agreement := some .BE } (⟨2029, 4, 1⟩ : Date).toDays
  == .definitive .BE
-- New text: Belgian legislation determined, definitive at once.
#guard status { multi with determined := .BE } (⟨2029, 3, 13⟩ : Date).toDays == .definitive .BE
-- Old text (2027): the same determination is provisional for two months.
#guard status { multi with determined := .BE, informedOn := ⟨2027, 3, 1⟩ }
  (⟨2027, 3, 2⟩ : Date).toDays == .provisional .BE
-- Who is informed: the employer's State too from 2 November 2028.
#guard informedStates .reformed { multi with employerStates := [.DE] } == [.BE, .LU, .DE]
#guard informedStates .current { multi with employerStates := [.DE] } == [.BE, .LU]
#guard employerInformed .current == false && employerMayInform .reformed == true
-- Art. 16(6): the person never informed; the institution learnt of it on 3 April 2029.
#guard procedureStart none ⟨2029, 4, 3⟩ == ⟨2029, 4, 3⟩

/-! ## Arts. 17 and 18 -/

-- A Belgian national employed by the Commission in Luxembourg, last insured in France, opting
-- for French legislation on the day the contract is signed.
def agent : ContractStaff :=
  { employedIn := .LU, lastSubject := some .FR, nationalities := [.BE],
    contractConcluded := ⟨2027, 9, 1⟩, option := some (.FR, ⟨2027, 9, 1⟩) }
#guard validOption agent == true
-- Opting for Belgium (nationality): also open.
#guard validOption { agent with option := some (.BE, ⟨2027, 9, 1⟩) } == true
-- Opting for Germany: not one of the legislations of Art. 15 of the basic Regulation.
#guard validOption { agent with option := some (.DE, ⟨2027, 9, 1⟩) } == false
-- Opting a month later: too late.
#guard validOption { agent with option := some (.FR, ⟨2027, 10, 1⟩) } == false

-- Art. 18: a request for Dutch legislation goes to the Dutch authority.
def exception : ExceptionRequest :=
  { requested := .NL, addressedTo := .NL, submittedOn := ⟨2027, 2, 1⟩,
    activityStart := ⟨2027, 4, 1⟩ }
#guard properlyAddressed exception == true && inAdvance exception == true
#guard properlyAddressed { exception with addressedTo := .DE } == false

/-! ## Art. 19: attestation -/

def a1 : Attestation :=
  { state := .PL, issuedOn := ⟨2026, 12, 1⟩, validUntil := some ⟨2027, 11, 30⟩,
    standardised := true, assessed := true }
#guard attestationCompliant a1 == true
-- Issued without a proper assessment of the facts after 1 November 2026: not compliant.
#guard attestationCompliant { a1 with assessed := false } == false
-- The same in October 2026: no such requirement yet.
#guard attestationCompliant { a1 with assessed := false, issuedOn := ⟨2026, 10, 15⟩ } == true

/-! ## Art. 19a: doubts about an A1 -/

-- The Austrian institution asks the Slovenian issuing institution on Monday 8 January 2029.
def doubt : DoubtRequest := { receivedOn := ⟨2029, 1, 8⟩ }
#guard art19aApplies doubt == true
#guard art19aApplies { doubt with receivedOn := ⟨2027, 1, 8⟩ } == false
-- 30 working days: Monday 19 February 2029; urgent, ten working days: Monday 22 January.
#guard correctionEnd doubt == (⟨2029, 2, 19⟩ : Date).toDays
#guard evidenceEnd doubt == (⟨2029, 2, 19⟩ : Date).toDays
#guard evidenceEnd { doubt with urgent := true } == (⟨2029, 1, 22⟩ : Date).toDays
-- A Slovenian public holiday on 8 February moves the end to Tuesday 20 February.
#guard correctionEnd { doubt with holidays := [⟨2029, 2, 8⟩] } == (⟨2029, 2, 20⟩ : Date).toDays
-- Fraud beyond doubt: without delay, no number of days.
#guard issuerDeadline doubt .fraud == none
#guard issuerDeadline doubt .error == some (⟨2029, 2, 19⟩ : Date).toDays
#guard withdrawalRetroactive .reformed == some true && withdrawalRetroactive .current == none
-- A further request on 1 March 2029 starts the time limits again.
#guard correctionEnd (further doubt ⟨2029, 3, 1⟩) > correctionEnd doubt

/-! ## Art. 20: cooperation -/

-- Legislation changing from Germany to Austria: Germany is informed.
#guard informPrevious (some .DE) .AT == some .DE
#guard informPrevious (some .AT) .AT == none
-- Art. 20(3): 35 working days from Monday 8 January 2029: Monday 26 February.
#guard replyEnd [] ⟨2029, 1, 8⟩ == some (⟨2029, 2, 26⟩ : Date).toDays
#guard replyEnd [] ⟨2027, 1, 8⟩ == none
-- Art. 20(4): no reply by 26 February; the host institution may proceed from 27 February.
def query : AttestationQuery := { receivedOn := ⟨2029, 1, 8⟩, attestationRequired := true }
#guard mayProceedWithoutAttestation query (⟨2029, 2, 26⟩ : Date).toDays == false
#guard mayProceedWithoutAttestation query (⟨2029, 2, 27⟩ : Date).toDays == true
-- A reply on 20 February keeps it from doing so.
#guard mayProceedWithoutAttestation { query with repliedOn := some ⟨2029, 2, 20⟩ }
  (⟨2029, 3, 1⟩ : Date).toDays == false
-- A two-day job exempt under Art. 15: no attestation required, Art. 20(4) does not apply.
#guard mayProceedWithoutAttestation { query with attestationRequired := false }
  (⟨2029, 3, 1⟩ : Date).toDays == false

/-! ## Art. 21: obligations of the employer -/

-- A Czech software company without any establishment in Germany employs a teleworker who is
-- subject to German legislation; they agree that the employee pays the contributions.
def czechCompany : Employer := { seat := .CZ, placeOfBusinessInCompetent := false }
#guard payer czechCompany true == .employeeOnBehalf
#guard payer czechCompany false == .employer
-- With a branch in Germany, the employer pays itself.
#guard payer { czechCompany with placeOfBusinessInCompetent := true } true == .employer

end EuLaw.Social.ApplicableLegislationProcedureTests
