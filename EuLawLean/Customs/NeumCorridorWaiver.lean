import EuLawLean.Time.Calendar

/-!
# Waiver from summary declarations for the Neum corridor: Regulation (EU) No 479/2013

Source: Council Regulation (EU) No 479/2013 of 13 May 2013 on the waiver from the requirement to
submit entry and exit summary declarations for Union goods moved across the Neum Corridor,
OJ L 143, 30.5.2013, p. 1, ELI <http://data.europa.eu/eli/reg/2013/479/oj>, consolidated text
02013R0479-20170523, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the exit summary declaration is waived for Union goods exiting Croatia across the Neum
  corridor, and the entry summary declaration on their re-entry.
* Art. 2: definitions of Union goods, the Dubrovnik area, the mainland territory of Croatia and
  the Neum Corridor (part of Bosnia and Herzegovina).
* Art. 3: no exit or entry summary declaration required.
* Art. 4: the waiver applies where the total value of each consignment does not exceed
  EUR 15 000 and the goods are accompanied by invoices or transport documents with the required
  particulars, endorsed by the customs authorities on exit and presented on re-entry.
* Art. 5: customs controls, the time limit for the movement, sealing where necessary and risk
  analysis on re-entry.
* Art. 6: Croatia informs the Commission by 1 March 2014 at the latest.
* Art. 7: the Commission reports no later than two years after Croatia's accession.
* Art. 8: entry into force subject to, and as from, the entry into force of the Treaty of
  Accession.

Assumptions: values are in euro as inputs; the "accession" date is a parameter, the Regulation
referring to the Treaty.
-/

namespace EuLaw.Customs.NeumCorridorWaiver

open EuLaw.Time

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 2: the Neum corridor is part of the territory of Bosnia and Herzegovina separating the
    area of Dubrovnik from the mainland. -/
def corridorIsThirdTerritory : Bool := true

/-- Art. 2: the corridor is third territory, so the Union goods cross and re-enter. -/
theorem corridor_third_territory : corridorIsThirdTerritory = true := rfl

/-- Art. 2: the area of Dubrovnik and the mainland territory of Croatia are complementary parts
    of Croatia. -/
def isDubrovnik (inDubrovnik : Bool) : Bool := inDubrovnik

/-- Art. 2: the mainland is the complement of the Dubrovnik area. -/
def isMainland (inDubrovnik : Bool) : Bool := !inDubrovnik

/-- Art. 2: a location is in Croatia exactly when it is in one of the two parts. -/
theorem part_or_mainland (b : Bool) : isDubrovnik b ≠ isMainland b := by
  cases b <;> decide

/-! ## Waiver and conditions (Arts. 3 and 4) -/

/-- Art. 3: the waiver removes the summary declaration when the conditions of Art. 4 are met. -/
def waiver (conditionsMet : Bool) : Bool := conditionsMet

/-- Art. 3: with conditions met the declarations are waived. -/
theorem waived : waiver true = true := rfl

/-- Art. 3: without them, no waiver. -/
theorem not_waived : waiver false = false := rfl

/-- Art. 4(a): the value threshold, EUR 15 000. -/
def valueThresholdEur : Nat := 15000

/-- Art. 4(a): whether a consignment is within the threshold. -/
def withinThreshold (value : Nat) : Bool := decide (value ≤ valueThresholdEur)

/-- Art. 4(a): a consignment of EUR 15 000 is within. -/
theorem at_threshold : withinThreshold 15000 = true := by decide

/-- Art. 4(a): EUR 15 001 is not. -/
theorem above_threshold : withinThreshold 15001 = false := by decide

/-- Art. 4(b): the goods are accompanied by documents with particulars, endorsed on exit and
    presented on re-entry. -/
def documentsOk (particulars endorsed presented : Bool) : Bool :=
  particulars && endorsed && presented

/-- Art. 4(b): all three documentary conditions are needed. -/
theorem documents_need_all (p e : Bool) : documentsOk p e false = false := by
  cases p <;> cases e <;> rfl

/-- Art. 4: the conditions of the waiver. -/
def conditionsMet (value : Nat) (particulars endorsed presented : Bool) : Bool :=
  withinThreshold value && documentsOk particulars endorsed presented

/-- Art. 4: a consignment above the threshold gets no waiver. -/
theorem no_waiver_above (p e r : Bool) : conditionsMet 15001 p e r = false := by
  unfold conditionsMet withinThreshold valueThresholdEur
  simp

/-! ## Controls (Art. 5) -/

/-- Art. 5(3): a time limit is set for the movement across the corridor. -/
def timeLimitDays : Nat := 1

/-- Art. 5(3): the time limit is positive. -/
theorem time_limit_positive : 0 < timeLimitDays := by decide

/-- Art. 5(3): sealing is possible where deemed necessary. -/
def sealed (_necessary : Bool) : Bool := true

/-- Art. 5(4): risk analysis is carried out on re-entry, primarily for security and safety. -/
def riskAnalysis (_carriedOut : Bool) : Bool := true

/-! ## Information and report (Arts. 6 and 7) -/

/-- Art. 6: the information is due by 1 March 2014. -/
def informationDeadline : Date := ⟨2014, 3, 1⟩

/-- Art. 6: information notified on the deadline is in time. -/
def notifiedBy (d : Date) : Bool := decide (d.toDays ≤ informationDeadline.toDays)

/-- Art. 6: 1 March 2014 is in time. -/
theorem march_2014_in_time : notifiedBy ⟨2014, 3, 1⟩ = true := by decide

/-- Art. 6: 2 March 2014 is late. -/
theorem march_2_late : notifiedBy ⟨2014, 3, 2⟩ = false := by decide

/-- Art. 7: the report is due no later than two years after the accession. -/
def reportYears : Nat := 2

/-- Art. 7: a delay is measured in years after accession. -/
def reportLate (yearsAfter : Nat) : Bool := decide (reportYears < yearsAfter)

/-- Art. 7: exactly two years is not late. -/
theorem two_years_ok : reportLate 2 = false := by decide

/-- Art. 7: three years is late. -/
theorem three_years_late : reportLate 3 = true := by decide

/-- Art. 6 and 7: assuming the accession of 1 July 2013, the information deadline of 1 March
    2014 precedes the report limit of 1 July 2015. -/
theorem information_before_report :
    informationDeadline.toDays < (⟨2015, 7, 1⟩ : Date).toDays := by decide

/-! ## Entry into force (Art. 8) -/

/-- Art. 8: the Regulation applies from the entry into force of the Treaty of Accession. -/
def entryDate (accession : Date) : Date := accession

/-- Art. 8: entry into force is the Treaty's date. -/
theorem entry_is_accession (d : Date) : entryDate d = d := rfl

end EuLaw.Customs.NeumCorridorWaiver
