import SwiftUI
import DesignSystem

struct HomeView: View {
    @State private var viewModel: HomeViewModel
    @Environment(\.theme) private var theme

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    /// Resolves the active theme: base colors/spacing + vehicle's typography (or default).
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

            VStack(alignment: .leading, spacing: 0) {
                vehicleHeader
                    .padding(.top, 56)
                    .padding(.horizontal, 24)
                    .opacity(viewModel.isLoaded ? 1 : 0)
                    .animation(.easeOut(duration: 0.2), value: viewModel.isLoaded)

                Spacer()
            }
        }
        .animation(.easeInOut(duration: 0.35), value: viewModel.selectedVehicle?.id)
        .sheet(isPresented: $viewModel.showingPicker) {
            VehiclePickerSheet(viewModel: viewModel)
                .applyTheme(.euroshop)
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
        }
        .task { await viewModel.loadVehicles() }
    }

    // MARK: - Subviews

    private var vehicleHeader: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(viewModel.selectedVehicle?.name ?? "Sin vehículo")
                .font(activeTheme.typography.title1)
                .foregroundStyle(activeTheme.colors.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)

            Text(viewModel.selectedVehicle?.description ?? "")
                .font(activeTheme.typography.bodyMedium)
                .foregroundStyle(activeTheme.colors.grey.darkest)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack {
                Spacer()
                changeButton
            }
        }
    }

    private var changeButton: some View {
        Button {
            viewModel.pendingSelection = viewModel.selectedVehicle
            viewModel.showingPicker = true
        } label: {
            HStack(spacing: 6) {
                Image(systemName: "arrow.triangle.2.circlepath")
                    .font(.system(size: 13, weight: .medium))
                Text("Cambiar")
                    .font(activeTheme.typography.bodySmall)
            }
            .foregroundStyle(activeTheme.colors.textPrimary)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(activeTheme.colors.surface)
            .clipShape(Capsule())
            .overlay(Capsule().stroke(activeTheme.colors.border, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    HomeView(viewModel: .make())
        .applyTheme(.euroshop)
}
