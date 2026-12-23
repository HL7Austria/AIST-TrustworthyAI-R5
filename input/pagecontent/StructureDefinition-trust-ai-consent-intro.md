### Regulatory Requirements

This profile is part of the **AI Output Context** layer. It implements the following documentation requirement from the [Requirements Traceability](requirements.html) analysis.

| Requirement | Law / Source | Metadata Field | Static / Dynamic |
|---|---|---|---|
| [LAW-05](requirements.html#req-law-05) | EHDS Art. 71 | Patient Opt-Out Flag | Dynamic |
{: .grid}

#### Element Mapping

| Attribute | Logical Attribute | Card. (matrix) | Element(s) in this profile | Status | Notes |
|---|---|---|---|---|---|
| [LAW-05](requirements.html#law-05) | Patient Opt-Out Flag | 1..1 | [`Consent.decision`](StructureDefinition-trust-ai-consent-definitions.html#Consent.decision), [`Consent.provision`](StructureDefinition-trust-ai-consent-definitions.html#Consent.provision) | ✅ Covered | `decision` is the default for the scope in `regulatoryBasis`; each `provision` is an exception. |
{: .grid}

### How to read a preference

The patient's preference is a default with exceptions, as defined for Consent in FHIR R5:

- `regulatoryBasis` sets the **scope**: secondary use (`ehds-secondary-use`) or primary use (`ehds-primary-use`) under the EHDS. It does not say whether the patient has opted out.
- `decision` is the **default** for that scope: `deny` means the patient has opted out, `permit` means they have not.
- Each `provision` is an **exception** to the default for a purpose (`provision.purpose`), a period (`provision.period`) or specific data (`provision.data`). This makes the opt-out situational.

| Example | Scope | Default | Exception | Meaning |
|---|---|---|---|---|
| [Opt-out from AI training](Consent-consent-ai-training-optout.html) | Secondary use | `permit` | purpose `algorithm-training-testing` | Secondary use is allowed, except training, testing and evaluating algorithms with the patient's data. |
| [Situational opt-out in primary use](Consent-consent-ai-primary-use-optout.html) | Primary use | `permit` | purpose `primary-use`, period 2026-04-01 to 2026-04-14 | AI-supported processing in care is allowed, except during one hospital stay. |
| Full opt-out from secondary use | Secondary use | `deny` | none | The patient's data are not used for secondary use. |
| Opt-out with an exception | Secondary use | `deny` | purpose `scientific-research` | Secondary use is not allowed, except for scientific research. |
{: .grid}

A [Trust_AIProvenance](StructureDefinition-trust-ai-provenance.html) can name the preference that applied to an AI processing step in `authorization:consent`, as in the example [dr-ai-provenance](Provenance-dr-ai-provenance.html).

### Primary use

In primary use, consent is not the legal basis for processing health data: processing for medical diagnosis and the provision of health care rests on GDPR Art. 9(2)(h). An opt-out in primary use exists only where national law provides it. Documenting a preference for primary use is therefore optional, and the link from the Provenance is 0..*.

### Scope

The profile documents the patient's declaration. It does not decide whether a planned processing is allowed, and it does not replace the consent management or the opt-out registers of a Member State.
