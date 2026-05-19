import SwiftUI
import DesignSystem

/// Full-screen dimmed overlay while the active vehicle is switching (Figma "Cambio - Carga").
struct VehicleChangeLoadingOverlay: View {
    @Environment(\.theme) private var theme

    var body: some View {
        ZStack {
            Color.black.opacity(0.55)
                .ignoresSafeArea()

            VStack(spacing: theme.spacing.md) {
                ProgressView()
                    .progressViewStyle(.circular)
                    .tint(theme.colors.background)
                    .scaleEffect(1.35)

                Text("Cambiando...")
                    .font(theme.typography.bodyLarge)
                    .foregroundStyle(theme.colors.background)
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Cambiando vehículo")
    }
}
