Profile: Trust_AIProvenance
Parent: Provenance
Id: trust-ai-provenance
Title: "Trust AI Provenance"
Description: "A Provenance profile linking an AI-generated output to the contributing AI system, source data, and relevant processing or governance context."
// =======================================================
// TARGET and TIME (SYS-10.1 (AI Act Art. 12 | Audit Trail))
// =======================================================
* target 1..* MS
* target ^requirements = "Traceability chain | 1..* (as in base FHIR), Must Support: names the AI output the provenance record documents"
* target ^short = "Link to the generated AI clinical result"

* recorded 1..1 MS
* recorded ^short = "Time when the provenance record was created"
* recorded ^requirements = "Traceability chain | 1..1: time the provenance record was written; orders the records in the audit trail"

* occurred[x] only Period
* occurredPeriod 1..1 MS
* occurredPeriod.start 1..1 MS
* occurredPeriod.start ^requirements = "AI Act Art. 12 | Audit Trail (SYS-10.1) | 1..1: time of AI invocation"
* occurredPeriod.end 1..1 MS
* occurredPeriod.end ^requirements = "AI Act Art. 12 | Audit Trail (SYS-10.1) | 1..1: time of AI completion"
* occurredPeriod ^short = "Period of the activity that generated or influenced the target resource"
* occurredPeriod ^requirements = "AI Act Art. 12 | Audit Trail (SYS-10.1) | 1..1 with start and end: exact time of AI invocation and completion, for precise logging of the AI event"
* occurredPeriod.start ^short = "Start of the AI processing activity"
* occurredPeriod.end ^short = "End of the AI processing activity"

// =======================================================
// GDPR (LAW-01a (GDPR Art. 6 | Legal Basis (General)) & LAW-01b (GDPR Art. 9 | Health Data Exception))
// =======================================================
* authorization 1..* MS
* authorization ^requirements = "GDPR Art. 6(1) / Art. 9(2) | Legal Basis & Health Data Exception (LAW-01a, LAW-01b) | 1..*: holds the two required slices for the GDPR legal basis and the Art. 9 condition"
* authorization ^slicing.discriminator.type = #value
* authorization ^slicing.discriminator.path = "concept.coding.system"
* authorization ^slicing.rules = #open

* authorization contains 
    gdprArt6Basis  1..1 MS and 
    gdprArt9Condition  1..1 MS and
    consent 0..* MS

// LAW-01a (Article 6 | Legal Basis (General))
* authorization[gdprArt6Basis].reference 0..0
* authorization[gdprArt6Basis].reference ^requirements = "Traceability chain | 0..0: the legal basis is a code, not a document reference (see concept)"
* authorization[gdprArt6Basis].concept 1..1
* authorization[gdprArt6Basis].concept ^requirements = "Traceability chain | concept 1..1, reference 0..0: the legal basis is a code, not a document reference, so that it is machine-readable and the slices can be told apart by their code system"
* authorization[gdprArt6Basis].concept.coding 1..*
* authorization[gdprArt6Basis].concept.coding ^requirements = "Traceability chain | 1..*: the coding carries the code system that separates the slices"
* authorization[gdprArt6Basis].concept.coding.system = "http://example.org/fhir/trust-ai-transparency/CodeSystem/gdpr-art6-codesystem"
* authorization[gdprArt6Basis] from GDPRArt6LegalBasisVS (required)
* authorization[gdprArt6Basis] ^binding.description = "Required: GDPR Art. 6(1)(a)-(f) lists the legal bases for processing exhaustively."
* authorization[gdprArt6Basis] ^short = "Legal basis under GDPR Article 6"
* authorization[gdprArt6Basis] ^requirements = "GDPR Art. 6(1) | Legal Basis (LAW-01a) | 1..1: lawfulness of processing"

// LAW-01b (GDPR Art. 9 | Health Data Exception)
* authorization[gdprArt9Condition].reference 0..0
* authorization[gdprArt9Condition].reference ^requirements = "Traceability chain | 0..0: the condition is a code, not a document reference (see concept)"
* authorization[gdprArt9Condition].concept 1..1
* authorization[gdprArt9Condition].concept ^requirements = "Traceability chain | concept 1..1, reference 0..0: the condition is a code, not a document reference, so that it is machine-readable and the slices can be told apart by their code system"
* authorization[gdprArt9Condition].concept.coding 1..*
* authorization[gdprArt9Condition].concept.coding ^requirements = "Traceability chain | 1..*: the coding carries the code system that separates the slices"
* authorization[gdprArt9Condition].concept.coding.system = "http://example.org/fhir/trust-ai-transparency/CodeSystem/gdpr-art9-codesystem"
* authorization[gdprArt9Condition] from GDPRArt9ConditionVS (required)
* authorization[gdprArt9Condition] ^binding.description = "Required: GDPR Art. 9(2)(a)-(j) lists the conditions for processing special categories of personal data exhaustively."
* authorization[gdprArt9Condition] ^short = "Condition under GDPR Article 9 for processing health data"
* authorization[gdprArt9Condition] ^requirements = "GDPR Art. 9(2) | Health Data Exception (LAW-01b) | 1..1: lawfulness of processing health data as a special category of personal data"

