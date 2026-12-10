//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// Extension: Related Condition
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

Extension: RelatedConditionEuCcm
Id: related-condition-eu-ccm
Title: "Related Condition"
Description: "This extension is based on the HL7 US mCODE Related Condition extension and reproduces its functionality within the European HL7 FHIR namespace, without introducing a dependency on the US mCODE Implementation Guide. It represents a condition related to the resource."

Context: Observation

* extension 0..0
* value[x] 1..1
* value[x] only CodeableConcept or Reference(Condition)

//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// Extension: Related Condition Absent
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

Extension: RelatedConditionAbsentEuCcm
Id: related-condition-absent-eu-ccm
Title: "Related Condition Absent"
Description: "This extension is based on the HL7 US mCODE Related Condition Absent extension and reproduces its functionality within the European HL7 FHIR namespace, without introducing a dependency on the US mCODE Implementation Guide. It represents a condition that is known to be absent."

Context: Observation

* extension 0..0
* value[x] 1..1
* value[x] only CodeableConcept