import Foundation

enum AppRoute: Hashable {
    case welcome
    case login
    case register
    case home
    case garage
    case appointments
    case profile
    case settings
    /// Interactive map screen (reusable UIComponents map).
    case mapExplore
}
