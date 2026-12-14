This example illustrates how the European Cancer Common Logical Model can be used to represent the information associated with a patient's cancer journey.

It complements the [Cancer Patient Journey](journey.html) and [Data Evolution](journey-data-evolution.html) pages by providing a concrete representation of the journey at the logical model level, through populated entities, attributes, and relationships.

The accompanying Excel file provides the detailed example, showing how logical model instances are created at different stages of the journey and how they are linked to represent the patient's clinical history.

The terminology codes and bindings used in the example, including SNOMED CT, ICD-O-3, and ICD-10, are illustrative only. They are intended to demonstrate possible representations and do not prescribe specific terminology bindings for implementations, which may vary according to local, national, or project requirements.

[Download the Logical Model Example](https://github.com/hl7-eu/cancer-common/raw/refs/heads/master/_sources/LogicalModelExample_v2.xlsx).

<div style="overflow-x:auto; text-align:center;">
  <p></p>
  <figure>
      {% include CancerJourneyTimeline.svg %}
      <figcaption>
          <strong>Overview of the Cancer Patient Journey timeline</strong>
      </figcaption>
  </figure>
  <p></p>
</div>

### Diagnosis + First Treatment (Date 0 - 3)

The initial phase of the example illustrates how the diagnosis and first treatment of a cancer condition are represented using the logical model.

The logical representation includes the following entities:

- **CancerPatient** and **CancerConditionAtDiagnosis**, representing the patient and the diagnosed cancer condition.
- **Imaging**, documenting the diagnostic investigations supporting the characterisation of the cancer.
- **CancerStage**, representing the clinical stage established during the diagnostic phase.
- A second **CancerStage** instance, representing the pathological stage established following surgery.
- **Surgery** and **Radiotherapy**, representing the initial treatment procedures.

The example uses terminology codes to illustrate how coded information can be represented. For instance, ICD-O-3 is used for tumour histology and primary site, while SNOMED CT codes illustrate imaging and treatment types. These codes are examples only and do not prescribe terminology bindings for implementations.

#### Representing Cancer Stage

The **CancerStage** entity supports the representation of different staging and grading systems. Its `stageValue` attribute allows one or more staging components to be recorded, while `classificationType` can identify the classification system being used.

For example, the TNM system is represented through multiple `stageValue` entries, corresponding to the T, N, and M components. In this case, `classificationType` is populated to indicate that the TNM classification is being used.

In this illustrative example, the values are represented using the `text` elements of the corresponding attributes (e.g. `classificationType.text`, `stageValue.code.text`, and `stageValue.value.text`). This simplified representation demonstrates the structure of the model without defining the complete terminology bindings required for TNM. Implementations should use appropriate coded representations according to their terminology requirements.

The distinction between clinical and pathological staging is also illustrated through separate **CancerStage** instances, preserving the context in which each assessment was established.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include journey-example-diagnosis.svg %}
      <figcaption><strong>Figure 1 Data evolution: from diagnosis to radiotherapy</strong></figcaption>
    </figure>
  <p></p>
</div>

### Evidence + Overall Cancer Treatment Response (Complete Remission) (Date 4)

At Date 4, the logical representation introduces three distinct entities to capture complementary aspects of the follow-up assessment:

- **OverallCancerTreatmentResponse**, representing the response of the cancer condition to the treatments administered so far. In this example, `treatmentResponseType` is populated with *Complete Remission*.
- **ClinicalCancerProgression**, representing the disease status at the time of assessment. Here, `diseaseStatus` is populated with *Complete Remission*, while `extentType` is left unpopulated.
- **FollowUp**, representing the patient's status. In this example, `vitalStatus` is *Alive* and `evidenceOfDisease` is *No*.

The **OverallCancerTreatmentResponse** and **ClinicalCancerProgression** instances are associated with **CancerConditionAtDiagnosis1**, while the **FollowUp** instance is associated with **CancerPatient1**.

This example illustrates the distinction between treatment response, disease status, and patient status. Although these aspects may be assessed during the same visit, they represent different information and are therefore captured through separate entities.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include journey-example-overalltreatmentresponse.svg %}
      <figcaption><strong>Figure 2 Data evolution: Evidence and Overall Cancer Treatment Response</strong></figcaption>
    </figure>
  <p></p>
</div>

### Evidence + Follow-up Visits (Complete Remission) (Date 5)

At Date 5, a new **ClinicalCancerProgression** instance (**ClinicalCancerProgression2**) and a new **FollowUp** instance (**FollowUp2**) are created to represent the follow-up assessment.

Both instances are linked respectively to **CancerConditionAtDiagnosis1** and **CancerPatient1**, preserving the distinction between disease status and patient status.

Although the clinical outcome is unchanged from the previous assessment, new instances are created to represent the information recorded at this follow-up visit.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include journey-example-followup1.svg %}
      <figcaption><strong>Figure 3 Data evolution: Evidence and Follow-up Visit (1)</strong></figcaption>
    </figure>
  <p></p>
