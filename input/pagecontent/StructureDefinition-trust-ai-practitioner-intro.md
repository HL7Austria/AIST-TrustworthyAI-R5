### Regulatory Requirements

This profile is part of the **Clinical Decision Context (Human-in-the-Loop)** layer. It implements the following documentation requirements from the [Requirements Traceability](requirements.html) analysis.

| Requirement | Law / Source | Metadata Field | Static / Dynamic |
|---|---|---|---|
| [HL-01](requirements.html#req-hl-01) | AI Act Art. 14(1) | Responsible Actor (User) | Dynamic |
| [HL-02](requirements.html#req-hl-02) | AI Act Art. 14(5) | Qualification of Actor | Dynamic |
{: .grid}

#### Element Mapping

| Attribute | Logical Attribute | Card. (matrix) | Element(s) in this profile | Status | Notes |
|---|---|---|---|---|---|
| [HL-01](requirements.html#hl-01) | Actor Reference | 1..* | [`Practitioner.name`](StructureDefinition-trust-ai-practitioner-definitions.html#Practitioner.name) | ✅ Covered | The practitioner is referenced as `author` from [Trust_AIHumanOversightAssessment](StructureDefinition-trust-ai-human-oversight.html). |
| [HL-02.1](requirements.html#hl-021) | Actor Specialty Code | 1..* | [`Practitioner.qualification`](StructureDefinition-trust-ai-practitioner-definitions.html#Practitioner.qualification) | ✅ Covered | Invariant `trust-ai-practitioner-1`: at least one qualification other than the AI training states the clinical specialty. |
| [HL-02.2](requirements.html#hl-022) | System-Specific Training Flag | 1..1 | [`Practitioner.qualification:aiSystemTraining`](StructureDefinition-trust-ai-practitioner-definitions.html#Practitioner.qualification:aiSystemTraining) | ✅ Covered | One entry per AI system (1..*), with completion date and validity (`period`), training provider (`issuer`) and the [AI Trained System](StructureDefinition-trust-ai-trained-system.html) extension referencing the Device. |
{: .grid}

#### Why Practitioner and not PractitionerRole

The AI training is a qualification of the person, not of the position they hold in an organization, and `Practitioner.qualification` is the element FHIR provides for it. HL7 International also documents the human reviewer as a Practitioner. This profile therefore replaces the earlier PractitionerRole profile.
