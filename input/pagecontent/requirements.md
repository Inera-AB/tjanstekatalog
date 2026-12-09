Denna sida är den läsbara vyn av den formella kravkatalogen, uttryckt som en
FHIR R5 [`Requirements`](Requirements-tk-tjanstekatalog-requirements.html)-resurs.
Varje krav har en stabil nyckel (t.ex. `REQ-SRCH-1`) och en konformansnivå
(SKA/BÖR/FÅR, motsvarande SHALL/SHOULD/MAY) och spåras via `satisfiedBy` till
den eller de FHIR-artefakter (profilelement, extension, sökparameter,
operation) som realiserar kravet — se länkarna i tabellerna nedan. Den
omvända vyn, från attribut/profilelement till krav, finns i
[Mappning till profiler](mappings.html).

Krav grupperas efter ämne: `REQ-SRCH-*` sökning av ändpunkter per
organisation, `REQ-END-*` attribut på Ändpunkt, `REQ-ORG-*` attribut och
relationer på Organisation, `REQ-WRT-*` synkronisering mot EHM:s Organization
Endpoint Writer, `REQ-MDL-*` övriga entiteter i informationsunderlaget och
avgränsningar, `REQ-EXP-*` exponering (externt sök-API vs. internt admin-API),
`REQ-ADM-*` skrivbehörighet, `REQ-ERR-*` felsvar, `REQ-DIST-*` distribution/federering
till lokala kataloger, och `REQ-TRC-*` spårbarhet och transaktionell
registrering. De fyra sistnämnda grupperna är tillägg utöver det
ursprungliga informationsunderlaget — se [Mappning till profiler](mappings.html)
för respektive motivering, inklusive vilka som är stakeholder-beslutade och
vilka som tillkom efter jämförelse med en annan implementation av samma
problem.

---

### REQ-SRCH — Sökning av ändpunkter per organisation

| Krav | Konformans | Beskrivning | Realiseras av |
|------|------------|-------------|----------------|
| REQ-SRCH-1 | SKA | Servern SKA stödja sökning av `Endpoint` via en sökparameter som returnerar samtliga ändpunkter en organisation listar via `Organization.endpoint` ("har"), skild från `managingOrganization`. | [SearchParameter: listed-by](SearchParameter-tk-endpoint-listed-by.html) |
| REQ-SRCH-2 | SKA | Ändpunktens URL SKA anges i `Endpoint.address`. | [TKEndpoint](StructureDefinition-tk-endpoint.html) |
| REQ-SRCH-3 | BÖR | Servern BÖR, per nyttolast, ange vilka interoperabilitetsspecifikationer ändpunkten stödjer. | [TKEndpointPayloadProfile](StructureDefinition-tk-endpoint-payload-profile.html) |
| REQ-SRCH-4 | BÖR | Servern BÖR stödja sökning av `Endpoint` efter stödd interoperabilitetsspecifikation (`implements`). | [SearchParameter: implements](SearchParameter-tk-endpoint-implements.html) |
| REQ-SRCH-5 | SKA | Vid sökning med `identifier` på `Organization` SKA HSA-id matchas exakt (bindestrecket ingår). För organisationsnummer (`urn:oid:2.5.4.97`) SKA värdet godtas både med och utan bindestreck. Ingen normalisering görs när system saknas. | [TKSearchAPI](CapabilityStatement-tk-search-api.html), [TKAdminAPI](CapabilityStatement-tk-admin-api.html) |
| REQ-SRCH-6 | SKA | `instantiates`, `implements` och `actor` är av typen `reference` och SKA godta en kanonisk URL (matchar alla versioner) och `url\|version` (matchar endast den versionen). Literala referenser (`CapabilityStatement/[id]`) stöds inte. | [SearchParameter: instantiates](SearchParameter-tk-capabilitystatement-instantiates.html), [SearchParameter: implements](SearchParameter-tk-endpoint-implements.html), [SearchParameter: actor](SearchParameter-tk-endpoint-actor.html) |
| REQ-SRCH-7 | SKA | Sökning på `Endpoint` utan `status` SKA utelämna ändpunkter med status `entered-in-error`. De returneras vid `status=entered-in-error` och alltid vid `read`. Övriga statusar och inaktiva organisationer filtreras inte bort. | [TKSearchAPI](CapabilityStatement-tk-search-api.html), [TKAdminAPI](CapabilityStatement-tk-admin-api.html) |
| REQ-SRCH-8 | SKA | Servern SKA INTE filtrera på giltighetsperiod eller ändra status när en period har löpt ut. En ändpunkt kan användas om `status = active` och aktuell tidpunkt ligger inom `period`. | [TKEndpoint](StructureDefinition-tk-endpoint.html)`.period`, [TKAPIInstancePeriod](StructureDefinition-tk-api-instance-period.html) |
| REQ-SRCH-9 | SKA | Sök-API:t SKA stödja de sökparametrar som deklareras i TKSearchAPI, inklusive `_include=Organization:endpoint`, `partof`, `active`, `_count` och sidindelning. `name` SKA stödja `:contains` och `:exact`. Följer IHE mCSD (ITI-90). | [TKSearchAPI](CapabilityStatement-tk-search-api.html) |
| REQ-SRCH-10 | BÖR | Servern BÖR stödja sökning av `Endpoint` efter aktör i en interoperabilitetsspecifikation (`actor`), med samma matchning som `implements`. | [SearchParameter: actor](SearchParameter-tk-endpoint-actor.html) |

