#### Examples

The following examples illustrate Cancer Stage records.

##### Example 1: Clinical Cancer Stage

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `cancerConditionAtDiagnosisReference` | [CancerConditionAtDiagnosis1-Example](StructureDefinition-CancerConditionAtDiagnosis.html#example-1-cancer-condition-at-diagnosis) | `CancerConditionAtDiagnosis` |
| `classificationType` | TNM (text) | `CodeableConcept` |
| `stage[1]` → `code` | T category (text) | `CodeableConcept` |
| `stage[1]` → `value` | T2 (text) | `CodeableConcept` |
| `stage[2]` → `code` | N category (text) | `CodeableConcept` |
| `stage[2]` → `value` | N0 (text) | `CodeableConcept` |
| `stage[3]` → `code` | M category (text) | `CodeableConcept` |
| `stage[3]` → `value` | M0 (text) | `CodeableConcept` |
| `type` | Clinical (text) | `CodeableConcept` |
| `evidenceReference` | [Imaging1-Example](StructureDefinition-Imaging.html#example-1-imaging) | `Base (Imaging)` |

The three `stage` entries are the T, N and M components of the TNM classification.

##### Example 2: Pathological Cancer Stage

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `cancerConditionAtDiagnosisReference` | [CancerConditionAtDiagnosis1-Example](StructureDefinition-CancerConditionAtDiagnosis.html#example-1-cancer-condition-at-diagnosis) | `CancerConditionAtDiagnosis` |
| `classificationType` | TNM (text) | `CodeableConcept` |
| `stage[1]` → `code` | T category (text) | `CodeableConcept` |
| `stage[1]` → `value` | T2 (text) | `CodeableConcept` |
| `stage[2]` → `code` | N category (text) | `CodeableConcept` |
| `stage[2]` → `value` | N1 (text) | `CodeableConcept` |
| `stage[3]` → `code` | M category (text) | `CodeableConcept` |
| `stage[3]` → `value` | M0 (text) | `CodeableConcept` |
| `type` | Pathological (text) | `CodeableConcept` |
| `evidenceReference` | [Surgery1-Example](StructureDefinition-Surgery.html#example-1-surgery) | `Base (Surgery)` |

The three `stage` entries are the T, N and M components of the TNM classification.
