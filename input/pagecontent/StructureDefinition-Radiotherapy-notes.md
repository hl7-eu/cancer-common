#### Examples

The following example illustrates a Radiotherapy record.

##### Example 1: Radiotherapy

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `cancerConditionAtDiagnosisReference` | [CancerConditionAtDiagnosis1-Example](StructureDefinition-CancerConditionAtDiagnosis.html#example-1-cancer-condition-at-diagnosis) | `CancerConditionAtDiagnosis` |
| `intent` | Definitive (text) | `CodeableConcept` |
| `startDate` | 2018-09-10 | `dateTime` |
| `endDate` | 2018-10-12 | `dateTime` |
| `bodySite` | Lower lobe, lung (ICD-O-3: `C34.3`) | `CodeableConcept` |
| `treatmentContext` | Postoperative/Adjuvant (text) | `CodeableConcept` |

The optional element `clinicalCancerProgressionReference` is not populated in this example.
