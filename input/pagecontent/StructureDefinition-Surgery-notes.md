#### Examples

The following example illustrates a Surgery record.

##### Example 1: Surgery

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `cancerConditionAtDiagnosisReference` | [CancerConditionAtDiagnosis1-Example](StructureDefinition-CancerConditionAtDiagnosis.html#example-1-cancer-condition-at-diagnosis) | `CancerConditionAtDiagnosis` |
| `intent` | Definitive (text) | `CodeableConcept` |
| `date` | 2018-06-12 | `dateTime` |
| `bodySite` | Lower lobe, lung (ICD-O-3: `C34.3`) | `CodeableConcept` |

The optional element `clinicalCancerProgressionReference` is not populated in this example.
