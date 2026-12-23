// =============================================================================
// 1. DEVICE EXTENSIONS
// Resource: Trust_AIDevice
// =============================================================================

// Used in: Trust_AIDevice
// Target resource: Trust_AIModelCard (DocumentReference)
// Purpose: Links the registered AI system to its associated model card or
// technical documentation.
Extension: Trust_AIModelCardLink
Id: ext-model-card
Title: "Model Card Reference"
Description: "References the model card that documents the AI system's intended purpose, limitations, performance, risks, and other relevant technical information."
Context: Device
* value[x] only Reference(Trust_AIModelCard)
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"


// Used in: Trust_AIDevice
// Target resource: Device
// Purpose: Documents whether use of the AI system involves a transfer of
// personal data to a third country or an international organisation and,
// where known, the destination country or countries.
//
// Note: The extension records transfer-related metadata. It does not by itself
// establish whether the transfer is lawful under the GDPR.
// ISO 3166 Country Codes?
Extension: ThirdCountryDataTransfer
Id: third-country-data-transfer
Title: "Third-Country Data Transfer"
Description: "Documents whether use of the AI system involves a transfer of personal data to a third country or an international organisation and identifies the destination country or countries where applicable. The extension records transfer-related metadata. It does not by itself establish whether the transfer is lawful under the GDPR."
Context: Device
* value[x] 0..0
* extension contains
    transferFlag 1..1 MS and
    destinationCountry 0..* MS
* extension[transferFlag] ^requirements = "GDPR Art. 13(1)(f) / Art. 44 | Third-Country Transfer Flag (LAW-04.1) | 1..1: data sovereignty; stated also when there is no transfer"
* extension[destinationCountry] ^requirements = "GDPR Art. 13(1)(f) / Art. 44 | Destination Country (LAW-04.2) | 0..*: only where data is transferred; needed to assess adequacy decisions"

* extension[transferFlag].value[x] only boolean
* extension[transferFlag].value[x] 1..1
* extension[transferFlag].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"

* extension[destinationCountry].value[x] only code
* extension[destinationCountry].value[x] 1..1
* extension[destinationCountry].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* extension[destinationCountry].valueCode from http://hl7.org/fhir/ValueSet/iso3166-1-2 (required)
* extension[destinationCountry].valueCode ^binding.description = "Required: ISO 3166-1 alpha-2 is a complete international standard for country codes, so the destination country is identified unambiguously."

// =============================================================================
// 2. MODEL CARD EXTENSIONS
// Resource: Trust_AIModelCard (DocumentReference)
// =============================================================================

// Used in: Trust_AIModelCard.extension[performance]
// Purpose: Represents one or more quantitative performance measures and
// optional free-text disclosures concerning bias, subgroup performance, or
// known evaluation limitations.
Extension: AIPerformanceMetrics
Id: ai-performance-metrics
Title: "AI Performance Metrics"
Description: "Documents quantitative performance measures and optional disclosures concerning bias, subgroup performance, or limitations of the evaluation."
Context: DocumentReference
* value[x] 0..0
* extension contains
    metric 1..* MS and
    biasDisclosure 0..* MS
* extension[metric] ^requirements = "AI Act Art. 13(3) | Metric Type & Value (QUAL-01.1, QUAL-01.2) | 1..*: at least one metric, for standardized evaluation and visible accuracy"
* extension[biasDisclosure] ^requirements = "AI Act Art. 13(3)(b)(v) | Target Group Performance (QUAL-04) | 0..*: fairness and disclosure of demographic bias, where known"

* extension[metric].value[x] 0..0
* extension[metric].extension contains
    type 1..1 and
    value 1..1
* extension[metric].extension[value] ^requirements = "AI Act Art. 13(3) | Metric Value (QUAL-01.2) | 1..1: each metric states exactly one value"
* extension[metric].extension[type] ^requirements = "AI Act Art. 13(3) | Metric Type Code (QUAL-01.1) | 1..1: each metric states exactly one type"

