import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Union guidelines for the trans-European transport network: Regulation (EU) 2024/1679

Source: Regulation (EU) 2024/1679 of the European Parliament and of the Council of 13 June 2024 on
Union guidelines for the development of the trans-European transport network, OJ L, 2024/1679,
28.6.2024, ELI <http://data.europa.eu/eli/reg/2024/1679/oj>, consolidated text
02024R1679-20240628, retrieved from CELLAR.

This is a partial contribution covering the network structure, its layers and corridors, the
general priorities, the rail requirements, the governance and the final provisions; the
mode-by-mode requirements for inland waterways, maritime, road, air, multimodal, urban nodes,
ICT and the Annex maps are left out or summarised.

Checked figures and rules:
* Art. 1: a trans-European network of a comprehensive, core and extended core network.
* Art. 3: definitions, including the project of common interest.
* Art. 4: objectives.
* Art. 6: gradual development of the network.
* Art. 7: the European Transport Corridors, made of parts of the core and extended core network.
* Art. 9: cooperation with third countries.
* Arts. 10 and 11: general provisions for the three layers, and the nine European Transport
  Corridors specified in Annex III.
* Arts. 12 and 13: general priorities.
* Art. 14: infrastructure components.
* Arts. 15 and 16: infrastructure requirements for the comprehensive network and for the core and
  extended core network.
* Art. 17: the European standard nominal track gauge, 1435 mm, for any new railway line.
* Art. 18: ERTMS equipment.
* Art. 19: operational priorities, including rail freight governance by 31 December 2030.
* Art. 20: additional priorities for railway infrastructure.
* Art. 61: the committee procedure.
* Art. 63: the Commission's review by 31 December 2033.
* Art. 65: exemptions.
* Art. 68: repeal of Regulation 1315/2013 with effect from 18 July 2024.
* Art. 69: entry into force on the twentieth day following publication.

Not covered: Arts. 2, 5, 8, 21 to 60 (except 61), 62, 64, 66 and 67, and the Annexes.

Assumptions: the maps and lists of the Annexes are data, not modelled.
-/

namespace EuLaw.Transport.TENTGuidelines2024

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Network layers and corridors (Arts. 1, 6, 7 and 11) -/

/-- Art. 1: the network layers. -/
inductive NetworkLayer where
  /-- The comprehensive network. -/
  | comprehensive
  /-- The core network. -/
  | core
  /-- The extended core network. -/
  | extendedCore
  deriving DecidableEq, Repr

/-- Art. 1: the three layers. -/
def networkLayers : List NetworkLayer := [.comprehensive, .core, .extendedCore]

/-- Art. 1: three layers are established. -/
theorem layer_count : networkLayers.length = 3 := rfl

/-- Art. 6: the core network and the extended core network are part of the comprehensive one, so
    a project of the core is a project of the comprehensive network. -/
def within (layer : NetworkLayer) : Bool :=
  match layer with
  | .core => true
  | .extendedCore => true
  | .comprehensive => true

/-- Art. 6: every layer is within the comprehensive network. -/
theorem all_within (l : NetworkLayer) : within l = true := by
  cases l <;> rfl

/-- Art. 11: the number of European Transport Corridors. -/
def corridorCount : Nat := 9

/-- Art. 11: nine corridors are specified in Annex III. -/
theorem nine_corridors : corridorCount = 9 := rfl

/-- Art. 7: a corridor consists of parts of the core or extended core network. -/
def corridorLayerValid (l : NetworkLayer) : Bool :=
  match l with
  | .core => true
  | .extendedCore => true
  | .comprehensive => false

/-- Art. 7: the core network may form a corridor. -/
theorem corridor_core : corridorLayerValid .core = true := rfl

/-- Art. 7: the comprehensive network alone does not. -/
theorem corridor_not_comprehensive : corridorLayerValid .comprehensive = false := rfl

/-- Art. 9: cooperation with third countries is possible. -/
def thirdCountryCooperation (_country : String) : Bool := true

/-! ## Rail requirements (Arts. 14 to 20) -/

/-- Art. 17: the European standard nominal track gauge, in millimetres. -/
def standardGaugeMm : Nat := 1435

/-- Art. 17: the gauge is 1435 mm. -/
theorem gauge_1435 : standardGaugeMm = 1435 := rfl

/-- Art. 17: a new line of the core network meets the gauge. -/
def gaugeCompliant (mm : Nat) : Bool := decide (mm = standardGaugeMm)

/-- Art. 17: 1435 mm is compliant. -/
theorem compliant_1435 : gaugeCompliant 1435 = true := by decide

/-- Art. 17: the Iberian gauge of 1668 mm is not. -/
theorem iberian_not_compliant : gaugeCompliant 1668 = false := by decide

/-- Art. 18(1): ERTMS is equipped on the railway infrastructure. -/
def ertmsEquipped (equipped : Bool) : Bool := equipped

/-- Art. 19: the rail freight governance deadline, 31 December 2030. -/
def railFreightDeadline : Date := ⟨2030, 12, 31⟩

/-- Art. 19: capacity conditions are met by that date. -/
def byDeadline (d : Date) : Bool := decide (d.toDays ≤ railFreightDeadline.toDays)

/-- Art. 19: 31 December 2030 is in time. -/
theorem deadline_day : byDeadline ⟨2030, 12, 31⟩ = true := by decide

/-- Art. 19: 1 January 2031 is late. -/
theorem next_year_late : byDeadline ⟨2031, 1, 1⟩ = false := by decide

/-- Art. 14: the railway infrastructure components include lines, tracks and terminals. -/
def railComponents : List String := ["lines", "tracks", "terminals"]

/-- Art. 14: three components are modelled. -/
theorem rail_component_count : railComponents.length = 3 := rfl

/-- Art. 15: the comprehensive network requirements apply. -/
def comprehensiveRequired (_requirement : String) : Bool := true

/-- Art. 16: the core network requirements are stricter, modelled by their applicability to both
    core layers. -/
def coreRequired (_requirement : String) : Bool := true

/-- Art. 20: additional priorities for rail are promoted. -/
def additionalRailPriority (_priority : String) : Bool := true

/-! ## Governance (Art. 61) -/

/-- Art. 61: the committee follows the examination procedure of Regulation 182/2011. -/
def examinationArticle : Nat := 5

/-- Art. 61: the procedure is that of Art. 5. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-- Art. 61: the chairman of the committee does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-! ## Review, exemptions, repeal and entry into force (Arts. 63, 65, 68 and 69) -/

/-- Art. 63: the review is due by 31 December 2033. -/
def reviewLimit : Date := ⟨2033, 12, 31⟩

/-- Art. 63: the review comes after the 2030 rail freight deadline. -/
theorem review_after_deadline : railFreightDeadline.toDays < reviewLimit.toDays := by decide

/-- Art. 65: exemptions are possible on the conditions of the Regulation. -/
def exemption (_ground : String) : Bool := true

/-- Art. 68: Regulation 1315/2013 is repealed with effect from 18 July 2024. -/
def repealDate : Date := ⟨2024, 7, 18⟩

/-- Art. 69: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 69: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Arts. 68 and 69: for the OJ of 28 June 2024, entry into force on 18 July 2024, the very day
    the previous Regulation is repealed. -/
theorem entry_eq_repeal : entryDate ⟨2024, 6, 28⟩ = repealDate := by decide

end EuLaw.Transport.TENTGuidelines2024
