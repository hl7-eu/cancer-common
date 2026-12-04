#### Examples

The following examples illustrate Follow-Up records.

##### Example 1: Follow-Up 1

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `vitalStatus` | Alive (text) | `CodeableConcept` |
| `evidenceOfDisease` | false | `boolean` |
| `date` | 2018-10-30 | `dateTime` |

The optional elements `causeOfDeath` and `deathDate` are not populated in this example.

##### Example 2: Follow-Up 2

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `vitalStatus` | Alive (text) | `CodeableConcept` |
| `evidenceOfDisease` | false | `boolean` |
| `date` | 2019-02-28 | `dateTime` |

The optional elements `causeOfDeath` and `deathDate` are not populated in this example.

##### Example 3: Follow-Up 3

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `vitalStatus` | Alive (text) | `CodeableConcept` |
| `evidenceOfDisease` | false | `boolean` |
| `date` | 2019-05-30 | `dateTime` |

The optional elements `causeOfDeath` and `deathDate` are not populated in this example.

##### Example 4: Follow-Up 4

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `vitalStatus` | Alive (text) | `CodeableConcept` |
| `evidenceOfDisease` | true | `boolean` |
| `date` | 2019-08-31 | `dateTime` |

The optional elements `causeOfDeath` and `deathDate` are not populated in this example.

##### Example 5: Follow-Up 5

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `vitalStatus` | Alive (text) | `CodeableConcept` |
| `evidenceOfDisease` | true | `boolean` |
| `date` | 2020-01-02 | `dateTime` |

The optional elements `causeOfDeath` and `deathDate` are not populated in this example.

##### Example 6: Follow-Up 6

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `vitalStatus` | Alive (text) | `CodeableConcept` |
| `evidenceOfDisease` | true | `boolean` |
| `date` | 2020-04-15 | `dateTime` |

The optional elements `causeOfDeath` and `deathDate` are not populated in this example.

##### Example 7: Follow-Up 7

| Element | Example Value | Data Type |
|---|---|---|
| `subject` | [CancerPatient1-Example](StructureDefinition-CancerPatient.html#example-1-cancer-patient) | `CancerPatient` |
| `vitalStatus` | Dead (text) | `CodeableConcept` |
| `causeOfDeath` | Malignant neoplasm of bronchus and lung (ICD-10: `C34`) | `CodeableConcept` |
| `date` | 2020-06-28 | `dateTime` |
| `deathDate` | 2020-06-28 | `dateTime (0..1)` |

The optional element `evidenceOfDisease` is not populated in this example.
