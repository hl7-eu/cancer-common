This page illustrates how the entities and relationships defined in the [European Cancer Common Conceptual Model](conceptualmodel.html) are instantiated and evolve over time along a cancer journey.

The purpose of this page is to show how the cancer journey is represented through the creation of multiple records of core concepts at different moments in time, and how these records are linked to support a faithful reconstruction of the patient's cancer history. The focus is therefore on **temporal evolution and traceability**, rather than on exhaustively describing all possible data elements.

In this representation, **previously instantiated records are not updated or overwritten** to reflect subsequent clinical assessments. Instead, each clinically relevant moment is captured through the creation of a new record reflecting the state of the disease, the patient, or a treatment at that specific point in time. This approach preserves the history of clinical assessments and supports both care continuity and secondary use.

The temporal dimension is essential to this representation. Evidence, assessments, disease status, and treatments are associated with the dates or periods relevant to the corresponding clinical events. A cancer journey may therefore involve multiple records created at different moments, including records that describe an unchanged disease status during successive follow-up visits.

The clinical context and sequencing of events underlying this data evolution are described in the [Cancer Patient Journey](journey.html) page. The concepts and relationships used in this representation are defined in the [Conceptual Model](conceptualmodel.html).

The following sections illustrate how entities and relationships are instantiated at selected key moments of the cancer journey, using schematic representations based on the conceptual model to highlight temporal consistency and traceability.

### Temporal Evolution and Traceability

A cancer journey is inherently temporal. Clinical evidence, assessments, treatments, and patient outcomes occur at specific moments or over defined periods. Capturing their temporal context is therefore essential to reconstructing the evolution of the cancer condition and the patient's status.

The example illustrates several aspects of this temporal evolution:

- **New records for successive assessments:** each clinically relevant assessment is represented by a new record, even when the disease status remains unchanged. For example, successive follow-up visits confirming complete remission result in distinct `ClinicalCancerProgression` and `FollowUp` records.
- **Distinct records for different types of information:** treatment response, disease status, and patient status are represented separately, even when they are assessed during the same follow-up visit.
- **Treatment periods:** treatments are represented as records with their own temporal information, such as start and end dates, rather than as instantaneous events.
- **Relationships across time:** records are linked to the relevant cancer condition, patient, clinical evidence, or previous disease progression, preserving the context in which assessments and treatment decisions occur.

As a result, the coexistence of multiple records does not necessarily indicate a change in the patient's clinical condition. It may also reflect successive assessments documenting the same status at different moments in time.

The following timeline provides an overview of the main moments and phases illustrated in this example.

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

This first phase illustrates the initial instantiation of cancer-related entities at the time of diagnosis and during the first treatment episode.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include CancerDataEvolution1.svg %}
      <figcaption><strong>Figure 1 Data evolution: Diagnosis + First Treatment (Date 0 - 3)</strong></figcaption>    
    </figure>
  <p></p>
 </div>

#### Date 0 – Cancer Condition Diagnosis

At **Date 0 (2018-05-01)**, a **CancerConditionAtDiagnosis** record (**CancerConditionAtDiagnosis1**) is created to capture information related to the cancer diagnosis, including tumour characteristics such as tumour grade, histology behaviour, and body site.

In line with the conceptual model, the CancerConditionAtDiagnosis entity supports multiple diagnostic dates, reflecting the fact that the diagnostic process may span different clinical events, including diagnostic visits, biopsies, laboratory reports, and imaging examinations.

In this illustrative example, the **imaging date is used as the reference Date 0**, corresponding to an MRI examination performed on **2018-05-01**. This choice is specific to this scenario, in which imaging represents the key element that triggered the diagnostic assessment.

A **CancerPatient** record (**CancerPatient1**) is also instantiated to represent the patient, capturing demographic information and comorbidities at diagnosis.

The diagnostic evidence is represented through an **Imaging** record (**Imaging1**), describing the MRI examination performed at Date 0. Based on this evidence, a **CancerStage** record (**CancerStage1**) is created to represent the clinical stage of the disease:

- `type` = Clinical
- `classificationType` = TNM
- `value` = T2, N0, M0

