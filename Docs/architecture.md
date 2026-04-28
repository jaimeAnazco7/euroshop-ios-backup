# Technical Architecture Document — Euroshop iOS Application

**Version:** 1.0
**Date:** 2026
**Audience:** iOS development team
**Stack:** Swift 6 · SwiftUI · Xcode 16+

---

## 1. Document purpose

This document describes the technical architecture of the Euroshop iOS mobile application. It serves as a reference guide for the development team, detailing project organization, the role of each module, and the principles governing the relationships between layers.

The architecture follows the **Clean Architecture** standard defined in the corporate document *EDev — Software Architecture and Development Standards* of Grupo Euromotors, pragmatically adapted to the native iOS ecosystem with Swift.

---

## 2. Core principles

### 2.1 Dependency rule

Every dependency in the codebase points inward. Inner layers (domain) do not know about or reference outer layers (infrastructure, presentation, frameworks). This guarantees that business logic remains isolated from technical details and can be replaced or tested without touching the core.

### 2.2 Dependency inversion

When an inner layer needs to communicate with an outer one, it does so through a protocol (interface) defined in the inner layer. The concrete implementation lives in the outer layer. This applies especially between Domain and Data: the repository is a protocol in Domain, implemented in Data.

### 2.3 Mandatory dependency injection

Direct instantiation of external dependencies (using `new` or equivalents in Swift) is forbidden inside Domain and Presentation layers. All communication between layers is resolved through protocol-based injection, ensuring testability and scalability.

### 2.4 Modularization via Swift Package Manager

Cross-cutting modules (Core, Shared, Integrations) are implemented as local SPM packages. This accelerates incremental build times, enforces architectural boundaries at the compiler level (a module cannot import anything not declared in its `Package.swift`), and enables parallel development across teams.

---

## 3. Structure overview

The project is organized in three main blocks:

```
Euroshop-iOS/
├── Euroshop/                  ← Main target (thin)
│   ├── App/
│   ├── Navigation/
│   ├── Features/
│   ├── Resources/
│   └── SupportingFiles/
│
├── Packages/                  ← Local SPM modules
│   ├── Core/
│   ├── Shared/
│   └── Integrations/
│
└── Tests/
    ├── EuroshopTests/
    ├── EuroshopUITests/
    └── EuroshopIntegrationTests/
```

The main target (`Euroshop/`) is deliberately thin: it contains application orchestration, navigation, and business features. All reusable, infrastructural, or cross-cutting code lives in `Packages/`.

---

## 4. App — Application core

### 4.1 Role

The `App/` folder contains the application entry point and global lifecycle orchestration.

### 4.2 Contents

**`EuroshopApp.swift`** — Structure marked with `@main` that conforms to the `App` protocol. Declares the initial `WindowGroup` and configures global services at startup.

**`AppDelegate.swift`** — UIKit adapter needed for system-specific hooks: Firebase configuration, remote push notification registration, and device token handling.

**`RootView.swift`** — Root view that decides which screen to display based on session state (splash, welcome, main tab).

**`RootViewModel.swift`** — Observable ViewModel that exposes global authentication state and coordinates transitions between app flows.

**`DependencyContainer.swift`** — Central dependency injection container. Registers all singleton services (HTTP client, persistence, authentication, analytics) and provides factories to build ViewModels of each feature with their dependencies resolved.

**`AppEnvironment.swift`** — Environment configuration (development, staging, production) that defines endpoints, API keys, and flags. Selected at compile time via Xcode schemes.

**`AppConfiguration.swift`** — Typed access to `Info.plist` values and static configuration.

**`SessionManager.swift`** — Observable manager of user session state. Coordinates login, logout, and token renewal at the global level.

### 4.3 Key rule

`App/` contents orchestrate only. It contains no business logic, performs no direct HTTP calls, does not access persistence. Its responsibility is to wire all modules together and bootstrap the application.

---

## 5. Navigation — Navigation system

### 5.1 Role

Centralizes application navigation logic through typed routes and an observable router. Replaces the traditional Coordinator pattern by leveraging SwiftUI's `NavigationStack` with strongly typed routes.

### 5.2 Contents

