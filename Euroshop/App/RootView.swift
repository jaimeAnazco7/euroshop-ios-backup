import SwiftUI

struct RootView: View {
    @State private var viewModel = DependencyContainer.shared.makeRootViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                Color(UIColor.systemBackground)
                    .ignoresSafeArea()

                Group {
                    switch viewModel.flow {
                    case .loading:
                        LoadingSplashView {
                            viewModel.handleSplashFinished()
                        }
                    case .onboarding:
                        OnboardingView {
                            viewModel.handleOnboardingFinished()
                        }
                    case .home:
                        HomePlaceholderView()
                    case .login:
                        LoginPlaceholderView()
                    }
                }
            }
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .welcome, .login, .register, .home, .garage, .appointments, .profile, .settings:
                    Text("Coming soon")
                        .navigationTitle(String(describing: route))
                }
            }
        }
    }
}

private struct HomePlaceholderView: View {
    var body: some View {
        ZStack {
            Color(UIColor.systemBackground)
                .ignoresSafeArea()

            Text("Home")
                .font(.title2.bold())
        }
    }
}

private struct LoginPlaceholderView: View {
    var body: some View {
        ZStack {
            Color(UIColor.systemBackground)
                .ignoresSafeArea()

            Text("Coming soon")
                .font(.title3.weight(.semibold))
        }
        .navigationTitle("login")
    }
}

#Preview {
    RootView()
}
