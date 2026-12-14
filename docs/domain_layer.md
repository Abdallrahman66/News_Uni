# Domain Layer — The Bridge Between Data and UI

![Domain Layer: The Bridge Between Data and UI](assets/domain_layer_bridge.png)

## What is the Domain Layer?

The **Domain Layer** contains the application's core business rules. It sits between Presentation and Data in the dependency structure: Presentation invokes Domain use cases, while Data implements the repository contracts defined by Domain. Domain should remain independent of Flutter UI details, networking libraries, and concrete data-source implementations.

## Main components

- **Use Cases:** represent specific actions the application can perform, such as loading all news, sports news, Bitcoin news, business news, or entertainment news. They provide a focused entry point for the business operation.
- **Entities:** represent the core concepts used by the application, such as a `NewsArticle`, without depending on API-specific JSON structure.
- **Repository contracts (interfaces/abstract classes):** define what data operations Domain needs, without specifying how or where the data is fetched.

## How the layers are connected

1. **Presentation:** a Screen triggers an action through its Cubit/ViewModel.
2. **Use Case (Domain):** the corresponding Use Case is invoked and coordinates the requested operation.
3. **Repository contract (Domain):** the Use Case relies on the abstract repository contract.
4. **Repository implementation (Data):** Data provides the concrete implementation and delegates to the appropriate data source.
5. **Data Source:** retrieves the data, typically from the News API through the network client.
6. **Return path:** the data is parsed, represented in the domain-friendly form, and returned through the repository and use case to Presentation, where the state is updated and the UI renders the result.

## Why this separation matters

- **Separation of concerns:** UI rendering, business rules, and data retrieval have distinct responsibilities.
- **Dependency inversion:** Domain defines the repository contract; Data implements it. Domain does not depend on the concrete Data implementation.
- **Testability:** Use Cases can be tested against repository abstractions without making real API calls.
- **Maintainability:** data-source or networking implementation changes can be isolated from the business rules and UI, as long as the contracts remain compatible.

> The Domain Layer is not simply a data pass-through. It defines the application's business operations and the abstractions that Presentation and Data work with.