### REQ-END — Attribut på Ändpunkt

| Krav | Konformans | Beskrivning | Realiseras av |
|------|------------|-------------|----------------|
| REQ-END-1 | SKA | Varje ändpunkt SKA ha ett unikt id. | [TKEndpoint](StructureDefinition-tk-endpoint.html)`.id` |
| REQ-END-2 | SKA | Ändpunktens status SKA anges. | [TKEndpoint](StructureDefinition-tk-endpoint.html)`.status` |
| REQ-END-3 | SKA | Ändpunktens namn SKA anges. | [TKEndpoint](StructureDefinition-tk-endpoint.html)`.name` |
| REQ-END-4 | SKA | Ändpunktens URL SKA anges. | [TKEndpoint](StructureDefinition-tk-endpoint.html)`.address` |
| REQ-END-5 | BÖR | Ändpunktens giltighetsperiod BÖR anges. | [TKEndpoint](StructureDefinition-tk-endpoint.html)`.period` |
| REQ-END-6 | BÖR | Ändpunktens säkerhetsmetod BÖR anges. Kodverket är preliminärt (example-bindning). | [TKEndpointSecurityMethod](StructureDefinition-tk-endpoint-security-method.html) |
| REQ-END-7 | BÖR (villkorat) | Om säkerhetsmetoden är OAuth 2.0-baserad BÖR URL till auktorisationsserverns token-endpoint anges. | [TKEndpointAuthorizationServerUrl](StructureDefinition-tk-endpoint-authorization-server-url.html) |
| REQ-END-8 | SKA | Minst ett protokoll ändpunkten stödjer SKA anges. | [TKEndpoint](StructureDefinition-tk-endpoint.html)`.connectionType` |
| REQ-END-9 | BÖR (villkorat) | Om en organisation listar flera ändpunkter som kan användas för samma sak, t.ex. samma information via tjänstekontrakt och FHIR eller två anslutningsvägar till samma system, BÖR deras inbördes ordning anges som rang (1 = mest föredragen). Klienten BÖR välja den med lägst rang bland dem den kan använda; ändpunkter utan rang kommer sist. | [TKEndpointRank](StructureDefinition-tk-endpoint-rank.html) |
| REQ-END-10 | FÅR | Om uppgifterna om ändpunkten är verifierade FÅR anges med samma koder som NDH. Vad en verifiering omfattar är inte fastställt. | [TKEndpointVerificationStatus](StructureDefinition-tk-endpoint-verification-status.html) |
| REQ-END-11 | BÖR (villkorat) | Om en specifikation som API:et följer definierar aktörer BÖR den eller de aktörer API:et uppfyller anges per nyttolast, som `url\|version` till en ActorDefinition eller CapabilityStatement. | [TKEndpointPayloadActor](StructureDefinition-tk-endpoint-payload-actor.html) |

