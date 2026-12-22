### Scope

This extension implements [SYS-03a](requirements.html#sys-03a) (AI Act Art. 47). It references the EU declaration of conformity of the AI system as a DocumentReference. The declaration is a signed legal document drawn up by the provider. Its content is **out of scope** for this IG: the IG neither models nor validates it.

The declaration covers the AI Act and, where the system is also a medical device, the MDR in one combined document (Art. 47(3)). The provider keeps it for 10 years after the system has been placed on the market or put into service (Art. 47(1), Art. 18(1)(e)).

### Annex V content and related elements in the IG

The table lists the content that AI Act Annex V requires in the declaration. Where the IG already holds related information as structured data, the table names the element. These elements are informative: they do not replace the declaration, and the IG does not check that they match it.

| Annex V | Required content | Related element in the IG |
|---|---|---|
| 1 | AI system name and type, unambiguous reference for identification and traceability | [`Device.name`](StructureDefinition-trust-ai-device-definitions.html#Device.name), [`Device.version`](StructureDefinition-trust-ai-device-definitions.html#Device.version), [`Device.identifier:euDatabaseId`](StructureDefinition-trust-ai-device-definitions.html#Device.identifier:euDatabaseId) |
| 2 | Name and address of the provider or its authorised representative | [`Device.manufacturer`](StructureDefinition-trust-ai-device-definitions.html#Device.manufacturer) (name only). The address is not modelled. |
| 3 | Statement that the declaration is issued under the sole responsibility of the provider | Declaration only |
| 4 | Statement of conformity with the AI Act and other relevant Union law | Declaration only. [`Device.property:ceMark`](StructureDefinition-trust-ai-device-definitions.html#Device.property:ceMark) records the CE marking (Art. 48), which is affixed after the conformity assessment. |
| 5 | Where personal data is processed, statement of compliance with GDPR, EUDPR and the Law Enforcement Directive | Declaration only |
| 6 | Harmonised standards or common specifications used | [`Device.conformsTo`](StructureDefinition-trust-ai-device-definitions.html#Device.conformsTo) can list applied standards. |
| 7 | Notified body name and number, conformity assessment procedure, certificate | [`Device.property:notifiedBody`](StructureDefinition-trust-ai-device-definitions.html#Device.property:notifiedBody) (identification number only). Name, procedure and certificate: declaration only. |
| 8 | Place and date of issue, signatory and function, on whose behalf, signature | Declaration only |
{: .grid}
