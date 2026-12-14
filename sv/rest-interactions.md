# REST-interaktioner och sökparametrar - Tjänstekatalogen v0.2.0

## REST-interaktioner och sökparametrar

Tabellen sammanfattar vilka interaktioner och sökparametrar varje resurs stödjer, och var de exponeras.

| | | | |
| :--- | :--- | :--- | :--- |
| [TKOrganization](StructureDefinition-tk-organization.md) | read, search-type (externt); create, update (endast internt) | `identifier`("logisk adress": HSA-id eller organisationsnummer, se REQ-ORG-5/6, REQ-SRCH-5),`name`,`_id`,`_lastUpdated`,`active`,`partof`;`_include=Organization:endpoint`;`_history` | [TKSearchAPI](CapabilityStatement-tk-search-api.md)externt,[TKAdminAPI](CapabilityStatement-tk-admin-api.md)internt |
| [TKEndpoint](StructureDefinition-tk-endpoint.md) | read, search-type (externt); create, update (endast internt) | `organization`(standard, "förvaltar"),[`listed-by`](SearchParameter-tk-endpoint-listed-by.md)(egen, "har"),`status`,[`implements`](SearchParameter-tk-endpoint-implements.md)(stödd interoperabilitetsspecifikation),[`actor`](SearchParameter-tk-endpoint-actor.md)(aktör i en specifikation),`identifier`,`_id`,`_lastUpdated`;`_history` | [TKSearchAPI](CapabilityStatement-tk-search-api.md)externt,[TKAdminAPI](CapabilityStatement-tk-admin-api.md)internt |
| `CapabilityStatement`([TKAPISpecificationCapability](StructureDefinition-tk-api-specification-capability.md)/[TKAPIInstance](StructureDefinition-tk-api-instance.md)) | read, search-type (externt); create, update (endast internt) | `url`,`version`,`date`,[`kind`](SearchParameter-tk-capabilitystatement-kind.md),[`instantiates`](SearchParameter-tk-capabilitystatement-instantiates.md),`_id`,`_lastUpdated` | [TKSearchAPI](CapabilityStatement-tk-search-api.md)externt,[TKAdminAPI](CapabilityStatement-tk-admin-api.md)internt |
| [TKProvenance](StructureDefinition-tk-provenance.md) | read, search-type | `target` | Endast[TKAdminAPI](CapabilityStatement-tk-admin-api.md)(internt) |

Exponeringsgräns (REQ-EXP-1/2, stakeholder-beslut): läsande sökning exponeras externt via gateway ([TKSearchAPI](CapabilityStatement-tk-search-api.md)); skrivinteraktionerna finns endast i det internt exponerade [TKAdminAPI](CapabilityStatement-tk-admin-api.md). Se [CapabilityStatement](capabilitystatement.md) och [Säkerhet och behörighet](security.md).

Tjänstekatalogens administrativa API exponerar inga egna skrivoperationer för att koppla organisation och ändpunkt — det görs istället hos E-hälsomyndigheten (EHM), av en Synkroniseringstjänst som läser härifrån. Se [Mappning mot EHM:s Organization Endpoint Writer](mappings.md) för EHM:s `$add-organization`/`$remove-organization`.

-------

### Registrering

Tillagt efter jämförelse med en annan implementation av samma problem — löser REQ-MDL-5:s tidigare uppskjutna spårbarhetsfråga (se [Mappning till profiler](mappings.md)).

Registrering (skapande/uppdatering av en `Organization`, `Endpoint` eller `CapabilityStatement`) SKA ske via systeminteraktionen `transaction`, med en obligatorisk [TKProvenance](StructureDefinition-tk-provenance.md)-post i samma Bundle (REQ-TRC-1/2):

```
{
  "resourceType": "Bundle",
  "type": "transaction",
  "entry": [
    {
      "fullUrl": "urn:uuid:8f2e...",
      "resource": { "resourceType": "Endpoint", "...": "..." },
      "request": { "method": "POST", "url": "Endpoint" }
    },
    {
      "resource": {
        "resourceType": "Provenance",
        "target": [{ "reference": "urn:uuid:8f2e..." }],
        "recorded": "2026-09-09T10:00:00Z",
        "agent": [{
          "who": {
            "identifier": { "system": "urn:oid:1.2.752.29.4.19", "value": "SE2321000016-A1B2" }
          },
          "onBehalfOf": { "reference": "Organization/exempelregionen" }
        }]
      },
      "request": { "method": "POST", "url": "Provenance" }
    }
  ]
}

```

