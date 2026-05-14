import SwiftUI
import DesignSystem

struct RootView: View {
    @State private var isAuthenticated = false
    @State private var router = AppRouter()
    @State private var authRouter = AppRouter()

    var body: some View {
        if isAuthenticated {
            mainNavigationStack
        } else {
            authNavigationStack
        }
    }

    private var authNavigationStack: some View {
        NavigationStack(path: $authRouter.path) {
            LoginView(viewModel: .make()) {
                isAuthenticated = true
            }
            .navigationDestination(for: AppRoute.self) { route in
                authRouteDestination(for: route)
            }
        }
        .environment(authRouter)
    }

    private var mainNavigationStack: some View {
        NavigationStack(path: $router.path) {
            HomeView(viewModel: .make())
                .navigationDestination(for: AppRoute.self) { route in
                    routeDestination(for: route)
                }
        }
        .environment(router)
        .applyTheme(.euroshop)
    }

    @ViewBuilder
    private func authRouteDestination(for route: AppRoute) -> some View {
        switch route {
        case .register:
            RegisterView(viewModel: .make()) {
                isAuthenticated = true
            }
        case .forgotPassword:
            ForgotPasswordView(viewModel: .make())
        case .forgotPasswordConfirmation(let email):
            ForgotPasswordConfirmationView(email: email)
        case .resetPassword(let token):
            ResetPasswordView(viewModel: .make(token: token))
        default:
            EmptyView()
        }
    }

    @ViewBuilder
    private func routeDestination(for route: AppRoute) -> some View {
        switch route {
        case .mapExplore:
            MapExploreView(viewModel: DependencyContainer.shared.makeMapExploreViewModel())
        case .home:
            Text("Home")
        case .garage:
            Text("Garage")
        case .appointments:
            Text("Appointments")
        case .profile:
            Text("Profile")
        case .settings:
            Text("Settings")
        case .welcome, .login, .register, .forgotPassword:
            EmptyView()
        case .forgotPasswordConfirmation(_):
            EmptyView()
        case .resetPassword(_):
            EmptyView()
        }
    }
}

#Preview {
    RootView()
        .applyTheme(.euroshop)
}