</div>

### Evidence + Follow-up Visits (Complete Remission) (Date 6) 

At Date 6, a new **ClinicalCancerProgression** instance (**ClinicalCancerProgression3**) and a new **FollowUp** instance (**FollowUp3**) are created to represent the follow-up assessment.

Both instances are linked respectively to **CancerConditionAtDiagnosis1** and **CancerPatient1**, preserving the distinction between disease status and patient status.

Although the clinical outcome remains unchanged, these new instances document the assessment performed on 2019-05-30, preserving the chronological history of the patient's follow-up visits.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include journey-example-followup2.svg %}
      <figcaption><strong>Figure 4 Data evolution: Evidence and Follow-up Visit (2)</strong></figcaption>
    </figure>
  <p></p>
</div>

### Evidence + Follow-up Visits (Disease Evolution - Recurrence) (Date 7) 

At Date 7, a new **ClinicalCancerProgression** instance (**ClinicalCancerProgression4**) is created to represent the disease recurrence. It records the recurrence as loco-regional, while remaining associated with **CancerConditionAtDiagnosis1**.

In parallel, a new **FollowUp** instance (**FollowUp4**) is created and linked to **CancerPatient1**, capturing the patient's status at the same visit.

The example also illustrates the use of an ICD-O-3 code to represent the anatomical site associated with the recurrence.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include journey-example-followup3.svg %}
      <figcaption><strong>Figure 5 Data evolution: Evidence and Follow-up Visit (3)</strong></figcaption>
    </figure>
  <p></p>
</div>

### Second Treatment (Date 8 - 9)

Between Date 8 and Date 9, a new **SystemicTreatment** instance (**SystemicTreatment1**) is created to represent the second treatment course.

The instance captures the treatment type, intent, and duration. In this example, a SNOMED CT code is used to illustrate the representation of the systemic treatment type.

**SystemicTreatment1** is linked to:

- **CancerPatient1**, identifying the patient receiving the treatment;
- **CancerConditionAtDiagnosis1**, identifying the cancer condition being treated;
- **ClinicalCancerProgression4**, linking the treatment to the disease recurrence that prompted it.

This last relationship illustrates how the logical model can preserve the clinical context in which a treatment was initiated.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include journey-example-treatment.svg %}
      <figcaption><strong>Figure 6 Data evolution: Second Treatment</strong></figcaption>
    </figure>
  <p></p>
</div>

### Evidence + Follow-up Visit (Partial Remission) (Date 10)

At Date 10, three new instances are created to represent the follow-up assessment after the second treatment course:

- **OverallCancerTreatmentResponse** (**OverallCancerTreatmentResponse2**), representing the response to the systemic treatment, assessed as Partial Remission.
- **ClinicalCancerProgression** (**ClinicalCancerProgression5**), representing the current disease status, also assessed as Partial Remission.
- **FollowUp** (**FollowUp5**), representing the patient's status at this visit.

**OverallCancerTreatmentResponse2** is linked to **CancerConditionAtDiagnosis1** and explicitly refers to **ClinicalCancerProgression4**, which represents the recurrence preceding the second treatment course. This relationship associates the treatment response with the disease state that prompted the treatment.

The three instances capture complementary aspects of the assessment while preserving the distinction between treatment response, disease status, and patient status.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include journey-example-followup4.svg %}
      <figcaption><strong>Figure 7 Data evolution: Evidence and Follow-up Visit (4)</strong></figcaption>
    </figure>
  <p></p>
</div>

### Evidence + Follow-up Visit (Progression) (Date 11)

At Date 11, a new **ClinicalCancerProgression** instance (**ClinicalCancerProgression6**) is created to represent further disease progression, with metastatic involvement. It remains linked to **CancerConditionAtDiagnosis1**, preserving the association with the original cancer condition.

In parallel, a new **FollowUp** instance (**FollowUp6**) is created and linked to **CancerPatient1**, capturing the patient's status at the same visit.

The example also illustrates the use of an ICD-O-3 code to represent the anatomical site of metastatic involvement.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include journey-example-followup5.svg %}
      <figcaption><strong>Figure 8 Data evolution: Evidence and Follow-up Visit (5)</strong></figcaption>
    </figure>
  <p></p>
</div>

### Patient's Death (Date 12)

At Date 12, a new **FollowUp** instance (**FollowUp7**) is created and linked to **CancerPatient1** to record the patient's death.

The instance captures the patient's vital status, death date, and cause of death, if available. An ICD-10 code is used in this example to illustrate how the cause of death can be represented.

No new **ClinicalCancerProgression** instance is created at this stage, as death represents a patient-level outcome rather than a further assessment of disease status.

This distinction preserves the separation between the evolution of the cancer condition and the patient's final outcome.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include journey-example-death.svg %}
      <figcaption><strong>Figure 9 Data evolution: Patient Death</strong></figcaption>
    </figure>
  <p></p>
</div>