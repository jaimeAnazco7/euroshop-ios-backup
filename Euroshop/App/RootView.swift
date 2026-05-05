import SwiftUI
import DesignSystem

struct RootView: View {
    @State private var router = AppRouter()

    var body: some View {
        NavigationStack(path: $router.path) {
            LoginView(viewModel: .make())
                .navigationDestination(for: AppRoute.self) { route in
                    routeDestination(for: route)
                }
        }
        .environment(router)
    }

    @ViewBuilder
    private func routeDestination(for route: AppRoute) -> some View {
        switch route {
        case .home:
            Text("Home") // Replace with HomeView
        case .garage:
            Text("Garage") // Replace with GarageView
        case .appointments:
            Text("Appointments")
        case .profile:
            Text("Profile")
        case .settings:
            Text("Settings")
        case .welcome, .login, .register:
            EmptyView()
        }
    }
}

#Preview {
    RootView()
        .applyTheme(.euroshop)
}
