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
Description: "Documents whether use of the AI system involves a transfer of personal data to a third country or an international organisation and identifies the destination country or countries where applicable."
Context: Device
* value[x] 0..0
* extension contains
    transferFlag 1..1 MS and
    destinationCountry 0..* MS

* extension[transferFlag].value[x] only boolean
* extension[transferFlag].value[x] 1..1

* extension[destinationCountry].value[x] only code
* extension[destinationCountry].value[x] 1..1
* extension[destinationCountry].valueCode from http://hl7.org/fhir/ValueSet/iso3166-1-2 (required)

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

* extension[metric].value[x] 0..0
* extension[metric].extension contains
    type 1..1 and
    value 1..1

* extension[metric].extension[type].value[x] only CodeableConcept
* extension[metric].extension[type].value[x] 1..1
* extension[metric].extension[type].valueCodeableConcept from TrustAIPerformanceMetricVS (extensible)

* extension[metric].extension[value].value[x] only Quantity
* extension[metric].extension[value].value[x] 1..1

* extension[biasDisclosure].value[x] only string
* extension[biasDisclosure].value[x] 1..1


// Used in: Trust_AIModelCard.extension[clinicalValidationStatus]
// Purpose: States the documented validation stage of the AI system.
//
// Note: This extension records the declared status. It does not independently
// verify the quality, scope, or regulatory sufficiency of the validation.
Extension: AIClinicalValidationStatus
Id: ai-clinical-validation-status
Title: "AI Clinical Validation Status"
Description: "Records the documented validation status of the AI system, such as clinically validated, under clinical validation, technically validated only, or not clinically validated."
Context: DocumentReference
* value[x] only CodeableConcept
* value[x] 1..1
* valueCodeableConcept from TrustAIClinicalValidationStatusVS (extensible)


// Used in: Trust_AIModelCard.extension[training]
// Purpose: Describes the origin and relevant governance characteristics of the
// data used to train or develop the AI system.
//
// Nested elements:
// - provenance: narrative description of data origin or provenance
// - Category: EHDS-related category of the source data
// - SecondaryUsePurpose: documented secondary-use purpose
// - Permit: identifier of a relevant permit, where applicable (QUAL-02b)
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

* extension[provenance].value[x] only string
* extension[provenance].value[x] 1..1

* extension[Permit].value[x] only Identifier
* extension[Permit].value[x] 1..1

* extension[Category].value[x] only CodeableConcept
* extension[Category].value[x] 1..1
* extension[Category].valueCodeableConcept from DataCategoryVS (extensible)

* extension[dataQuality].value[x] only CodeableConcept
* extension[dataQuality].value[x] 1..1
* extension[dataQuality].valueCodeableConcept from TrustAIDataQualityVS (extensible)

* extension[SecondaryUsePurpose].value[x] only CodeableConcept
* extension[SecondaryUsePurpose].value[x] 1..1
* extension[SecondaryUsePurpose].valueCodeableConcept from SecondaryUsePurposeVS (required)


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
Description: "Documents the stated retention duration for AI-related data, outputs, logs, or documentation."
Context: DocumentReference
* value[x] 0..0
* extension contains
    retention 1..1 MS

* extension[retention].value[x] only Duration
* extension[retention].value[x] 1..1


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
* valueCodeableConcept from UsageCategoryVS (required)


// Used in: Trust_AIProvenance.extension[dataPermit]
// Purpose: Records the identifier of a data permit associated with secondary
// use, where such a permit is applicable.
//
// Note: The extension stores a permit identifier; it does not contain the full
// permit or prove that all permit conditions were satisfied.
Extension: DataPermit
Id: data-permit
Title: "Data Permit"
Description: "Records the identifier of an EHDS data permit associated with the documented secondary use, where applicable."
Context: Provenance
* value[x] only Identifier
* value[x] 1..1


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
* valueCodeableConcept from SecondaryUsePurposeVS (required)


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
Description: "Records the clinical indication or case-specific reason for applying the AI system in the documented patient context."
Context: Provenance
* value[x] only CodeableConcept
* value[x] 1..1
* valueCodeableConcept from TrustAICaseSpecificIndicationVS (extensible)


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
Description: "Indicates whether the documented AI-supported processing resulted in a decision made solely by automated means."
Context: Provenance
* value[x] only boolean
* value[x] 1..1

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
Description: "Provides a digital signature and associated metadata to support verification of the integrity and origin of the AI execution audit record."
Context: AuditEvent
* value[x] only Signature
* value[x] 1..1
* valueSignature.type 1..*
* valueSignature.when 1..1
* valueSignature.sigFormat 1..1
* valueSignature.who only Reference(Device)
* valueSignature.data 1..1


// SYS-09 (GDPR Art. 35): Reference on the DPIA Document: Privacy risk management, GDPR accountability.
Extension: DPIAReference
Id: trust-ai-dpia-reference
Title: "Trust AI DPIA Reference"
Description: "Privacy risk management, GDPR accountability"
Context: Organization
* value[x] only Reference(DocumentReference)
* value[x] 1..1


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
