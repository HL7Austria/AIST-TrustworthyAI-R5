Profile: Trust_AIDevice
Parent: Device 
Id: trust-ai-device
Title: "Trust AI System Device"
Description: "A Device profile representing an AI system: the tool that is used, consisting of software and, where applicable, hardware. It includes system identification, versioning, intended purpose, and selected regulatory documentation metadata. A component inside the tool, for example a large language model from another company, is a separate Device that points to the tool with `Device.parent`."
// =======================================================
// 1. SYSTEM METADATA (SYS-01 (AI Act Annex IV | System Name & Version), SYS-02 (AI Act / GDPR | Manufacturer / Provider))
// =======================================================
* name 1..* MS
* name.value 1..1
* name.value ^requirements = "AI Act Annex IV | System Name & Version (SYS-01.1) | 1..1 (as in base FHIR): the name itself"
* name.value ^short = "System Name"
* name ^requirements = "AI Act Annex IV | System Name & Version (SYS-01.1) | 1..*: at least one name, for traceability and clear identification of the AI system"

* version 1..* MS
* version.value 1..1
* version.value ^requirements = "AI Act Annex IV | System Name & Version (SYS-01.2) | 1..1 (as in base FHIR): the version itself"
* version.value ^short = "System Version"
* version ^requirements = "AI Act Annex IV | System Name & Version (SYS-01.2) | 1..*: at least one version, for AI Act compliance, version control and lifecycle tracking"

// SYS-11 (AI Act Art. 49 | EU Database Registration)
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "type"
* identifier ^slicing.rules = #open

* identifier contains euDatabaseId 1..1 MS
* identifier[euDatabaseId].type 1..1
* identifier[euDatabaseId].type ^requirements = "Traceability chain | 1..1, fixed code: identifies the identifier as the EU database registration number, so the slice can be recognised"
* identifier[euDatabaseId].type = TrustAIIdentifierTypeCodeSystem#trust-ai-registration-number
* identifier[euDatabaseId].system 1..1
* identifier[euDatabaseId].system ^requirements = "AI Act Art. 49 | EU Database Registration (SYS-11) | 1..1: the namespace of the registration number, so that the number can be resolved"
* identifier[euDatabaseId].value 1..1
* identifier[euDatabaseId].value ^requirements = "AI Act Art. 49 | EU Database Registration (SYS-11) | 1..1: the registration number itself"
* identifier[euDatabaseId] ^short = "EU database registration number"

* identifier[euDatabaseId] ^definition = "The unique registration number assigned to the high-risk AI system in the official EU database (AI Act Art. 49)."
* identifier[euDatabaseId] ^requirements = "AI Act Art. 49 | EU Database Registration (SYS-11) | 1..1: traceability of the high-risk AI system and alignment with the public EU database; type, system and value are required so that the number can be resolved"
// =======================================================
// SYS-02.1 SYS-02.2 (AI Act / GDPR | Manufacturer / Provider)
// =======================================================
* manufacturer 1..1 MS
* manufacturer ^short = "Name of the manufacturer (provider under the AI Act)"
* manufacturer ^requirements = "GDPR Art. 13 / AI Act Annex IV | Manufacturer / Provider (SYS-02.1) | 1..1: accountability and identification of the provider"

// Only an Organization can be the owner. The owner is the deployer, not the manufacturer.
* owner only Reference(Trust_AIOrganization)
* owner 1..1 MS
* owner ^short = "Organization that uses the AI system under its authority (deployer)"
* owner ^comment = "The deployer under AI Act Art. 3(4), for example the hospital that runs the AI system. The manufacturer is stated in manufacturer, with its contact details in contact."
* owner ^requirements = "Traceability chain | 1..1: names the organization that is responsible for the use of the AI system and for human oversight (AI Act Art. 26)"

