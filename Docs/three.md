# Project File Tree — Euroshop iOS Application

**Version:** 1.0  
**Date:** 2026  
**Project:** Euroshop iOS App  
**Stack:** Swift 6 · SwiftUI · Xcode 16+ · SPM

---

## General repository structure

```
Euroshop-iOS/
├── Euroshop.xcworkspace/
├── Euroshop.xcodeproj/
├── Package.resolved
├── README.md
├── .gitignore
├── .swiftlint.yml
├── .swiftformat
├── .xcode-version
│
├── Euroshop/                                   ← Main target
├── Packages/                                   ← Local SPM modules
├── EuroshopTests/                              ← Unit tests
├── EuroshopUITests/                            ← UI tests
├── EuroshopIntegrationTests/                   ← Integration tests
│
└── Tooling/
    ├── fastlane/
    │   ├── Fastfile
    │   ├── Appfile
    │   └── Matchfile
    ├── scripts/
    │   ├── bootstrap.sh
    │   ├── generate-project.sh
    │   └── run-tests.sh
    ├── .github/
    │   └── workflows/
    │       ├── ci.yml
    │       ├── release.yml
    │       └── pr-checks.yml
    └── project.yml                             ← XcodeGen / Tuist
```

## Main target — Euroshop/

Features include Authentication, Home, Garage, Appointments, ServiceQuoter, ServiceTracking, AccessoriesStore, Notifications, CustomerSupport, Promotions, Coupons, VehicleRenewal, SatisfactionSurvey, ServiceHistory, Help, Profile, and Settings.

## Packages/Core — Infrastructure modules

**13 core modules:**
- Networking: HTTP client with interceptors
- Persistence: SwiftData and migrations
- Storage: UserDefaults, Keychain, FileSystem
- Authentication: Session and token management
- Biometrics: Face/Touch ID support
- PushNotifications: Firebase Cloud Messaging
- Analytics: Event tracking
- Crashlytics: Error reporting
- Logging: Structured logging
- DeepLinking: URL and push notification routing
- Security: Certificate pinning, encryption
- Maps: Google Maps/MapKit integration
- Payments: Multi-provider payment processor

## Packages/Shared — Shared modules

**7 shared modules:**
- DesignSystem: Colors, typography, spacing tokens
- UIComponents: Reusable UI elements
- SharedDomain: Common entities (Vehicle, User, Money)
- Extensions: Swift/SwiftUI helpers
- Utilities: Formatters, validators, generators
- Testing: Test helpers and fixtures
- Mocks: Mock implementations for testing

## Packages/Integrations — External integrations

- SIMAClient: Integration with SIMA backend for vehicles and appointments

## Test targets

- EuroshopTests: Unit and lightweight integration tests
- EuroshopUITests: User interface automation tests
- EuroshopIntegrationTests: Real environment integration tests

---

## Quantitative summary

```
Total modules in Packages/                   21
├── Core                                     13
├── Shared                                    7
└── Integrations                              1

Features in main target                      17

Layers per feature                            3 (Domain / Data / Presentation)

Test targets                                  3 (Unit / UI / Integration)
```

---

## Tree conventions

Each `Packages/Core/*` and `Packages/Shared/*` folder is an independent SPM package with its own `Package.swift`, `Sources/` folder and `Tests/` folder.

SPM packages follow the Swift Package Manager standard: `Sources/[PackageName]/` for production code and `Tests/[PackageName]Tests/` for tests.

Within each feature, the `Domain/`, `Data/`, and `Presentation/` folders are mandatory and follow the same substructure, allowing developers to navigate any feature predictably.

File names match the names of the types they contain. One file per main type, except for small related models that can be grouped together.
