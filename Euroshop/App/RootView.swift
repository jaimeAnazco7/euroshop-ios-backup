import SwiftUI
import DesignSystem

struct RootView: View {
    @State private var isAuthenticated = false
    @State private var router = AppRouter()

    var body: some View {
        if isAuthenticated {
            mainNavigationStack
        } else {
            LoginView(viewModel: .make()) {
                isAuthenticated = true
            }
        }
    }

    private var mainNavigationStack: some View {
        NavigationStack(path: $router.path) {
            Text("Home") // Replace with HomeView when it exists
                .navigationDestination(for: AppRoute.self) { route in
                    routeDestination(for: route)
                }
        }
        
        .environment(router)
    }

    @ViewBuilder
    private func routeDestination(for route: AppRoute) -> some View {
        switch route {
        case .home:         Text("Home")
        case .garage:       Text("Garage")
        case .appointments: Text("Appointments")
        case .profile:      Text("Profile")
        case .settings:     Text("Settings")
        case .welcome, .login, .register: EmptyView()
        }
    }
}

#Preview {
    RootView()
        .applyTheme(.euroshop)
}
