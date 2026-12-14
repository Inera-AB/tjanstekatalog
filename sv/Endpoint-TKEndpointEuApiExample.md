# Exempel: ändpunkt med aktör och rang - Tjänstekatalogen v0.2.0

## Exempel Endpoint: Exempel: ändpunkt med aktör och rang

Profil: [Tjänstekatalogen Endpoint](StructureDefinition-tk-endpoint.md)

Exempelregionens patientinformation enligt EU Health Data API (HL7 FHIR): https://api.exempelregionen.se/eu-health-data/fhir

-------

| | | | |
| :--- | :--- | :--- | :--- |
| Status: | Active | Giltig period: | 2026-12-01 --> (pågående) |
| Address: | [https://api.exempelregionen.se/eu-health-data/fhir](https://api.exempelregionen.se/eu-health-data/fhir) | | |
| Connection Type: | HL7 FHIR | | |
| Payload: | * Payload Type: Any
 | | |
| Managed By: | [Exempelregionen (urn:oid:1.2.752.29.4.19#HSA-id#SE2321000016-1003)](Organization-TKOrganizationExample.md) | | |
| [Verifieringsstatus för ändpunkt](StructureDefinition-tk-endpoint-verification-status.md) | Inte verifierad | | |
| [Säkerhetsmetod](StructureDefinition-tk-endpoint-security-method.md) | OAuth 2.0 client credentials | | |
| [Rangordning](StructureDefinition-tk-endpoint-rank.md) | 2 | | |
| [URL till auktorisationsserver](StructureDefinition-tk-endpoint-authorization-server-url.md) | [https://auth.exempelregionen.se/oauth2/token](https://auth.exempelregionen.se/oauth2/token) | | |



## Resource Content

```json
{
  "resourceType" : "Endpoint",
  "id" : "TKEndpointEuApiExample",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint"]
  },
  "extension" : [{
    "url" : "https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-security-method",
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "https://fhir.inera.se/ig/tjanstekatalog/CodeSystem/tk-endpoint-security-method",
        "code" : "oauth2-client-credentials"
      }]
    }
  },
  {
    "url" : "https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-authorization-server-url",
    "valueUrl" : "https://auth.exempelregionen.se/oauth2/token"
  },
  {
    "url" : "https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-rank",
    "valuePositiveInt" : 2
  },
  {
    "url" : "https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-verification-status",
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "https://fhir.inera.se/ig/tjanstekatalog/CodeSystem/tk-verification-status",
        "code" : "incomplete",
        "display" : "Inte verifierad"
      }]
    }
  }],
  "status" : "active",
  "connectionType" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/endpoint-connection-type",
      "code" : "hl7-fhir-rest",
      "display" : "HL7 FHIR"
    }]
  }],
  "name" : "Exempelregionens patientinformation enligt EU Health Data API",
  "managingOrganization" : {
    "reference" : "Organization/TKOrganizationExample"
  },
  "period" : {
    "start" : "2026-12-01"
  },
  "payload" : [{
    "extension" : [{
      "url" : "https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-payload-profile",
      "valueCanonical" : "http://hl7.eu/fhir/health-data-api/ImplementationGuide/hl7.fhir.eu.health-data-api|1.0.0-ballot"
    },
    {
      "url" : "https://fhir.inera.se/ig/tjanstekatalog/StructureDefinition/tk-endpoint-payload-actor",
      "valueCanonical" : "http://hl7.eu/fhir/health-data-api/CapabilityStatement/resource-access-provider-eu-api|1.0.0-ballot"
    }],
    "type" : [{
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/endpoint-payload-type",
        "code" : "any",
        "display" : "Any"
      }]
    }]
  }],
  "address" : "https://api.exempelregionen.se/eu-health-data/fhir"
}

```