* extension[metric].extension[type].value[x] only CodeableConcept
* extension[metric].extension[type].value[x] 1..1
* extension[metric].extension[type].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* extension[metric].extension[type].valueCodeableConcept from TrustAIPerformanceMetricVS (extensible)
* extension[metric].extension[type].valueCodeableConcept ^binding.description = "Extensible: the metrics are defined by this IG and cover classical evaluation measures; other metrics, such as benchmarks for large language models, can be stated where no code fits."

* extension[metric].extension[value].value[x] only Quantity
* extension[metric].extension[value].value[x] 1..1
* extension[metric].extension[value].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"

* extension[biasDisclosure].value[x] only string
* extension[biasDisclosure].value[x] 1..1
* extension[biasDisclosure].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"


// Used in: Trust_AIModelCard.extension[clinicalValidationStatus]
// Purpose: States the documented validation stage of the AI system.
//
// Note: This extension records the declared status. It does not independently
// verify the quality, scope, or regulatory sufficiency of the validation.
Extension: AIClinicalValidationStatus
Id: ai-clinical-validation-status
Title: "AI Clinical Validation Status"
Description: "Records the documented validation status of the AI system, such as clinically validated, under clinical validation, technically validated only, or not clinically validated. The extension records the declared status. It does not verify the quality, scope or regulatory sufficiency of the validation."
Context: DocumentReference
* value[x] only CodeableConcept
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* valueCodeableConcept from TrustAIClinicalValidationStatusVS (extensible)
* valueCodeableConcept ^binding.description = "Extensible: the status codes are defined by this IG. AI Act Art. 13(3)(b)(ii) requires information on the tested and validated accuracy but gives no list of validation statuses."


// Used in: Trust_AIModelCard.extension[training]
// Purpose: Describes the origin and relevant governance characteristics of the
// data used to train or develop the AI system.
//
// Nested elements:
// - provenance: narrative description of data origin or provenance
// - Category: EHDS-related category of the source data
// - SecondaryUsePurpose: documented secondary-use purpose
// - Permit: identifier of a relevant permit, where applicable (QUAL-02c)
// - dataQuality: documented quality characteristic or assessment
Extension: AITrainingData
Id: ai-training-data
Title: "AI Training Data Metadata"
Description: "Documents the origin, relevant EHDS-related classifications, applicable permit identifiers, secondary-use purposes, and reported quality characteristics of data used to train or develop the AI system."
Context: DocumentReference
* value[x] 0..0
* extension contains
    provenance 1..1 MS and
    Category 0..* MS and
    SecondaryUsePurpose 0..* MS and
    Permit 0..* MS and
    dataQuality 0..* MS
* extension[SecondaryUsePurpose] ^requirements = "EHDS Art. 53(1) | Training Data Secondary Use Purpose (QUAL-02d) | 0..*: only where the training data were used under secondary use"
* extension[provenance] ^requirements = "AI Act Art. 10 | Data Provenance Description (QUAL-02a) | 1..1: data provenance, needed to assess training bias"
* extension[Category] ^requirements = "EHDS Art. 51 | EHDS Data Category (QUAL-02b) | 0..*: EHDS secondary use compliance"
* extension[Permit] ^requirements = "EHDS Art. 68 | Training Data Permit Ref. (QUAL-02c) | 0..*: legal authorization tracking, where a permit applies"
* extension[dataQuality] ^requirements = "EHDS Art. 78 | Data Quality Label (QUAL-03) | 0..*: mandatory only for publicly funded datasets (Art. 78(2)), otherwise voluntary (Art. 78(1))"
* extension[dataQuality] ^short = "Data quality label (mandatory if the dataset is publicly funded)"
* extension[dataQuality] ^comment = "EHDS Art. 78(2): a data quality and utility label is mandatory for datasets with electronic health data collected and processed with the support of Union or national public funding. For other datasets it is voluntary. The condition is not enforced, because the IG does not record how a dataset was funded."

