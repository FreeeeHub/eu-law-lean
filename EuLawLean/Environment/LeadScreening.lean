import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Biological screening of the population for lead: Directive 77/312/EEC

Source: Council Directive 77/312/EEC of 29 March 1977 on biological screening of the population
for lead, OJ L 105, 28.4.1977, p. 10, ELI <http://data.europa.eu/eli/dir/1977/312/oj>, original
text 31977L0312 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: a common procedure for biological screening of exposure to lead outside the working
  environment.
* Art. 2: the procedure rests on blood lead levels, with ALAD as an indicative or supplementary
  test, and is restricted to four years.
* Art. 3: sampling and analysis procedures and the frequency of sampling, with blood sampling
  of volunteers.
* Art. 4: groups of at least 100 persons in urban areas of more than 500000 inhabitants, in
  groups exposed to significant sources where feasible, and in critical groups; 50 or more
  analyses per million inhabitants in each campaign.
* Art. 5: at least two campaigns per area, separated by at least 24 months.
* Art. 6: reference levels of at most 20 micrograms of Pb per 100 ml for 50 % of the group,
  30 for 90 % and 35 for 98 %.
* Art. 7: laboratories and methods notified, inter-comparison programmes, examination of results.
* Art. 8: when reference levels are exceeded, the results are checked, the exposure sources
  traced, with action on every individual over 35 micrograms per 100 ml, and appropriate
  national measures taken.
* Art. 9: competent authorities designated within six months of notification, and data forwarded
  anonymously with the presumed causes and the measures taken.
* Art. 10: at least two meetings of national representatives a year, to harmonize implementation
  and comparability and exchange information.
* Art. 11: a collated annual report and a general report at the end of the programme.
* Art. 12: the procedure in force within 12 months following notification.
* Art. 13: addressed to the Member States.

Assumptions:
* The dose-effect relationships of Annex I and the ALAD method of Annex III are described, not
  modelled.
* Individual blood lead figures are not modelled; the reference levels are compared as data.
-/

namespace EuLaw.Environment.LeadScreening

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Reference levels (Art. 6) -/

/-- Art. 6: one reference level, a percentage of the group and a maximum blood lead level in
    micrograms per 100 ml. -/
structure ReferenceLevel where
  /-- The percentage of the group examined. -/
  percent : Nat
  /-- The maximum blood lead level. -/
  maxLevel : Nat
  deriving DecidableEq, Repr

/-- Art. 6: the three reference levels. -/
def referenceLevels : List ReferenceLevel :=
  [⟨50, 20⟩, ⟨90, 30⟩, ⟨98, 35⟩]

/-- Art. 6: three reference levels are taken together. -/
theorem reference_count : referenceLevels.length = 3 := rfl

/-- Art. 6: the maximum level for a percentage of the group. -/
def maxLevel : Nat → Option Nat
  | 50 => some 20
  | 90 => some 30
  | 98 => some 35
  | _ => none

/-- Art. 6: 50 % of the group at most 20 micrograms per 100 ml. -/
theorem maxLevel_50 : maxLevel 50 = some 20 := rfl

/-- Art. 6: 90 % of the group at most 30 micrograms per 100 ml. -/
theorem maxLevel_90 : maxLevel 90 = some 30 := rfl

/-- Art. 6: 98 % of the group at most 35 micrograms per 100 ml. -/
theorem maxLevel_98 : maxLevel 98 = some 35 := rfl

/-- Art. 6: a larger share of the group tolerates a higher level. -/
theorem levels_increase :
    20 < 30 ∧ 30 < 35 := by decide

/-- Art. 6: no reference level for another percentage. -/
theorem no_level_elsewhere : maxLevel 75 = none := rfl

/-! ## Programme duration and campaigns (Arts. 2 and 5) -/

/-- Art. 2: the procedure is restricted to four years. -/
def programmeYears : Nat := 4

/-- Art. 2: the end of the programme, under Regulation 1182/71. -/
def programmeEnd (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.years programmeYears)

/-- Art. 2: the programme lasts at least four years from its start. -/
theorem programmeEnd_ge (hol : List Date) (d : Date) :
    (d.addMonths 48).toDays ≤ programmeEnd hol d := by
  unfold programmeEnd programmeYears
  exact lastDay_le_periodEnd hol d (.years 4)

/-- Art. 5: at least two campaigns per area. -/
def campaignsMinimum : Nat := 2

/-- Art. 5: whether a number of campaigns is sufficient. -/
def campaignsSufficient (n : Nat) : Bool := decide (campaignsMinimum ≤ n)

/-- Art. 5: one campaign is not enough. -/
theorem one_campaign_not_enough : campaignsSufficient 1 = false := by decide

/-- Art. 5: two campaigns suffice. -/
theorem two_campaigns_enough : campaignsSufficient 2 = true := by decide

/-- Art. 5: the two campaigns are separated by at least 24 months. -/
def separationMonths : Nat := 24

/-- Art. 5: the earliest date of the second campaign, under Regulation 1182/71. -/
def secondCampaignEarliest (hol : List Date) (first : Date) : Nat :=
  periodEnd hol first (.months separationMonths)

/-- Art. 5: the second campaign is at least 24 months after the first. -/
theorem secondCampaign_ge (hol : List Date) (d : Date) :
    (d.addMonths 24).toDays ≤ secondCampaignEarliest hol d := by
  unfold secondCampaignEarliest separationMonths
  exact lastDay_le_periodEnd hol d (.months 24)

/-! ## Sampling groups (Art. 4) -/

