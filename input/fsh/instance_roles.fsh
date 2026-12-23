// =======================================================
// Example: roles around an AI system (2 Devices, 3 Organizations)
//
// A hospital uses a patient summary generator. The generator is
// the tool that is used (Trust_AIDevice). It contains a large
// language model (LLM) from another company, which is a separate
// Device and points to the generator with Device.parent.
//
// Usage chain, generator -> LLM: Device.definition ->
// DeviceDefinition.hasPart -> DeviceDefinition of the LLM.
// (Device itself has no element that lists its parts.)
//
// - LLM provider: Device.owner of the LLM (provides and maintains it)
// - Manufacturer: Device.manufacturer and Device.contact of the
//   generator, linked as author of its model card (provider of the
//   AI system under the AI Act)
// - Deployer: Device.owner of the generator
//
// Not part of the PoC. All names are fictional.
// =======================================================

Instance: ps-llm-provider
InstanceOf: Trust_AIOrganization
Usage: #example
Title: "LLM Provider Organization: Example Language Models Ltd."
Description: "The fictional company that provides the large language model used inside the patient summary generator."
* active = true
* name = "Example Language Models Ltd."
* contact[officialContact].telecom[0].system = #email
* contact[officialContact].telecom[0].value = "contact@example-language-models.example"

Instance: ps-manufacturer
InstanceOf: Trust_AIOrganization
Usage: #example
Title: "Manufacturer Organization: Example Summary Software GmbH"
Description: "The fictional manufacturer of the patient summary generator. Under the AI Act it is the provider of the AI system."
* active = true
* name = "Example Summary Software GmbH"
* contact[officialContact].telecom[0].system = #email
* contact[officialContact].telecom[0].value = "contact@example-summary.example"
* contact[incident].name.text = "AI Incident Reporting Contact"
* contact[incident].telecom[0].system = #email
* contact[incident].telecom[0].value = "incidents@example-summary.example"

Instance: ps-deployer
InstanceOf: Trust_AIOrganization
Usage: #example
Title: "Deployer Organization: Example City Hospital"
Description: "The fictional hospital that hosts the patient summary generator and uses it in patient care."
* active = true
* name = "Example City Hospital"
* contact[officialContact].telecom[0].system = #email
* contact[officialContact].telecom[0].value = "contact@city-hospital.example"
* contact[dpo].name.text = "Data Protection Officer"
* contact[dpo].telecom[0].system = #email
* contact[dpo].telecom[0].value = "dpo@city-hospital.example"

Instance: ps-summary-generator
InstanceOf: Trust_AIDevice
Usage: #example
Title: "Device: Patient Summary Generator"
Description: "The AI system that the hospital uses. It creates draft patient summaries with the help of a large language model from another company."
* identifier[euDatabaseId].system = "http://example.org/fhir/sid/trust-ai-database"
* identifier[euDatabaseId].value = "trust-ai-SUMMARY-001"
* status = #active
* name[0].value = "Patient Summary Generator"
* name[0].type = #registered-name
* version[0].value = "2.1.0"
* manufacturer = "Example Summary Software GmbH"
* contact[0].system = #email
* contact[0].value = "contact@example-summary.example"
* definition = Reference(ps-summary-generator-definition)
* owner = Reference(ps-deployer)
* conformsTo[0].specification.text = "Synthetic quality management certification"
* property[ceMark].valueBoolean = true
* property[expectedLifetime].valueQuantity = 3 'a' "years"
* property[intendedPurpose].valueString = "Creates draft patient summaries from structured clinical data for review by a clinician"
* property[targetPopulation][0].valueCodeableConcept.text = "Adult inpatients"
* extension[dataTransfer].extension[transferFlag].valueBoolean = false
* extension[modelCard].valueReference = Reference(ps-model-card)
* extension[conformityDeclaration].valueReference = Reference(ps-conformity-declaration)

Instance: ps-language-model
InstanceOf: Device
Usage: #example
Title: "Device: Example Clinical LLM"
Description: "The large language model inside the patient summary generator. It is a component and not the AI system that is used, so it is a plain Device that points to the generator with `parent`."
* status = #active
* name[0].value = "Example Clinical LLM"
* name[0].type = #registered-name
* version[0].value = "4.0"
* manufacturer = "Example Language Models Ltd."
* owner = Reference(ps-llm-provider)
* contact[0].system = #email
* contact[0].value = "support@example-language-models.example"
* definition = Reference(ps-language-model-definition)
* parent = Reference(ps-summary-generator)

Instance: ps-summary-generator-definition
InstanceOf: DeviceDefinition
Usage: #example
Title: "Device Definition: Patient Summary Generator 2.1.0"
Description: "The manufacturer's definition of the patient summary generator. It states with `hasPart` that the generator uses the language model Example Clinical LLM."
* description = "Patient summary generator that uses the language model Example Clinical LLM 4.0."
* deviceName[0].name = "Patient Summary Generator"
* deviceName[0].type = #registered-name
* version[0].value = "2.1.0"
* manufacturer = Reference(ps-manufacturer)
* hasPart[0].reference = Reference(ps-language-model-definition)
* hasPart[0].count = 1

Instance: ps-language-model-definition
InstanceOf: DeviceDefinition
Usage: #example
Title: "Device Definition: Example Clinical LLM 4.0"
Description: "The LLM provider's definition of the language model that is part of the patient summary generator."
* description = "Large language model for processing clinical text."
* deviceName[0].name = "Example Clinical LLM"
* deviceName[0].type = #registered-name
* version[0].value = "4.0"
* manufacturer = Reference(ps-llm-provider)

Instance: ps-model-card
InstanceOf: Trust_AIModelCard
Usage: #example
Title: "Model Card: Patient Summary Generator"
Description: "The model card of the patient summary generator, including the language model it uses."
* status = #current
* date = "2026-05-01T10:00:00Z"
* author = Reference(ps-manufacturer)
* description = "Synthetic model card for a patient summary generator that uses the language model Example Clinical LLM 4.0."
* content[0].attachment.contentType = #text/html
* content[0].attachment.url = "https://example.org/model-card/patient-summary-generator"
* content[0].attachment.title = "Patient Summary Generator Model Card"
* extension[clinicalValidationStatus].valueCodeableConcept = TrustAIClinicalValidationStatusCodeSystem#not-clinically-validated "Not Clinically Validated"
* extension[performance].extension[metric][0].extension[type].valueCodeableConcept = TrustAIPerformanceMetricCodeSystem#accuracy "Accuracy"
* extension[performance].extension[metric][0].extension[value].valueQuantity = 0.9 '1' "1"
* extension[performance].extension[biasDisclosure][0].valueString = "No subgroup performance claim is made for this synthetic example."
* extension[training].extension[provenance].valueString = "Synthetic training-data description. The language model was trained by its provider and is used without further training."
* extension[privacy].extension[retention].valueDuration = 10 'a' "years"

Instance: ps-conformity-declaration
InstanceOf: DocumentReference
Usage: #example
Title: "Declaration of Conformity: Patient Summary Generator"
Description: "The declaration of conformity that the manufacturer has drawn up for the patient summary generator."
* status = #current
* content.attachment.title = "Declaration of Conformity: Patient Summary Generator"