### REQ-ORG — Attribut och relationer på Organisation

| Krav | Konformans | Beskrivning | Realiseras av |
|------|------------|-------------|----------------|
| REQ-ORG-1 | SKA | Varje organisation SKA ha ett unikt id och namn. | [TKOrganization](StructureDefinition-tk-organization.html) |
| REQ-ORG-2 | BÖR | Den juridiska personens organisationsnummer BÖR anges som identifierare, med systemet `urn:oid:2.5.4.97` (valt för att matcha vad EHM:s Organization Endpoint Writer kräver — se mappings.html). Värdet SKA anges som tio siffror utan bindestreck, t.ex. `2321000016`. Inera bör separat bekräfta att systemet även är Ineras eget föredragna. | [TKOrganization](StructureDefinition-tk-organization.html)`.identifier` |
| REQ-ORG-3 | SKA | En organisation SKA kunna lista ("har") de ändpunkter den listar i tjänstekatalogen. | [TKOrganization](StructureDefinition-tk-organization.html)`.endpoint`, [SearchParameter: listed-by](SearchParameter-tk-endpoint-listed-by.html) |
| REQ-ORG-4 | SKA | Varje ändpunkt SKA ange sin förvaltande organisation ("förvaltar"). | [TKEndpoint](StructureDefinition-tk-endpoint.html)`.managingOrganization` |
| REQ-ORG-5 | SKA | `Organization.identifier` SKA fungera som den "logiska adress" tjänstesökning slår upp. Ingen separat identifierare för detta införs. | [TKOrganization](StructureDefinition-tk-organization.html)`.identifier`, [TKSearchAPI](CapabilityStatement-tk-search-api.html) |
| REQ-ORG-6 | SKA | Varje organisation SKA ha exakt ett HSA-id (`urn:oid:1.2.752.29.4.19`), som är dess primära identifierare. Format enligt [HSA:s styrande dokument](https://inera.atlassian.net/wiki/spaces/OIKH/pages/346985304/Styrande+dokument): 1–31 tecken ur a–z, A–Z, 0–9 och bindestreck. Den vanliga formen `SE` + producentens organisationsnummer + suffix (t.ex. `SE2321000016-1003`) är inte garanterad, och ingenting SKA härledas ur ett HSA-id, inte heller organisationsnumret. | [TKOrganization](StructureDefinition-tk-organization.html)`.identifier` (slice `hsaId`) |
| REQ-ORG-7 | SKA | Ett HSA-id, och likaså ett organisationsnummer, SKA identifiera högst en organisation. Admin-API:t avvisar dubbletter med `422` (`business-rule`). Gäller identifierare som är aktuella. | [TKOrganization](StructureDefinition-tk-organization.html), [TKAdminAPI](CapabilityStatement-tk-admin-api.html) |
| REQ-ORG-8 | SKA | Organisationsnummer SKA endast anges på den juridiska personen. Underliggande enheter har eget HSA-id och SKA ange den överordnade organisationen i `Organization.partOf`. | [TKOrganization](StructureDefinition-tk-organization.html)`.partOf` |
| REQ-ORG-9 | SKA | Admin-API:t SKA i denna version endast godta organisationsidentifierare med systemen för HSA-id och organisationsnummer. Andra system avvisas med `422`. | [TKOrganization](StructureDefinition-tk-organization.html), [TKAdminAPI](CapabilityStatement-tk-admin-api.html) |

### REQ-WRT — Synkronisering mot EHM:s Organization Endpoint Writer

> **Utkast.** Kraven för synkronisering (REQ-WRT-\*) och distribution
> (REQ-DIST-\*) ingår inte i den fasta versionen av IG:n och kan ändras.

Organization Endpoint Writer är E-hälsomyndighetens (EHM) egen aktörsroll,
inte en roll tjänstekatalogens administrativa API implementerar — se
[Mappning mot EHM:s Organization Endpoint Writer](mappings.html).

| Krav | Konformans | Beskrivning | Realiseras av |
|------|------------|-------------|----------------|
| REQ-WRT-1 | SKA | Synkroniseringstjänsten SKA läsa organisationer/ändpunkter via tjänstekatalogens admin-API, särskilt `listed-by`. | [ActorDefinition: Synkroniseringstjänst](ActorDefinition-tk-synkroniseringstjanst.html), [CapabilityStatement: administrativt API](CapabilityStatement-tk-admin-api.html) |
| REQ-WRT-2 | FÅR | Synkroniseringstjänsten FÅR, som Organization Endpoint Writer hos EHM, anropa EHM:s `$add-organization`. | EHM:s [CapabilityStatement](http://electronichealth.se/fhir/NDI/CapabilityStatement/organization-endpoint-writer-capabilities-er) och OperationDefinition (extern, ej del av denna IG) |
| REQ-WRT-3 | FÅR | Synkroniseringstjänsten FÅR anropa EHM:s `$remove-organization` analogt. | Som REQ-WRT-2 |
| REQ-WRT-4 | SKA | Ändpunkter SKA kunna korreleras med EHM:s eget Endpoint-id, eftersom EHM:s operationer adresserar via deras id. | [TKEndpoint](StructureDefinition-tk-endpoint.html)`.identifier` (slice `ehmEndpointId`) |
| REQ-WRT-5 | SKA | Organisationsidentifierare till EHM SKA vara organisationsnummer i EHM:s format (`urn:oid:2.5.4.97`, siffror utan bindestreck). Personnummer/samordningsnummer SKA INTE användas här — de hör till EHM:s patientindex, inte till denna IG:s scope. Se mappningstabellen. | [TKOrganization](StructureDefinition-tk-organization.html)`.identifier` |
| REQ-WRT-6 | SKA | Tjänstekatalogens admin-API SKA använda FHIR R5 (5.0.0) och JSON, liksom EHM:s gränssnitt. | [CapabilityStatement: administrativt API](CapabilityStatement-tk-admin-api.html) |
| REQ-WRT-7 | SKA | Innan koppling till EHM SKA motsvarande `Endpoint` finnas hos EHM, mappad enligt EHM:s profil `endpoint-er`. | [TKEndpoint](StructureDefinition-tk-endpoint.html), EHM:s [Endpoint-profil](http://electronichealth.se/fhir/NDI/StructureDefinition/endpoint-er) |
| REQ-WRT-8 | SKA | Organisationen SKA finnas hos EHM, mappad enligt EHM:s profil `organization-er`. `Organization.type` saknar källa — se öppen fråga i mappings.html. | [TKOrganization](StructureDefinition-tk-organization.html), EHM:s [Organization-profil](http://electronichealth.se/fhir/NDI/StructureDefinition/organization-er) |

### REQ-MDL — Övriga entiteter i informationsunderlaget och avgränsningar

| Krav | Konformans | Beskrivning | Realiseras av |
|------|------------|-------------|----------------|
| REQ-MDL-3 | SKA | Kopplingen Ändpunkt → API → API-specifikation SKA kunna uttryckas — dels via `Endpoint.payload` + extension (snabb sökbarhet), dels via en egen resurs, TKAPIInstance, som ger "API" egen identitet. | [TKEndpoint](StructureDefinition-tk-endpoint.html)`.payload`, [TKEndpointPayloadProfile](StructureDefinition-tk-endpoint-payload-profile.html), [TKAPIInstance](StructureDefinition-tk-api-instance.html) |
| REQ-MDL-4 | SKA | API-specifikation SKA kunna registreras och sökas som en egen resurs — `CapabilityStatement` (kind=requirements), sökbar på kanonisk url. Ersätter denna IG:s tidigare `ImplementationGuide`-rekommendation; fortfarande inte `ActorDefinition` (EHM:s val, avvisat) eller `Basic`. | [TKAPISpecificationCapability](StructureDefinition-tk-api-specification-capability.html) |
| REQ-MDL-5 | SKA | Spårbarhet (vem skapade/senast uppdaterade en post) SKA finnas — löst via en obligatorisk Provenance-post per registrering (tidigare uppskjutet). | [TKProvenance](StructureDefinition-tk-provenance.html), REQ-TRC-1/2 |
| REQ-MDL-6 | BÖR | En API-instans (TKAPIInstance) BÖR kunna ange sin egen giltighetsperiod, oberoende av ändpunktens. | [TKAPIInstancePeriod](StructureDefinition-tk-api-instance-period.html) |
| REQ-MDL-7 | SKA | Varje TKAPIInstance SKA referera den ändpunkt som tillgängliggör den och den/de API-specifikationer den följer, sökbart via en egen sökparameter. | [TKAPIInstance](StructureDefinition-tk-api-instance.html), [SearchParameter: instantiates](SearchParameter-tk-capabilitystatement-instantiates.html) |
| REQ-MDL-8 | SKA | Flera versioner av samma API-specifikation FÅR finnas samtidigt. `version` SKA anges och `url` + `version` SKA vara unik. Sökning på `url` returnerar alla versioner; `version` och `date` (med `_sort=-date`) används för att välja. Hur API-instanser och ändpunkter refererar specifikationen anges i REQ-MDL-9. | [TKAPISpecificationCapability](StructureDefinition-tk-api-specification-capability.html), [TKSearchAPI](CapabilityStatement-tk-search-api.html) |
| REQ-MDL-9 | SKA | API-instanser (`instantiates`) och ändpunkter (`Endpoint.payload`-extensionen) SKA referera en API-specifikation som `url\|version`. En referens utan version betyder inte "alla versioner" utan löses till den senaste, och skulle ändra innebörd när en ny version registreras. Flera versioner anges som flera referenser. Admin-API:t avvisar en referens utan version med `422` (`invariant`). | [TKAPIInstance](StructureDefinition-tk-api-instance.html)`.instantiates`, [TKEndpointPayloadProfile](StructureDefinition-tk-endpoint-payload-profile.html) |

### REQ-EXP — Exponering: sök-API externt vs. admin-API internt

Stakeholder-beslut, inte del av det ursprungliga informationsunderlaget —
se "Avvikelser och tillägg" i [Mappning till profiler](mappings.html).

| Krav | Konformans | Beskrivning | Realiseras av |
|------|------------|-------------|----------------|
| REQ-EXP-1 | SKA | Läsande sökning SKA exponeras externt, via gateway, för sökande konsumenter. | [TKSearchAPI](CapabilityStatement-tk-search-api.html) |
| REQ-EXP-2 | SKA | Skrivande interaktioner SKA vara internt exponerade endast, inte nåbara via den externa gatewayen. | [TKAdminAPI](CapabilityStatement-tk-admin-api.html) |

### REQ-ADM — Skrivbehörighet

Behörigheten registreras inte i katalogen. Se [Säkerhet och behörighet](security.html).

| Krav | Konformans | Beskrivning | Realiseras av |
|------|------------|-------------|----------------|
| REQ-ADM-5 | SKA | Admin-API:t SKA avgöra skrivbehörighet från de claims som Inera IdP utfärdar för anroparen: användarens HSA-id och HSA-id för den organisation användaren företräder. Behörigheten registreras inte som en resurs i katalogen. | [TKAdminAPI](CapabilityStatement-tk-admin-api.html) |

### REQ-ERR — Felsvar

| Krav | Konformans | Beskrivning | Realiseras av |
|------|------------|-------------|----------------|
| REQ-ERR-1 | SKA | Ett felsvar (`OperationOutcome`) SKA i varje `issue` ange anropets korrelations-id med standardextensionen `operationoutcome-instance-id`. Värdet är anropets `traceparent` enligt W3C Trace Context, samma värde som i svarshuvudet `traceparent`. Se [Felhantering](error-handling.html). | [TKOperationOutcome](StructureDefinition-tk-operation-outcome.html), [TKSearchAPI](CapabilityStatement-tk-search-api.html), [TKAdminAPI](CapabilityStatement-tk-admin-api.html) |

### REQ-DIST — Distribution/federering till lokala kataloger

> **Utkast**, se REQ-WRT ovan.

Stakeholder-beslut, inte del av det ursprungliga informationsunderlaget —
se "Avvikelser och tillägg" i [Mappning till profiler](mappings.html) och
"Distribution och synkronisering" i [REST-interaktioner](rest-interactions.html).

| Krav | Konformans | Beskrivning | Realiseras av |
|------|------------|-------------|----------------|
| REQ-DIST-1 | BÖR | Servern BÖR stödja R5 topic-baserad `Subscription` mot ämnet `tk-organization-endpoint-changes`. | [SubscriptionTopic: tk-organization-endpoint-changes](SubscriptionTopic-tk-organization-endpoint-changes.html) |
| REQ-DIST-2 | BÖR | Servern BÖR stödja grundladdning via `_lastUpdated` på `Organization`, `Endpoint` och `CapabilityStatement`, i sök-API:t som notifieringarna hänvisar till. | [TKSearchAPI](CapabilityStatement-tk-search-api.html), [TKAdminAPI](CapabilityStatement-tk-admin-api.html) |
| REQ-DIST-3 | FÅR | Ett ursprungsmärke FÅR användas för att undvika rundgång i en dubbelriktad federerad miljö. Inte löst i detta utkast. | *(öppen fråga, se mappings.html)* |
| REQ-DIST-4 | BÖR | Servern BÖR stödja `history-type` med `_since` på `Organization` och `Endpoint` för återsynk; till skillnad från `_lastUpdated` syns även borttagna poster. `$export` behövs inte. | [TKSearchAPI](CapabilityStatement-tk-search-api.html), [TKAdminAPI](CapabilityStatement-tk-admin-api.html) |
| REQ-DIST-5 | SKA | En ändring av `Organization.endpoint` ("har") SKA hanteras som en uppdatering av `Organization` (ny version, nytt `meta.lastUpdated`, notifiering). En ändring av en `Endpoint`, inklusive `managingOrganization`, ändrar inte organisationen. | [TKSearchAPI](CapabilityStatement-tk-search-api.html), [SubscriptionTopic: tk-organization-endpoint-changes](SubscriptionTopic-tk-organization-endpoint-changes.html) |

### REQ-TRC — Spårbarhet och transaktionell registrering

Inte del av det ursprungliga informationsunderlaget — tillagt efter
jämförelse med en annan implementation av samma problem, som löser detta
med en obligatorisk Provenance-post i en transaction-Bundle. Se
"Avvikelser och tillägg" i [Mappning till profiler](mappings.html).

| Krav | Konformans | Beskrivning | Realiseras av |
|------|------------|-------------|----------------|
| REQ-TRC-1 | SKA | Varje transaction-Bundle som registrerar en Organization, Endpoint eller CapabilityStatement SKA innehålla minst en Provenance-post som pekar ut den/de registrerade resurserna. | [TKProvenance](StructureDefinition-tk-provenance.html) |
| REQ-TRC-2 | SKA | Tjänstekatalogens administrativa API SKA stödja systeminteraktionen `transaction`, så att en registrerad resurs och dess Provenance-post skapas/uppdateras atomiskt tillsammans. | [TKAdminAPI](CapabilityStatement-tk-admin-api.html) |
| REQ-TRC-3 | BÖR | `Provenance.agent.who` BÖR ange användarens HSA-id från Inera IdP, och `Provenance.agent.onBehalfOf` den organisation användaren företrädde (REQ-ADM-5). | [TKProvenance](StructureDefinition-tk-provenance.html) |

### Borttagna krav

Nycklarna nedan används inte längre och återanvänds inte.

| Krav | Borttaget i | Orsak |
|------|-------------|-------|
| REQ-MDL-1, REQ-MDL-2 | 0.2.0 | Indexpost och Vård- och omsorgstagare hör till ett patientindex, inte till tjänstekatalogen. |
| REQ-ADM-1–4 | 0.2.0 | Administratörsbehörighet registreras inte längre i katalogen (TKAdministratorRole). Ersatt av REQ-ADM-5. |

---

> **Vägledning för författare:** Håll krav atomära och spårbara — ett krav
> per rad, med en stabil nyckel som aldrig återanvänds även om kravet senare
> utgår (markera det då som `retired` i `Requirements`-resursen istället).
> Uppdatera `satisfiedBy` när en artefakt som realiserar ett krav byter namn
> eller id.
