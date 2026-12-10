# Design Choices

Dependencies on international and European FHIR specifications

The guide aims to maintain an international and European scope and therefore avoids introducing dependencies on country-specific FHIR Implementation Guides, such as the HL7 US mCODE Implementation Guide, even when the referenced profiles are future or informative.

- Dependencies should be limited to:
- Base FHIR R4 specifications.
- International HL7 Implementation Guides.
- HL7 Europe base Implementation Guides.

Where concepts or requirements from country-specific specifications such as mCODE are relevant, equivalent European artefacts should be defined within the http://hl7.eu/fhir/ namespace rather than introducing a direct dependency on the original specification.

## Cancer Staging and Grading

Different staging or grading classification systems are used in oncology, depending on the tumour type and clinical context. At the logical model level, this guide does not restrict the set of supported classification systems.

### Representation of staging systems

The staging system may be represented in two different ways, depending on whether the classification is **composite** or **single-value** in nature.

For **TNM**, and other composite staging systems used for most solid tumours, the staging framework is explicitly indicated using the *classificationType* element, and the stage is represented through multiple *stageValue* elements (e.g. T, N, and M).

For **other staging or grading systems**, which are typically represented by a single value (e.g. FIGO stage, Gleason / ISUP Grade Group), the classification is **implicitly expressed** through the value of *stageValue.code*, and the *classificationType* element is typically **not populated**.

Examples of commonly used classification systems include:

- **TNM**, widely adopted for most solid tumours;
- **Gleason / ISUP Grade Group**, used for prostate cancer grading;
- **FIGO** staging systems, used for gynaecological malignancies;
- other tumour-specific staging or grading systems used in clinical practice.

These examples are provided for illustration purposes and are not intended to represent an exhaustive or prescriptive list.

### Representation of stage information

The stage information itself is **not represented as a single atomic field**.