**`AppRoute.swift`** — Exhaustive enumeration of all possible application routes. Each case represents a destination screen, with associated parameters when applicable (for example, an identifier).

**`AppRouter.swift`** — Observable router that maintains the current `NavigationPath`. Exposes `push`, `pop`, `popToRoot`, and `replace` operations. Injected into views via `@Environment`.

**`TabCoordinator.swift`** — Coordinator specific to the bottom tab bar. Manages switching between main tabs and preserves each tab's navigation state.

**`DeepLinkHandler.swift`** — Parses incoming URLs (universal links, custom schemes) and push notification payloads, converting them into `AppRoute` routes the router understands.

**`TabItem.swift`** — Enumeration of the application's main tabs with their icons, titles, and associated routes.

### 5.3 Key rule

Navigation is declarative and typed. String identifiers for routes are not used. Every destination must exist as a case in `AppRoute`.

---

## 6. Features — Business functional modules

### 6.1 Role

`Features/` contains the application's functional modules, each corresponding to a self-contained business domain. Each feature internally implements the three Clean Architecture layers: Domain, Data, and Presentation.

### 6.2 Internal structure of a feature

Every feature respects the following organization:

```
Features/[FeatureName]/
├── Domain/
│   ├── Entities/
│   ├── Repositories/         ← protocols
│   ├── UseCases/
│   └── Errors/
│
├── Data/
│   ├── DTOs/
│   ├── Mappers/
│   ├── Repositories/         ← implementations
│   └── DataSources/
│       ├── Remote/
│       └── Local/
│
└── Presentation/
    ├── [Screen1]/
    │   ├── [Screen1]View.swift
    │   └── [Screen1]ViewModel.swift
    ├── [Screen2]/
    └── Components/           ← shared views inside the feature
```

### 6.3 Domain layer

The core of each feature, containing pure business logic. Implemented entirely in Swift with no dependencies on external frameworks (SwiftUI, advanced Foundation APIs, URLSession, SwiftData, etc.).

**Entities** — Structures or classes that represent business concepts. Immutable when possible, containing no persistence or serialization logic.

**Repositories** — Protocols that declare the operations available on entities. They define what can be done, not how it is done. The concrete implementation lives in the Data layer.

**UseCases** — Structures that encapsulate a complete business operation. They orchestrate repository calls, apply business rules, and return domain results. Each use case has a single responsibility.

**Errors** — Error types specific to the feature's domain. Expressed in business terms, not infrastructure terms.

### 6.4 Data layer

Implements the protocols declared in Domain. The only layer that knows technical details: how a JSON is serialized, what columns the local database has, how an HTTP endpoint is called.

**DTOs (Data Transfer Objects)** — Structures that exactly mirror the external data format (API response or database row). They are anemic classes: properties only, no logic. Never exposed outside the Data layer.

**Mappers** — Functions or extensions that convert between DTOs and domain entities. They insulate Domain from changes in the external format.

**Repositories (implementations)** — Concrete classes that implement Domain protocols. They orchestrate calls to remote and local data sources, handle caching, and synchronization strategies.

**DataSources Remote** — Responsible for HTTP calls against the backend. They consume the HTTP client from the `Networking` module.

**DataSources Local** — Responsible for persistent storage (SwiftData, Keychain, files) using the `Persistence` and `Storage` modules.

### 6.5 Presentation layer

Contains SwiftUI views and the ViewModels that feed them. The only layer that knows the UI framework.

**Views** — Declarative SwiftUI views. They are "dumb": they only render the state they receive from the ViewModel and propagate user events. They contain no business logic.

**ViewModels** — Classes marked with the `@Observable` macro (introduced in iOS 17) that manage presentation state. They consume Domain use cases, never repositories directly. They handle loading, error, and success states.

**Components** — Reusable SwiftUI views within the feature. If a component is useful across multiple features, it must be promoted to the shared `UIComponents` module.

### 6.6 Isolation rule between features

Features do not reference each other directly. If two features need to share entities, these are defined in the `SharedDomain` module. If they need to share UI components, those live in `UIComponents`. Cross-feature communication, when unavoidable, happens through the `DependencyContainer` or via events.

