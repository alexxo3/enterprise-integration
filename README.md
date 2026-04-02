# enterprise-integration

Mule 4 API-led integration starter scaffold for a customer lookup MVP.

The project includes:

- An Experience API with `GET /api/customers/{id}`
- A Process API that validates, orchestrates, and normalizes responses
- A System API that calls `https://api.mycompany.com/v1/customers/{id}`
- Secure configuration and TLS placeholders
- DataWeave request/response mappings
- Baseline MUnit tests
- Mule Maven Plugin deployment configuration

Project layout:

```text
enterprise-integration/
├── mule-artifact.json
├── pom.xml
├── src/main/mule/
│   ├── error-handlers.xml
│   ├── experience-api.xml
│   ├── global-config.xml
│   ├── process-api.xml
│   └── system-api.xml
├── src/main/resources/
│   ├── api/customer-experience-api.yaml
│   ├── application.yaml
│   ├── dev.secure.yaml
│   ├── dev.yaml
│   ├── dw/
│   │   ├── request-transform.dwl
│   │   └── response-transform.dwl
│   └── wsdl/customer.wsdl
└── src/test/munit/
    ├── experience-api-test.xml
    └── process-api-test.xml
```

The scaffold is currently wired for:

- Backend type: REST
- Base URL: `https://api.mycompany.com/v1`
- Resource path: `/customers/{id}`
- Auth: `X-API-Key` header
- TLS: outbound truststore

To make this deployable in a real environment, add a real truststore at `src/main/resources/truststore.jks`, replace the encrypted API key and truststore password values, and run the build in an environment that can resolve Mule dependencies.
