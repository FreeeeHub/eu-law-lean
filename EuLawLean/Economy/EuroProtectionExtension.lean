import EuLawLean.Time.Calendar

/-!
# Extension of euro protection to non-euro Member States: Regulation (EC) No 1339/2001

Source: Council Regulation (EC) No 1339/2001 of 28 June 2001 extending the effects of
Regulation (EC) No 1338/2001 laying down measures necessary for the protection of the euro
against counterfeiting to those Member States which have not adopted the euro as their single
currency, OJ L 181, 4.7.2001, p. 11, ELI <http://data.europa.eu/eli/reg/2001/1339/oj>,
consolidated version 02001R1339-20090211 (as amended by Regulation 45/2009), retrieved from
CELLAR.

Checked figures and rules:
* Art. 1: the application of Arts. 1 to 11 of Regulation 1338/2001, as amended by Regulation
  44/2009, is extended to Member States that have not adopted the euro.
* Art. 2: entry into force on the day of publication (OJ, 4 July 2001); application from
  1 January 2002, except for notes and coins not yet issued but intended to be issued, to which
  it applies from publication; binding in its entirety and directly applicable in all Member
  States.

Assumptions:
* Whether a Member State has adopted the euro is a Boolean input.
* The article number of Regulation 1338/2001 is an input.
-/

namespace EuLaw.Economy.EuroProtectionExtension

open EuLaw.Time

/-! ## Extension (Art. 1) -/

/-- Art. 1: the extension applies to Member States that have not adopted the euro. -/
def extended (adoptedEuro : Bool) : Bool :=
  !adoptedEuro

/-- Art. 1: a Member State that has adopted the euro is not covered by the extension. -/
theorem euro_state_not_extended : extended true = false := rfl

/-- Art. 1: a non-euro Member State is covered. -/
theorem non_euro_state_extended : extended false = true := rfl

/-- Art. 1: the extended articles of Regulation 1338/2001 are Arts. 1 to 11. -/
def extendedArticle (n : Nat) : Bool :=
  decide (1 ≤ n ∧ n ≤ 11)

/-- Art. 1: Art. 1 of Regulation 1338/2001 is included. -/
theorem art1_included : extendedArticle 1 = true := by decide

/-- Art. 1: Art. 11 is included. -/
theorem art11_included : extendedArticle 11 = true := by decide

/-- Art. 1: Art. 12 is not extended. -/
theorem art12_not_included : extendedArticle 12 = false := by decide

/-- Art. 1: no article outside 1 to 11 is extended. -/
theorem extended_range (n : Nat) (h : extendedArticle n = true) : 1 ≤ n ∧ n ≤ 11 := by
  unfold extendedArticle at h
  exact of_decide_eq_true h

/-! ## Application in time (Art. 2) -/

/-- OJ publication on 4 July 2001. -/
def published : Date := ⟨2001, 7, 4⟩

/-- Art. 2: entry into force on the day of publication. -/
def entryIntoForce : Date := published

/-- Art. 2: entry into force on 4 July 2001. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2001, 7, 4⟩ := rfl

/-- Art. 2: general application from 1 January 2002. -/
def applicationDate : Date := ⟨2002, 1, 1⟩

/-- Art. 2: the Regulation applies on a day, or earlier to unissued notes and coins.
    `notYetIssued` marks notes and coins not yet issued but intended to be issued. -/
def applies (d : Date) (notYetIssued : Bool) : Bool :=
  decide (applicationDate ≤ d) || notYetIssued

/-- Art. 2: from 1 January 2002 it applies to everything. -/
theorem applies_from_2002 (n : Bool) : applies applicationDate n = true := by
  unfold applies
  have h : decide (applicationDate ≤ applicationDate) = true := by decide
  simp [h]

/-- Art. 2: before 2002 it applies only to unissued notes and coins. -/
theorem not_before_2002 (d : Date) (h : d < applicationDate) : applies d false = false := by
  have h' : ¬ applicationDate ≤ d := Nat.not_le.mpr h
  simp [applies, h']

/-- Art. 2: unissued notes and coins are covered from publication. -/
theorem unissued_from_publication : applies published true = true := by
  simp [applies]

end EuLaw.Economy.EuroProtectionExtension
