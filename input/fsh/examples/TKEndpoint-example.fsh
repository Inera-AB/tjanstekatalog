Instance: TKEndpointExample
InstanceOf: TKEndpoint
Usage: #example
Title: "Exempel: teknisk ändpunkt i tjänstekatalogen"
Description: "Exempel på en teknisk ändpunkt som förvaltas av en organisation, tillgängliggör ett FHIR-API och skyddas med OAuth 2.0 client credentials."

* status = #active
* name = "Exempelregionens patientinformations-API"
* address = "https://api.exempelregionen.se/patientinformation/fhir"
* period.start = "2026-01-01"
* connectionType = http://terminology.hl7.org/CodeSystem/endpoint-connection-type#hl7-fhir-rest "HL7 FHIR"
* managingOrganization = Reference(TKOrganizationExample)
* extension[securityMethod].valueCodeableConcept = TKEndpointSecurityMethodCS#oauth2-client-credentials
* extension[authorizationServerUrl].valueUrl = "https://auth.exempelregionen.se/oauth2/token"
* extension[rank].valuePositiveInt = 1
* extension[verificationStatus].valueCodeableConcept = TKVerificationStatusCS#complete "Verifierad"
* payload.type = http://terminology.hl7.org/CodeSystem/endpoint-payload-type#any "Any"
* payload.extension[supportedProfile][0].valueCanonical = "https://fhir.inera.se/ig/patientinformation/ImplementationGuide/inera.patientinformation|1.0.0"
* identifier[ehmEndpointId].system = "http://electronichealth.se/fhir/NDI/Endpoint"
* identifier[ehmEndpointId].value = "625aac66-a744-472c-8496-417fce2ada44"

Instance: TKEndpointEuApiExample
InstanceOf: TKEndpoint
Usage: #example
Title: "Exempel: ändpunkt med aktör och rang"
Description: "Exempel på en andra ändpunkt för samma patientinformation som TKEndpointExample, enligt EU:s Health Data API där API:et uppfyller aktören Resource Access Provider. Organisationen föredrar den första ändpunkten, så denna har rang 2."

* status = #active
* name = "Exempelregionens patientinformation enligt EU Health Data API"
* address = "https://api.exempelregionen.se/eu-health-data/fhir"
* period.start = "2026-12-01"
* connectionType = http://terminology.hl7.org/CodeSystem/endpoint-connection-type#hl7-fhir-rest "HL7 FHIR"
* managingOrganization = Reference(TKOrganizationExample)
* extension[securityMethod].valueCodeableConcept = TKEndpointSecurityMethodCS#oauth2-client-credentials
* extension[authorizationServerUrl].valueUrl = "https://auth.exempelregionen.se/oauth2/token"
* extension[rank].valuePositiveInt = 2
* extension[verificationStatus].valueCodeableConcept = TKVerificationStatusCS#incomplete "Inte verifierad"
* payload.type = http://terminology.hl7.org/CodeSystem/endpoint-payload-type#any "Any"
* payload.extension[supportedProfile][0].valueCanonical = "http://hl7.eu/fhir/health-data-api/ImplementationGuide/hl7.fhir.eu.health-data-api|1.0.0-ballot"
* payload.extension[actor][0].valueCanonical = "http://hl7.eu/fhir/health-data-api/CapabilityStatement/resource-access-provider-eu-api|1.0.0-ballot"
