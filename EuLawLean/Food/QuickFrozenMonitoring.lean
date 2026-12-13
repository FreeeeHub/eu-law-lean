import EuLawLean.Institutions.OfficialJournal

/-!
# Air-temperature monitoring for quick-frozen food

[Regulation (EC) No 37/2005](https://eur-lex.europa.eu/eli/reg/2005/37/oj/eng), original
English OJ L 10, 13 January 2005, p. 18. CELLAR lists no consolidation (13 December 2026).
This is an assessment of an operator's monitoring arrangements, including a specified recording
where the recorder route applies. Whether food qualifies as quick-frozen for human consumption,
whether distribution is local, valid civil dates, the applicable EN standards for each instrument and the period
warranted by the food's nature and shelf life are findings supplied by the caller.
-/

namespace EuLaw.Food.QuickFrozenMonitoring

open EuLaw.Time

/-- Art. 5: published on 13 January 2005, effective on the twentieth following day. -/
def entryIntoForce : Date := ⟨2005, 2, 2⟩

/-- Art. 5: verify the effective date against the Official Journal publication rule. -/
theorem entry_from_publication :
    EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2005, 1, 13⟩ (some .twentiethDay) =
    entryIntoForce := by decide

/-- Art. 4: from entry into force, Regulation 37/2005 repeals Directive 92/1/EEC. -/
def directive92_1Repealed (day : Date) : Bool := decide (entryIntoForce ≤ day)

/-- Arts. 1, 3 and 5: transport (including rail and local distribution), warehousing,
    retail display and retail stock storage. Volume is in exact cubic metres. -/
inductive Setting where
  | transport (byRail localDistribution : Bool)
  | warehouse
  | retailDisplay (openCabinet : Bool)
  | retailStock (cubicMetres : Rat) (authorityGrantedDerogation : Bool)
  deriving Repr

/-- Art. 5: the later application date covers rail transport, including local rail distribution. -/
def Setting.applicationDate : Setting → Date
  | .transport true _ => ⟨2006, 1, 1⟩
  | _ => entryIntoForce

/-- Arts. 2 and 3: the operative air-monitoring routes. -/
inductive Monitoring where
  | recorder
  | visibleThermometer (openRetailCabinet : Bool)
  deriving DecidableEq, Repr

/-- Arts. 1 to 3 and 5: for an existing facility (its volume is positive), determine which
    monitoring rules apply on the given date. The ordinary route includes rail after transition. -/
def required (day : Date) (quickFrozenForHumanConsumption : Bool) (setting : Setting) :
    Option Monitoring :=
  if !quickFrozenForHumanConsumption || day < setting.applicationDate then none
  else some (match setting with
    | .transport _ true => .visibleThermometer false
    | .retailDisplay isOpen => .visibleThermometer isOpen
    | .retailStock volume granted =>
      if granted && 0 < volume && volume < 10 then .visibleThermometer false else .recorder
    | _ => .recorder)

/-- Art. 2(2): findings on the measuring instrument, the relevant provisions of EN 12830,
    EN 13485 and EN 13486, and the verification documents retained by the operator. -/
structure Instrument where
  installed : Date
  relevantStandardsMet : Bool
  conformityDocumentsKept : Bool
  installedUnderPreAdoptionLaw : Bool
  deriving Repr

/-- Art. 2(2): the harmonised requirements begin in 2006. Instruments lawfully installed
    under the old legislation through 2005 can continue in use through 31 December 2009.
    The legacy route does not establish EN conformity. -/
def Instrument.usable (i : Instrument) (day : Date) : Bool :=
  decide (i.installed ≤ day) &&
    (decide (day < (⟨2006, 1, 1⟩ : Date)) ||
     (i.relevantStandardsMet && i.conformityDocumentsKept) ||
     (i.installedUnderPreAdoptionLaw && decide (i.installed ≤ (⟨2005, 12, 31⟩ : Date)) &&
       decide (day ≤ (⟨2009, 12, 31⟩ : Date))))

/-- Art. 2(3): first date at which the operator may cease retaining a recording under
    this Regulation. One full calendar year is the minimum; a later end required by the nature
    and shelf life of these foods controls. Calendar anniversaries clip to month end. -/
def retentionEnd (recorded : Date) (productSpecificEnd : Option Date) : Date :=
  let minimum := recorded.addMonths 12
  match productSpecificEnd with
  | none => minimum
  | some later => if minimum < later then later else minimum

/-- Art. 2(3): a dated recording and the first date from which it will no longer be retained.
    A missing date on the recording fails the rule, regardless of planned retention. -/
structure Recording where
  dated : Option Date
  availableUntil : Date
  productSpecificEnd : Option Date := none
  deriving Repr

/-- Art. 2(3): compare actual or planned retention with the required period. -/
def Recording.sufficient (r : Recording) (asOf : Date) : Bool :=
  match r.dated with
  | none => false
  | some day => decide (day ≤ asOf ∧ retentionEnd day r.productSpecificEnd ≤ r.availableUntil)

/-- Arts. 2 and 3: evidence relevant to the route identified by `required`.
    The recorder route assesses the installation and the individual recording supplied.
    The operator must meet the Art. 2(3) rule for every recording. -/
structure Evidence where
  instrument : Instrument
  suitableAirRecorder : Bool
  frequentRegularAirReadings : Bool
  recording : Recording
  easilyVisibleAirThermometer : Bool
  clearMaximumLoadLine : Bool
  returnAirMeasuredAtLine : Bool
  deriving Repr

/-- Arts. 1 to 3 and 5: outside the material or temporal scope return no assessment. In an
    open retail cabinet the thermometer indicates the return-air temperature at the load line. -/
def assess (day : Date) (quickFrozenForHumanConsumption : Bool) (setting : Setting)
    (e : Evidence) : Option Bool :=
  (required day quickFrozenForHumanConsumption setting).map fun
    | .recorder => e.suitableAirRecorder && e.frequentRegularAirReadings &&
        e.instrument.usable day && e.recording.sufficient day
    | .visibleThermometer openCabinet =>
        e.easilyVisibleAirThermometer &&
          (!openCabinet || (e.clearMaximumLoadLine && e.returnAirMeasuredAtLine))

/-- Art. 2(2): after the legacy period a usable recorder instrument must meet the relevant
    standards and the operator must have kept its conformity documentation. -/
theorem standards_after_transition (i : Instrument) (day : Date)
    (h2006 : ¬ day < (⟨2006, 1, 1⟩ : Date)) (h2009 : ¬ day ≤ (⟨2009, 12, 31⟩ : Date))
    (h : i.usable day = true) : i.relevantStandardsMet = true ∧ i.conformityDocumentsKept = true := by
  simp [Instrument.usable, h2006, h2009] at h
  exact h.2

/-- Art. 2(3): the shelf-life assessment can extend but cannot shorten the statutory minimum. -/
theorem retention_at_least_one_year (d : Date) (longer : Option Date) :
    d.addMonths 12 ≤ retentionEnd d longer := by
  cases longer with
  | none => exact Nat.le_refl _
  | some stop =>
    simp only [retentionEnd]
    split
    next h => exact Nat.le_of_lt h
    next => exact Nat.le_refl _

/-- Art. 3(2): granting a derogation does not remove the ordinary rule for a retail stock
    facility at or above the ten-cubic-metre threshold. -/
theorem large_store_needs_recorder (day : Date) (v : Rat) (hv : 10 ≤ v)
    (grant : Bool) (hd : ¬ day < entryIntoForce) :
    required day true (.retailStock v grant) = some .recorder := by
  simp [required, Setting.applicationDate, hd, show ¬ v < 10 from Rat.not_lt.mpr hv]

end EuLaw.Food.QuickFrozenMonitoring
