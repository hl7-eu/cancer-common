### The European Cancer Common Conceptual Model

The European Cancer Common Conceptual Model represents the foundational layer of the European Cancer Common Data Model (ECCDM). It defines a **minimum, extensible, and non-exhaustive set of cancer-related concepts and their relationships**, providing a shared, platform-independent representation of the cancer domain.

The conceptual model establishes a **common semantic backbone** that can be consistently reused across different technical representations and standards. It defines *the core cancer concepts* and *how they relate to each other* throughout the cancer journey, independently of implementation and technology choices.

The initial scope focuses on **adult patients with solid tumours** and considers **one cancer condition at a time** to limit modelling complexity and ensure feasibility in early iterations.

The [Logical Model](logicalmodels.html) further refines this conceptual backbone.

### Overview

The European Cancer Common Conceptual Model describes how a **Cancer Patient** is affected by one or more **Cancer Conditions**, and how each condition is characterised at diagnosis, staged, treated, evaluated, and monitored over time.

The model captures the main elements of a typical cancer journey:
*	the patient as the subject of care;
* the diagnosis of one or more cancer conditions;
* staging assessments associated with each condition;
*	treatments administered with an explicit intent;
*	treatment response evaluations based on clinical evidence;
*	clinical progression of the disease over time;
*	follow-up information summarising the patient's most recent known status.

This overview introduces the main building blocks before presenting the complete conceptual representation.

<div style="text-align:center;">
  <p></p>
    <figure>
      <a href="conceptual-overview.png" target="_blank">
        <img src="conceptual-overview.png" alt="Conceptual Overview of the model" style="width:95%; cursor:zoom-in;"/>
      </a>
      <br/>
      <figcaption>
        <strong>Figure 1: Overview of the Cancer Common Conceptual Model [click to zoom]</strong>
      </figcaption>
    </figure>
  <p></p>
</div>

### Overview of the Conceptual Entities

#### CancerPatient

The **CancerPatient** represents the subject of care.

Cancer-related information in the model is organised around the individual **CancerConditions** affecting the patient.

A patient may develop **one or more cancer conditions** over time, potentially at different stages of their life.

The patient is also associated with overall follow-up information, including the **Last Follow up**, which captures the most recent known clinical status.

#### CancerConditionAtDiagnosis

A **CancerConditionAtDiagnosis** represents a cancer diagnosis asserted for a patient at a specific point in time. It marks the starting point of the cancer journey.

It captures key diagnostic characteristics, such as body site, histology, grade, and the asserted dates, based on available clinical evidence (e.g. imaging, biopsy).

Each cancer condition:

- is associated with one or two **CancerStages** (at least the Clinical Stage);
- may be treated by one or more **CancerTreatments**;
- may evolve over time through **ClinicalCancerProgression**.

Although the model supports multiple cancer conditions for the same patient, it considers each condition independently.

#### CancerStage

A **CancerStage** represents the staging assessment associated with a cancer condition.

A stage can be:
*	**clinical**, based on one or more imaging assessments;
*	**pathological**, based on surgical procedures.

New information may lead to multiple stage assessments for the same cancer condition.

#### CancerTreatment

A **CancerTreatment** represents an intervention or combination of interventions administered to treat a cancer condition.

Each treatment has an explicit **intent** (e.g. curative, palliative) and may be administered alone or in combination with other treatments.

The model distinguishes four main cancer treatment categories:

- **Surgery**
- **Radiotherapy**
- **SystemicTreatment**
- **ActiveSurveillance**

A cancer condition can be associated with one or more treatments over time.

#### OverallCancerTreatmentResponse

The **OverallCancerTreatmentResponse** represents the evaluation of a cancer condition's response to treatment.

Response assessments rely on clinical evidence, such as imaging, laboratory tests, or biomarkers. They reflect the outcome of a given treatment or treatment phase in relation to the cancer condition.

#### ClinicalCancerProgression

**ClinicalCancerProgression** describes how a cancer condition evolves over time.

It captures disease states such as stability, progression, recurrence, or remission, together with the assessment date and its basis.

A cancer condition may have **one or more progression events** over time.

