import SwiftUI

@Observable
final class AppRouter {
    var path: NavigationPath = NavigationPath()

    func push(_ route: AppRoute) {
        path.append(route)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func pop(count: Int) {
        for _ in 0..<max(0, count) {
            guard !path.isEmpty else { break }
            path.removeLast()
        }
    }

    func popToRoot() {
        path = NavigationPath()
    }
}
