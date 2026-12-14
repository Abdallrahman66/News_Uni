# News App — Clean Architecture / News Fetch Flow

```mermaid
flowchart TD
    A[News Screen] --> B[News Cubit]
    B --> C[Corresponding Use Case]
    C --> D[News Repository Contract - Domain]
    D -. implemented by .-> E[Repository Implementation - Data]
    E --> F[Remote Data Source]
    F --> G[Dio Client]
    G --> H[News API]
    H --> I{Response}
    I -->|Success| J[Parse Models]
    J --> K[Map to Entity / Return Result]
    K --> L[Emit Success State]
    L --> M[Render Articles]
    I -->|Failure| N[Error Mapping / Handling]
    N --> O[Emit Failure State]
    O --> P[Show Error / Retry]
```

## Notes
- The selected section's Cubit method invokes its corresponding Use Case.
- The Use Case calls the Repository contract in the Domain layer.
- The repository implementation in Data implements the Domain contract and obtains data from the remote data source.
- The remote data source uses the networking client to call the API.
- Successful responses are parsed and represented as article entities/results; errors are handled and surfaced as a failure state.
- Presentation and Domain depend on abstractions, not on the concrete API implementation.

See [domain_layer.md](domain_layer.md) for a diagram and a detailed explanation of the Domain Layer's role.
