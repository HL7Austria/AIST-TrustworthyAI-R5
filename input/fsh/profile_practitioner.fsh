Profile: Trust_AIPractitioner
Parent: Practitioner
Id: trust-ai-practitioner
Title: "Trust AI Practitioner"
Description: "A Practitioner profile representing the human reviewer involved in the oversight of an AI-supported workflow, including the clinical qualification and the documented training for the specific AI system."

* obeys trust-ai-practitioner-1

// =======================================================
// 1. IDENTITY (HL-01 (AI Act Art. 14 | Responsible Actor))
// =======================================================
* name 1..* MS
* name ^short = "Name of the human overseer"
* name ^requirements = "AI Act Art. 14 | Responsible Actor"

// =======================================================
// 2. QUALIFICATIONS (HL-02 (AI Act Art. 14 | Qualification of Actor))
// =======================================================
* qualification 2..* MS
* qualification ^short = "Clinical qualification and AI system-specific training of the human overseer"
* qualification ^requirements = "AI Act Art. 14 | Qualification of Actor"
* qualification.code from TrustAIQualificationTypeVS (example)
* qualification ^slicing.discriminator.type = #value
* qualification ^slicing.discriminator.path = "code"
* qualification ^slicing.rules = #open
* qualification ^slicing.description = "Slice for the AI system-specific training; other qualifications (e.g. the clinical specialty) are not sliced"

* qualification contains aiSystemTraining 1..* MS

// HL-02.1: Clinical specialty: any qualification that is not the AI training (see trust-ai-practitioner-1)

// HL-02.2: AI system-specific training, one entry per AI system
* qualification[aiSystemTraining] ^short = "Completed training specific to an AI system"
* qualification[aiSystemTraining] ^requirements = "AI Act Art. 14 | Qualification of Actor"
* qualification[aiSystemTraining].code = TrustAIQualificationTypeCodeSystem#ai-system-training
* qualification[aiSystemTraining].period MS
* qualification[aiSystemTraining].period ^short = "When the training was completed (start) and until when it is valid (end)"
* qualification[aiSystemTraining].period.start MS
* qualification[aiSystemTraining].issuer MS
* qualification[aiSystemTraining].issuer only Reference(Organization)
* qualification[aiSystemTraining].issuer ^short = "Organization that provided the training"
* qualification[aiSystemTraining].extension contains AITrainedSystem named trainedSystem 1..1 MS
* qualification[aiSystemTraining].extension[trainedSystem] ^short = "The AI system the training is for"


Invariant: trust-ai-practitioner-1
Description: "At least one qualification other than the AI system-specific training must state the clinical specialty of the human overseer."
Expression: "qualification.where(code.coding.where(system = 'http://example.org/fhir/trust-ai-transparency/CodeSystem/trust-ai-qualification-type-cs' and code = 'ai-system-training').exists().not()).exists()"
Severity: #error
