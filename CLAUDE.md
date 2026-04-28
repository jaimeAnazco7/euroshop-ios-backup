# Euroshop iOS

iOS shopping and service management app for the Euroshop e-commerce platform.

## Project info

- **Stack**: Swift 6, SwiftUI, Xcode 16+
- **Min iOS**: 14.0
- **Architecture**: Clean Architecture with local SPM modules
- **Package Manager**: SPM (Swift Package Manager)

## Key files

- `README.md` — Quick start guide
- `Docs/architecture.md` — Detailed architecture and module organization
- `Docs/conventional-commits.md` — Commit message standards
- `Docs/three.md` — Complete project file structure

## Main modules

**Core (13):** Networking, Persistence, Storage, Authentication, Biometrics, PushNotifications, Analytics, Crashlytics, Logging, DeepLinking, Security, Maps, Payments

**Shared (7):** DesignSystem, UIComponents, SharedDomain, Extensions, Utilities, Testing, Mocks

**Features (17):** Authentication, Home, Garage, Appointments, ServiceQuoter, ServiceTracking, AccessoriesStore, Notifications, CustomerSupport, Promotions, Coupons, VehicleRenewal, SatisfactionSurvey, ServiceHistory, Help, Profile, Settings

## Development

- Branch strategy: `main` (releases), `develop` (dev), `feat/*` (features)
- All documentation is in English
- Follow Conventional Commits for messages
