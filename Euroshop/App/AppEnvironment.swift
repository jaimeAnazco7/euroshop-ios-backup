import Foundation

enum AppEnvironment {
    case development
    case staging
    case production

    static let current: AppEnvironment = .development
}