The CancerStage record (**CancerStage1**) is explicitly linked to the Imaging record (**Imaging1**), ensuring traceability between the staging assessment and the underlying diagnostic evidence.

At the end of Date 0, the CancerConditionAtDiagnosis, CancerPatient, Imaging, and clinical CancerStage records are instantiated as separate but interrelated entities, forming the basis for the subsequent evolution of the cancer journey.


#### Date 1 – Surgical Treatment and Pathological Staging

At **Date 1 (2018-06-12)**, the patient undergoes a surgical procedure with definitive intent. A **Surgery** record (**Surgery1**) is created to represent this treatment event, linked to both **CancerPatient1** (as subject) and **CancerConditionAtDiagnosis1** (as treatment target).

Following surgery, new pathological evidence becomes available. Instead of updating the existing clinical stage, a **new CancerStage record** (**CancerStage2**) is created to represent the pathological staging:

- `type` = Pathological
- `classificationType` = TNM
- `value` = T2, N1, M0

The pathological stage (**CancerStage2**) is explicitly linked to the surgical procedure (**Surgery1**) through which it was defined, while still referring to the same **CancerConditionAtDiagnosis1**.

The coexistence of clinical and pathological stages preserves the distinction between the two assessments and provides traceability to the evidence on which each was based.

#### Date 2–3 – Radiotherapy Course

Between **Date 2 (2018-09-10)** and **Date 3 (2018-10-12)**, the patient receives a course of radiotherapy with definitive intent, in a postoperative (adjuvant) setting.

This treatment is represented by a **Radiotherapy** record (**Radiotherapy1**), capturing:

- start and end dates;
- treatment intent;
- target body site.

The Radiotherapy record (**Radiotherapy1**) is linked to **CancerPatient1** as subject and to **CancerConditionAtDiagnosis1** as treatment target. Its temporal information represents the treatment course as a period rather than as an instantaneous event.

### Evidence + Overall Treatment Response (Complete Remission) (Date 4)

This second step represents the first **post treatment assessment** of the cancer journey and corresponds to the evaluation of the overall treatment response following the completion of the initial treatment course.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include CancerDataEvolution2.svg %}
      <figcaption><strong>Figure 2 Data evolution: Evidence + Overall Treatment Response (Complete Remission) (Date 4)</strong></figcaption>
    </figure>
  <p></p>
</div>

#### Date 4 – Evidence, Overall Treatment Response and Disease Status Assessment

At **Date 4 (2018-10-30)**, following the completion of surgery and radiotherapy, the patient undergoes a follow-up visit during which the response to the initial treatment strategy and the current disease status are assessed.

An **OverallCancerTreatmentResponse** record (**OverallCancerTreatmentResponse1**) is created to capture the response of the cancer condition to the treatments administered so far. In this example, the overall treatment response is assessed as:

- `treatmentResponseType` = Complete Remission
- `date` = 2018-10-30

The OverallCancerTreatmentResponse record is linked to **CancerConditionAtDiagnosis1**, associating the response assessment with the cancer condition being treated.

The current disease status is also recorded through a new **ClinicalCancerProgression** record (**ClinicalCancerProgression1**). In this example, the disease status is assessed as:

- `diseaseStatus` = Complete Remission
- `extentType` = Null
- `assertedDate` = 2018-10-30

This record is linked to the same **CancerConditionAtDiagnosis1**. Keeping the treatment response and the disease status in separate records preserves the distinction between the evaluation of treatment effectiveness and the assessment of the current state of the disease.

In parallel, the patient's status is captured through a new **FollowUp** record (**FollowUp1**), linked to **CancerPatient1**. At Date 4, the patient is documented as:

- `vitalStatus` = Alive
- `evidenceOfDisease` = No
- `date` = 2018-10-30

At the end of Date 4, three new records capture complementary aspects of the follow-up assessment: the overall treatment response, the current disease status, and the patient's status. Together, they document the outcome of the initial treatment course and provide a reference point for subsequent follow-up visits.

### Evidence + Follow-up Visits (Complete Remission) (Date 5 - 6)

