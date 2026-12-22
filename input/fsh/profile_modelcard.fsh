Profile: Trust_AIModelCard
Parent: DocumentReference
Id: trust-ai-model-card
Title: "Trust AI Model Card"
Description: "A DocumentReference profile representing technical documentation about an AI system, such as intended use, limitations, risk-related information, performance-related information, and model documentation."

// =============================================================================
// DOCUMENT METADATA & TRACEABILITY
// =============================================================================

* status 1..1
* status ^requirements = "Traceability chain | 1..1 (as in base FHIR): shows whether the model card is the current one"
* status ^short = "Publication status of the model card"
* type 1..1 MS
* type = TrustAIArtifactTypeCodeSystem#model-card "AI Model Card"
* type ^short = "AI Model Card document type"
* type ^requirements = "Traceability chain | 1..1, fixed code: tells the model card apart from the other documents of the AI system, such as the declaration of conformity or the DPIA"

* date 1..1 MS
* date ^short = "Date of model card publication"
* date ^requirements = "Traceability chain | 1..1: shows which version of the documentation was valid when an output was generated"

// =======================================================
// CORE SUMMARY 
// (USE-02 (AI Act Art. 13 | Limitations & Contraindications), USE-03 (GDPR Art. 13 | Clinical Consequences), RISK-01 (AI Act Art. 9| Health & Rights Risks))
// =======================================================

* description 1..1 MS
* description ^short = "Summary of the AI model card"
* description ^definition = "High-level summary of the intended purpose, principal limitations, risks, performance, and operational considerations documented by the model card."
* description ^requirements = "AI Act Art. 13(3) / GDPR Art. 13(1) | Limitations, Clinical Consequences & Risks (USE-02, USE-03, RISK-02) | 1..1: one summary that makes the clinical impact, the limitations and the risks transparent"

// =======================================================
// STRUCTURED AI METADATA 
// QUAL-01 (AI Act Art. 13 | Performance Metrics) # DONE
// QUAL-02a (AI Act Art. 10 | Training Data Info) # DONE
// QUAL-03 (EHDS Art. 78 | Data Quality Label)
// QUAL-04 (AI Act Art. 13 | Target Group Performance) # DONE
// LAW-06 (GDPR Art. 13 | Data Retention Period) # DONE
// =======================================================
* extension contains 
    AIPerformanceMetrics named performance 1..1 MS and
    AITrainingData named training 1..1 MS and
    AIRetentionInformation named privacy 1..1 MS and
    AIClinicalValidationStatus named clinicalValidationStatus 1..1 MS

* extension[performance] ^short = "Performance metrics and bias information"
* extension[performance] ^requirements = "AI Act Art. 13(3) | Performance Metrics & Target Group Performance (QUAL-01, QUAL-04) | 1..1: one block that holds all metrics (metric 1..*), for standardized evaluation and visible accuracy"

* extension[training] ^short = "Training data provenance and EHDS metadata"
* extension[training] ^requirements = "AI Act Art. 10 | Training Data Info (QUAL-02a) | 1..1: data provenance, needed to assess training bias"

* extension[privacy] ^short = "Privacy and retention metadata"
* extension[privacy] ^requirements = "GDPR Art. 13(2) | Data Retention Period (LAW-06) | 1..1: storage limitation and data minimization"

* extension[clinicalValidationStatus] ^short = "Clinical validation status"
// QUAL-01.3 (AI Act Art. 13(3)(b)(ii) | Clinical Validation Status)
* extension[clinicalValidationStatus] ^requirements = "AI Act Art. 13(3)(b)(ii) | Clinical Validation Status (QUAL-01.3) | 1..1: shows on which validation basis the stated performance metrics rest"

// =======================================================
// TECHNICAL DOCUMENTATION 
// SYS-04 (AI Act Annex IV | Hardware/Software Interfaces)
// SYS-06 (AI Act Art. 13 | Explainability Aids)
// HL-04 (AI Act Art. 14 | Oversight Instructions)
// SYS-05 (AI Act Art. 11 | Technical Documentation)
// =======================================================
* content 1..* MS
* content ^requirements = "AI Act Art. 11 / Annex IV | Full Technical Documentation Ref. (SYS-05) | 1..* (as in base FHIR), Must Support: at least one attachment with the technical documentation"
* content.attachment 1..1 MS
* content.attachment.title 1..1 MS
* content.attachment.contentType 1..1 MS
* content.attachment.title ^requirements = "Traceability chain | 1..1: the documentation is referenced by URL; title and content type let a reader open it"
* content.attachment.contentType ^requirements = "Traceability chain | 1..1: the documentation is referenced by URL; title and content type let a reader open it"

* content.attachment.url 1..1 MS
* content.attachment.url ^requirements = "AI Act Art. 11 / Annex IV | Full Technical Documentation Ref. (SYS-05) | 1..1: points to the full technical documentation, for transparency"
* content.attachment.data 0..0
* content.attachment.data ^requirements = "Traceability chain | 0..0: the documentation is referenced, not embedded, so the maintained version at the URL stays the only source"
* content.attachment ^short = "Technical documentation and instructions for use"
* content.attachment ^definition = "Technical documentation or instructions for use containing intended purpose, limitations, risk information, required maintenance and support measures, maintenance frequency, and required software updates."
* content.attachment ^requirements = "AI Act Annex IV | Hardware/Software Interfaces & AI Act Art. 13 | Explainability Aids & AI Act Art. 14 | Oversight Instructions & AI Act Art. 11 | Technical Documentation"