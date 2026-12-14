import EuLawLean.Time.Calendar

/-!
# Combatting corruption: Directive (EU) 2026/1021

Source: Directive (EU) 2026/1021 of the European Parliament and of the Council of 29 April 2026
on combatting corruption, replacing Council Framework Decision 2003/568/JHA and the Convention
on the fight against corruption involving officials of the European Communities or officials of
Member States of the European Union and amending Directive (EU) 2017/1371, OJ L, 2026/1021,
11.5.2026, ELI <http://data.europa.eu/eli/dir/2026/1021/oj>, original text 32026L1021 (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Arts. 3 to 11: nine offence types (public and private bribery, misappropriation, trading in
  influence, unlawful exercise of public functions, obstruction of justice, enrichment from
  corruption, concealment, inciting, aiding and abetting and attempt).
* Art. 12(2): at least five years of maximum imprisonment for public bribery in breach of the
  official's duties, at least four for Art. 5(1), 9 and 10, at least three for public bribery
  not in breach of duties and Arts. 4 and 6.
* Art. 12(3): Member States may exclude misappropriation below EUR 10 000, but linked conduct
  of the same kind by the same offender may reach the threshold.
* Art. 19(1): limitation of at least eight years where the maximum penalty is at least four
  years, and at least five where it is at least three years. Art. 19(2): enforcement at least
  ten or five years after the final conviction. Art. 19(3) and (4): shorter periods are possible
  if they can be interrupted or suspended, but not below five or three years.
* Art. 37(1): transposition by 1 June 2028, and by 1 June 2029 for Art. 20(5) and Art. 21.
* Art. 39: entry into force on the twentieth day following publication (OJ, 11 May 2026, so
  31 May 2026).

Assumptions:
* The conduct is described by Boolean facts; the offence categories are an enumeration.
* Amounts are in euros.

Not modelled: the definitions (Art. 2), the detailed elements of each offence (Arts. 3 to 11),
the additional penalties (Art. 12(4)), liability and penalties of legal persons (Arts. 13, 14),
aggravating and mitigating circumstances (Arts. 15, 16), privileges and immunities (Art. 17),
jurisdiction (Art. 18), prevention, strategies and bodies (Arts. 20 to 24), training (Art. 24),
protection of reporters (Art. 25), investigative tools, freezing and information (Arts. 26 to
28), victims and public participation (Arts. 29, 30), suspension of officials (Art. 31),
cooperation and statistics (Arts. 32 to 34), replacement and amendment of other acts
(Arts. 35, 36), evaluation (Art. 38) and addressees (Art. 40).
-/

namespace EuLaw.CriminalProcedure.Corruption

open EuLaw.Time

/-! ## Offences (Arts. 3 to 11) -/

/-- Arts. 3 to 11: the offence types. -/
inductive Offence where
  /-- Art. 3: bribery in the public sector. -/
  | publicBribery
  /-- Art. 4: bribery in the private sector. -/
  | privateBribery
  /-- Art. 5: misappropriation. -/
  | misappropriation
  /-- Art. 6: trading in influence. -/
  | tradingInfluence
  /-- Art. 7: unlawful exercise of public functions. -/
  | unlawfulFunctions
  /-- Art. 8: obstruction of justice. -/
  | obstruction
  /-- Art. 9: enrichment from corruption offences. -/
  | enrichment
  /-- Art. 10: concealment. -/
  | concealment
  /-- Art. 11: inciting, aiding and abetting, and attempt. -/
  | incitement
  deriving DecidableEq, Repr

/-- Arts. 3 to 11: the nine offence types. -/
def offences : List Offence :=
  [.publicBribery, .privateBribery, .misappropriation, .tradingInfluence, .unlawfulFunctions,
   .obstruction, .enrichment, .concealment, .incitement]

/-- Arts. 3 to 11: nine offences. -/
theorem offences_length : offences.length = 9 := rfl

/-! ## Penalties (Art. 12) -/

/-- Art. 12(2): the minimum of the maximum term of imprisonment, in months, for the offences
    with a fixed threshold. Zero means only an effective, proportionate and dissuasive penalty. -/
def minimumMaxSentence (breachOfDuties : Bool) : Offence → Nat
  | .publicBribery => if breachOfDuties then 60 else 36
  | .misappropriation | .enrichment | .concealment => 48
  | .privateBribery | .tradingInfluence => 36
  | _ => 0

/-- Art. 12(2)(a): public bribery in breach of duties, at least five years. -/
theorem public_bribery_breach : minimumMaxSentence true .publicBribery = 60 := rfl

