// Extensions realising Ändpunkt-attributes from the attached logical model
// that have no direct home on the base R5 Endpoint resource. See mappings.html
// for the full element-by-element mapping and requirements.html for the
// requirements each extension satisfies.

// --- Ändpunkt.protokoll / interop-specs "tillgängliggör API ... följer API-specifikation" ---
//
// R5 Endpoint.payload has no `.profile` element to name the interoperability
// specification(s) a payload conforms to; that element is only being added in
// a future FHIR version (tracked upstream as Endpoint.payload.profile). This
// extension is our interim equivalent: a repeating canonical reference on
// Endpoint.payload naming each interoperability specification (e.g. a FHIR IG
// or profile) the payload/API supports. When servers upgrade to a FHIR
// version where Endpoint.payload.profile exists natively, this extension
// SHOULD be retired in favour of that element.
//
// Modelling decision: the logical model's "API" entity (Ändpunkt --
// tillgängliggör --> API -- följer --> API-specifikation) is realised as
// Endpoint.payload + this extension, rather than as a standalone resource.
// See "Avvikelser och tillägg" in mappings.html for the rationale, including
// why the per-API giltigFrom/giltigTom on "API" is *not* separately carried
// (Endpoint.period is used as the endpoint's single validity window instead).
Extension: TKEndpointPayloadProfile
Id: tk-endpoint-payload-profile
Title: "Stödd specifikation (payload profile)"
Description: "Kanonisk URL för en interoperabilitetsspecifikation (t.ex. en FHIR IG eller profil) som denna nyttolast/API stödjer. Motsvarar det kommande elementet Endpoint.payload.profile. Kan upprepas om nyttolasten stödjer flera specifikationer eller versioner."
Context: Endpoint.payload
* value[x] only canonical
* valueCanonical 1..1
* valueCanonical obeys tk-canonical-versioned
* valueCanonical ^short = "Kanonisk URL med version (url|version) till den stödda interoperabilitetsspecifikationen, se REQ-MDL-9"

// --- Ändpunkt.säkerhetsmetod ---
Extension: TKEndpointSecurityMethod
Id: tk-endpoint-security-method
Title: "Säkerhetsmetod"
Description: "Anger vilken säkerhetsmetod som skyddar åtkomst till ändpunkten (Ändpunkt.säkerhetsmetod i informationsunderlaget). Basresursen Endpoint saknar ett eget element för detta i R5."
Context: Endpoint
* value[x] only CodeableConcept
* valueCodeableConcept 1..1
* valueCodeableConcept from TKEndpointSecurityMethodVS (example)

// --- Ändpunkt.urlTillAuktorisationsserver ---
Extension: TKEndpointAuthorizationServerUrl
Id: tk-endpoint-authorization-server-url
Title: "URL till auktorisationsserver"
Description: "URL till den auktorisationsserver (t.ex. OAuth 2.0-token-endpoint) som klienter ska använda för att erhålla åtkomst till ändpunkten (Ändpunkt.urlTillAuktorisationsserver i informationsunderlaget). Relevant framför allt när Ändpunkt.säkerhetsmetod anger en OAuth 2.0-baserad metod."
Context: Endpoint
* value[x] only url
* valueUrl 1..1

// --- Rangordning mellan ändpunkter (lånat från NDH) ---
//
// Same shape and meaning as NDH's base-ext-endpoint-rank
// (http://hl7.org/fhir/us/ndh/StructureDefinition/base-ext-endpoint-rank):
// a positiveInt on Endpoint. NDH is an R4 IG for the US realm, so it is not
// a dependency of this IG; the extension is defined here with the same
// structure instead. NDH leaves the order unstated; this IG says that 1 is
// the most preferred.
Extension: TKEndpointRank
Id: tk-endpoint-rank
Title: "Rangordning"
Description: "Inbördes ordning mellan ändpunkter som kan användas för samma sak, t.ex. samma information via ett tjänstekontrakt och via FHIR, eller två anslutningsvägar till samma system. 1 är den mest föredragna. Ordningen gäller bland de ändpunkter som en organisation listar (Organization.endpoint). Motsvarar NDH:s extension base-ext-endpoint-rank. Se REQ-END-9."
Context: Endpoint
* value[x] only positiveInt
* valuePositiveInt 1..1
* valuePositiveInt ^short = "1 = mest föredragen"

// --- Verifieringsstatus (lånat från NDH) ---
//
// Same shape as NDH's base-ext-verification-status
// (http://hl7.org/fhir/us/ndh/StructureDefinition/base-ext-verification-status),
// with the same three codes in this IG's own code system (see
// valuesets/VerificationStatus.fsh).
Extension: TKEndpointVerificationStatus
Id: tk-endpoint-verification-status
Title: "Verifieringsstatus för ändpunkt"
Description: "Anger om uppgifterna om ändpunkten är verifierade. Motsvarar NDH:s extension base-ext-verification-status och använder samma koder. Se REQ-END-10."
Context: Endpoint
* value[x] only CodeableConcept
* valueCodeableConcept 1..1
* valueCodeableConcept from TKVerificationStatusVS (extensible)

// --- Aktör i en interoperabilitetsspecifikation ---
//
// Names the role (actor) in an interoperability specification that the API
// on this payload plays, as a canonical reference to the actor's definition:
// an ActorDefinition, or a CapabilityStatement in IGs that define their
// actors that way (most R4 IGs, e.g. the EU Health Data API IG's
// http://hl7.eu/fhir/health-data-api/CapabilityStatement/resource-access-provider-eu-api).
// Complements TKEndpointPayloadProfile, which names the specification
// itself, in the way NDH's base-ext-endpoint-ihe-specific-connection-type
// refines Endpoint.connectionType. Versioned like the other canonical
// references in this IG (REQ-MDL-9).
Extension: TKEndpointPayloadActor
Id: tk-endpoint-payload-actor
Title: "Aktör (payload actor)"
Description: "Kanonisk URL med version (url|version) till den aktör i en interoperabilitetsspecifikation som API:et på denna nyttolast uppfyller, t.ex. en ActorDefinition eller en CapabilityStatement som beskriver aktören. Kan upprepas om API:et uppfyller flera aktörer. Se REQ-END-11."
Context: Endpoint.payload
* value[x] only canonical
* valueCanonical 1..1
* valueCanonical only Canonical(ActorDefinition or CapabilityStatement)
* valueCanonical obeys tk-canonical-versioned
* valueCanonical ^short = "Kanonisk URL med version (url|version) till aktörens definition"
