# News App — Application Flow

```mermaid
flowchart TD
    A([Start App]) --> B[Main Screen]
    B --> C[App Section View]
    C --> D{Select News Section}
    D --> E[All News]
    D --> F[Sports]
    D --> G[Bitcoin]
    D --> H[Entertainment]
    D --> I[Business]
    E --> J[Load Articles]
    F --> J
    G --> J
    H --> J
    I --> J
    J --> K[News Articles List]
    K --> L[News Article Card]
    L --> M{Select Article?}
    M -->|Yes| N[Details Screen]
    M -->|No| K
    N --> O[Read Article Details]
    O --> P[Back to News Screen]
```

## User journey
1. Launch the app; the main screen opens.
2. Choose a news section from the bottom navigation.
3. Browse the articles.
4. Tap an article to open its details.
5. Return to the news section.