* extension[provenance].value[x] only string
* extension[provenance].value[x] 1..1
* extension[provenance].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"

* extension[Permit].value[x] only Identifier
* extension[Permit].value[x] 1..1
* extension[Permit].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"

* extension[Category].value[x] only CodeableConcept
* extension[Category].value[x] 1..1
* extension[Category].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* extension[Category].valueCodeableConcept from DataCategoryVS (extensible)
* extension[Category].valueCodeableConcept ^binding.description = "Extensible: the codes represent the categories of electronic health data of the EHDS; the IG does not treat them as an exclusive list, so another code can be used where none fits."

* extension[dataQuality].value[x] only CodeableConcept
* extension[dataQuality].value[x] 1..1
* extension[dataQuality].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* extension[dataQuality].valueCodeableConcept from TrustAIDataQualityVS (extensible)
* extension[dataQuality].valueCodeableConcept ^binding.description = "Extensible: the codes follow the quality criteria of AI Act Art. 10(3) (relevant, representative, free of errors, complete). The article names further properties, so other characteristics can be stated with other codes."

* extension[SecondaryUsePurpose].value[x] only CodeableConcept
* extension[SecondaryUsePurpose].value[x] 1..1
* extension[SecondaryUsePurpose].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* extension[SecondaryUsePurpose].valueCodeableConcept from SecondaryUsePurposeVS (required)
* extension[SecondaryUsePurpose].valueCodeableConcept ^binding.description = "Required: EHDS Art. 53(1)(a)-(f) lists the purposes of secondary use exhaustively; other purposes are not permitted. The two sub-purposes of point (e), development and innovation (i) and algorithms (ii), have their own codes."


// Used in: Trust_AIModelCard.extension[privacy]
// Purpose: Records the documented retention duration relevant to AI-related
// data, outputs, logs, or technical documentation.
//
// Note: The applicable object of retention should be made explicit in the
// surrounding model-card content because a Duration alone does not state what
// is retained.
Extension: AIRetentionInformation
Id: ai-retention-information
Title: "AI Retention Information"
Description: "Documents the stated retention duration for AI-related data, outputs, logs, or documentation. A duration alone does not state what is retained, so the surrounding model card content has to name the object of retention."
Context: DocumentReference
* value[x] 0..0
* extension contains
    retention 1..1 MS
* extension[retention] ^requirements = "GDPR Art. 13(2) | Data Retention Period (LAW-06) | 1..1: storage limitation and data minimization"

* extension[retention].value[x] only Duration
* extension[retention].value[x] 1..1
* extension[retention].value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"


// =============================================================================
// 3. EHDS AND PROVENANCE EXTENSIONS
// Resource: Trust_AIProvenance
// =============================================================================

// Used in: Trust_AIProvenance.extension[usageCategory]
// Purpose: Distinguishes primary use from secondary use of electronic health
// data in the documented processing context.
Extension: UsageCategory
Id: usage-category
Title: "Usage Category"
Description: "Classifies the documented use of electronic health data as primary use or secondary use in the EHDS context."
Context: Provenance
* value[x] only CodeableConcept
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* valueCodeableConcept from UsageCategoryVS (required)
* valueCodeableConcept ^binding.description = "Required: under the EHDS, use of electronic health data is either primary or secondary use; the two categories are exhaustive."


// Used in: Trust_AIProvenance.extension[dataPermit]
// Purpose: Records the identifier of a data permit associated with secondary
// use, where such a permit is applicable.
//
// Note: The extension stores a permit identifier; it does not contain the full
// permit or prove that all permit conditions were satisfied.
Extension: DataPermit
Id: data-permit
Title: "Data Permit"
Description: "Records the identifier of an EHDS data permit associated with the documented secondary use, where applicable. The extension stores the permit identifier only. It does not contain the permit or prove that all permit conditions were met."
Context: Provenance
* value[x] only Identifier
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"


