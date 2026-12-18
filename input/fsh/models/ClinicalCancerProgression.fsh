Logical: ClinicalCancerProgression
Id: ClinicalCancerProgression
Title: "ClinicalCancerProgression"
Description: """
Logical model representing the longitudinal evolution of the cancer disease, documenting disease status and extent at a specific point in time. Derived from [Cancer_Common_Logical_Model_20261123.xlsx](https://github.com/hl7-eu/cancer-common/raw/refs/heads/master/_sources/Cancer_Common_Logical_Model_20261123.xlsx) (sheet ClinicalCancerProgression).

For guidance on how this logical model maps to HL7 FHIR and OMOP, refer to the [FHIR Model Map](fhirmap-clinicalcancerprogression.html)
and [OMOP Model Map](omopmap-clinicalcancerprogression.html) pages.
"""
Characteristics: #can-be-target

* obeys ccp-1
* obeys ccp-2
* subject 1..1 CancerPatient "Subject"
* subject ^definition = "Reference to the patient (subject) affected by the cancer condition at first diagnosis to which this progression refers."
* cancerConditionAtDiagnosisReference 1..1 CancerConditionAtDiagnosis "CancerConditionReference"
* cancerConditionAtDiagnosisReference ^definition = "Reference to the original cancer condition at diagnosis to which this progression refers."
* diseaseStatus 0..1 CodeableConcept "DiseaseStatus"
* diseaseStatus 
  * ^definition = "Disease status at this time point (e.g. progression, stable disease, remission, recurrence)."
  * ^comment = "Choice: Progression | Stable Disease | Partial Remission | Complete Remission | Recurrence"
  * insert ObligationActorAndCode("http://hl7.eu/fhir/cancer-common/ActorDefinition/adult-solid-tumour-data-creator", #SHALL:populate-if-known)  
  * insert ObligationDocumentation("The Adult Solid Tumour Data Creator SHALL populate for the adult solid-tumour scenario.")
* tumourGradeSystem 0..1 CodeableConcept "TumourGradeSystem"
* tumourGradeSystem ^definition = "Classification system used to define tumour grade, describing how abnormal tumour cells and tissue appear under microscopic examination (e.g. Gleason for prostate cancer, FNCLCC for soft tissue sarcomas). The grading system provides an indication of the biological aggressiveness of the tumour."
* tumourGradeValue 0..1 string "TumourGradeValue"
* tumourGradeValue ^definition = "Grade value assigned according to the selected TumourGradeSystem. The grade reflects the degree of cellular differentiation and biological aggressiveness of the tumour and may evolve over time."
* assertedDate 1..1 dateTime "AssertedDate"
* assertedDate ^definition = "Date when this progression/status was asserted/recorded."
* extentType 0..1 CodeableConcept "ExtentType"
* extentType ^definition = "Extent of disease at this time point (Local, Loco-regional, Metastatic)."
* extentType ^comment = "Choice: Local | Loco-regional | Metastatic"
* locoRegionalSites 0..* CodeableConcept "LocoRegionalSites"
* locoRegionalSites ^definition = "Sites involved when ExtentType is Loco-regional."
* locoRegionalSites ^comment = "It must be present if the ExtentType is Loco-regional"
* metastaticSites 0..* CodeableConcept "MetastaticSites"
* metastaticSites ^definition = "Sites involved when ExtentType is Metastatic."
* metastaticSites ^comment = "It must be present if the ExtentType is Metastatic"

Invariant: ccp-1
Description: "LocoRegionalSites must be present if ExtentType is Loco-regional"
Expression: "extentType.coding.where(code = 'Loco-regional').exists() implies locoRegionalSites.exists()"
Severity: #error

Invariant: ccp-2
Description: "MetastaticSites must be present if ExtentType is Metastatic"
Expression: "extentType.coding.where(code = 'Metastatic').exists() implies metastaticSites.exists()"
Severity: #error