```
PUT [base]/

```

(FHIR:s systemnivå-transaktion skickas till bas-URL:en, inte till en resurstyps-URL.) Servern SKA behandla Bundlens poster atomiskt: antingen registreras samtliga poster, eller ingen. Enskilda `create`/`update`- interaktioner per resurstyp (se tabellen ovan) kvarstår som del av respektive resurstyps förmågor, men klienter SKA använda transaction-vägen för faktisk registrering, för att garantera att Provenance-posten alltid följer med.

**Vem som registrerade.** `agent.who` BÖR ange användarens HSA-id från Inera IdP i `who.identifier`, och `agent.onBehalfOf` den organisation användaren företrädde enligt IdP:ns claims (REQ-TRC-3, REQ-ADM-5). Se [exemplet](Provenance-TKProvenanceExample.md).

-------

### Sök ändpunkter för en organisation

Hämta samtliga ändpunkter en organisation listar ("har"):

```
GET [base]/Endpoint?listed-by=Organization/123

```

eller med identifierare (kedjad sökning), i första hand HSA-id:

```
GET [base]/Endpoint?listed-by.identifier=urn:oid:1.2.752.29.4.19|SE2321000016-1003
GET [base]/Endpoint?listed-by.identifier=urn:oid:2.5.4.97|2321000016

```

Detta skiljer sig från att söka på den förvaltande organisationen ("förvaltar"), som använder standardparametern:

```
GET [base]/Endpoint?organization=Organization/123

```

`listed-by` implementeras av servern likvärdigt med FHIR:s standardmekanism för omvänd kedjning:

```
GET [base]/Endpoint?_has:Organization:endpoint:_id=123

```

Se [SearchParameter: listed-by](SearchParameter-tk-endpoint-listed-by.md) och [Kravkatalog](requirements.md) REQ-SRCH-1 för den fullständiga motiveringen.

#### Implementeringsanvisning: listed-by i HAPI FHIR

HAPI FHIR JPA-servern stödjer normalt egna sökparametrar genom att man laddar upp dem som `SearchParameter`-resurser och sedan kör om indexeringen (`$reindex`) — det fungerar för parametrar som har en `.expression` (FHIRPath) att indexera på. `listed-by` har medvetet ingen `.expression` (se ovan), så HAPI:s automatiska indexeringsmekanism kan inte användas rakt av för den. Två praktiska sätt att ändå erbjuda `listed-by` i HAPI:

1. **Enklast:**låt klienter använda HAPI:s inbyggda stöd för`_has`direkt (`Endpoint?_has:Organization:endpoint:_id=[id]`) — det kräver ingen serverkonfiguration alls, eftersom`_has`bygger på`Organization`s redan existerande standardsökparameter`endpoint`.
1. **Om `listed-by` ändå ska exponeras som ett eget, vänligare parameternamn:**ladda upp`SearchParameter`-resursen (utan`.expression`, precis som den definieras här) så att den syns i serverns`CapabilityStatement`, men registrera dessutom en`IServerInterceptor`på en lämplig pointcut (t.ex.`SERVER_INCOMING_REQUEST_POST_PROCESSED`) som, innan sökningen exekveras, skriver om`listed-by=X`till motsvarande`_has:Organization:endpoint:_id=X`. Förlita dig inte på att HAPI indexerar`listed-by`automatiskt bara för att`SearchParameter`-resursen finns uppladdad.

-------

### Organisationsidentifierare

En organisation identifieras i första hand med sitt HSA-id och i andra hand med organisationsnummer (REQ-ORG-6..9). De två följer olika formatregler:

| | | | |
| :--- | :--- | :--- | :--- |
| HSA-id | `urn:oid:1.2.752.29.4.19` | Exakt som det är skrivet, t.ex.`SE2321000016-1003` | Exakt matchning. Bindestrecket ingår i identifieraren och tas aldrig bort. |
| Organisationsnummer | `urn:oid:2.5.4.97` | Tio siffror utan bindestreck, t.ex.`2321000016` | Både`232100-0016`och`2321000016`ger samma träff. |

