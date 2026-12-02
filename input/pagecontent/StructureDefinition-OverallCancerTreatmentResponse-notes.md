#### Examples

The following examples illustrate Overall Cancer Treatment Response records.

##### Example 1: Overall Cancer Treatment Response 1

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `cancerConditionAtDiagnosisReference` | [CancerConditionAtDiagnosis1-Example](StructureDefinition-CancerConditionAtDiagnosis.html#example-1-cancer-condition-at-diagnosis) | `CancerConditionAtDiagnosis` |
| `treatmentResponseType` | Complete Remission (text) | `CodeableConcept` |
| `date` | 2018-10-30 | `dateTime` |

The optional element `clinicalCancerProgressionReference` is not populated in this example.

##### Example 2: Overall Cancer Treatment Response 2

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `cancerConditionAtDiagnosisReference` | [CancerConditionAtDiagnosis1-Example](StructureDefinition-CancerConditionAtDiagnosis.html#example-1-cancer-condition-at-diagnosis) | `CancerConditionAtDiagnosis` |
| `clinicalCancerProgressionReference` | [ClinicalCancerProgression4-Example](StructureDefinition-ClinicalCancerProgression.html#example-4-clinical-cancer-progression-4) | `ClinicalCancerProgression` |
| `treatmentResponseType` | Partial Remission (text) | `CodeableConcept` |
| `date` | 2020-01-02 | `dateTime` |
