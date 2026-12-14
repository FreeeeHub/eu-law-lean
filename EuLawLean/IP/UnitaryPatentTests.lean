import EuLawLean.IP.UnitaryPatent

/-!
# Tests: unitary patent, Regulations (EU) No 1257/2012 and No 1260/2012

Realistic scenarios checked with `#guard` and `decide`.
-/

namespace EuLaw.IP.UnitaryPatent.Tests

open EuLaw.Time EuLaw.IP.UnitaryPatent MemberState

/-! ## Territory -/

-- 25 participating States, 18 with the UPCA in force.
#guard (allStates.filter participating).length == 25
#guard (scope ⟨2023, 6, 1⟩).length == 17
-- Romania: unitary effect registered on 31 August 2024 does not cover it, on 1 September does;
-- the first patent stays without Romania for its whole life (frozen at registration).
#guard !(scope ⟨2024, 8, 31⟩).contains .RO
#guard (scope ⟨2024, 9, 1⟩).contains .RO
#guard (scope ⟨2026, 12, 10⟩).length == 18
-- Neither Ireland, Poland, Spain nor Croatia on 10 December 2026.
#guard [IE, PL, ES, HR, CY, CZ, GR, HU, SK].all fun s => !inScope ⟨2026, 12, 10⟩ s
-- National validation remains possible in Spain, not in France.
#guard nationalValidationPossible ⟨2026, 12, 10⟩ ES && !nationalValidationPossible ⟨2026, 12, 10⟩ FR

-- Art. 18(6): a patent granted on 31 May 2023 cannot become unitary.
#guard !grantEligible ⟨2023, 5, 31⟩ && grantEligible ⟨2023, 6, 1⟩

/-! ## Request for unitary effect -/

-- Mention of grant on Wednesday 13 March 2024: one month ends on Saturday 13 April, extended to
-- Monday 15 April 2024 (Rule 134(1) EPC).
#guard requestDeadline [] ⟨2024, 3, 13⟩ == (⟨2024, 4, 15⟩ : Date).toDays
-- Grant on 31 January 2024: the period ends on Thursday 29 February 2024.
#guard requestDeadline [] ⟨2024, 1, 31⟩ == (⟨2024, 2, 29⟩ : Date).toDays
-- Re-establishment of the request period (Rule 22(2)): two months after 13 April 2024.
#guard reestablishmentDeadline ⟨2024, 3, 13⟩ == ⟨2024, 6, 13⟩

/-- A German-language patent with an English translation, requested in time. -/
def reqDe : Request :=
  { grantPublished := ⟨2024, 3, 13⟩, filedOn := ⟨2024, 4, 15⟩, sameClaims := true,
    proceedingsLanguage := .de, translation := some .en }

#guard decide' [] none reqDe == .registered
-- A German translation of a German patent is not enough: invitation to correct (Rule 7(3)).
#guard decide' [] none { reqDe with translation := some .de } == .invitationToCorrect
-- An English-language patent may be translated into any other official language, e.g. Maltese.
#guard decide' [] none { reqDe with proceedingsLanguage := .en, translation := some .mt } == .registered
#guard decide' [] none { reqDe with proceedingsLanguage := .en, translation := some .en } == .invitationToCorrect
-- One day late: rejected.
#guard decide' [] none { reqDe with filedOn := ⟨2024, 4, 16⟩ } == .rejected
-- Different claims for Italy: rejected (Art. 3(1)).
#guard decide' [] none { reqDe with sameClaims := false } == .rejected
-- Sanctioned proprietor (Rule 5(2)(b)): rejected.
#guard decide' [] none { reqDe with proprietorSanctioned := true } == .rejected
-- After the transitional period lapses (1 June 2035), no translation is needed.
#guard decide' [] none
  { reqDe with grantPublished := ⟨2035, 5, 20⟩, filedOn := ⟨2035, 6, 1⟩, translation := none }
  == .registered
#guard decide' [] none
  { reqDe with grantPublished := ⟨2035, 5, 20⟩, filedOn := ⟨2035, 5, 31⟩, translation := none }
  == .invitationToCorrect
