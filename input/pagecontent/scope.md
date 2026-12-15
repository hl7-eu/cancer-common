### Scope

#### Scope of the Common Data Model

The **HL7 Europe Cancer Common Data Model (ECCDM)** initiative aims to define a **minimal**, **extensible**, and **non-exhaustive European common data model for cancer**. It provides a shared set of concepts and relationships capable of representing cancer-related information across different contexts and use cases.

The model is designed to be:

- **Agnostic to the type of cancer** and usable across different cancer domains and use cases;
- **Cross-cutting and inclusive**, addressing the needs of different communities and purposes of use;
- **Community-driven**, leveraging the experience of European projects working with both primary and secondary use of cancer data;
- **Incremental**, starting from a minimal core set and allowing subsequent extensions;
- **Grounded in available data**, taking into account the availability and usability of reliable information in Electronic Health Record (EHR) systems.

ECCDM also explicitly addresses the relationship between **primary and secondary use of cancer data**. Secondary use (e.g. research, analytics, and AI) depends on the quality and structure of data captured during primary care. Understanding secondary-use requirements is therefore essential to identify which information should be collected during primary care in a consistent and reusable way.

ECCDM treats primary and secondary use as a continuum: secondary-use needs inform the definition of minimum requirements for primary data capture, enabling reliable reuse without redefining data semantics at later stages.

The model is independent of specific technical standards and provides a common conceptual and logical backbone that can be adopted across different implementations.

#### Scope of the Implementation Guide

The scope of this Implementation Guide is to describe the common model and support its implementation. It addresses the coexistence of different standards in the European context, where HL7 FHIR is particularly used for data exchange and interoperability, while OMOP is widely adopted for research and secondary use of data.

By defining consistent concepts, relationships, and longitudinal structures, the model enables, among other outcomes, the reconstruction of a typical cancer journey.

### Content

#### Current Content

This Implementation Guide provides:

- The description of the European Cancer Common Conceptual Model, a high-level, platform-independent model that defines a broad and simplified view of the cancer domain and its key concepts and relationships;
- The description of the European Cancer Common Logical Model, a more detailed but still platform-independent model, in which each concept is mapped to entities and attributes and relationships between entities are explicitly defined.

#### Future Development

The common conceptual and logical models are intended to provide a shared, standard-independent foundation for subsequent technical specifications and mappings. Future iterations of this Implementation Guide are expected to progressively address:

- Guidance for the adoption of the common model by different Standards Development Organizations (SDOs);
- Its representation in HL7 FHIR through profiles and related artefacts;
- Its mapping to OMOP to support the consistent secondary use of cancer data for research and analytics.

By sharing the same conceptual and logical model, this approach enables data to be mapped consistently from one standard specification (e.g. HL7 FHIR) to another (e.g. OMOP), supporting interoperability between primary data exchange and secondary data use.