/-- Art. 12(2)(c): public bribery not in breach of duties, at least three years. -/
theorem public_bribery_no_breach : minimumMaxSentence false .publicBribery = 36 := rfl

/-- Art. 12(2)(b): misappropriation, at least four years. -/
theorem misappropriation_four : minimumMaxSentence true .misappropriation = 48 := rfl

/-- Art. 12(2)(b): enrichment and concealment, at least four years. -/
theorem enrichment_concealment_four :
    minimumMaxSentence true .enrichment = 48 ∧ minimumMaxSentence true .concealment = 48 :=
  ⟨rfl, rfl⟩

/-- Art. 12(2)(c): private bribery and trading in influence, at least three years. -/
theorem private_influence_three :
    minimumMaxSentence true .privateBribery = 36 ∧
      minimumMaxSentence true .tradingInfluence = 36 :=
  ⟨rfl, rfl⟩

/-- Art. 12(3): the optional threshold for misappropriation, in euros. -/
def deMinimisThreshold : Nat := 10000

/-- Art. 12(3): the threshold is met by a single amount or by linked conduct of the same kind
    by the same offender. -/
def thresholdMet (amount seriesTotal : Nat) (linkedSameOffender : Bool) : Bool :=
  decide (deMinimisThreshold ≤ amount) ||
    (linkedSameOffender && decide (deMinimisThreshold ≤ seriesTotal))

/-- Art. 12(3): exactly EUR 10 000 meets the threshold. -/
theorem threshold_at_10000 : thresholdMet 10000 0 false = true := by decide

/-- Art. 12(3): below the threshold, unless linked conduct reaches it. -/
theorem threshold_below : thresholdMet 9999 0 false = false := by decide

/-- Art. 12(3): linked conduct of the same offender may reach the threshold. -/
theorem threshold_series : thresholdMet 4000 10000 true = true := by decide

/-- Art. 12(3): unlinked conduct does not. -/
theorem threshold_no_series : thresholdMet 4000 10000 false = false := by decide

/-! ## Limitation (Art. 19) -/

/-- Art. 19(1): the minimum limitation period for prosecution, in years. -/
def minLimitationYears (maxSentenceMonths : Nat) : Nat :=
  if 48 ≤ maxSentenceMonths then 8
  else if 36 ≤ maxSentenceMonths then 5
  else 0

/-- Art. 19(1)(a): four years maximum, eight years of limitation. -/
theorem limitation_four_years : minLimitationYears 48 = 8 := by decide

/-- Art. 19(1)(b): three years maximum, five years of limitation. -/
theorem limitation_three_years : minLimitationYears 36 = 5 := by decide

/-- Art. 19(2): the minimum limitation period for enforcement after a final conviction, in
    years, for a maximum penalty of at least four years. -/
def minEnforcementYears : Nat := 10

/-- Art. 19(2)(b): five years where the penalty is up to one year. -/
def minEnforcementYearsShort : Nat := 5

/-- Art. 19(2): enforcement limitation is longer than prosecution limitation at the same
    threshold. -/
theorem enforcement_longer : minLimitationYears 48 < minEnforcementYears := by decide

/-- Art. 19(3) and (4): the shorter derogation is never below five or three years. -/
def minDerogationYears (maxSentenceMonths : Nat) : Nat :=
  if 48 ≤ maxSentenceMonths then 5
  else if 36 ≤ maxSentenceMonths then 3
  else 0

/-- Art. 19(3): the derogation at four years is five years, not less. -/
theorem derogation_four : minDerogationYears 48 = 5 := by decide

/-- Art. 19(1) and (3): the derogation is shorter than the standard period. -/
theorem derogation_shorter : minDerogationYears 48 < minLimitationYears 48 := by decide

/-! ## Transposition and entry into force (Arts. 37 and 39) -/

/-- Art. 37(1): transposition by 1 June 2028. -/
def transpositionDate : Date := ⟨2028, 6, 1⟩

/-- Art. 37(1), second subparagraph: 1 June 2029 for Art. 20(5) and Art. 21. -/
def preventionTranspositionDate : Date := ⟨2029, 6, 1⟩

/-- OJ publication on 11 May 2026. -/
def published : Date := ⟨2026, 5, 11⟩

/-- Art. 39: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 39: 31 May 2026. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2026, 5, 31⟩ := by decide

/-- Arts. 37 and 39: entry into force comes before both transposition dates, which are ordered. -/
theorem dates_ordered : entryIntoForce < transpositionDate ∧
    transpositionDate < preventionTranspositionDate := by decide

end EuLaw.CriminalProcedure.Corruption
