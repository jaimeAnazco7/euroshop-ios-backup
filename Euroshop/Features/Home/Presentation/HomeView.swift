import SwiftUI
import DesignSystem

/// Orchestrates home flow phases: start hero (`HomeStartView`) vs main dashboard (`HomeDashboardView`).
struct HomeView: View {
    @State private var viewModel: HomeViewModel
    @Environment(\.theme) private var theme
    private let onSignOut: () -> Void

    init(viewModel: HomeViewModel, onSignOut: @escaping () -> Void = {}) {
        _viewModel = State(initialValue: viewModel)
        self.onSignOut = onSignOut
    }

    private var activeTheme: Theme {
        guard let name = viewModel.selectedVehicle?.typographyTheme,
              let typography = TypographyTokens.named(name) else {
            return theme
        }
        return theme.withTypography(typography)
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            activeTheme.colors.background
                .ignoresSafeArea()

            Group {
                switch viewModel.homePhase {
                case .startHero:
                    HomeStartView(viewModel: viewModel)
                case .mainContent:
                    HomeDashboardView(viewModel: viewModel)
                }
            }
            .opacity(viewModel.isLoaded ? 1 : 0)
            .animation(.easeOut(duration: 0.2), value: viewModel.isLoaded)

            if viewModel.isChangingVehicle {
                VehicleChangeLoadingOverlay()
                    .applyTheme(activeTheme)
                    .transition(.opacity)
                    .zIndex(10)
            }
        }
        .animation(.easeInOut(duration: 0.25), value: viewModel.isChangingVehicle)
        .animation(.easeInOut(duration: 0.35), value: viewModel.selectedVehicle?.id)
        .animation(.easeInOut(duration: 0.28), value: viewModel.homePhase)
        .sheet(isPresented: $viewModel.showingPicker) {
            VehiclePickerSheet(viewModel: viewModel)
                .applyTheme(.euroshop)
                .presentationDetents([.fraction(0.58)])
                .presentationDragIndicator(.visible)
        }
        .task {
            viewModel.onSignOut = onSignOut
            await viewModel.loadVehicles()
        }
    }
}

// MARK: - Previews

#Preview("Light") {
    HomeView(
        viewModel: DependencyContainer.shared.makeHomeViewModel()
    )
    .applyTheme(.euroshop)
}

#Preview("Dark") {
    HomeView(
        viewModel: DependencyContainer.shared.makeHomeViewModel()
    )
    .applyTheme(.euroshop)
    .preferredColorScheme(.dark)
}