#### Follow-up

The **FollowUp** captures the most recent follow-up information available for the patient.

It provides a summary of the patient's latest known clinical status throughout the cancer journey.

### Detailed Conceptual Model

This section presents the **complete conceptual representation** of the first release of the European Cancer Common Conceptual Model, including all concepts, attributes, and relationships.

<div style="text-align:center;">
  <p></p>
    <figure>
      <a href="conceptual-1.png" target="_blank">
        <img src="conceptual-1.png" alt="Cancer Model" style="width:95%; cursor:zoom-in;"/>
      </a>
      <br/>
      <figcaption>
        <strong>Figure 2: European Cancer Common Conceptual Model [click to zoom]</strong>
      </figcaption>
    </figure>
  <p></p>
</div>

#### Representation Conventions

The conceptual diagrams use the following conventions:
*	**Black rectangles with rounded corners** represent **Core Model Entities**
*	**Black rectangles with dotted edges** represent **Attributes**
*	**Black rectangles** represent possible **Values** of attributes
*	**Blue shapes** represent **EHR Artefacts** (events and documents). They indicate possible sources of information but are not formally modelled.

Events represent procedures, encounters, or episodes of care in which a cancer patient participates as the subject (e.g. outpatient visits, surgery, imaging examinations, laboratory tests).

Documents represent medical reports produced during events.

The model includes events and documents to reflect real-world EHR artefacts and support information traceability. However, it remains focused on cancer domain concepts rather than workflow or document management.

The conceptual representation also follows a typical cancer journey. It describes how cancer-related information unfolds over time, from diagnosis through treatment, response evaluation, disease progression, and follow-up.

The dedicated pages provide a reference [cancer journey](journey.html) and an illustrative [example](journey-data-evolution.html) of model population.

### Modelling Assumptions and Design Considerations

The following modelling assumptions apply to the first version of the European Cancer Common Conceptual Model:
*	Discussions identified additional concepts that were intentionally excluded from the first release. These concepts are documented separately as candidates for future extensions.
*	The **blue shapes (events and documents)** are not considered core conceptual entities and are therefore not the focus of the model design. They are included because: 
    *	they may be available in electronic format in EHR systems, even if not systematically;
    *	they help identify the **source of information** or the **basis of a clinical decision**.
*	To avoid unnecessary complexity, the conceptual diagrams connect blue shapes only to the main concept or attribute they inform, indicating possible EHR sources. 
*	Although the conceptual model supports concurrent cancer conditions, the initial phase considers **only one cancer condition at a time** to limit modelling complexity.

### Temporal Representation

The first release of the model explicitly preserves all temporal information.

The model collects dates for all entities and creates new progression records for each time point instead of overwriting existing ones, even when the observed values remain unchanged.

This approach ensures an accurate longitudinal representation of the cancer journey and supports retrospective analyses, research use cases, and temporal reasoning.

### Concepts Excluded from the First Release

Working group discussions identified additional concepts that were intentionally excluded from the first release. These concepts represent **candidate areas for future extensions**.

Examples include:

- Treatment Plan
- Clinical Trials participation
- Quality of Life (QoL) and Patient Reported Outcome Measures (PROMs)
- Adverse Events, Late Effects, and Toxicities
- Risk and Environmental factors, Genomic Predisposition, Familiarity
- Genomics and advanced Biomarker models

These topics require dedicated scoping and discussion and will be addressed in future iterations of the model.

### From Conceptual Model to Logical Model and Implementations

The conceptual model does not stand alone.

Together with the Logical Model, it provides a shared semantic foundation for representing cancer-related information consistently across different contexts and use cases.

Within this Implementation Guide:

- a detailed definition of all concepts and attributes is provided in the [Glossary](glossary.html) page;
- the [cancer patient journey](journey.html) page describes a reference cancer journey used to guide and validate the conceptual model;
- the [example of model population](journey-data-evolution.html) page provides an illustrative example of how the conceptual and logical models can be instantiated over time;
- the [Logical Model](logicalmodels.html) refines the concepts introduced here by defining entities, attributes, relationships, and cardinalities.