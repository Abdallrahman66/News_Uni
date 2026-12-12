# Team Contributions — Suggested Presentation Split

> Suggested split for presentation purposes; confirm that each person actually worked on or reviewed the assigned files before claiming authorship.

| Team member | Suggested area | Files / topics |
|---|---|---|
| Hager | Details screen and article flow | `feature/details/details_screen.dart`; entity and article navigation context |
| Basant | Remote API source | `data/data_sources/news_remote_data_source.dart`, `news_remote_data_source_impl.dart` |
| Waad | Models and JSON parsing | `data/models/news_article_model.dart`, `news_api_response_model.dart` |
| Malak | Repository layer | `data/repositories/news_repository_impl.dart`, Domain repository contract |
| Farida | Use cases | `domain/use_cases/` (five news use cases) |
| Mostafa | State management | `presentation/view_model/news_cubit.dart`, `news_state.dart` |
| Hamousa | Article list and card UI | `news_articles_list.dart`, `news_article_card.dart` |
| Delta | Screens and navigation | five screens, `app_section_view.dart`, `floating_bottom_navbar.dart` |
| Project lead | Core and app setup | Core networking, errors, DI, routing, `main.dart`, `news_app.dart` |

## Presentation order
1. Core and app setup
2. Data source / API
3. Models
4. Repository
5. Use cases
6. Cubit and states
7. Screens and navigation
8. Article list and cards
9. Details screen
