import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Leghold traps and imports of fur: Regulation (EEC) No 3254/91

Source: Council Regulation (EEC) No 3254/91 of 4 November 1991 prohibiting the use of leghold
traps in the Community and the introduction into the Community of pelts and manufactured goods
of certain wild animal species originating in countries which catch them by means of leghold
traps or trapping methods which do not meet international humane trapping standards,
OJ L 308, 9.11.1991, p. 1, ELI <http://data.europa.eu/eli/reg/1991/3254/oj>, original text
31991R3254 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: definition of a leghold trap, jaws closing on one or more limbs.
* Art. 2: use of leghold traps in the Community prohibited by 1 January 1995 at the latest.
* Art. 3(1): introduction of the Annex I species pelts and of the Annex II goods incorporating
  them prohibited as of 1 January 1995, unless the Commission determines that the country of
  origin has adequate provisions prohibiting the leghold trap or traps to agreed humane
  standards; the Commission publishes the list of qualifying countries.
* Art. 3(2): the prohibition is suspended for one year, to 31 December 1995, if the Commission
  determines before 1 July 1994 that sufficient progress is being made.
* Art. 4: exporters certify that the pelts originate in a listed or suspended country, the
  Commission determining the forms.
* Art. 5: the Committee of Art. 19 of Regulation 3626/82, with the weighted majority, the
  chairman not voting and the three-month Council period.
* Art. 6: entry into force on the day of publication; binding and directly applicable.
* Annex I: 13 species. Annex II: CN headings 4103, 4301 and others.

Assumptions:
* The species and goods lists are represented by counts and membership as data.
* Whether a country qualifies or benefits from a suspension is a Boolean input.
-/

namespace EuLaw.Environment.FurImports

open EuLaw.Time

/-! ## Definition and prohibition (Arts. 1 and 2) -/

/-- Art. 1: a leghold trap closes its jaws on the limbs of an animal. -/
def isLegholdTrap (closesOnLimbs : Bool) : Bool := closesOnLimbs

/-- Art. 1: a trap closing on limbs is a leghold trap. -/
theorem closing_trap_is_leghold : isLegholdTrap true = true := rfl

/-- Art. 1: a trap not closing on limbs is not. -/
theorem other_trap_not_leghold : isLegholdTrap false = false := rfl

/-- Art. 2: the date of the prohibition of use in the Community. -/
def useProhibitedFrom : Date := ⟨1995, 1, 1⟩

/-- Art. 2: use is prohibited from 1 January 1995, so it is still allowed before. -/
def mayUse (d : Date) : Bool := decide (d.toDays < useProhibitedFrom.toDays)

/-- Art. 2: use is allowed on 31 December 1994. -/
theorem may_use_1994 : mayUse ⟨1994, 12, 31⟩ = true := by decide

/-- Art. 2: use is prohibited on 1 January 1995. -/
theorem no_use_1995 : mayUse ⟨1995, 1, 1⟩ = false := by decide

/-! ## Import conditions (Arts. 3 and 4) -/

/-- Art. 3(1): a country qualifies when it prohibits the leghold trap or its trapping meets
    humane standards. -/
def countryQualifies (adequateProhibition humaneStandards : Bool) : Bool :=
  adequateProhibition || humaneStandards

/-- Art. 3(1): either condition suffices. -/
theorem qualifies_with_prohibition : countryQualifies true false = true := rfl

/-- Art. 3(1): either condition suffices. -/
theorem qualifies_with_standards : countryQualifies false true = true := rfl

/-- Art. 3(1): without either condition the country does not qualify. -/
theorem does_not_qualify : countryQualifies false false = false := rfl

/-- Art. 3(1) and (2): imports of Annex I pelts are permitted only from qualifying countries or
    countries benefiting from the suspension. -/
def importAllowed (listableInCountry suspension : Bool) : Bool :=
  listableInCountry || suspension

/-- Art. 3: from a qualifying country, imports are allowed. -/
theorem import_from_qualifying : importAllowed true false = true := rfl

/-- Art. 3: from a suspended country, imports are allowed during the suspension. -/
theorem import_from_suspended : importAllowed false true = true := rfl

/-- Art. 3: from neither, imports are prohibited. -/
theorem no_import_otherwise : importAllowed false false = false := rfl

/-- Art. 3(2): the suspension ends on 31 December 1995. -/
def suspensionEnd : Date := ⟨1995, 12, 31⟩

/-- Art. 3(2): the decision on progress must be made before 1 July 1994. -/
def progressDecisionLimit : Date := ⟨1994, 7, 1⟩

/-- Art. 3(2): the decision precedes the suspension it triggers. -/
theorem decision_before_suspension :
    progressDecisionLimit.toDays < suspensionEnd.toDays := by decide

/-- Art. 3(2): one year of suspension, from 1 January to 31 December 1995. -/
def suspensionYears : Nat := 1

/-- Art. 3(2): the suspension is decided on sufficient progress. -/
def suspensionGranted (sufficientProgress : Bool) : Bool := sufficientProgress

/-- Art. 4: an exporter certifies the origin of the pelts. -/
def originCertified (certificate : Bool) : Bool := certificate

/-- Art. 4: without a certificate the goods are not admissible. -/
theorem no_certificate_not_admissible : originCertified false = false := rfl

/-! ## Annex I species (Art. 3(1)) -/

/-- Annex I: the thirteen species concerned. -/
def annexISpecies : List String :=
  ["Castor canadensis", "Lutra canadensis", "Canis latrans", "Canis lupus",
   "Lynx canadensis", "Felis rufus", "Martes zibellina", "Procyon lotor",
   "Ondatra zibethicus", "Martes pennanti", "Taxidea taxus", "Martes americana",
   "Mustela erminea"]

/-- Annex I: thirteen species. -/
theorem annexI_count : annexISpecies.length = 13 := rfl

/-- Annex I: the wolf is listed. -/
theorem wolf_listed : "Canis lupus" ∈ annexISpecies := by decide

/-- Art. 3(1): only goods incorporating the pelts of Annex I species are covered. -/
def incorporatesListedSpecies (listed : Bool) : Bool := listed

/-- Art. 3(1): a good of an unlisted species is outside the import prohibition. -/
theorem unlisted_species_outside : incorporatesListedSpecies false = false := rfl

/-! ## Committee and final provisions (Arts. 5 and 6) -/

/-- Art. 5: the committee is the one of Art. 19 of Regulation 3626/82. -/
def committeeArticle : Nat := 19

/-- Art. 5: the committee article is 19. -/
theorem committee_art19 : committeeArticle = 19 := rfl

/-- Art. 5: the weighted votes of the Member States count, the chairman does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-- Art. 5: the chairman's vote is never counted. -/
theorem chairman_not_counted (m c : Nat) : voteCount m c = m := rfl

/-- Art. 5: where the Council is seised, it has three months to act. -/
def councilMonths : Nat := 3

/-- Art. 5: after three months without Council action, the Commission adopts the measures. -/
def commissionAdopts (councilActed : Bool) : Bool := !councilActed

/-- Art. 5: if the Council acted, the Commission does not adopt. -/
theorem no_adoption_when_council_acted : commissionAdopts true = false := rfl

/-- Art. 6: entry into force on the day of publication, under the Official Journal model. -/
def entryOn (publication : Date) : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .dayOfPublication)

/-- Art. 6: entry into force is the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

end EuLaw.Environment.FurImports
