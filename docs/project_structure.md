# Project Structure Overview

The project uses a feature-oriented structure with a shared `core` and a news feature.

```text
lib/
├── core/
│   ├── common/
│   ├── constants/
│   ├── di/
│   ├── dialogs/
│   ├── errors/
│   ├── helpers/
│   ├── network/
│   ├── routing/
│   ├── utils/
│   └── widgets/
├── feature/
│   ├── details/
│   └── main_screen/
│       ├── data/
│       │   ├── data_sources/
│       │   ├── models/
│       │   └── repositories/
│       ├── domain/
│       │   ├── entities/
│       │   ├── repositories/
│       │   └── use_cases/
│       └── presentation/
│           ├── view/
│           │   ├── screens/
│           │   └── widgets/
│           └── view_model/
├── main.dart
└── news_app.dart
```

## Layer responsibilities
- **Core:** shared utilities, networking, errors, dependency injection, routing, reusable widgets.
- **Data:** remote data source, API models, and repository implementation.
- **Domain:** article entity, repository contract, and use cases.
- **Presentation:** screens, UI widgets, Cubit, and state.
- **Details:** article detail screen.
