### Regulatory Requirements

This profile is part of the **Static System Context** layer. It implements the following documentation requirements from the [Requirements Traceability](requirements.html) analysis.

| Requirement | Law / Source | Metadata Field | Static / Dynamic |
|---|---|---|---|
| [SYS-01](requirements.html#req-sys-01) | AI Act Annex IV 1 | System Name & Version | Static |
| [SYS-02](requirements.html#req-sys-02) | GDPR Art. 13 / AI Act Annex IV 1 | Manufacturer / Provider | Static |
| [SYS-03a](requirements.html#req-sys-03a) | AI Act Art. 47 | EU Declaration of Conformity | Static |
| [SYS-03b](requirements.html#req-sys-03b) | AI Act Art. 48 | Digital CE Marking & Notified Body ID | Static |
| [SYS-03c](requirements.html#req-sys-03c) | AI Act Art. 15 | Cybersecurity Status | Static |
| [SYS-07](requirements.html#req-sys-07) | AI Act Art. 13(3) | Expected Lifetime & Maintenance | Static |
| [SYS-11](requirements.html#req-sys-11) | AI Act Art. 49 | EU Database Registration ID | Static |
| [SYS-12](requirements.html#req-sys-12) | AI Act Art. 17 | QMS Certification | Static |
| [USE-01](requirements.html#req-use-01) | AI Act Art. 13 (3) / GDPR Art. 5 | Intended Purpose | Static |
| [LAW-04](requirements.html#req-law-04) | GDPR Art. 13(1)(f) / Art. 44 | Third-Country Data Transfer | Static |
{: .grid}

#### Element Mapping

| Attribute | Logical Attribute | Card. (matrix) | Element(s) in this profile | Status | Notes |
|---|---|---|---|---|---|
| [SYS-01.1](requirements.html#sys-011) | System Name | 1..1 | [`Device.name`](StructureDefinition-trust-ai-device-definitions.html#Device.name) | ✅ Covered |  |
| [SYS-01.2](requirements.html#sys-012) | System Version | 1..1 | [`Device.version`](StructureDefinition-trust-ai-device-definitions.html#Device.version) | ✅ Covered |  |
| [SYS-02.1](requirements.html#sys-021) | Manufacturer Name | 1..1 | [`Device.manufacturer`](StructureDefinition-trust-ai-device-definitions.html#Device.manufacturer) | ✅ Covered |  |
| [SYS-02.2](requirements.html#sys-022) | Manufacturer Contact Details | 1..* | [`Device.contact`](StructureDefinition-trust-ai-device-definitions.html#Device.contact) | ⚠️ Partial | Can be stated, but is not required. |
| [SYS-03a](requirements.html#sys-03a) | EU Declaration of Conformity | 1..1 | [`Device.extension:conformityDeclaration`](StructureDefinition-trust-ai-device-definitions.html#Device.extension:conformityDeclaration) | ✅ Covered | Extension `trust-ai-conformity-reference` → DocumentReference of the declaration. Its content (Annex V) is out of scope; see the [extension page](StructureDefinition-trust-ai-conformity-reference.html). |
| [SYS-03b.1](requirements.html#sys-03b1) | CE Marking Flag | 1..1 | [`Device.property:ceMark`](StructureDefinition-trust-ai-device-definitions.html#Device.property:ceMark) | ✅ Covered |  |
| [SYS-03b.2](requirements.html#sys-03b2) | Notified Body ID | 0..1 | [`Device.property:notifiedBody`](StructureDefinition-trust-ai-device-definitions.html#Device.property:notifiedBody) | ✅ Covered |  |
| [SYS-03c](requirements.html#sys-03c) | Cybersecurity Status | 1..1 | [`Device.conformsTo`](StructureDefinition-trust-ai-device-definitions.html#Device.conformsTo) | ⚠️ Partial | No dedicated element; applied security standards can be listed in `conformsTo`, but a reference to the cybersecurity test report is not modelled. |
| [SYS-07.1](requirements.html#sys-071) | Expected Lifetime | 1..1 | [`Device.property:expectedLifetime`](StructureDefinition-trust-ai-device-definitions.html#Device.property:expectedLifetime) | ✅ Covered |  |
| [SYS-07.2](requirements.html#sys-072) | Maintenance Requirements | 1..1 | [`Device.conformsTo`](StructureDefinition-trust-ai-device-definitions.html#Device.conformsTo) | ✅ Covered | Maintenance and update requirements are part of the technical documentation. Also: [Trust_AIModelCard](StructureDefinition-trust-ai-model-card.html). |
| [SYS-11](requirements.html#sys-11) | EU Database Registration ID | 1..1 | [`Device.identifier:euDatabaseId`](StructureDefinition-trust-ai-device-definitions.html#Device.identifier:euDatabaseId) | ✅ Covered |  |
| [SYS-12](requirements.html#sys-12) | QMS Certification | 1..1 | [`Device.conformsTo`](StructureDefinition-trust-ai-device-definitions.html#Device.conformsTo) | ✅ Covered | QMS certification in `conformsTo`; the AI incident reporting contact supports the QMS. Also: [Trust_AIOrganization](StructureDefinition-trust-ai-organization.html). |
| [USE-01.1](requirements.html#use-011) | Medical Purpose Description | 1..1 | [`Device.property:intendedPurpose`](StructureDefinition-trust-ai-device-definitions.html#Device.property:intendedPurpose) | ✅ Covered |  |
| [USE-01.2](requirements.html#use-012) | Intended Target Population | 1..* | [`Device.property:targetPopulation`](StructureDefinition-trust-ai-device-definitions.html#Device.property:targetPopulation) | ✅ Covered |  |
| [LAW-04.1](requirements.html#law-041) | Third-Country Transfer Flag | 1..1 | [`Device.extension:dataTransfer`](StructureDefinition-trust-ai-device-definitions.html#Device.extension:dataTransfer) | ✅ Covered | Sub-extension `transferFlag`. |
| [LAW-04.2](requirements.html#law-042) | Destination Country | 0..* | [`Device.extension:dataTransfer`](StructureDefinition-trust-ai-device-definitions.html#Device.extension:dataTransfer) | ✅ Covered | Sub-extension `destinationCountry` (ISO 3166). |
{: .grid}

### What the Device represents

A Trust_AIDevice is the **AI system as the tool that is used**: the software and, where applicable, the hardware that belongs to it. It is the system with the intended purpose, the CE marking and the registration in the EU database.

A **component** inside the tool, for example a large language model (LLM) from another company, is a separate `Device`. It points to the tool with `Device.parent`. A component does not have to conform to Trust_AIDevice, because it usually has no CE marking, declaration of conformity or EU database registration as a high-risk AI system of its own.

The Provenance (`agent.who`) and the AuditEvent (`agent.who`, `source.observer`) always refer to the tool.

FHIR R5 has no element on `Device` that lists its components. The usage chain from the tool to a component is therefore stated in the definitions: the tool refers to its `DeviceDefinition` (`Device.definition`), which names each component in `hasPart`. The two directions are:

- **Tool → component:** `Device.definition` → `DeviceDefinition.hasPart` → `DeviceDefinition` of the component. It states which model, in which version, the tool uses.
- **Component → tool:** `Device.parent`. The components of a tool can also be found with the search `Device?parent=[id]`.

### Roles

Up to three organizations stand behind an AI system. Which role an organization has follows from the element that names it. No extension or role code is needed.

| Role | AI Act | Element | Example |
|---|---|---|---|
| **Manufacturer** of the AI system (German: *Hersteller*) | Provider of the AI system (*Anbieter*), Art. 3(3) | `manufacturer` (name) and `contact` (contact details) of the Trust_AIDevice; the organization can be linked with `DeviceDefinition.manufacturer` or as `author` of the [Trust_AIModelCard](StructureDefinition-trust-ai-model-card.html) | [ps-manufacturer](Organization-ps-manufacturer.html) |
| **Deployer** (*Betreiber*) | Deployer, Art. 3(4), with the obligations of Art. 26 | `owner` of the Trust_AIDevice | [ps-deployer](Organization-ps-deployer.html) |
| **Provider of a component**, for example an LLM (*Anbieter*) | Provider of the general-purpose AI model, Art. 3(3) and (63) | `manufacturer`, `contact` and `owner` of the component Device; also `DeviceDefinition.manufacturer` | [ps-llm-provider](Organization-ps-llm-provider.html) |
{: .grid}

`Device.owner` is the organization that is responsible for the Device. For the AI system in use, this is the deployer. For a component, it is the company that provides and maintains it.

The same organization can have more than one role, for example a hospital that develops its own AI system.

The AI Act uses *operator* as a general term for providers, deployers and others (Art. 3(8)). This IG therefore says *deployer* for the organization that uses the system.

### Example

[Use Case 3](use_case3.html) shows the usage chain and the roles with 2 Devices and 3 Organizations.