---

## 7. Core — Infrastructure modules

Modules under `Packages/Core/` are local SPM packages that provide cross-cutting technical capabilities. They know nothing about business features and can be reused across other projects.

### 7.1 Networking

Generic business-agnostic HTTP client.

Exposes an `APIClient` protocol with a concrete implementation based on `URLSession` and `async/await`. Defines `Endpoint` structures that declaratively describe each request (method, path, parameters, body). Includes a chainable interceptor system: automatic authentication token injection, request and response logging, retries with exponential backoff, and centralized network error handling.

It knows no backend-specific details. It is a tool for doing HTTP.

### 7.2 Persistence

Abstraction over structured local storage.

Provides the SwiftData `ModelContainer` configuration, schema migration management, and cleanup policies. Features define their own `@Model` types, but the shared infrastructure lives here. It also exposes utilities for common operations like bulk deletion or synchronization.

### 7.3 Storage

Simple key-value storage.

Encapsulates access to `UserDefaults` through typed wrappers that avoid magic strings, and to the Keychain for sensitive data. It also provides utilities for file handling within the application sandbox (cache of downloaded documents, temporary images).

### 7.4 Authentication

Central management of user authentication state.

Responsible for securely storing session tokens (access token and refresh token) in the Keychain, automatically renewing them when they expire, invalidating them on logout, and exposing the current session state. Implements the `AuthTokenProvider` protocol that the `Networking` module consumes to inject tokens into outgoing requests.

### 7.5 Biometrics

Device biometric authentication.

Wrapper over Apple's `LocalAuthentication` framework. Exposes an asynchronous API that abstracts the availability of Face ID, Touch ID, or Optic ID based on the device. Handles edge cases such as biometrics not configured, lockout after consecutive failures, and password fallback.

### 7.6 PushNotifications

Remote push notifications integration.

Encapsulates communication with Firebase Cloud Messaging: device token registration, topic subscription, handling notifications received in foreground and background, payload parsing, and routing to the corresponding screen via the `DeepLinking` module. Exposes a declarative API so features can define what types of notifications they expect to receive.

### 7.7 Analytics

Abstraction over analytics providers.

Defines the `AnalyticsTracker` protocol and a typed event catalog (`AnalyticsEvent`). Features fire events without knowing which provider is behind (Firebase Analytics or another). This allows changing providers without touching features and facilitates mocking in tests.

### 7.8 Crashlytics

Capture of errors and crashes in production.

Wrapper over Firebase Crashlytics. Captures native crashes and non-fatal errors explicitly reported by features. Attaches useful context (app version, anonymized session state, active route) and filters sensitive information before sending. Never logs passwords, tokens, or personal data.

### 7.9 Logging

Unified logging system for development and diagnostics.

