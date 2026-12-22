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
* name ^requirements = "AI Act Art. 14(1) | Responsible Actor (HL-01) | 1..*: identifies the human overseer (accountability)"

// =======================================================
// 2. QUALIFICATIONS (HL-02 (AI Act Art. 14 | Qualification of Actor))
// =======================================================
* qualification 2..* MS
* qualification ^short = "Clinical qualification and AI system-specific training of the human overseer"
* qualification ^requirements = "AI Act Art. 14(5) | Qualification of Actor (HL-02) | 2..*: at least the clinical specialty (HL-02.1) and one AI system-specific training (HL-02.2)"
* qualification.code from TrustAIQualificationTypeVS (example)
* qualification.code ^binding.description = "Example: the value set contains only the code for the AI system-specific training. Other qualifications, such as the clinical specialty, come from national or professional code systems."
* qualification ^slicing.discriminator.type = #value
* qualification ^slicing.discriminator.path = "code"
* qualification ^slicing.rules = #open
* qualification ^slicing.description = "Slice for the AI system-specific training; other qualifications (e.g. the clinical specialty) are not sliced"

* qualification contains aiSystemTraining 1..* MS

// HL-02.1: Clinical specialty: any qualification that is not the AI training (see trust-ai-practitioner-1)

// HL-02.2: AI system-specific training, one entry per AI system
* qualification[aiSystemTraining] ^short = "Completed training specific to an AI system"
* qualification[aiSystemTraining] ^requirements = "AI Act Art. 14(5) | System-Specific Training (HL-02.2) | 1..*: one entry per AI system the practitioner oversees, to ensure competence and reduce automation bias"
* qualification[aiSystemTraining].code = TrustAIQualificationTypeCodeSystem#ai-system-training
* qualification[aiSystemTraining].period MS
* qualification[aiSystemTraining].period ^short = "When the training was completed (start) and until when it is valid (end)"
* qualification[aiSystemTraining].period.start MS
* qualification[aiSystemTraining].issuer MS
* qualification[aiSystemTraining].issuer only Reference(Organization)
* qualification[aiSystemTraining].issuer ^short = "Organization that provided the training"
* qualification[aiSystemTraining].extension contains AITrainedSystem named trainedSystem 1..1 MS
* qualification[aiSystemTraining].extension[trainedSystem] ^short = "The AI system the training is for"
* qualification[aiSystemTraining].extension[trainedSystem] ^requirements = "AI Act Art. 14(5) | System-Specific Training (HL-02.2) | 1..1: names the AI system the training is for, so it can be checked against the system whose output was reviewed"


Invariant: trust-ai-practitioner-1
Description: "At least one qualification other than the AI system-specific training must state the clinical specialty of the human overseer."
Expression: "qualification.where(code.coding.where(system = 'http://example.org/fhir/trust-ai-transparency/CodeSystem/trust-ai-qualification-type-cs' and code = 'ai-system-training').exists().not()).exists()"
Severity: #error
