import EuLawLean.Time.Calendar

/-!
# Country nomenclature for trade statistics: Commission Regulation (EC) No 750/2005

Source: Commission Regulation (EC) No 750/2005 of 18 May 2005 on the nomenclature of countries
and territories for the external trade statistics of the Community and statistics of trade
between Member States, OJ L 126, 19.5.2005, p. 12, ELI
<http://data.europa.eu/eli/reg/2005/750/oj>, original text 32005R0750 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the version of the nomenclature valid from 1 June 2005 is the Annex, with alphabetical
  and numerical codes for each country or territory.
* Art. 2: entry into force on 1 June 2005; Member States may still use the three-digit numeric
  codes until the provisions revising Annexes 37 and 38 of Regulation 2454/93 come into force.

Assumptions:
- The Annex is a large table: `sample` gives a few entries, not the whole list.
- Codes are compared as strings.

Not modelled: the full Annex and the descriptive notes of the country entries.
-/

namespace EuLaw.Statistics.CountryNomenclature

open EuLaw.Time

/-- Art. 1: an entry of the nomenclature. -/
structure Country where
  /-- The alphabetical ISO alpha-2 code. -/
  alpha2 : String
  /-- The three-digit numerical code. -/
  numeric : String
  /-- The name. -/
  name : String
  deriving DecidableEq, Repr

/-- Annex: a sample of entries (Andorra, United Arab Emirates, Afghanistan, Switzerland,
    Germany, Denmark). -/
def sample : List Country :=
  [⟨"AD", "043", "Andorra"⟩,
   ⟨"AE", "647", "United Arab Emirates"⟩,
   ⟨"AF", "660", "Afghanistan"⟩,
   ⟨"CH", "039", "Switzerland"⟩,
   ⟨"DE", "004", "Germany"⟩,
   ⟨"DK", "008", "Denmark"⟩]

/-- Art. 1: six sample entries. -/
theorem sample_length : sample.length = 6 := rfl

/-- Art. 1: no alphabetical code appears twice. -/
def noDuplicateAlpha (l : List Country) : Bool :=
  l.all fun c => (l.filter (fun x => x.alpha2 == c.alpha2)).length == 1

/-- Art. 1: the sample has unique alphabetical codes. -/
theorem sample_unique_alpha : noDuplicateAlpha sample = true := by decide

/-- Art. 1: no numerical code appears twice in the sample. -/
def noDuplicateNumeric (l : List Country) : Bool :=
  l.all fun c => (l.filter (fun x => x.numeric == c.numeric)).length == 1

/-- Art. 1: the sample has unique numerical codes. -/
theorem sample_unique_numeric : noDuplicateNumeric sample = true := by decide

/-- Art. 1: lookup by alphabetical code. -/
def lookup (code : String) (l : List Country) : Option Country :=
  l.find? (fun c => c.alpha2 == code)

/-- Art. 1: Germany has code DE and number 004. -/
theorem lookup_DE : lookup "DE" sample = some ⟨"DE", "004", "Germany"⟩ := by decide

/-- Art. 1: Switzerland has code CH. -/
theorem lookup_CH : (lookup "CH" sample).map Country.numeric = some "039" := by decide

/-- Art. 1: an unknown code is not found. -/
theorem lookup_unknown : lookup "XX" sample = none := by decide

/-- Art. 1: a duplicate code would make the lookup ambiguous; the sample is not. -/
theorem unique_lookup (a b : Country) (ha : a ∈ sample) (hb : b ∈ sample)
    (h : a.alpha2 = b.alpha2) : a = b := by
  have hu := sample_unique_alpha
  simp [noDuplicateAlpha, sample] at hu
  simp [sample] at ha hb
  rcases ha with rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hb with rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp_all

/-- Art. 2: the numeric codes may be used until the revision of Annexes 37 and 38 of
    Regulation 2454/93 comes into force. -/
def numericCodeAllowed (revisionInForce : Bool) : Bool :=
  !revisionInForce

/-- Art. 2: after the revision, the numeric codes are no longer allowed. -/
theorem numeric_stops_after_revision : numericCodeAllowed true = false := rfl

/-- Art. 2: before the revision, they are allowed. -/
theorem numeric_before_revision : numericCodeAllowed false = true := rfl

/-- OJ publication on 19 May 2005. -/
def published : Date := ⟨2005, 5, 19⟩

/-- Art. 1 and 2: the nomenclature is valid from 1 June 2005. -/
def validFrom : Date := ⟨2005, 6, 1⟩

/-- Art. 2: entry into force on 1 June 2005. -/
def entryIntoForce : Date := validFrom

/-- Art. 2: entry into force on the same day as the validity of the nomenclature. -/
theorem entry_eq_valid : entryIntoForce = validFrom := rfl

/-- Art. 2: publication comes before entry into force. -/
theorem published_before_entry : published < entryIntoForce := by decide

end EuLaw.Statistics.CountryNomenclature