// Used in: Trust_AIProvenance.extension[secondaryUsePurpose]
// Purpose: Records one or more documented purposes for secondary use of
// electronic health data.
Extension: SecondaryUsePurpose
Id: secondary-use-purpose
Title: "Secondary Use Purpose"
Description: "Records the documented purpose for secondary use of electronic health data in the EHDS context."
Context: Provenance
* value[x] only CodeableConcept
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* valueCodeableConcept from SecondaryUsePurposeVS (required)
* valueCodeableConcept ^binding.description = "Required: EHDS Art. 53(1)(a)-(f) lists the purposes of secondary use exhaustively; other purposes are not permitted. The two sub-purposes of point (e), development and innovation (i) and algorithms (ii), have their own codes."


// Used in: Trust_AIProvenance
// Resource: Provenance (for generlized Data) and Observation (for specialized Data)
// Purpose: Records the patient- and encounter-specific clinical reason for
// applying the AI system.
//
// Note: This is distinct from the general intended purpose of the AI system,
// which is documented at system or model-card level.
Extension: CaseSpecificIndication
Id: case-specific-indication
Title: "Case-Specific Indication"
Description: "Records the clinical indication or case-specific reason for applying the AI system in the documented patient context. This is distinct from the general intended purpose of the AI system, which is documented on the Device and in the model card."
Context: Provenance
* value[x] only CodeableConcept
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* valueCodeableConcept from TrustAICaseSpecificIndicationVS (extensible)
* valueCodeableConcept ^binding.description = "Extensible: the indications are defined by this IG; other clinical reasons for using the AI system can be stated where no code fits."


// Used in: Trust_AIProvenance
// Resource: Provenance (for generlized Data) and Observation (for specialized Data)
// Purpose: Indicates whether the documented result was used in a solely
// automated decision-making process.
//
// Note: A true value should not be interpreted in isolation as a definitive
// legal determination that GDPR Article 22 applies; that assessment depends on
// the full processing context and legal analysis.
Extension: AutomatedDecisionFlag
Id: automated-decision-flag
Title: "Automated Decision-Making Flag"
Description: "Indicates whether the documented AI-supported processing resulted in a decision made solely by automated means. A value of true is not by itself a legal finding that GDPR Art. 22 applies; that depends on the full processing context and legal analysis."
Context: Provenance
* value[x] only boolean
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"

// =============================================================================
// 5. HUMAN OVERSIGHT AND TRAINING EXTENSIONS
// =============================================================================

// Used in: Trust_AIPractitioner.qualification[aiSystemTraining]
// Resource: Practitioner.qualification
// Purpose: Names the AI system that a documented training qualification
// applies to, so that the training can be checked against the system whose
// output the practitioner reviewed.
Extension: AITrainedSystem
Id: trust-ai-trained-system
Title: "AI Trained System"
Description: "References the AI system for which the practitioner completed the system-specific training documented in this qualification."
Context: Practitioner.qualification
* value[x] only Reference(Trust_AIDevice)
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"


// =============================================================================
// 6. AUDIT EVENT EXTENSIONS
// =============================================================================

// Used in: Trust_AIAuditEvent.extension[logIntegrity]
// Resource: AuditEvent
// Purpose: Stores a digital signature that can support verification of the
// integrity and origin of the audit-event content.
//
// Note: A Signature may contain signature data and related metadata. It should
// not be described merely as a hash unless the implementation actually uses an
// appropriate signature format and verification process.
Extension: LogIntegritySignature
Id: trust-ai-log-integrity
Title: "Trust AI Log Integrity Signature"
Description: "Provides a digital signature and associated metadata to support verification of the integrity and origin of the AI execution audit record. The value is a signature with its metadata. It should not be described as a mere hash unless the implementation uses an appropriate signature format and verification process."
Context: AuditEvent
* value[x] only Signature
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* valueSignature.type 1..*
* valueSignature.type ^requirements = "AI Act Art. 12(3) | Log Integrity (LAW-08) | 1..*: states the kind of signature"
* valueSignature.when 1..1
* valueSignature.when ^requirements = "AI Act Art. 12(3) | Log Integrity (LAW-08) | 1..1: time of signing"
* valueSignature.sigFormat 1..1
* valueSignature.sigFormat ^requirements = "AI Act Art. 12(3) | Log Integrity (LAW-08) | 1..1: the signature format, needed to verify the signature"
* valueSignature.who only Reference(Device)
* valueSignature.data 1..1
* valueSignature.data ^requirements = "AI Act Art. 12(3) | Log Integrity (LAW-08) | 1..1: the signature itself"


