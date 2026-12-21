### Scope

The **HL7 Europe Cancer Common Data Model (ECCDM)** aims to provide a minimal, shared, and extensible representation of cancer-related information across different contexts and use cases.

The scope of the initiative is to define a model that is agnostic to cancer type and independent from specific technical standards, providing a common conceptual and logical backbone that can be adopted across different implementations with an initial focus on solid tumors, which represent the majority of cancers.

It establishes a common conceptual and logical foundation that can support both primary data exchange and secondary use of cancer data.

For further details on the initiative's objectives, principles, and intended use, see the [Scope](scope.html) page.

### Model Overview

The following diagram provides a high-level view of the ECCDM and its relationship with the main implementation standards.

<div style="text-align:center;">
  <p></p>
    <figure>
        {% include overview.svg %}
        <figcaption><strong>Figure 1: ECCDM overview</strong></figcaption>
    </figure>
  <p></p>
</div>

### How to Read This Guide

This guide is organised to progressively introduce the ECCDM, from its rationale and conceptual foundations to its logical representation and implementation-oriented material.

- **Introduction** – Presents the background, scope, challenges, and reference materials behind the initiative.
- **Functional** – Describes the main concepts and their relationships from a clinical and conceptual perspective, including the reference cancer patient journey.
- **Logical** – Defines the entities, attributes, relationships, cardinalities, and constraints of the European Cancer Common Logical Model.
- **Implementation** – Illustrates how the logical model can be mapped to HL7 FHIR and OMOP. This section represents the intended direction of future implementation work.
- **Artifacts** – Provides the generated FHIR artefacts associated with this guide. These should be interpreted in the context of ongoing implementation work, rather than as a final normative specification.

Additional information and supporting material are available throughout the guide:

- The [Glossary](glossary.html) provides definitions of the concepts and attributes.
- The [Cancer Patient Journey](journey.html) describes the reference journey used to guide and validate the conceptual model.
- The [Example of Model Population](journey-data-evolution.html) illustrates how the models can be instantiated over time.
- The [Logical Model](logicalmodels.html) provides the detailed logical representation of the concepts introduced in the Functional section.
- The [Background](background.html) describes the European initiatives, standards, and references that informed ECCDM.

### Example Scenarios

ECCDM is designed to support different scenarios, including:

- Retrieving and combining cancer-related information to support clinical assessment.
- Representing cancer data consistently across projects and care settings.
- Reusing structured cancer data for research and analytics.
- Supporting interoperability between HL7 FHIR-based data exchange and OMOP-based research infrastructures.