-- If the Council terminated the period from 1 June 2031 on a Commission proposal:
#guard decide' [] (some ⟨2031, 6, 1⟩)
  { reqDe with grantPublished := ⟨2031, 6, 1⟩, filedOn := ⟨2031, 6, 10⟩, translation := none }
  == .registered

/-! ## Translation arrangements -/

#guard evaluationDate 0 == ⟨2029, 6, 1⟩
#guard evaluationDate 1 == ⟨2031, 6, 1⟩
-- Three evaluations can take place before the period lapses.
#guard ((List.range 4).filter fun k =>
  decide ((evaluationDate k).toDays ≤ transitionalLastDay.toDays)).length == 3
-- Art. 16(1) of 1257/2012: first report due 1 June 2026, then 1 June 2031.
#guard reportDate 0 == ⟨2026, 6, 1⟩ && reportDate 1 == ⟨2031, 6, 1⟩
-- Art. 4(1): infringement in Germany by an Italian company: German or Italian, not French.
#guard infringerMayChoose DE IT .de && infringerMayChoose DE IT .it && !infringerMayChoose DE IT .fr
-- Belgium has three official languages.
#guard infringerMayChoose BE PL .nl && infringerMayChoose BE PL .fr && infringerMayChoose BE PL .pl
#guard goodFaithBeforeTranslation true false && !goodFaithBeforeTranslation false false

/-! ## Compensation scheme -/

def smeFI : Party := { category := .sme, residenceInUnion := true }
def bigCo : Party := { category := .other, residenceInUnion := true }
def usUni : Party := { category := .university, residenceInUnion := false }

#guard compensationGranted
  { filingLanguage := .fi, proprietors := [smeFI], initialApplicants := none, withRequest := true }
-- Filed in English: no compensation.
#guard !compensationGranted
  { filingLanguage := .en, proprietors := [smeFI], initialApplicants := none, withRequest := true }
-- Co-owned with a large enterprise: none (Rule 8(3)).
#guard !compensationGranted
  { filingLanguage := .fi, proprietors := [smeFI, bigCo], initialApplicants := none,
    withRequest := true }
-- Transferred from a US university before the request: none (Rule 8(4)).
#guard !compensationGranted
  { filingLanguage := .es, proprietors := [smeFI], initialApplicants := some [usUni],
    withRequest := true }
-- Spanish-language filing by a Spanish SME: Spain is not participating, but the scheme is open to
-- residents of any Member State.
#guard compensationGranted
  { filingLanguage := .es, proprietors := [smeFI], initialApplicants := some [smeFI],
    withRequest := true }
#guard compensationCents == 50000 && falseDeclarationRepaymentCents == 75000

/-! ## Object of property (Art. 7) -/

def eff2026 : MemberState → Bool := inScope ⟨2026, 12, 10⟩
def usCo : Applicant := { residence := none, placesOfBusiness := [] }
def itCo : Applicant := { residence := some IT, placesOfBusiness := [] }
def esCoWithFrBranch : Applicant := { residence := some ES, placesOfBusiness := [FR] }
def nlCo : Applicant := { residence := some NL, placesOfBusiness := [] }
def plCo : Applicant := { residence := some PL, placesOfBusiness := [] }

-- US first applicant, Italian second: Italian law (Art. 7(2)).
#guard propertyLaw eff2026 [usCo, itCo] == IT
-- A residence of a later joint applicant beats a place of business of the first.
#guard propertyLaw eff2026 [esCoWithFrBranch, nlCo] == NL
-- Spanish residence (no unitary effect in Spain), French branch: French law (Art. 7(1)(b)).
#guard propertyLaw eff2026 [esCoWithFrBranch] == FR
-- Polish company: Poland is not covered, so German law (Art. 7(3)).
#guard propertyLaw eff2026 [plCo] == DE
#guard propertyLaw eff2026 [usCo] == DE

/-! ## Renewal fees -/

#guard renewalFee 1 == 0 && renewalFee 2 == 35 && renewalFee 10 == 1175 && renewalFee 20 == 4855
#guard renewalFee 21 == 0
#guard feeCents 5 false == 31500 && surchargeCents 5 false == 15750
-- Licence of right: 15 % off; the 50 % additional fee is rounded down to the cent.
#guard feeCents 5 true == 26775 && surchargeCents 5 true == 13387
#guard withdrawalRepaymentCents [5, 6] == (31500 - 26775) + (47500 - 40375)

