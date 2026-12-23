## Overview

| **Element** | **Description** |
|---|---|
| **Actor** | [Example City Hospital](Organization-ps-deployer.html) (deployer), [Example Summary Software GmbH](Organization-ps-manufacturer.html) (manufacturer) and [Example Language Models Ltd.](Organization-ps-llm-provider.html) (LLM provider) |
| **Description** | A hospital uses a [Patient Summary Generator](Device-ps-summary-generator.html) that creates draft patient summaries. The generator uses a [large language model](Device-ps-language-model.html) (LLM) from another company. |
| **Trigger** | The hospital documents the AI system before it is used in patient care. |
| **Preconditions** | The manufacturer has provided the model card and the declaration of conformity. The LLM and its version are known. |
| **Result** | It can be traced which LLM the AI system uses and which organization is the manufacturer, the deployer and the LLM provider. |
{: .grid}

## Description

Use Case 3 shows how an AI system and a component inside it are documented as two separate Devices, and how the three organizations behind them are told apart. It covers only the Static System Context: it contains no AI output and no human oversight. It is a standalone example and is not part of the PoC pipeline. All data is synthetic.

### Usage chain

- **Generator → LLM:** the [generator](Device-ps-summary-generator.html) refers to its [definition](DeviceDefinition-ps-summary-generator-definition.html) (`Device.definition`), which names the [definition of the LLM](DeviceDefinition-ps-language-model-definition.html) in `hasPart`. The [LLM](Device-ps-language-model.html) refers to the same definition.
- **LLM → generator:** the LLM refers to the generator with `Device.parent`.

### Devices and organizations

| Device | Definition | `parent` | `manufacturer` | `owner` |
|---|---|---|---|---|
| [Patient Summary Generator](Device-ps-summary-generator.html) (Trust_AIDevice) | [Definition](DeviceDefinition-ps-summary-generator-definition.html), `hasPart` → definition of the LLM | – | [Example Summary Software GmbH](Organization-ps-manufacturer.html) | [Example City Hospital](Organization-ps-deployer.html) |
| [Example Clinical LLM](Device-ps-language-model.html) (Device) | [Definition](DeviceDefinition-ps-language-model-definition.html) | [Patient Summary Generator](Device-ps-summary-generator.html) | [Example Language Models Ltd.](Organization-ps-llm-provider.html) | [Example Language Models Ltd.](Organization-ps-llm-provider.html) |
{: .grid}

The hospital is the `owner` of the generator because it uses the system. The LLM provider is the `owner` of the LLM because it provides and maintains it. The rules for the roles are explained on the [Trust_AIDevice](StructureDefinition-trust-ai-device.html#roles) page.

## Related FHIR Resources

The following resources represent Use Case 3 in this IG. All of them belong to the [AI System with a Component Scenario](artifacts.html#3) example set.

| Context | Resource | Profile | Example |
|---|---|---|---|
| Static System Context | AI System | [Trust_AIDevice](StructureDefinition-trust-ai-device.html) | [ps-summary-generator](Device-ps-summary-generator.html) |
| Static System Context | Definition of the AI System | – | [ps-summary-generator-definition](DeviceDefinition-ps-summary-generator-definition.html) |
| Static System Context | Component (LLM) | – | [ps-language-model](Device-ps-language-model.html) |
| Static System Context | Definition of the Component | – | [ps-language-model-definition](DeviceDefinition-ps-language-model-definition.html) |
| Static System Context | Manufacturer | [Trust_AIOrganization](StructureDefinition-trust-ai-organization.html) | [ps-manufacturer](Organization-ps-manufacturer.html) |
| Static System Context | Deployer | [Trust_AIOrganization](StructureDefinition-trust-ai-organization.html) | [ps-deployer](Organization-ps-deployer.html) |
| Static System Context | LLM Provider | [Trust_AIOrganization](StructureDefinition-trust-ai-organization.html) | [ps-llm-provider](Organization-ps-llm-provider.html) |
| Static System Context | Model Card | [Trust_AIModelCard](StructureDefinition-trust-ai-model-card.html) | [ps-model-card](DocumentReference-ps-model-card.html) |
| Static System Context | Declaration of Conformity | – | [ps-conformity-declaration](DocumentReference-ps-conformity-declaration.html) |
{: .grid}