// LAW-05 (EHDS Art. 71 | Patient Opt-Out Flag)
* authorization[consent].concept 1..1
* authorization[consent].concept.coding 1..*
* authorization[consent].concept.coding.system = "http://example.org/fhir/trust-ai-transparency/CodeSystem/trust-ai-consent-category-cs"
* authorization[consent].concept.coding.code = #health-data-use-preference
* authorization[consent].concept ^requirements = "Traceability chain | concept 1..1, fixed code: identifies the authorization as the patient's health data use preference, so the slice can be told apart by its code system"
* authorization[consent].reference 1..1
* authorization[consent] only CodeableReference(Trust_AIConsent)
* authorization[consent].reference ^requirements = "Traceability chain | 1..1, only Trust_AIConsent: points to the documented preference"
* authorization[consent] ^short = "Patient's health data use preference that applied, where documented"
* authorization[consent] ^requirements = "EHDS Art. 71 | Patient Opt-Out Flag (LAW-05) | 0..*: names the patient's health data use preference that applied to this processing; optional, because a preference is not always declared and is not required in primary use"

// =======================================================
// 3. AGENT (The Machine)
// =======================================================
* agent 1..* MS
* agent ^requirements = "Traceability chain | 1..* (as in base FHIR), Must Support: at least one agent names the AI system that performed the processing (agent.who)"
* agent.who only Reference(Trust_AIDevice)
* agent.who ^short = "AI system that performed the processing activity"
* agent.who ^requirements = "Traceability chain | only Trust_AIDevice: names the AI system that performed the processing"

// =======================================================
// INPUT DATEN TRACEABILITY (SYS-10.2 (AI Act Art. 12 | Audit Trail))
// =======================================================
* entity 1..* MS
* entity.role = #source 
* entity.what 1..1
* entity.what ^requirements = "AI Act Art. 12 | Audit Trail (SYS-10.2) | 1..1 (as in base FHIR): the input data resource itself"

* entity ^short = "Input data used to generate the AI output"
* entity.what ^short = "Source data processed by the AI system"
* entity ^requirements = "AI Act Art. 12 | Audit Trail (SYS-10.2) | 1..*: traceability of the inputs, needed for reproducibility and error analysis"

// =======================================================
// EHDS EXTENSIONS 
// LAW-03.1 (EHDS Art. 2(2)(d), (e) | Provenance Category)
// LAW-03.2 (EHDS Art. 68 | Data Permit Reference)
// LAW-03.3 (EHDS Art. 53(1) | Secondary Use Purpose)
// =======================================================
* extension contains
    UsageCategory named usageCategory 1..1 MS and
    SecondaryUsePurpose named secondaryUsePurpose 0..* MS and
    DataPermit named dataPermit 0..1 MS

* extension[usageCategory] ^short = "Primary or secondary use category"
* extension[usageCategory] ^requirements = "EHDS Art. 2(2)(d), (e) | Data Provenance (LAW-03.1) | 1..1: tracks the origin of the data and separates primary from secondary use"
* extension[secondaryUsePurpose] ^short = "Purpose of secondary use, where applicable"
* extension[secondaryUsePurpose] ^requirements = "EHDS Art. 53(1) | Secondary Use Purpose (LAW-03.3) | 0..*: only for secondary use"
* extension[dataPermit] ^short = "EHDS data permit, where applicable"
* extension[dataPermit] ^requirements = "EHDS Art. 68 | Data Permit Reference (LAW-03.2) | 0..1: only where a data permit applies; legal authorization tracking for secondary use"

// =======================================================
// 6. EXTENSIONS
// USE-04 (GDPR Art. 5 | Case-Specific Indication)
// Law-02 (GDPR Art. 22 | Automated Decision Flag)
// =======================================================

* extension contains
    CaseSpecificIndication named caseIndication 1..1 MS and
    AutomatedDecisionFlag named automatedDecision 1..1 MS

* extension[caseIndication] ^short = "Clinical reason for AI use"
* extension[caseIndication] ^requirements = "GDPR Art. 5(1) | Case-Specific Indication (USE-04) | 1..1: clinical justification and adherence to the intended purpose (purpose limitation); the matrix states 1..*"
* extension[automatedDecision] ^short = "Automated decision flag"
* extension[automatedDecision] ^requirements = "GDPR Art. 22 | Automated Decision Flag (LAW-02) | 1..1: always stated, to track the restrictions on automated decision-making"