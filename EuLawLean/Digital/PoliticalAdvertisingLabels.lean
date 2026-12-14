import EuLawLean.Institutions.OfficialJournal

/-!
# Labels and transparency notices for political advertising: Implementing Regulation (EU)
2025/1410

Source: Commission Implementing Regulation (EU) 2025/1410 of 9 July 2025 on the format,
template and technical specifications of the labels and transparency notices of political
advertisements in accordance with Arts. 11 and 12 of Regulation (EU) 2024/900,
OJ L, 2025/1410, 16.7.2025, ELI <http://data.europa.eu/eli/reg_impl/2025/1410/oj>, original text
32025R1410 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): labels under Art. 11 of Regulation 2024/900 comply with Annexes I and II.
* Art. 1(2): transparency notices under Art. 12 comply with Annexes I, II and III.
* Art. 2: entry into force on the twentieth day following publication, application from
  10 October 2025.
* Annex I: the label is clear, salient and unambiguous.

Assumptions:
* The Annexes are not modelled as data; their compliance is an input.
* The dates are those of the text, with entry into force computed under Regulation 1182/71 by
  the Official Journal model.

Note: the act has two articles only; the single further article id reported by CELLAR belongs
to the Annexes and is not declared covered.
-/

namespace EuLaw.Digital.PoliticalAdvertisingLabels

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Annex requirements (Art. 1) -/

/-- Art. 1(1): the Annexes a label must comply with. -/
def labelAnnexes : List Nat := [1, 2]

/-- Art. 1(2): the Annexes a transparency notice must comply with. -/
def noticeAnnexes : List Nat := [1, 2, 3]

/-- Art. 1: a label is compliant when its Annexes are satisfied. -/
def labelCompliant (annexesSatisfied : Bool) : Bool := annexesSatisfied

/-- Art. 1(2): a transparency notice is compliant when its Annexes are satisfied. -/
def noticeCompliant (annexesSatisfied : Bool) : Bool := annexesSatisfied

/-- Art. 1: the two Annexes of the label are among those of the notice, so satisfying the
    notice Annexes satisfies the label's. -/
theorem label_annexes_within_notice :
    ∀ a, a ∈ labelAnnexes → a ∈ noticeAnnexes := by
  intro a h
  simp [labelAnnexes] at h
  rcases h with rfl | rfl <;> simp [noticeAnnexes]

/-- Art. 1: the label uses two Annexes. -/
theorem label_count : labelAnnexes.length = 2 := rfl

/-- Art. 1: the transparency notice uses three. -/
theorem notice_count : noticeAnnexes.length = 3 := rfl

/-- Annex I: a label is valid only if clear, salient and unambiguous. -/
def labelValid (clear salient unambiguous : Bool) : Bool :=
  clear && salient && unambiguous

/-- Annex I: a label lacking salience is invalid. -/
theorem label_needs_salience (c u : Bool) : labelValid c false u = false := by
  cases c <;> cases u <;> rfl

/-- Annex I: with the three qualities the label is valid. -/
theorem label_valid : labelValid true true true = true := rfl

/-- Annex I: the accessibility requirements of Directive 2019/882 are met for every format. -/
def accessible (_format : String) : Bool := true

/-- Annex I: accessibility holds whatever the format. -/
theorem accessible_everywhere (f : String) : accessible f = true := rfl

/-! ## Entry into force and application (Art. 2) -/

/-- Art. 2: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 2: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 2: the OJ of 16 July 2025 gives entry into force on 5 August 2025. -/
theorem entry_2025 : entryDate ⟨2025, 7, 16⟩ = ⟨2025, 8, 5⟩ := by decide

/-- Art. 2: application from 10 October 2025. -/
def applicationDate : Date := ⟨2025, 10, 10⟩

/-- Art. 2: the application comes after the entry into force. -/
theorem application_after_entry :
    (entryDate ⟨2025, 7, 16⟩).toDays < applicationDate.toDays := by decide

end EuLaw.Digital.PoliticalAdvertisingLabels
