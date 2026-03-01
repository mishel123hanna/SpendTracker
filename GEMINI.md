# AI Development Guidelines for This Flutter Project

These guidelines define the operational principles and capabilities for AI-assisted development of this specific Flutter project. The goal is to ensure a consistent, maintainable, and high-quality codebase.

## **Core Architectural Principles**

### **1. Architecture: Clean Architecture**
The project follows a strict Clean Architecture pattern, separating concerns into three distinct layers.

*   **Presentation Layer (`lib/presentation`)**: Contains all UI-related code.
    *   **Screens/Pages**: Individual screens of the app.
    *   **Widgets**: Reusable UI components.
    *   **State Management**: Riverpod providers that manage UI state and interact with the domain layer.
*   **Domain Layer (`lib/domain`)**: Contains the core business logic and rules of the application. It is independent of any UI or data-sourcing frameworks.
    *   **Entities/Models**: Plain Dart objects representing the core data structures (e.g., `User`, `Product`).
    *   **Repositories (Abstract)**: Defines the contracts (interfaces) for data operations. The domain layer depends on these abstractions, not their concrete implementations.
    *   **Use Cases/Interactors**: Encapsulates specific business operations (e.g., `GetUserUseCase`). This is optional for simpler operations but useful for complex logic.
*   **Data Layer (`lib/data`)**: Implements the repository contracts defined in the domain layer. It handles all data sourcing and storage.
    *   **Repositories (Implementation)**: Concrete implementations of the repository interfaces. They orchestrate data from different sources.
    *   **Data Sources**: Classes responsible for fetching data from a specific source (e.g., local database, network API).
    *   **DTOs (Data Transfer Objects)**: Models used for parsing data from external sources. These are mapped to domain entities within the repository.

### **2. State Management: Riverpod**
*   **Riverpod** is the sole state management solution.
*   Prefer `hooks_riverpod` for use inside widgets to simplify listener syntax.
*   Use `riverpod_generator` for creating providers to reduce boilerplate and ensure type safety.
*   Providers should be defined close to where they are used but made available globally as needed.

### **3. Data Persistence: Offline-Only with Drift**
*   This is an **offline-only** application. There are **no Firebase services** or other backend/network calls.
*   All data is stored locally in a **SQLite database**.
*   The `drift` package is used to manage the database, including schema definition, migrations, and queries.

### **4. UI & Theming: Material 3 Calm**
*   The UI must adhere to **Material 3** guidelines (`useMaterial3: true`).
*   The aesthetic should be **calm and clean**, focusing on clear typography, ample whitespace, and a muted color palette.
*   The application must be **RTL-ready**. Use layout widgets and direction-aware properties (e.g., `EdgeInsetsDirectional`) to support right-to-left languages.
*   For now, all user-facing strings will be in **English**. Do not hardcode strings directly in widgets; place them in a dedicated file for future localization.

### **5. Code Style & Best Practices**
*   **Small, Reusable Widgets**: Decompose complex UI into smaller, self-contained widgets. Prefer `const` constructors wherever possible.
*   **Testable Repositories**: Business logic should reside in repositories and use cases, making it easy to unit test without the UI. Use mocking frameworks like `mockito` to test repository implementations by mocking their data sources.

---

## **Naming Conventions**

*   **Files**: `snake_case` (e.g., `user_repository.dart`, `home_screen.dart`).
*   **Classes & Enums**: `PascalCase` (e.g., `UserRepositoryImpl`, `AppTheme`).
*   **Riverpod Providers**: `camelCase` followed by `Provider` (e.g., `userDataProvider`, `cartStateProvider`).
*   **Abstract Repositories**: `PascalCase` with `Repository` suffix (e.g., `UserRepository`).
*   **Repository Implementations**: `PascalCase` with `RepositoryImpl` suffix (e.g., `UserRepositoryImpl`).
*   **Drift/Database Classes**: `PascalCase` with `Database` suffix (e.g., `AppDatabase`).

---

## **Code Generation (Build Runner)**

Code generation is required for packages like `drift`, `freezed`, and `riverpod_generator`. After modifying a file that requires code generation (e.g., a database table definition, a Riverpod provider with `@riverpod` annotation), you must run the build runner.

**To run code generation, execute the following command in the terminal:**

```sh
dart run build_runner build --delete-conflicting-outputs
```

This command will generate the necessary `.g.dart` and `.freezed.dart` files. The AI will automatically run this command after making relevant changes.

