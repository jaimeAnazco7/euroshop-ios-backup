import SwiftUI

struct RootView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color(UIColor.systemBackground)
                    .ignoresSafeArea()

                VStack(spacing: 24) {
                    Spacer()

                    VStack(spacing: 16) {
                        Image(systemName: "car.fill")
                            .font(.system(size: 64))
                            .foregroundStyle(.blue)

                        Text("EUROSHOP")
                            .font(.system(size: 40, weight: .bold, design: .default))
                            .tracking(2)

                        Text("Automotive Solutions Platform")
                            .font(.system(size: 16, weight: .regular))
                            .foregroundStyle(.gray)

                        NavigationLink(value: AppRoute.mapExplore) {
                            Label("Open interactive map", systemImage: "map")
                        }
                        .buttonStyle(.borderedProminent)
                        .padding(.top, 8)
                    }

                    Spacer()
                }
                .frame(maxWidth: .infinity)
            }
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .mapExplore:
                    MapExploreView(viewModel: DependencyContainer.shared.makeMapExploreViewModel())
                case .welcome, .login, .register, .home, .garage, .appointments, .profile, .settings:
                    Text("Coming soon")
                        .navigationTitle(String(describing: route))
                }
            }
        }
    }
}

#Preview {
    RootView()
}
