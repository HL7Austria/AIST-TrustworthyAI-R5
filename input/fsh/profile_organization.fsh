Profile: Trust_AIOrganization
Parent: Organization
Id: trust-ai-organization
Title: "Trust AI Responsible Organization"
Description: "An Organization profile representing an organization involved in manufacturing, providing, deploying, or operating an AI system, including relevant accountability and contact information."

// =======================================================
// ORGANIZATION IDENTIFICATION
// =======================================================

* name 1..1 MS
* name ^short = "Name of the legal entity"
* name ^requirements = "Traceability chain | 1..1: names the legal entity that is accountable for the AI system"

// =======================================================
// SLICING FÜR KONTAKTPERSONEN
// =======================================================

* contact ^slicing.discriminator.type = #value  
* contact ^slicing.discriminator.path = "purpose" 
* contact ^slicing.rules = #open

* contact contains
    officialContact 1..1 MS and
    dpo 0..1 MS and
    incident 0..1 MS

* contact[officialContact].purpose 1..1
* contact[officialContact].purpose ^requirements = "Traceability chain | 1..1, fixed code: identifies the contact as the official contact, so the slice can be recognised"
* contact[officialContact].purpose = http://terminology.hl7.org/CodeSystem/contactentity-type#ADMIN
* contact[officialContact].telecom 1..* MS
* contact[officialContact].telecom ^requirements = "GDPR Art. 13 / AI Act Annex IV | Manufacturer Contact Details (SYS-02.2) | 1..*: at least one way to reach the organization"
* contact[officialContact] ^short = "Official contact details of the legal entity"
* contact[officialContact] ^requirements = "GDPR Art. 13 / AI Act Annex IV | Manufacturer Contact Details (SYS-02.2) | 1..1 with telecom 1..*: GDPR transparency and incident reporting routing"

// SYS-08 (GDPR Art. 13 | DPO Contact Details): Data Protection Officer (DSGVO)
* contact[dpo].purpose 1..1
* contact[dpo].purpose ^requirements = "Traceability chain | 1..1, fixed code: identifies the contact as the data protection officer, so the slice can be recognised"
* contact[dpo].purpose = TrustAIContactPurposeCodeSystem#dpo "Data Protection Officer"
* contact[dpo].name 0..1 MS
* contact[dpo].name ^requirements = "GDPR Art. 13(1) | DPO Contact Details (SYS-08) | 0..1: at most one name for the contact; it is reached through telecom"
* contact[dpo].telecom 1..* MS
* contact[dpo].telecom ^requirements = "GDPR Art. 13(1) | DPO Contact Details (SYS-08) | 1..*: if a DPO contact is given, at least one way to reach it"
* contact[dpo] ^short = "Data Protection Officer"
* contact[dpo] ^requirements = "GDPR Art. 13(1) | DPO Contact Details (SYS-08) | 0..1: GDPR Art. 13(1)(b) requires the DPO contact only where a DPO is designated (Art. 37); the matrix states 1..1"

// SYS-12 (AI Act Art. 17 | QMS Certification): Additional operational governance: AI Incident Reporting Contact
* contact[incident].purpose 1..1
* contact[incident].purpose ^requirements = "Traceability chain | 1..1, fixed code: identifies the contact as the AI incident reporting contact, so the slice can be recognised"
* contact[incident].purpose = TrustAIContactPurposeCodeSystem#ai-incident-reporting "AI Incident Reporting Contact"
* contact[incident].name 0..1 MS
* contact[incident].name ^requirements = "AI Act Art. 17 | QMS Certification (SYS-12) | 0..1: at most one name for the contact; it is reached through telecom"
* contact[incident].telecom 1..* MS
* contact[incident].telecom ^requirements = "AI Act Art. 17 | QMS Certification (SYS-12) | 1..*: if an incident contact is given, at least one way to reach it"
* contact[incident] ^short = "AI Incident Reporting Contact"
* contact[incident] ^requirements = "AI Act Art. 17 | QMS Certification (SYS-12) | 0..1: optional contact that supports the quality management system"

// SYS-09 (GDPR Art. 35 | DPIA Reference): Reference on the DPIA Document: Privacy risk management, GDPR accountability.
* extension contains DPIAReference named DPIAReference 0..1 MS
* extension[DPIAReference] ^short = "Reference to the DPIA Document"
* extension[DPIAReference] ^requirements = "GDPR Art. 35 | DPIA Reference (SYS-09) | 0..1: a DPIA is required only where processing is likely to result in a high risk (Art. 35(1)); privacy risk management and GDPR accountability"