Typed wrapper over `os.Logger` (Apple's unified logging) with support for levels (debug, info, warning, error, critical) and categories per module. Replaces scattered `print` calls with structured logs that can be filtered in Console.app and Xcode. Implements automatic redaction of sensitive data.

### 7.10 DeepLinking

Parser and router for incoming links.

Converts universal URLs, custom schemes, and push notification payloads into `AppRoute` routes consumable by the router. Centralizes parsing and validation logic so no other layer has to interpret URL formats.

### 7.11 Security

Additional security capabilities.

Includes certificate pinning for backend communications, soft detection of compromised devices (jailbreak), AES-256 symmetric encryption for sensitive data at rest, and auxiliary cryptographic utilities. Complies with the OWASP requirements declared in the corporate standard.

### 7.12 Maps

Integration with mapping services.

Wrapper over the Google Maps SDK for iOS (or MapKit when applicable). Exposes a SwiftUI-compatible declarative API for displaying maps, markers, routes, and overlays. Features consume this API without knowing the underlying provider.

### 7.13 Payments

Abstraction over payment gateways.

Defines the `PaymentProcessor` protocol with operations for charging, refunding, and card validation. Allows plugging in different providers (Mercado Pago, Culqi, Openpay, Kashio) through interchangeable implementations. Insulates features from the specific provider's SDK.

---

## 8. Shared — Shared modules

Modules under `Packages/Shared/` are local SPM packages that provide reusable utilities and abstractions across features.

### 8.1 DesignSystem

Foundational visual tokens of the application.

Defines color palettes (with light and dark mode variants), typography (families, sizes, weights), standardized spacing, corner radii, shadows, and animation durations. It is the single source of truth for any visual decision. It contains no UI components, only the tokens that feed them.

This module is autonomous: it depends on nothing else. Any change here automatically propagates throughout the app.

### 8.2 UIComponents

Library of reusable SwiftUI components.

Implements visual elements that appear repeatedly in the application: primary and secondary buttons, text fields, loading views, error views, empty states, cards, badges, modals, toasts. All components consume `DesignSystem` tokens, ensuring visual consistency.

Components are domain-agnostic: they know nothing about what data they render, only how to render it.

### 8.3 SharedDomain

Domain entities shared across multiple features.

When an entity appears in several features (for example, representations of vehicle, brand, or money), its canonical definition lives here. Each feature can extend these entities with specific information through composition, but the primary definition remains unique and shared.

This module only contains pure domain value types. It contains no repository logic or cross-feature use cases.

### 8.4 Extensions

Extensions over Swift and Foundation standard types.

Groups generic reusable helpers: validations on `String`, `Date` formatting, utilities on `Collection`, conditional modifiers on `View`. Only truly generic extensions with no dependency on the business domain.

### 8.5 Utilities

Technical helpers without a specific category.

Includes implementations of `Debouncer`, `Throttler`, identifier generators, localized currency formatters, validators, and other purely technical utilities. Code that does not naturally fit in other modules but is reused across multiple features.

### 8.6 Testing

Utilities exclusively for test writing.

Includes Swift Testing framework extensions, snapshot testing helpers, fixture builders, and custom assertions. Only imported from test targets, never from production code.

### 8.7 Mocks

Mock implementations of public protocols.

Provides mocks of `APIClient`, `AnalyticsTracker`, repositories, and other services. Used both in automated tests and in SwiftUI previews (`#Preview`) to render views with controlled data without hitting real services.

---

## 9. Integrations — External system integrations

### 9.1 Role

Modules under `Packages/Integrations/` encapsulate typed clients for specific external systems. They are separated from the generic `Networking` module because they represent concrete contracts with particular systems that can change independently.

### 9.2 Structure

Each integration is an SPM package with its own protocol-based client, its typed endpoints, its specific DTOs, and its own errors. Internally it uses the generic `APIClient` from `Networking`, but exposes a high-level API oriented to the integrated system's domain.

### 9.3 Key rule

Features do not consume `Integrations/` directly. They do so through their `DataSources/Remote/` that delegate to the corresponding integration client. This preserves dependency inversion: if the external system changes tomorrow, only the integration and data sources are modified, without touching the domain.

---

## 10. Resources — Static resources

### 10.1 Role

Contains all non-executable assets of the application.

### 10.2 Contents

**`Assets.xcassets`** — Centralized catalog of visual resources: app icon, raster and vector images, color palettes with automatic light and dark mode support, data sets for arbitrary resources. Xcode automatically generates typed constants when the *Generate Asset Symbols* option is enabled.

**`Localizable.xcstrings`** — Localization file in the unified format introduced in Xcode 15. Replaces traditional `.strings` files and supports plurals, device variations, and translation status. Strings are automatically extracted from code when used with `String(localized:)`.

**`Fonts/`** — Custom fonts declared in the `Info.plist`.

**`JSON/`** — Static JSON files bundled with the app: default configurations, initial data, mocks for previews.

---

## 11. SupportingFiles — Configuration files

### 11.1 Role

Contains configuration files and target metadata.

### 11.2 Contents

**`Info.plist`** — Bundle configuration: requested permissions (camera, location, notifications), supported URL schemes, background execution modes, allowed orientations.

**`Euroshop.entitlements`** — Signed app capabilities: push notifications, sign in with Apple, keychain sharing, app groups, and other entitlements that require provisioning profile signing.

**`PreviewContent/`** — Special folder excluded from the release build. Contains resources used exclusively in SwiftUI `#Preview` blocks: mock data, sample images, preview configurations.

---

## 12. Testing — Testing strategy

### 12.1 Structure

The project maintains three separate test targets:

**`EuroshopTests/`** — Unit and lightweight integration tests. Covers domain use cases, ViewModels, mappers, repository logic. Implemented with the Swift Testing framework (`@Test` macro and `#expect`).

**`EuroshopUITests/`** — User interface tests with XCUITest. Automates complete flows from the user's perspective. Executed against backend mocks to guarantee determinism.

**`EuroshopIntegrationTests/`** — Integration tests against real development or staging environments. Validate that integration with external services works end to end.

### 12.2 Principles

Core and Shared modules have their own tests within each SPM package. Features are tested from their domain and presentation layers, using repository mocks to isolate logic. SwiftUI views are preferably validated with snapshot testing.

---

## 13. Dependency flow summary

The following conceptual diagram summarizes how modules relate:

```
                    ┌──────────────────────┐
                    │   Euroshop (target)  │
                    └──────────┬───────────┘
                               │
                               ▼
                    ┌──────────────────────┐
                    │  App + Navigation    │
                    └──────────┬───────────┘
                               │
                               ▼
                    ┌──────────────────────┐
                    │      Features        │
                    │  (Domain / Data /    │
                    │   Presentation)      │
                    └──┬────────┬──────┬───┘
                       │        │      │
           ┌───────────▼┐   ┌──▼────┐ ┌▼──────────────┐
           │   Shared   │   │ Core  │ │ Integrations  │
           │ Components │   │       │ │               │
           └─────┬──────┘   └───┬───┘ └───────┬───────┘
                 │              │             │
                 └──────────────┴─────────────┘
                                │
                                ▼
                        ┌───────────────┐
                        │  Foundation   │
                        │   + SwiftUI   │
                        └───────────────┘
```

**Dependency rules:**

- The main target can import any package.
- Features import Core, Shared, and Integrations as needed.
- Core and Shared know nothing about features. Ever.
- Features do not know each other.
- Integrations depend on Core (specifically on Networking).
- `DesignSystem` is autonomous and depends on nothing.
- `UIComponents` depends only on `DesignSystem`.

---

## 14. Code conventions

### 14.1 Naming

Types follow PascalCase. Properties and functions, camelCase. Protocols describing capabilities end with the corresponding suffix (`Repository`, `DataSource`, `UseCase`, `Provider`). DTOs carry the `DTO` suffix. Concrete implementations of protocols carry the `Impl` suffix when ambiguity exists.

### 14.2 File organization

One file per main type, except in clearly associated cases (small models and their extensions). The file name matches the type it contains. Files are grouped by layer within each feature.

### 14.3 Documentation

Public protocols, use cases, and APIs exposed by SPM modules carry documentation in DocC format. Internal feature code only documents what is not obvious.

### 14.4 Quality tools

The project uses SwiftLint and SwiftFormat with versioned configurations in the repository. Rules are mandatory in CI before accepting a pull request.

---

## 15. EDev standard compliance

This architecture implements the principles declared in the corporate document *EDev — Software Architecture and Development Standards*:

- **Mandatory Clean Architecture**: concentric layers with strict inward dependency rule.
- **Layer separation**: Domain, Application (use cases), Infrastructure (data), and Presentation are clearly delimited.
- **DTOs for transfer**: no endpoint consumes or exposes domain entities directly.
- **Dependency injection**: direct instantiation of external implementations in inner layers is forbidden.
- **OWASP security**: public identifiers as UUIDs, sensitive data encrypted at rest, tokens in Keychain, never in logs.
- **Shared separation**: technical utilities and constants grouped in cross-cutting modules without business logic.

---

## 16. Architecture evolution

This architecture is designed to grow. As the project advances, features can be promoted from folders inside the main target to independent SPM packages when their complexity or reusability justifies it. The `DependencyContainer` can be split into containers by functional area if it grows excessively. Core modules can be extracted as distributable packages if reuse opportunities are identified in other projects within the group.

The architecture is not a final state; it is a framework that prioritizes testability, separation of concerns, and development team scalability.
