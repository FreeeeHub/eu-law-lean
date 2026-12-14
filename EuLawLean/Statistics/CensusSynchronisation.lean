import EuLawLean.Time.Calendar

/-!
# Synchronisation of the 1991 population censuses: Directive 87/287/EEC

Source: Council Directive 87/287/EEC of 26 May 1987 on the synchronization of general population
censuses in 1991, OJ L 143, 3.6.1987, p. 33, ELI <http://data.europa.eu/eli/dir/1987/287/oj>,
original text 31987L0287 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Member States other than France and Italy conduct a general population census between
  1 March and 31 May 1991; France between 15 February and 31 May 1990; Italy between 1 March
  and 31 October 1991.
* Art. 2: the Commission, with the Member States, draws up a programme of statistical tables on
  demographic, economic and social characteristics of individuals, households and families, at
  national and regional level, forwarded to it once completed.
* Art. 3: Member States unable to carry out an exhaustive census supply comparable data for
  1991 by alternative methods (registers, sample surveys).
* Art. 4: addressed to the Member States.

Assumptions: the content of the tables is not modelled; only the census windows and the
alternative-method condition are.
-/

namespace EuLaw.Statistics.CensusSynchronisation

open EuLaw.Time

/-! ## Census windows (Art. 1) -/

/-- A census window, from a first to a last admissible date. -/
structure CensusWindow where
  /-- The first admissible date. -/
  start : Date
  /-- The last admissible date. -/
  stop : Date
  deriving DecidableEq, Repr

/-- Art. 1: the window of the Member States other than France and Italy. -/
def generalWindow : CensusWindow := ⟨⟨1991, 3, 1⟩, ⟨1991, 5, 31⟩⟩

/-- Art. 1: the French window. -/
def frenchWindow : CensusWindow := ⟨⟨1990, 2, 15⟩, ⟨1990, 5, 31⟩⟩

/-- Art. 1: the Italian window. -/
def italianWindow : CensusWindow := ⟨⟨1991, 3, 1⟩, ⟨1991, 10, 31⟩⟩

/-- A window is valid when it starts no later than it ends. -/
def windowValid (w : CensusWindow) : Bool := decide (w.start.toDays ≤ w.stop.toDays)

/-- The general window is valid. -/
theorem general_valid : windowValid generalWindow = true := by decide

/-- The French window is valid. -/
theorem french_valid : windowValid frenchWindow = true := by decide

/-- The Italian window is valid. -/
theorem italian_valid : windowValid italianWindow = true := by decide

/-- Art. 1: the French census is a year earlier than the general one. -/
theorem france_earlier : frenchWindow.start.toDays < generalWindow.start.toDays := by decide

/-- Art. 1: the Italian window is longer than the general one. -/
theorem italy_longer :
    italianWindow.stop.toDays - italianWindow.start.toDays >
      generalWindow.stop.toDays - generalWindow.start.toDays := by decide

/-- Art. 1: the general window lasts 91 days (March 30 + April 30 + May 31, from 1 March to
    31 May inclusive). -/
theorem general_length : generalWindow.stop.toDays - generalWindow.start.toDays = 91 := by decide

/-- Art. 1: a date within a window is admissible. -/
def within (w : CensusWindow) (d : Date) : Bool :=
  decide (w.start.toDays ≤ d.toDays) && decide (d.toDays ≤ w.stop.toDays)

/-- Art. 1: 1 March 1991 is within the general window. -/
theorem march_within : within generalWindow ⟨1991, 3, 1⟩ = true := by decide

/-- Art. 1: 1 June 1991 is not. -/
theorem june_outside : within generalWindow ⟨1991, 6, 1⟩ = false := by decide

/-- Art. 1: 15 February 1990 is within the French window. -/
theorem february_1990_within : within frenchWindow ⟨1990, 2, 15⟩ = true := by decide

/-! ## Tables and alternative methods (Arts. 2 and 3) -/

/-- Art. 2: the units on which the tables bear. -/
def tableUnits : List String := ["individuals", "households", "families"]

/-- Art. 2: three kinds of unit are covered. -/
theorem table_units_count : tableUnits.length = 3 := rfl

/-- Art. 2: the tables are drawn up at national and regional level. -/
def levels : List String := ["national", "regional"]

/-- Art. 2: two levels. -/
theorem levels_count : levels.length = 2 := rfl

/-- Art. 3: the methods of data supply. -/
inductive Method where
  /-- Exhaustive census. -/
  | exhaustive
  /-- Use of registers. -/
  | registers
  /-- Sample surveys. -/
  | sampleSurvey
  deriving DecidableEq, Repr

/-- Art. 3: alternative methods are used only where an exhaustive census is not possible. -/
def alternativeAllowed (exhaustivePossible : Bool) : Bool := !exhaustivePossible

/-- Art. 3: with an exhaustive census possible, no alternative is needed. -/
theorem no_alternative_if_possible : alternativeAllowed true = false := rfl

/-- Art. 3: without it, alternatives are allowed. -/
theorem alternative_if_impossible : alternativeAllowed false = true := rfl

/-- Art. 3: the data supplied must be comparable to those of Art. 2. -/
def comparable (comparableWithCensus : Bool) : Bool := comparableWithCensus

/-- Art. 3: the registers method is one of the alternatives. -/
theorem registers_alternative : Method.registers ≠ Method.exhaustive := by decide

/-! ## Addressees (Art. 4) -/

/-- Art. 4: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 4: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-- Art. 4: a third country is not. -/
theorem third_country_not_addressed : addressed "Third countries" = false := rfl

end EuLaw.Statistics.CensusSynchronisation