This phase illustrates two subsequent follow-up visits after the initial assessment of complete remission. At both visits, the disease status remains unchanged and complete remission is confirmed.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include CancerDataEvolution3.svg %}
      <figcaption><strong>Figure 3 Data evolution: Evidence + Follow-up Visits (Complete Remission) (Date 5 - 6)</strong></figcaption>
    </figure>
  <p></p>
</div>

#### Date 5 – Evidence and Follow up Visit (Complete Remission)

At **Date 5 (2019-02-28)**, following additional diagnostic tests, the patient undergoes a follow-up visit to monitor the disease status in the absence of active treatment.

A new **ClinicalCancerProgression** record (**ClinicalCancerProgression2**) is created to document the assessment at this visit. The disease status remains:

- `diseaseStatus` = Complete Remission
- `extentType` = Null
- `assertedDate` = 2019-02-28

The record is linked to **CancerConditionAtDiagnosis1**, preserving the association with the same cancer condition.

In parallel, a new **FollowUp** record (**FollowUp2**) is created and linked to **CancerPatient1** to capture the patient's status at this visit:

- `vitalStatus` = Alive
- `evidenceOfDisease` = No
- `date` = 2019-02-28


#### Date 6 – Evidence and Follow up Visit (Complete Remission)

At **Date 6 (2019-05-30)**, the patient undergoes another follow-up visit supported by newly collected clinical evidence. Complete remission is confirmed again.

As at the previous visit, new **ClinicalCancerProgression** (**ClinicalCancerProgression3**) and **FollowUp** (**FollowUp3**) records are created to capture the disease assessment and the patient's status at this specific time point.

Although the clinical outcome remains unchanged, these records document the assessment performed on 2019-05-30, preserving the chronological history of the patient's follow-up visits.

### Evidence + Follow-up Visit (Disease Evolution - Recurrence) and Second Treatment (Date 7 - 9)

This phase illustrates the identification of a disease recurrence after a period of complete remission and the initiation of a new treatment course.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include CancerDataEvolution4.svg %}
      <figcaption><strong>Figure 4 Data evolution: Evidence + Follow-up Visit (Disease Evolution - Recurrence) + Second Treatment (Date 7 - 9)</strong></figcaption>
    </figure>
  <p></p>
</div>

#### Date 7 – Evidence and Follow up Visit (Recurrence)

At **Date 7 (2019-08-31)**, following diagnostic tests, the patient undergoes a follow-up visit during which a recurrence of the disease is identified.

A new **ClinicalCancerProgression** record (**ClinicalCancerProgression4**) is created to represent this change in disease status. In this example, the disease is assessed as:

- `diseaseStatus` = Recurrence
- `extentType` = Loco-regional
- `assertedDate` = 2019-08-31

This record is linked to **CancerConditionAtDiagnosis1**, preserving the association with the original cancer condition while documenting its evolution.

In parallel, a new **FollowUp** record (**FollowUp4**) is created to capture the patient's status at the same visit:

- `vitalStatus` = Alive
- `evidenceOfDisease` = Yes
- `date` = 2019-08-31

The FollowUp record is linked to **CancerPatient1**, capturing the patient-level outcome alongside the assessment of disease recurrence.

#### Date 8–9 – Second Treatment (Systemic Therapy)

Following the identification of the recurrence, clinicians decide to initiate a new treatment course.

Between **Date 8 (2019-09-10)** and **Date 9 (2019-12-16)**, the patient receives systemic treatment. This treatment episode is represented by a **SystemicTreatment** record (**SystemicTreatment1**), capturing:

- treatment type (e.g. chemotherapy);
- treatment intent (Definitive);
- start date (2019-09-10);
- end date (2019-12-16).

The SystemicTreatment record is linked to:

- **CancerPatient1**, as the subject of the treatment;
- **CancerConditionAtDiagnosis1**, as the treatment target;
- **ClinicalCancerProgression4**, representing the recurrence that prompted the new treatment course.

This explicit relationship links the treatment to the disease state in which it was initiated, preserving the clinical context of the second treatment episode.