Ett HSA-id är 1–31 tecken ur a–z, A–Z, 0–9 och bindestreck, enligt [HSA:s styrande dokument](https://inera.atlassian.net/wiki/spaces/OIKH/pages/346985304/Styrande+dokument). Det har vanligen formen `SE`, den direktanslutna producentens organisationsnummer, ett bindestreck och en identifierande del, men formen är inte garanterad. Klienter och Synkroniseringstjänsten får därför aldrig tolka ett HSA-id eller härleda ett organisationsnummer ur det.

```
GET [base]/Organization?identifier=urn:oid:1.2.752.29.4.19|SE2321000016-1003
GET [base]/Organization?identifier=urn:oid:2.5.4.97|232100-0016

```

Normaliseringen av organisationsnummer görs bara när systemet `urn:oid:2.5.4.97` anges. Vid skrivning i admin-API:t avvisas organisationsnummer som inte är exakt tio siffror (REQ-ORG-2), liksom dubbletter (REQ-ORG-7) och okända identifierarsystem (REQ-ORG-9), med `422 Unprocessable Entity`.

Organisationsnummer anges bara på den juridiska personen. Underliggande enheter har eget HSA-id och pekar på den juridiska personen via `Organization.partOf` (REQ-ORG-8):

```
GET [base]/Organization?partof=Organization/123

```

-------

### Sökkonventioner

Hämtade från IHE mCSD (ITI-90) och anpassade till tjänstekatalogen (REQ-SRCH-9). Uppslag från logisk adress till ändpunkter i ett enda anrop:

```
GET [base]/Organization?identifier=urn:oid:1.2.752.29.4.19|SE2321000016-1003&_include=Organization:endpoint

```

* `name` stödjer modifierarna `:contains` och `:exact`.
* `_count` och sidindelning stöds för alla sökningar.
* Sökning på `Endpoint` utan `status` utelämnar ändpunkter med status `entered-in-error`; se [Förväntade svar](expected-responses.md) (REQ-SRCH-7).
* Servern filtrerar inte på giltighetsperiod (REQ-SRCH-8). En ändpunkt kan användas om `status = active` och aktuell tidpunkt ligger inom `period`.

-------

### Flera ändpunkter för samma sak

En organisation kan lista flera ändpunkter som kan användas för samma sak, t.ex. samma information via ett tjänstekontrakt och via FHIR, eller två anslutningsvägar till samma system. Ändpunkternas inbördes ordning anges med extensionen [TKEndpointRank](StructureDefinition-tk-endpoint-rank.md), där 1 är den mest föredragna (REQ-END-9). Klienten

1. hämtar organisationens ändpunkter, t.ex. med`GET [base]/Endpoint?listed-by=Organization/[id]&status=active`,
1. behåller de ändpunkter den kan använda, efter`connectionType`,`payload`och aktör, och vars`period`gäller nu,
1. väljer den med lägst rang. Ändpunkter utan rang kommer efter dem som har rang.

Servern sorterar inte på rang; det gör klienten.

-------

### Kanoniska referenser och versioner

`CapabilityStatement.instantiates` och extensionerna [TKEndpointPayloadProfile](StructureDefinition-tk-endpoint-payload-profile.md) och [TKEndpointPayloadActor](StructureDefinition-tk-endpoint-payload-actor.md) är av datatypen `canonical`. Sökparametrarna [`instantiates`](SearchParameter-tk-capabilitystatement-instantiates.md), [`implements`](SearchParameter-tk-endpoint-implements.md) och [`actor`](SearchParameter-tk-endpoint-actor.md) är därför av typen `reference`, som FHIR använder för sökning på kanoniska referenser (REQ-SRCH-6):

| | |
| :--- | :--- |
| `[url]` | Alla versioner, även referenser utan version. |
| `[url]\|[version]` | Endast den angivna versionen. |
| `CapabilityStatement/[id]` | Stöds inte — en canonical är ingen literal referens. |

```
GET [base]/CapabilityStatement?kind=instance&instantiates=https://fhir.inera.se/ig/patientinformation/ImplementationGuide/inera.patientinformation
GET [base]/Endpoint?implements=https://fhir.inera.se/ig/patientinformation/ImplementationGuide/inera.patientinformation|1.0.0
GET [base]/Endpoint?actor=http://hl7.eu/fhir/health-data-api/CapabilityStatement/resource-access-provider-eu-api

```

Flera versioner av samma API-specifikation får finnas samtidigt. `version` är obligatoriskt och `url` + `version` är unik (REQ-MDL-8). Sökning på `url` returnerar alla versioner; välj version med `version`, eller sortera med `_sort=-date` för att få den senaste först:

```
GET [base]/CapabilityStatement?kind=requirements&url=https://fhir.inera.se/ig/patientinformation/ImplementationGuide/inera.patientinformation&_sort=-date

```

API-instanser och ändpunkter SKA referera specifikationen som `url|version`, så att klienten vet exakt vilken version som stöds (REQ-MDL-9). En referens utan version betyder inte att alla versioner stöds: den löses till den senaste versionen, och påståendet skulle då ändras i tysthet när en ny version av specifikationen registreras. En instans som stödjer flera versioner anger en referens per version:

```
"instantiates": [
  "https://fhir.inera.se/ig/patientinformation/ImplementationGuide/inera.patientinformation|1.0.0",
  "https://fhir.inera.se/ig/patientinformation/ImplementationGuide/inera.patientinformation|1.1.0"
]

```

Admin-API:t avvisar en referens utan version med `422 Unprocessable Entity`. Det gäller bara vad som registreras: vid sökning matchar en url utan version fortfarande alla versioner (REQ-SRCH-6).

-------

### Distribution och synkronisering

> **Utkast.** Distributionen ingår inte i den fasta versionen av IG:n och kan ändras (REQ-DIST-*).

Inte del av det ursprungliga informationsunderlaget — tillagt per stakeholder-beslut: "Distribution/federering kan tänkas på, prenumeration via fhir-mekanismer för det är bra + grundladdning." (REQ-DIST-*, se [Mappning till profiler](mappings.md)). Löses med inbyggda FHIR-mekanismer, inte en egen händelsemodell:

**Prenumeration (händelsebaserad distribution).** Servern BÖR stödja R5:s topic-baserade `Subscription`, mot ämnet [SubscriptionTopic: tk-organization-endpoint-changes](SubscriptionTopic-tk-organization-endpoint-changes.md), som utlöses av `create`/`update`/`delete` på `Organization` respektive `Endpoint` (REQ-DIST-1). En lokal katalog skapar en `Subscription` som refererar ämnets url:

```
{
  "resourceType": "Subscription",
  "status": "requested",
  "topic": "https://fhir.inera.se/ig/tjanstekatalog/SubscriptionTopic/tk-organization-endpoint-changes",
  "channelType": {
    "system": "http://terminology.hl7.org/CodeSystem/subscription-channel-type",
    "code": "rest-hook"
  },
  "endpoint": "https://lokal-katalog.example.se/fhir-notifications",
  "content": "id-only"
}

```

En notifiering talar bara om **att** något ändrats och vilken interaktion det gällde — klienten hämtar det aktuella innehållet via [sök-API:et](CapabilityStatement-tk-search-api.md) (`content: id-only`) eller får resursen direkt om `content` sätts till `full-resource`.

**Grundladdning och återsynk.** Servern BÖR stödja att sökningar på `Organization`/`Endpoint` avgränsas med den generella FHIR-sökparametern `_lastUpdated` (tidsintervall), utan att en separat grundladdnings-operation behöver definieras (REQ-DIST-2):

```
GET [base]/Endpoint?_lastUpdated=ge2026-01-01&_lastUpdated=lt2026-02-01

```

En lokal katalog som initieras för första gången kan hämta allt (utan `_lastUpdated`). `_lastUpdated` finns i både sök-API:t och admin-API:t, för `Organization`, `Endpoint` och `CapabilityStatement`.

**Återsynk.** En katalog som ska återsynkas efter driftstopp BÖR använda `_history` med `_since` (REQ-DIST-4), samma mönster som IHE mCSD (ITI-91):

```
GET [base]/Organization/_history?_since=2026-10-01T00:00:00Z
GET [base]/Endpoint/_history?_since=2026-10-01T00:00:00Z

```

Till skillnad från en sökning med `_lastUpdated` syns här även borttagna poster. Bulkexport (`$export`) behövs inte, eftersom datamängderna väntas vara små.

**Ändrade kopplingar.** Kopplingen "har" lagras i `Organization.endpoint`. En ändring av den är därför en uppdatering av `Organization`: ny version, nytt `meta.lastUpdated` och en notifiering (REQ-DIST-5). Det omvända gäller inte — en ändrad `Endpoint`, inklusive `managingOrganization` ("förvaltar"), ändrar inte organisationen. En klient som cachar "organisation med ändpunkter" behöver därför synkronisera båda resurstyperna.

**Rundgång i en dubbelriktad federerad miljö** (en lokal katalogs egna uppdateringar studsar tillbaka via prenumerationen) är inte löst i detta utkast — det kräver ett ursprungsmärke på posten, vilket lämnas som en öppen fråga (REQ-DIST-3, se mappings.html).

-------

> **Vägledning för författare:** Roller och deras verksamhetsansvar beskrivs under [Roller och ansvar](roles-and-responsibilities.md) (Funktionellt). Håll denna sida på ett konkret, tekniskt REST-plan.

