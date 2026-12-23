# Design Rationale

This page explains why the profiles of this IG tighten cardinalities, restrict reference targets and add extensions. The reason for each **legally required** attribute is in the *Rationale* column of the [Requirements Traceability](requirements.html) matrix. This page covers the general rules and the **structural** constraints that do not come from the matrix.

Each constrained element also states why its cardinality is restricted, in its *Requirements* field, which is shown in the element definitions of the profile:

- Legal reasons: `<law and article> | <logical attribute> (<matrix ID>) | <cardinality>: <reason>`, for example `AI Act Art. 12 | Audit Trail (SYS-10.1) | 1..1: traceability and precise logging of the time of the AI event`. The reason follows the *Rationale* column of the matrix.
- Structural reasons: `Traceability chain | <cardinality>: <reason>`, for example `Traceability chain | 1..1: links the AI output to the patient`.
- Inside extensions: `Extension structure | 1..1: …` where a simple extension requires its value. The `value[x] 0..0` of complex extensions is required by FHIR itself and has no separate text.
- Where the cardinality equals base FHIR and the profile only flags the element as Must Support, the text says `(as in base FHIR)` and explains why the element is Must Support.

### Rules

1. **Legal requirements set the cardinality.** Where an element implements a logical attribute of the matrix, it takes the cardinality of that attribute (for example `1..1` for SYS-11, EU database registration). The *Requirements* field cites the article.
2. **Structurally mandatory elements close the traceability chain.** Elements with `1..1` or `1..*` cardinalities are required where the technical traceability chain would otherwise be incomplete. The chain runs from the AI output to the AI system and its documentation, to the patient, to the input data, to the human oversight and to the patient explanation. If one link is optional, the chain can break at that point.
3. **Clinical context is tightened only in specialized profiles.** Specialized profiles such as [Trust_AIObservation](StructureDefinition-trust-ai-observation.html) may require clinical context such as `subject`. The generic [TrustAIData](StructureDefinition-trust-ai-data.html) profile constrains only the AI marking, so that it can be applied to any resource, including anonymised data. The working group decided this on 2026-11-27, in line with HL7 Europe, which tightens cardinalities only where a specific use case needs it.
4. **References point to the profiles of this IG.** Where a reference must name the AI system, the reviewer or the responsible organization, it is restricted to the matching `Trust_AI*` profile. The referenced resource then also has to meet its own requirements. For example, the AI system in a Provenance must be a [Trust_AIDevice](StructureDefinition-trust-ai-device.html), which carries the model card, the declaration of conformity and the EU database registration.
5. **Fixed codes identify the kind of resource or slice.** Codes are fixed where they distinguish a resource or a slice from others, for example the model card type, the AI-generated flag or the contact purposes of an organization.
6. **Extensions only where FHIR R5 has no element.** See [Extensions](#extensions-why-not-a-core-element) below.
7. **Binding strengths follow the legal list.** A binding is `required` where the law or the underlying standard lists the possible values exhaustively, and `extensible` where the codes are defined by this IG. See [Binding strengths](#binding-strengths) below.

### Structural constraints

These constraints are not taken from the matrix. They make sure that the links of the traceability chain are present. Elements that base FHIR R5 already requires (for example `Provenance.target`, `Provenance.agent`, `AuditEvent.source`) are listed only if the profile restricts their type.

| Profile | Element | Base → Profile | Reason |
|---|---|---|---|
| [Trust_AIObservation](StructureDefinition-trust-ai-observation.html) | `subject` | 0..1 → 1..1 | Links the AI output to the patient. Only in the specialized profile (rule 3). |
| [Trust_AIObservation](StructureDefinition-trust-ai-observation.html) | `device` | 0..1 → 1..1, only Trust_AIDevice | Direct link from the AI output to the AI system that generated it. |
| [Trust_AIProvenance](StructureDefinition-trust-ai-provenance.html) | `recorded` | 0..1 → 1..1 | Time the provenance record was written; orders the records in the audit trail. |
| [Trust_AIProvenance](StructureDefinition-trust-ai-provenance.html) | `agent.who` | only Trust_AIDevice | Names the AI system that performed the processing. A human or operator agent is not modelled yet. |
| [Trust_AIProvenance](StructureDefinition-trust-ai-provenance.html) | `authorization[gdprArt6Basis]`, `authorization[gdprArt9Condition]` | `reference` 0..0, `concept` 1..1 | The legal basis is stated as a code, not as a reference to a document, so that it is machine-readable and the two slices can be told apart by their code system. |
| [Trust_AIProvenance](StructureDefinition-trust-ai-provenance.html) | `authorization[consent]` | `concept` 1..1 (fixed code), `reference` 1..1, only Trust_AIConsent | Links the processing to the patient's documented health data use preference; the fixed code tells this slice apart from the GDPR slices. |
| [Trust_AIAuditEvent](StructureDefinition-trust-ai-machine-execution-audit-event.html) | `source.observer`, `agent.who` | only Trust_AIDevice | The execution record is written by and about the AI system. |
| [Trust_AIAuditEvent](StructureDefinition-trust-ai-machine-execution-audit-event.html) | `entity[outputData]` | 0..* → 1..* | Links the execution record to the output it produced, so the log can be matched to the result. |
| [Trust_AIHumanOversightAssessment](StructureDefinition-trust-ai-human-oversight.html) | `date` | 0..1 → 1..1 | Time of the human decision, so it can be placed after the AI output in the audit trail. |
| [Trust_AIHumanOversightAssessment](StructureDefinition-trust-ai-human-oversight.html) | `artifact[x]` | only Reference | The assessment points to the AI output resource it reviewed. |
| [Trust_AIPatientExplanation](StructureDefinition-trust-ai-patient-explanation.html) | `subject` | 0..1 → 1..1, only Patient | The patient who received the explanation. |
| [Trust_AIPatientExplanation](StructureDefinition-trust-ai-patient-explanation.html) | `sender` | 0..1 → 1..1, only Trust_AIPractitioner | The person who gave the explanation, with documented qualifications. |
| [Trust_AIConsent](StructureDefinition-trust-ai-consent.html) | `date` | 0..1 → 1..1 | Shows which preference was in force when an AI output was generated. |
| [Trust_AIModelCard](StructureDefinition-trust-ai-model-card.html) | `type` | 0..1 → 1..1, fixed `model-card` | Tells the model card apart from the other documents of the AI system, such as the declaration of conformity or the DPIA. |
| [Trust_AIModelCard](StructureDefinition-trust-ai-model-card.html) | `date` | 0..1 → 1..1 | Shows which version of the documentation was valid when an output was generated. |
| [Trust_AIModelCard](StructureDefinition-trust-ai-model-card.html) | `content.attachment.title`, `contentType` | 0..1 → 1..1 | The documentation is referenced by URL (SYS-05); title and content type let a reader open it. |
| [Trust_AIModelCard](StructureDefinition-trust-ai-model-card.html) | `content.attachment.data` | 0..1 → 0..0 | The documentation is referenced, not embedded, so the maintained version at the URL stays the only source. |
| [Trust_AIDevice](StructureDefinition-trust-ai-device.html) | `owner` | 0..1 → 1..1, only Trust_AIOrganization | Names the deployer, who is responsible for the use of the AI system and for human oversight (AI Act Art. 26). |
| [Trust_AIOrganization](StructureDefinition-trust-ai-organization.html) | `name` | 0..1 → 1..1 | Names the legal entity that is accountable for the AI system. |
{: .grid}

### Extensions: why not a core element

Every extension of this IG carries information for which FHIR R5 has no element. Some extensions only record a statement and do not prove it; their limits are listed here and in the description of each extension.

| Extension | Missing in FHIR R5 | Limit |
|---|---|---|
| [Model Card Reference](StructureDefinition-ext-model-card.html) | `Device` cannot reference its documentation. | – |
| [Conformity Declaration Reference](StructureDefinition-trust-ai-conformity-reference.html) | `Device` cannot reference its declaration of conformity. | The content of the declaration is out of scope. |
| [Third-Country Data Transfer](StructureDefinition-third-country-data-transfer.html) | `Device` has no element for data transfers. | Does not establish whether the transfer is lawful under the GDPR. |
| [Trust AI DPIA Reference](StructureDefinition-trust-ai-dpia-reference.html) | `Organization` cannot reference documents. | – |
| [AI Performance Metrics](StructureDefinition-ai-performance-metrics.html) | `DocumentReference` has no structured content. | – |
| [AI Training Data Metadata](StructureDefinition-ai-training-data.html) | `DocumentReference` has no structured content. | – |
| [AI Retention Information](StructureDefinition-ai-retention-information.html) | `DocumentReference` has no structured content. | A duration alone does not say what is retained; the model card has to state it. |
| [AI Clinical Validation Status](StructureDefinition-ai-clinical-validation-status.html) | `DocumentReference` has no structured content. | Records the declared status; does not verify the validation. |
| [Usage Category](StructureDefinition-usage-category.html), [Secondary Use Purpose](StructureDefinition-secondary-use-purpose.html) | `Provenance` has no EHDS elements. | – |
| [Data Permit](StructureDefinition-data-permit.html) | `Provenance` has no EHDS elements. | Stores the permit identifier only; does not prove that the permit conditions were met. |
| [Case-Specific Indication](StructureDefinition-case-specific-indication.html) | `Provenance.why` is free text only. | Differs from the general intended purpose, which is documented on the Device and in the model card. |
| [Automated Decision-Making Flag](StructureDefinition-automated-decision-flag.html) | `Provenance` has no element for it. | `true` is not by itself a legal finding that GDPR Art. 22 applies. |
| [AI Trained System](StructureDefinition-trust-ai-trained-system.html) | `Practitioner.qualification` cannot name the system a training is for. | – |
| [Trust AI Log Integrity Signature](StructureDefinition-trust-ai-log-integrity.html) | `AuditEvent` has no signature element. | Holds a signature, not just a hash; verification depends on the signature format used. |
| [Patient AI Info Provided Flag](StructureDefinition-patient-ai-info-provided-flag.html) | `Communication` has no element for it. | – |
{: .grid}

### Binding strengths

- **required**: the law or the underlying standard lists the possible values exhaustively, so other values would not be valid.
- **extensible**: the codes are defined by this IG and do not come from the legal text, or the legal list is not exhaustive. Where no code fits, another code can be used.
- **example**: the value set shows only some of the codes that can occur.

The reason for each binding is also stated in the binding description of the element.

| Element | Value Set | Binding | Reason |
|---|---|---|---|
| [Third-Country Data Transfer](StructureDefinition-third-country-data-transfer.html) `destinationCountry` | ISO 3166-1 alpha-2 | required | Complete international standard for country codes; identifies the destination country unambiguously. |
| [Usage Category](StructureDefinition-usage-category.html) | [Usage Category](ValueSet-usage-category-vs.html) | required | Under the EHDS, use of electronic health data is either primary or secondary use; the two categories are exhaustive. |
| [Secondary Use Purpose](StructureDefinition-secondary-use-purpose.html), [AI Training Data Metadata](StructureDefinition-ai-training-data.html) `SecondaryUsePurpose` | [Secondary-Use Purpose](ValueSet-secondary-use-purpose-vs.html) | required | EHDS Art. 53(1)(a)–(f) lists the purposes of secondary use exhaustively. |
| [Trust_AIProvenance](StructureDefinition-trust-ai-provenance.html) `authorization:gdprArt6Basis` | [GDPR Article 6 Legal Basis](ValueSet-gdpr-art6-legal-basis-vs.html) | required | GDPR Art. 6(1)(a)–(f) lists the legal bases exhaustively. |
| [Trust_AIProvenance](StructureDefinition-trust-ai-provenance.html) `authorization:gdprArt9Condition` | [GDPR Article 9 Condition](ValueSet-gdpr-art9-condition-vs.html) | required | GDPR Art. 9(2)(a)–(j) lists the conditions exhaustively. |
| [TrustAIData](StructureDefinition-trust-ai-data.html) `meta.security:aiInvolvement` | [Trust AI Involvement](ValueSet-trust-ai-involvement-vs.html) | required | The codes are defined by this IG; the binding is required so that the marking of AI-generated output (AI Act Art. 50(2)) stays unambiguous and machine-readable. |
| [AI Performance Metrics](StructureDefinition-ai-performance-metrics.html) `metric.type` | [Trust AI Performance Metric](ValueSet-trust-ai-performance-metric-vs.html) | extensible | Classical evaluation measures defined by this IG; other metrics, such as benchmarks for large language models, can be stated. |
| [AI Clinical Validation Status](StructureDefinition-ai-clinical-validation-status.html) | [Trust AI Clinical Validation Status](ValueSet-trust-ai-clinical-validation-status-vs.html) | extensible | Status codes defined by this IG; AI Act Art. 13(3)(b)(ii) gives no list of validation statuses. |
| [AI Training Data Metadata](StructureDefinition-ai-training-data.html) `Category` | [Data Category](ValueSet-data-category-vs.html) | extensible | The codes represent the EHDS categories of electronic health data; the IG does not treat them as an exclusive list. |
| [AI Training Data Metadata](StructureDefinition-ai-training-data.html) `dataQuality` | [Trust AI Data Quality](ValueSet-trust-ai-data-quality-vs.html) | extensible | The codes follow the quality criteria of AI Act Art. 10(3); the article names further properties. |
| [Case-Specific Indication](StructureDefinition-case-specific-indication.html) | [Trust AI Case-Specific Indication](ValueSet-trust-ai-case-specific-indication-vs.html) | extensible | Indications defined by this IG. |
| [Trust_AIHumanOversightAssessment](StructureDefinition-trust-ai-human-oversight.html) `content.classifier` | [Trust AI Human Oversight Action](ValueSet-trust-ai-human-oversight-action-vs.html) | extensible | Oversight actions defined by this IG; AI Act Art. 14(4) gives no exhaustive list. |
| [Trust_AIConsent](StructureDefinition-trust-ai-consent.html) `regulatoryBasis` | [Trust AI Consent Regulatory Basis](ValueSet-trust-ai-consent-regulatory-basis-vs.html) | extensible | Codes defined by this IG for primary and secondary use under the EHDS; other provisions, for example of national law, can be stated. |
| [Trust_AIConsent](StructureDefinition-trust-ai-consent.html) `provision.purpose` | [Trust AI Consent Purpose](ValueSet-trust-ai-consent-purpose-vs.html) | extensible | Primary or secondary use and the purposes of secondary use; the base binding (PurposeOfUse) has no code for the training of AI systems. |
| [Trust_AIPractitioner](StructureDefinition-trust-ai-practitioner.html) `qualification.code` | [Trust AI Qualification Type](ValueSet-trust-ai-qualification-type-vs.html) | example | Contains only the code for the AI system-specific training; other qualifications come from national or professional code systems. |
{: .grid}

### Deviations from the matrix

In these cases the profile cardinality differs from the logical data model. They are open points for the working group.

| Attribute | Matrix | Profile |
|---|---|---|
| [SYS-02.2](requirements.html#sys-022) Manufacturer Contact Details | 1..* | `Device.contact` 0..* (as in base FHIR) |
| [SYS-08](requirements.html#sys-08) DPO Contact Details | 1..1 | `Organization.contact:dpo` 0..1 (GDPR Art. 13(1)(b) requires it only where a DPO is designated) |
| [SYS-10.1](requirements.html#sys-101) Execution Period | 1..1 | `AuditEvent.occurred[x]` 0..1 (start and end are required only if the period is present) |
| [SYS-12](requirements.html#sys-12) QMS Certification | 1..1 | `Device.conformsTo` 0..* |
| [USE-04](requirements.html#use-04) Case-Specific Indication | 1..* | `Provenance.extension:caseIndication` 1..1 |
| [HL-02.2](requirements.html#hl-022) System-Specific Training | 1..1 | slice `qualification:aiSystemTraining` 1..*, one entry per AI system |
| [HL-03.2](requirements.html#hl-032) Intervention Rationale | 0..1, 1..1 for an override | `content.summary` 0..1; the condition is not enforced |
| [LAW-07.2](requirements.html#law-072) Explanation Provided Ref. | 0..1 | `Communication.payload` 1..* |
| [LAW-07.3](requirements.html#law-073) Date of Explanation | 0..1 | `Communication.sent` 1..1 |
| [LAW-08](requirements.html#law-08) Log Integrity | 1..1 | `AuditEvent.extension:logIntegrity` 0..1 |
{: .grid}
