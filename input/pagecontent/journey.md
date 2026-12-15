###	Introduction

A patient’s cancer journey is a longitudinal sequence of events driven by the availability and interpretation of clinical evidence. It begins when relevant evidence is identified, leads to the assertion and characterisation of a cancer condition, and continues through treatment, response assessment, and follow‑up over time.

Clinical evidence may derive from different contexts, including screening programmes, routine examinations, or investigations performed for reasons unrelated to cancer. The presence of symptoms is not required for the cancer journey to start. Clinical decisions along the cancer journey are based on the evaluation of evidence, on the observed response to treatment when a treatment has been administered, and on the resulting disease status.

Capturing **dates** consistently at each step of the journey is essential, as cancer care is inherently temporal. Evidence, assessments, and disease status must be interpreted in relation to specific time points in order to accurately reconstruct disease evolution for care continuity and for research and secondary use purposes.

### High‑level view of the cancer journey

At a high level, the cancer journey can be described as an **iterative, evidence driven process**, rather than as a simple linear pathway.

The following figure provides a high level representation of a typical cancer journey.

<div style="text-align:center;">
  <style>
    figure svg {
      display: block;
      max-width: 100%;
      height: auto !important;
      margin: 0 auto;
    }
  </style>
  <p></p>
  <figure>
    {% include overall-process.svg %}
    <figcaption><strong>Figure 1: the cancer patient journey</strong></figcaption>
  </figure>
  <p></p>
</div>

The journey usually begins with one or more sources of **clinical evidence** (e.g. imaging examinations, laboratory tests, biopsies). This evidence supports the **assertion of a cancer diagnosis**. In some cases, additional evidence may be required to further characterise the cancer condition, for example to refine cancer stage or tumour characteristics (e.g. tumour grade).

Once a cancer condition has been asserted, clinicians may decide to initiate a **treatment**. Treatments can occur in one or more episodes and may be of different types (i.e. surgery, radiotherapy, systemic treatment, active surveillance).

After a treatment has been delivered, new clinical **evidence** is collected. This post treatment evidence is required to support a **follow up visit**, during which the effect of the treatment is evaluated, the current status of the disease is determined and the next steps are defined. This cycle of **evidence collection → assessment → decision** may repeat multiple times over the course of the disease.

Follow-up visits are the clinical events through which this iterative process is carried out. They provide opportunities to evaluate the disease and patient status based on available evidence, and to make decisions about the continuation, modification, or conclusion of the cancer journey.

When a follow up visit occurs after a treatment episode, clinicians first evaluate the **overall treatment response**, based on available evidence. Treatment response reflects how the cancer condition has responded to the administered therapy (complete remission, partial remission, stable disease, progression). Based on the treatment response assessment, clinicians subsequently derive and record the **current disease status**, and the **status of the patient**.

When no treatment has been administered and the patient is under active monitoring, follow up visits support a **direct evaluation of disease status and patient status**, based on evidence, without an explicit treatment response assessment.

During follow up visits, disease status is evaluated using the concepts defined in the conceptual model (i.e. stable disease, partial remission, complete remission, progression, recurrence). Recurrence is identified only during follow up, after a remission has been documented, and reflects the re appearance of disease following an earlier disease free period.

At each follow up visit, **patient status** is also assessed by recording:
*	vital status (alive or dead),
*	the presence or absence of evidence of disease.

Based on follow up assessments, different outcomes are possible:
*	**Continuation of follow up**, through further monitoring visits or additional evidence collection;
*	**Initiation of additional treatment**, in response to stable disease, recurrence, or progression;
* **Follow-up end**, which may occur in one of the following cases:
  *	**Completion of active cancer follow up**, when the patient remains alive with no evidence of disease and, for the specific cancer type and clinical context, no further routine cancer specific follow up is considered necessary;
  *	**Death of the patient**.

Completion of active cancer follow up reflects a clinical decision that cancer specific monitoring is no longer required and does not imply the absence of general healthcare follow up for other conditions.

Although continued follow up is generally intended, **loss to follow up** may occur when a patient does not return for scheduled assessments. In these situations, the cancer journey does not formally conclude through a clinical outcome but instead reflects **missing information due to limited data availability**.

### Illustrative Example of a Typical Cancer Journey

The following example illustrates how the [European Cancer Common Conceptual Model](conceptualmodel.html) can be used to describe the evolution of a cancer condition throughout a patient's journey.

It is provided for explanatory purposes only and does not represent a clinical guideline or a recommended care pathway. Its purpose is to illustrate the main clinical events and transitions that may occur throughout a cancer journey, from diagnosis to treatment, follow-up, disease evolution, and final outcomes.

Figure 2 provides a simplified overview of the main steps in this journey.

<div style="text-align:center;">
  <p></p>
  <figure>
      {% include CancerJourney.svg %}
      <figcaption><strong>Figure 2: the cancer journey: overall flow</strong></figcaption>
  </figure>
  <p></p>
</div>

#### The overall journey

The example follows Mary, whose cancer journey begins with diagnostic investigations leading to the identification and characterisation of a cancer condition.

Following diagnosis, Mary undergoes initial treatment consisting of surgery and radiotherapy. Subsequent clinical diagnostic tests establish that the cancer is in complete remission.

During the following visits, complete remission is confirmed. However, a later diagnostic test identifies a loco-regional recurrence, leading to the initiation of a second treatment course based on systemic therapy.

Following this treatment, the disease is assessed as being in partial remission. During a subsequent follow-up visit, further disease progression is identified, with metastatic involvement.

Mary eventually dies, marking the end of the illustrated cancer journey.

This example highlights the iterative nature of cancer care, in which clinical evidence, assessments, and treatment decisions contribute to the ongoing evaluation of the disease and the patient's status.

Figure 3 describes this example where steps, relevant dates, and information collected or updated are highlighted.

<div style="overflow-x:auto; text-align:center;">
  <p></p>
  <figure>
    <a href="journeyOverview.png" target="_blank">
      <img src="journeyOverview.png" alt="Cancer Journey" style="height:45rem;">
    </a>
    <figcaption><strong>Figure 3: an example of a cancer patient journey [click to zoom]</strong></figcaption>
  </figure>
  <p></p>
</div>
<br/>

For a detailed representation of how the corresponding information is captured and evolves throughout this example, see [Data Evolution](journey-data-evolution.html).

The concrete representation of the example using the logical models is provided in the dedicated [Logical Model Example](journey-example.html) page.
