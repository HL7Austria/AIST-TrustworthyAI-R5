### Regulatory Requirements

This profile is part of the **AI Output Context** layer. It implements the following documentation requirements from the [Requirements Traceability](requirements.html) analysis.

| Requirement | Law / Source | Metadata Field | Static / Dynamic |
|---|---|---|---|
| [LAW-09](requirements.html#req-law-09) | AI Act Art. 50(2) | AI-Generated Output Marking | Dynamic |
{: .grid}

#### Element Mapping

| Attribute | Logical Attribute | Card. (matrix) | Element(s) in this profile | Status | Notes |
|---|---|---|---|---|---|
| [LAW-09](requirements.html#law-09) | AI Involvement Marking | 1..* | [`meta.security:aiInvolvement`](StructureDefinition-trust-ai-data-definitions.html#Resource.meta.security:aiInvolvement) | ✅ Covered | TrustAIInvolvementVS. Also: [Trust_AIObservation](StructureDefinition-trust-ai-observation.html) (`interpretation:aiGeneratedFlag`). |
{: .grid}
