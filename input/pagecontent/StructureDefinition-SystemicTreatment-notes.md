#### Examples

The following example illustrates a Systemic Treatment record.

##### Example 1: Systemic Treatment 1

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `cancerConditionAtDiagnosisReference` | [CancerConditionAtDiagnosis1-Example](StructureDefinition-CancerConditionAtDiagnosis.html#example-1-cancer-condition-at-diagnosis) | `CancerConditionAtDiagnosis` |
| `clinicalCancerProgressionReference` | [ClinicalCancerProgression4-Example](StructureDefinition-ClinicalCancerProgression.html#example-4-clinical-cancer-progression-4) | `ClinicalCancerProgression` |
| `intent` | Definitive (text) | `CodeableConcept` |
| `type` | Chemotherapy (procedure) (SNOMED CT: `367336001`) | `CodeableConcept` |
| `startDate` | 2019-09-10 | `dateTime` |
| `endDate` | 2019-12-16 | `dateTime` |
| `ongoing` | false | `boolean` |
| `treatmentContext` | Standalone (text) | `CodeableConcept` |