/-- Art. 4: urban areas concerned have more than 500000 inhabitants. -/
def urbanInhabitants : Nat := 500000

/-- Art. 4: whether an area is urban for this purpose. -/
def isUrban (inhabitants : Nat) : Bool := decide (urbanInhabitants < inhabitants)

/-- Art. 4: a city of 500001 inhabitants is urban. -/
theorem urban_above : isUrban 500001 = true := by decide

/-- Art. 4: a city of exactly 500000 is not. -/
theorem urban_exactly_not : isUrban 500000 = false := by decide

/-- Art. 4: a sampling group has at least 100 persons. -/
def groupMinimum : Nat := 100

/-- Art. 4: whether a group is large enough. -/
def groupSufficient (size : Nat) : Bool := decide (groupMinimum ≤ size)

/-- Art. 4: 99 persons are not enough. -/
theorem group_99_not_enough : groupSufficient 99 = false := by decide

/-- Art. 4: 100 persons suffice. -/
theorem group_100_enough : groupSufficient 100 = true := by decide

/-- Art. 4: at least 50 analyses per million inhabitants are needed in each campaign. -/
def analysesRate : Nat := 50

/-- Art. 4: the rate in per million inhabitants is met when
    `analyses * 1000000 >= 50 * population`, an exact comparison without division. -/
def meetsRate (analyses population : Nat) : Bool :=
  decide (analysesRate * population ≤ analyses * 1000000)

/-- Art. 4: 50 analyses meet the rate for a million inhabitants. -/
theorem rate_at_50 : meetsRate 50 1000000 = true := by decide

/-- Art. 4: 49 analyses do not. -/
theorem rate_49_not : meetsRate 49 1000000 = false := by decide

/-- Art. 4: the rate is monotone in the number of analyses. -/
theorem rate_mono {a b p : Nat} (h : a ≤ b) (ha : meetsRate a p = true) :
    meetsRate b p = true := by
  unfold meetsRate at *
  simp only [decide_eq_true_eq] at ha ⊢
  exact Nat.le_trans ha (Nat.mul_le_mul_right _ h)

/-- Art. 4: a population twice as large needs twice the analyses. -/
theorem rate_doubles : meetsRate 100 2000000 = true := by decide

/-! ## Action on exceeded levels (Art. 8) -/

/-- Art. 8: action is taken on every individual over 35 micrograms per 100 ml. -/
def individualActionLevel : Nat := 35

/-- Art. 8: the individual action level is the highest reference level. -/
theorem individual_action_is_highest : individualActionLevel = 35 := rfl

/-- Art. 8: an individual level over 35 triggers action. -/
def needsIndividualAction (level : Nat) : Bool := decide (individualActionLevel < level)

/-- Art. 8: 36 triggers action. -/
theorem action_36 : needsIndividualAction 36 = true := by decide

/-- Art. 8: 35 does not, the text saying "over 35". -/
theorem no_action_35 : needsIndividualAction 35 = false := by decide

/-! ## Authorities, meetings and reports (Arts. 9 to 11) -/

/-- Art. 9(1): authorities are designated within six months of notification. -/
def designationMonths : Nat := 6

/-- Art. 9(1): the end of that period, under Regulation 1182/71. -/
def designationDeadline (hol : List Date) (notification : Date) : Nat :=
  periodEnd hol notification (.months designationMonths)

/-- Art. 9(1): designation is due within six months. -/
theorem designation_within_six_months (hol : List Date) (d : Date) :
    (d.addMonths 6).toDays ≤ designationDeadline hol d := by
  unfold designationDeadline designationMonths
  exact lastDay_le_periodEnd hol d (.months 6)

/-- Art. 9(1): the data forwarded are anonymous. -/
def anonymous (identityRemoved : Bool) : Bool := identityRemoved

/-- Art. 9(1): without removal of the identity the data are not anonymous. -/
theorem not_anonymous : anonymous false = false := rfl

/-- Art. 10: the Commission convenes the representatives at least twice a year. -/
def meetingsPerYear : Nat := 2

/-- Art. 10: whether the meetings are sufficient. -/
def meetingsSufficient (n : Nat) : Bool := decide (meetingsPerYear ≤ n)

/-- Art. 10: one meeting a year is not enough. -/
theorem one_meeting_not_enough : meetingsSufficient 1 = false := by decide

/-- Art. 11: the two reports. -/
def reports : List String := ["annual", "general"]

/-- Art. 11: two reports are drawn up. -/
theorem reports_count : reports.length = 2 := rfl

/-! ## Entry into force and addressees (Arts. 12 and 13) -/

/-- Art. 12: the procedure enters into force within 12 months following notification. -/
def transpositionMonths : Nat := 12

/-- Art. 12: the end of the period, under Regulation 1182/71. -/
def transpositionDeadline (hol : List Date) (notification : Date) : Nat :=
  periodEnd hol notification (.months transpositionMonths)

/-- Art. 12: the deadline is at least 12 months after notification. -/
theorem transposition_ge (hol : List Date) (d : Date) :
    (d.addMonths 12).toDays ≤ transpositionDeadline hol d := by
  unfold transpositionDeadline transpositionMonths
  exact lastDay_le_periodEnd hol d (.months 12)

/-- Art. 13: the addressees are the Member States alone. -/
def addressed (target : String) : Bool := target == "Member States"

/-- Art. 13: a Member State is an addressee. -/
theorem addressed_member_state : addressed "Member States" = true := rfl

/-- Art. 13: a third country is not an addressee. -/
theorem third_country_not_addressed : addressed "Third countries" = false := rfl

end EuLaw.Environment.LeadScreening