-- Filed 15 May 2020, mention of grant 13 March 2024: the fourth-year fee (year from
-- 15 May 2023) is an EPC fee; unitary fees run from the fifth year.
#guard unitaryFeeYears ⟨2020, 5, 15⟩ ⟨2024, 3, 13⟩ == (List.range 16).map (· + 5)
#guard lifetimeFeesCents ⟨2020, 5, 15⟩ ⟨2024, 3, 13⟩ false == (35555 - 35 - 105 - 145) * 100
#guard dueDate ⟨2020, 5, 15⟩ 5 == ⟨2024, 5, 31⟩
-- Registration notified 20 April 2024: the fee due 31 May 2024 falls within three months, so it
-- can be paid until 20 July 2024 without surcharge (Rule 13(4)); with surcharge until
-- 30 November 2024.
#guard window ⟨2020, 5, 15⟩ ⟨2024, 3, 13⟩ ⟨2024, 4, 20⟩ 5 ==
  { due := ⟨2024, 5, 31⟩, noSurchargeUntil := ⟨2024, 7, 20⟩, surchargeUntil := ⟨2024, 11, 30⟩ }
-- Filed 20 March 2020: the fifth-year fee would fall due on 31 March 2024, between grant
-- (13 March) and notification (10 April): due on 10 April 2024, payable until 10 July
-- without surcharge (Rule 13(5)).
#guard window ⟨2020, 3, 20⟩ ⟨2024, 3, 13⟩ ⟨2024, 4, 10⟩ 5 ==
  { due := ⟨2024, 4, 10⟩, noSurchargeUntil := ⟨2024, 7, 10⟩, surchargeUntil := ⟨2024, 10, 10⟩ }
-- Ordinary case: sixth-year fee due 31 March 2025, grace until 30 September 2025.
#guard window ⟨2020, 3, 20⟩ ⟨2024, 3, 13⟩ ⟨2024, 4, 10⟩ 6 ==
  { due := ⟨2025, 3, 31⟩, noSurchargeUntil := ⟨2025, 3, 31⟩, surchargeUntil := ⟨2025, 9, 30⟩ }
-- 30 April due date: grace until 31 October.
#guard graceEnd ⟨2025, 4, 30⟩ == ⟨2025, 10, 31⟩

def w6 : FeeWindow := window ⟨2020, 3, 20⟩ ⟨2024, 3, 13⟩ ⟨2024, 4, 10⟩ 6
#guard classify w6 (some ⟨2025, 3, 31⟩) == .inTime
#guard classify w6 (some ⟨2025, 7, 1⟩) == .withSurcharge
#guard classify w6 (some ⟨2025, 10, 1⟩) == .lapsed
-- Lapse is deemed to have occurred on the due date (Rule 14(2)).
#guard lapseOn w6 (some ⟨2025, 10, 1⟩) == some ⟨2025, 3, 31⟩
#guard lapseOn w6 (some ⟨2025, 7, 1⟩) == none
-- Paid on 1 December 2024: more than three months early (Rule 13(2)).
#guard !notTooEarly ⟨2024, 12, 1⟩ ⟨2025, 3, 31⟩ && notTooEarly ⟨2025, 1, 1⟩ ⟨2025, 3, 31⟩
#guard termEnd ⟨2020, 3, 20⟩ == ⟨2040, 3, 20⟩

-- Art. 13: on EUR 35 555 the EPO keeps EUR 17 777.50.
#guard epoShare 3555500 == 1777750 && statesShare 3555500 == 1777750

-- Regulation 1260/2012, Arts. 1, 2, 4 and 7.
#guard reg1260Binding FR && !reg1260Binding ES
#guard mustTranslate (.byAllegedInfringer IT PL .pl) && !mustTranslate (.byAllegedInfringer IT PL .fi)
#guard mustTranslate (.byCourt .de .de) && !mustTranslate (.byCourt .de .en)
#guard reg1260InForce == ⟨2013, 1, 20⟩
#guard proceedingsLanguages.length == 3

end EuLaw.IP.UnitaryPatent.Tests