// SYS-09 (GDPR Art. 35): Reference on the DPIA Document: Privacy risk management, GDPR accountability.
Extension: DPIAReference
Id: trust-ai-dpia-reference
Title: "Trust AI DPIA Reference"
Description: "Privacy risk management, GDPR accountability"
Context: Organization
* value[x] only Reference(DocumentReference)
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"


// SYS-03a (AI Act Art. 47): Reference on the EU Conformity Declaration: The EU declaration of conformity shall identify the high-risk AI system for which it has been drawn up
Extension: ConformityDeclarationReference
Id: trust-ai-conformity-reference
Title: "Conformity Declaration Reference"
Description: """
Reference from the AI system (Device) to its EU declaration of conformity (AI Act Art. 47), held as a DocumentReference.

The provider draws up one written, machine-readable, physical or electronically signed declaration for each high-risk AI system. It identifies the system and states that the system meets the requirements of Chapter III, Section 2 of the AI Act. Where other Union harmonisation legislation (e.g. the MDR) also requires a declaration, a single combined declaration covers all of it (Art. 47(3)). The provider keeps the declaration for **10 years** after the system has been placed on the market or put into service, keeps it up to date and gives it to the national competent authorities on request (Art. 47(1), (4); Art. 18(1)(e)).

AI Act Annex V lists the content of the declaration:

1. AI system name and type, and any additional unambiguous reference that allows the system to be identified and traced
2. Name and address of the provider or, where applicable, its authorised representative
3. A statement that the declaration is issued under the sole responsibility of the provider
4. A statement that the AI system conforms to the AI Act and, if applicable, to any other relevant Union law that requires a declaration of conformity
5. Where the system processes personal data, a statement that it complies with Regulations (EU) 2016/679 and (EU) 2018/1725 and Directive (EU) 2016/680
6. References to the harmonised standards or common specifications used, in relation to which conformity is declared
7. Where applicable, the name and identification number of the notified body, a description of the conformity assessment procedure performed and the identification of the certificate issued
8. Place and date of issue, name and function of the signatory, on whose behalf they signed, and the signature

**The content of the declaration is not part of this IG.** The IG only references the document. It does not model, validate or duplicate the content listed above. Some of the content also appears as structured data on [Trust_AIDevice](StructureDefinition-trust-ai-device.html) (see the table on the [extension page](StructureDefinition-trust-ai-conformity-reference.html)), but the signed declaration remains the authoritative source.
"""
Context: Device
* value[x] only Reference(DocumentReference)
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
* value[x] ^short = "The EU declaration of conformity (document only, content out of scope)"
* value[x] ^comment = "The referenced DocumentReference carries the declaration as a document (attachment or URL). Its content (AI Act Annex V) is not modelled in this IG. The provider keeps the declaration for 10 years after the system has been placed on the market or put into service (AI Act Art. 47(1))."


// LAW-01c (GDPR Art. 13): Documentation of whether patientfacing transparency information was provided.
Extension: PatientAIInfoProvidedFlag
Id: patient-ai-info-provided-flag
Title: "Patient AI Info Provided Flag"
Description: "This flag represents whether the patient has been informed about the AI-related processing activity"
Context: Communication
* value[x] only boolean
* value[x] 1..1
* value[x] ^requirements = "Extension structure | 1..1: a simple extension carries its information only in the value, so the value is required"
