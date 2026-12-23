
The Implementation Guide defines profiles covering the complete lifecycle of AI-supported clinical decision making. They are organized into three architectural layers, plus one resource-independent profile for marking AI-generated content. Each profile page lists the [regulatory requirements](requirements.html) it implements. Why elements are mandatory or restricted is explained on the [Design Rationale](design-rationale.html) page.

| Layer | Profile | Base Resource |
|---|---|---|
| Static System Context | [Trust_AIDevice](StructureDefinition-trust-ai-device.html) | Device |
| Static System Context | [Trust_AIOrganization](StructureDefinition-trust-ai-organization.html) | Organization |
| Static System Context | [Trust_AIModelCard](StructureDefinition-trust-ai-model-card.html) | DocumentReference |
| AI Output Context | [Trust_AIObservation](StructureDefinition-trust-ai-observation.html) | Observation |
| AI Output Context | [Trust_AIProvenance](StructureDefinition-trust-ai-provenance.html) | Provenance |
| AI Output Context | [Trust_AIAuditEvent](StructureDefinition-trust-ai-machine-execution-audit-event.html) | AuditEvent |
| AI Output Context | [Trust_AIConsent](StructureDefinition-trust-ai-consent.html) | Consent |
| Clinical Decision Context | [Trust_AIHumanOversightAssessment](StructureDefinition-trust-ai-human-oversight.html) | ArtifactAssessment |
| Clinical Decision Context | [Trust_AIPractitioner](StructureDefinition-trust-ai-practitioner.html) | Practitioner |
| Clinical Decision Context | [Trust_AIPatientExplanation](StructureDefinition-trust-ai-patient-explanation.html) | Communication |
| AI Involvement Marking | [TrustAIData](StructureDefinition-trust-ai-data.html) | any Resource |
{: .grid}

## Static System Context

These profiles describe the AI system, responsible organizations, and technical documentation independently of a specific clinical execution.

### [Trust_AIDevice](StructureDefinition-trust-ai-device.html) (Device)

Represents the AI system as the tool that is used (software and, where applicable, hardware). A component inside it, for example a large language model, is a separate `Device` that points to the tool with `parent`. How the manufacturer, the deployer and the provider of a component are told apart is explained on the [profile page](StructureDefinition-trust-ai-device.html#roles).

It includes metadata such as:

- system name and version
- manufacturer (provider) and deployer
- EU database registration number
- CE marking and notified body
- intended purpose and target population
- expected lifetime
- applicable standards and QMS certification
- references to the model card and the EU Declaration of Conformity
- third-country data transfer

### [Trust_AIOrganization](StructureDefinition-trust-ai-organization.html) (Organization)

Represents organizations involved in the AI lifecycle, including manufacturers, deployers, and healthcare providers.

It contains the official contact of the legal entity and may also contain:

- the Data Protection Officer contact
- the AI incident reporting contact
- a reference to the Data Protection Impact Assessment (DPIA)

### [Trust_AIModelCard](StructureDefinition-trust-ai-model-card.html) (DocumentReference)

Represents model-card documentation and technical documentation.

It references the full technical documentation and instructions for use, and contains structured metadata regarding:

- performance metrics and bias disclosure
- training data provenance, EHDS data category, data permit, and data quality
- data retention
- clinical validation status

---

## AI Output Context

These profiles document the AI-generated output, its execution, and its legal traceability.

### [Trust_AIObservation](StructureDefinition-trust-ai-observation.html) (Observation)

Represents an AI-generated clinical finding. It references the patient and the AI system that generated it, records the time of generation, and carries a mandatory flag indicating AI origin.

AI outputs that are not Observations can be represented by any FHIR resource that is marked according to [TrustAIData](StructureDefinition-trust-ai-data.html), as shown in [Use Case 2](use_case2.html).

### [Trust_AIProvenance](StructureDefinition-trust-ai-provenance.html) (Provenance)

Documents the data lineage and the legal processing context of an AI output:

- the input data used and the AI system as agent
- the period of the AI processing activity
- the GDPR Art. 6 legal basis and the GDPR Art. 9 condition for processing health data
- the EHDS usage category (primary or secondary use) and, for secondary use, the purpose and the data permit
- the case-specific indication for using the AI system
- whether the decision was made solely by automated means (GDPR Art. 22)

### [Trust_AIAuditEvent](StructureDefinition-trust-ai-machine-execution-audit-event.html) (AuditEvent)

Documents the technical execution of the AI system: the execution period, the AI system as source and agent, the generated output, any reference databases used, and an optional integrity signature of the log entry.

### [Trust_AIConsent](StructureDefinition-trust-ai-consent.html) (Consent)

Documents the patient's situational preference on the processing of their data by or for AI systems, in particular the opt-out from secondary use under the EHDS (for example, no training of AI systems with their data). `decision` is the default for the scope given in `regulatoryBasis`, and each `provision` is an exception for a purpose, a period or specific data. A [Trust_AIProvenance](StructureDefinition-trust-ai-provenance.html) can name the preference that applied in `authorization:consent`. In primary use, documenting a preference is optional.

---

## Clinical Decision Context

These profiles document human oversight and patient communication.

### [Trust_AIHumanOversightAssessment](StructureDefinition-trust-ai-human-oversight.html) (ArtifactAssessment)

Represents the human review of an AI-generated output. It documents the reviewer, the oversight action (validation, override, or correction), the rationale, and any evidence shown to the reviewer.

### [Trust_AIPractitioner](StructureDefinition-trust-ai-practitioner.html) (Practitioner)

Represents the reviewing healthcare professional with their qualifications: the clinical specialty and, for each AI system they oversee, the completed system-specific training (when, until when, by whom, and for which Device).

### [Trust_AIPatientExplanation](StructureDefinition-trust-ai-patient-explanation.html) (Communication)

Documents the patient-facing explanation of an AI-supported clinical decision (AI Act Art. 86): the decision that is explained, the explanation content, when it was provided, and whether the patient was informed about the use of AI.

---

## AI Involvement Marking

### [TrustAIData](StructureDefinition-trust-ai-data.html) (Resource)

A resource-independent profile that marks any FHIR resource as AI-involved through a `meta.security` label from the [Trust AI Involvement Code System](CodeSystem-trust-ai-involvement-cs.html) (`ai-generated`, `ai-assisted`, `ai-reported`, `ai-asserted`). AI outputs without a dedicated profile, such as a DiagnosticReport, can thereby be documented with the same transparency pattern.
