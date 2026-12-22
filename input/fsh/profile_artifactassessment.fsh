Profile: Trust_AIHumanOversightAssessment
Parent: ArtifactAssessment
Id: trust-ai-human-oversight
Title: "Trust AI Human Oversight Assessment"
Description: "An ArtifactAssessment profile documenting professional review of an AI-generated output, including whether the result was accepted, corrected, modified, or overridden."

// =======================================================
// WORKFLOW & STATUS
// =======================================================
* date 1..1 MS
* date ^short = "Date and time of human oversight assessment"
* date ^requirements = "Traceability chain | 1..1: time of the human decision, so it can be placed after the AI output in the audit trail"

// =======================================================
// TARGET ARTIFACT
// =======================================================
* artifactReference 1..1 MS
* artifactReference ^requirements = "Traceability chain | 1..1: the assessment points to the AI output resource it reviewed"
* artifact[x] ^short = "Reference to the AI-generated output"
* artifact[x] ^requirements = "Traceability chain | only Reference, 1..1: the assessment points to the AI output resource it reviewed"

// =======================================================
// HUMAN ACTOR & COMPETENCE (HL-01 (AI Act Art. 14 | Responsible Actor), HL-02(AI Act Art. 14 | Qualification of Actor))
// =======================================================
* content.author 1..1 MS
* content.author only Reference(Trust_AIPractitioner)
* content.author ^short = "Reference to the qualified human overseer"
* content.author ^requirements = "AI Act Art. 14(1), 14(5) | Responsible Actor & Qualification of Actor (HL-01, HL-02) | 1..1: identifies the human who made the final decision (accountability)"

// =======================================================
// INTERVENTION (HL-03 (AI Act Art. 14 | Type of Intervention))
// =======================================================
* content.classifier 1..1 MS 
* content.classifier from TrustAIHumanOversightActionVS (extensible)
* content.classifier ^binding.description = "Extensible: the oversight actions (validation, override, correction) are defined by this IG; AI Act Art. 14(4) gives no exhaustive list, so other forms of intervention can be stated."
* content.classifier ^short = "Human oversight action"
* content.classifier ^requirements = "AI Act Art. 14(4) | Type of Intervention (HL-03.1) | 1..1: structured documentation of the outcome of the human oversight"

* content.summary 0..1 MS
* content.summary ^short = "Clinical or technical rationale for the assessment"
* content.summary ^requirements = "AI Act Art. 14(4) | Intervention Rationale (HL-03.2) | 0..1: rationale for the decision; the matrix requires it for an override, which is not enforced yet"

// =======================================================
// EVIDENCE (HL-05 (AI Act Art. 14 | Case-Specific Interpretability Information))
// =======================================================
* content.relatedArtifact 0..*
* content.relatedArtifact ^short = "Supporting documentation or explainability evidence"
* content.relatedArtifact ^requirements = "AI Act Art. 14 | Case-Specific Interpretability Information"