// =======================================================
// CONFORMITY, STANDARDS AND CERTIFICATIONS (SYS-12 (AI Act Art. 17 | QMS Certification), SYS-07.2 (AI Act Art. 13 | Operational Context & Maintenance))
// =======================================================
* conformsTo 0..* MS
* conformsTo ^requirements = "AI Act Art. 17 | QMS Certification (SYS-12) & AI Act Art. 13(3) | Maintenance Requirements (SYS-07.2) | 0..* (as in base FHIR), Must Support: lists the QMS certification and the applied standards; the matrix states 1..1 for SYS-12"
* conformsTo ^short = "Applicable standards and certifications"
* conformsTo.specification 1..1 MS
* conformsTo.specification ^short = "Standard, specification, or certification"
* conformsTo.specification ^requirements = "AI Act Art. 17 | QMS Certification & AI Act Art. 13 | Operational Context & Maintenance"

// =======================================================
// STATIC SYSTEM CHARACTERISTICS (SYS-03b (AI Act Art. 48 | CE Marking), SYS-07.1 (AI Act Art. 13 | Operational Context & Maintenance))
// =======================================================
* property ^slicing.discriminator.type = #value
* property ^slicing.discriminator.path = "type"
* property ^slicing.rules = #open

* property contains 
    ceMark 1..1 MS and 
    notifiedBody 0..1 MS and
    expectedLifetime 1..1 MS and
    intendedPurpose 1..1 MS and
    targetPopulation 1..* MS

* property[ceMark].type =
    TrustAISystemPropertyCodeSystem#ce-mark
* property[ceMark] ^requirements = "AI Act Art. 48 | CE Marking (SYS-03b.1) | 1..1: verification of legal market access"

* property[notifiedBody].type =
    TrustAISystemPropertyCodeSystem#notified-body-id
* property[notifiedBody] ^requirements = "AI Act Art. 48 | Notified Body ID (SYS-03b.2) | 0..1: only where a notified body was involved in the conformity assessment; certification tracking"

* property[expectedLifetime].type =
    TrustAISystemPropertyCodeSystem#expected-lifetime
* property[expectedLifetime] ^requirements = "AI Act Art. 13(3) | Expected Lifetime (SYS-07.1) | 1..1: lifecycle management and deprecation warnings"

* property[intendedPurpose].type =
    TrustAISystemPropertyCodeSystem#intended-purpose
* property[intendedPurpose] ^requirements = "AI Act Art. 13(3) / GDPR Art. 5 | Intended Purpose (USE-01.1) | 1..1: purpose limitation and definition of the clinical boundaries"

* property[targetPopulation].type =
    TrustAISystemPropertyCodeSystem#target-population
* property[targetPopulation] ^requirements = "AI Act Art. 13(3) / GDPR Art. 5 | Intended Target Population (USE-01.2) | 1..*: safe use and prevention of off-label use"


* property[ceMark] ^short = "CE marking status"
* property[intendedPurpose] ^short = "Intended purpose"
* property[targetPopulation] ^short = "Target population"
* property[expectedLifetime] ^short = "Expected system lifetime"
* property[notifiedBody] ^short = "Notified body identification number"

* extension contains Trust_AIModelCardLink named modelCard 1..1 MS
* extension[modelCard] ^short = "Reference to the AI model card"
* extension[modelCard] ^requirements = "AI Act Art. 13 | Operational Context & Maintenance | 1..1: the AI system has one current model card that carries its technical documentation"

// =======================================================
// DATA (LAW-04 (GDPR Art. 44 | Third-Country Transfer))
// =======================================================
* extension contains ThirdCountryDataTransfer named dataTransfer 1..1 MS
* extension[dataTransfer] ^short = "Third-Country Transfer Data"
* extension[dataTransfer] ^requirements = "GDPR Art. 13(1)(f) / Art. 44 | Third-Country Transfer (LAW-04) | 1..1: the transfer flag is always stated, also when there is no transfer, for data sovereignty"

// =======================================================
// SYS-03a (AI Act Art. 47 | EU Conformity Declaration): Reference on the EU Conformity Declaration
// =======================================================
* extension contains ConformityDeclarationReference named conformityDeclaration 1..1 MS
* extension[conformityDeclaration] ^short = "Reference to the EU Conformity Declaration"
* extension[conformityDeclaration] ^requirements = "AI Act Art. 47 | EU Declaration of Conformity (SYS-03a) | 1..1: verification of regulatory compliance"
* extension[conformityDeclaration] ^comment = "Only the reference to the declaration is in scope. Its content (AI Act Annex V) is not modelled; see the Conformity Declaration Reference extension for the required content and the 10-year retention."