### Evidence + Follow-up Visit (Partial Remission) (Date 10)

This phase illustrates the follow-up visit performed after the completion of the second treatment course, during which the response to systemic treatment and the current disease status are assessed.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include CancerDataEvolution5.svg %}
      <figcaption><strong>Figure 5 Data evolution: Evidence + Follow-up Visit (Partial Remission) (Date 10)</strong></figcaption>
    </figure>
  <p></p>
</div>

#### Date 10 – Evidence, Overall Treatment Response and Disease Status Assessment

At **Date 10 (2020-01-02)**, following diagnostic tests, the patient undergoes a follow-up visit to assess the outcome of the systemic treatment initiated after the documented recurrence.

An **OverallCancerTreatmentResponse** record (**OverallCancerTreatmentResponse2**) is created to capture the response to this second treatment course. In this example, the overall treatment response is assessed as:

- `treatmentResponseType` = Partial Remission
- `date` = 2020-01-02

The OverallCancerTreatmentResponse record is linked to **CancerConditionAtDiagnosis1** and explicitly refers to the previously recorded **ClinicalCancerProgression4**, representing the recurrence. This relationship associates the response assessment with the disease state documented before the second treatment course.

The current disease status is also recorded through a new **ClinicalCancerProgression** record (**ClinicalCancerProgression5**). In this example, the disease is assessed as:

- `diseaseStatus` = Partial Remission
- `extentType` = Loco-regional
- `assertedDate` = 2020-01-02

This new record documents the disease status at Date 10 without replacing the previous progression records.

In parallel, a new **FollowUp** record (**FollowUp5**) is created and linked to **CancerPatient1** to capture the patient's status at this visit:

- `vitalStatus` = Alive
- `evidenceOfDisease` = Yes
- `date` = 2020-01-02

At the end of Date 10, three records capture complementary aspects of the assessment: the partial response to the second treatment course, the current disease status, and the patient's status. Together, they document the outcome of the treatment initiated following recurrence and provide the basis for subsequent follow-up.

### Evidence + Follow-up Visit (Progression) and Patient's Death (Date 11 - 12) 

This final phase illustrates further disease progression during follow-up and the subsequent recording of the patient's death.

<div style="text-align:center;">
  <p></p>
    <figure>
      {% include CancerDataEvolution6.svg %}
      <figcaption><strong>Figure 6 Data evolution: Evidence + Follow-up Visit (progression) and Patient's Death (Date 11 - 12) </strong></figcaption>
    </figure>
  <p></p>
</div>

#### Date 11 – Evidence and Follow up Visit (Disease Progression)

At **Date 11 (2020-04-15)**, following diagnostic tests, the patient undergoes a follow-up visit during which further disease progression is identified.

A new **ClinicalCancerProgression** record (**ClinicalCancerProgression6**) is created to capture the updated disease status. In this example, the disease is assessed as:

- `diseaseStatus` = Progression
- `extentType` = Metastatic
- `assertedDate` = 2020-04-15

This record is linked to **CancerConditionAtDiagnosis1**, documenting the further evolution of the original cancer condition.

In parallel, a new **FollowUp** record (**FollowUp6**) is created and linked to **CancerPatient1** to capture the patient's status at the same visit:

- `vitalStatus` = Alive
- `evidenceOfDisease` = Yes
- `date` = 2020-04-15

#### Date 12 – Patient’s Death

At **Date 12 (2020-06-28)**, the patient's death is recorded through the creation of a new **FollowUp** record (**FollowUp7**). At this time point, the patient status is recorded as:

- `vitalStatus` = Dead
- `deathDate` = 2020-06-28
- `causeOfDeath` = specified if available
- `date` = 2020-06-28

No new **ClinicalCancerProgression** record is created at this stage, as death represents a **patient-level outcome** rather than a further assessment of disease status. This distinction preserves the separation between the evolution of the cancer condition and the patient's final outcome.

With the recording of the patient's death, the illustrated cancer journey concludes. All previously instantiated records remain preserved, allowing the longitudinal history to be reconstructed from diagnosis through disease assessments, treatments, follow-up visits, and final outcome.