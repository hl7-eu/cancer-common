#### Examples

The following example illustrates a Cancer Condition at Diagnosis record.

##### Example 1: Cancer Condition at Diagnosis

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `histologyBehaviour` | Adenocarcinoma, NOS (ICD-O-3: `8140/3`) | `CodeableConcept` |
| `bodySite` | Lower lobe, lung (ICD-O-3: `C34.3`) | `CodeableConcept` |
| `tumourGradeSystem` | Standard Histological Grading System (text) | `CodeableConcept` |
| `tumourGradeValue` | G3 | `string` |
| `visitDate` | 2024-01-15T10:00:00+01:00 | `dateTime` |

The example provides `visitDate` as the diagnosis date. `biopsyDate`, `imagingDate` and `labReportDate` are not populated.
