import SwiftUI
import DesignSystem

/// Placeholder for Figma "Éxito - Añadir Carro" (screen 5); refine in a follow-up commit.
struct GarageAddVehicleSuccessView: View {
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    var body: some View {
        VStack(spacing: theme.spacing.lg) {
            Spacer()
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 72))
                .foregroundStyle(Color(hex: "#00A63E"))
            Text("Carro Añadido Con Éxito")
                .font(theme.typography.title2)
                .foregroundStyle(theme.colors.textPrimary)
                .multilineTextAlignment(.center)
            Spacer()
            Button {
                router.pop(count: 2)
            } label: {
                Text("Ir a Garage")
                    .font(theme.typography.button)
                    .foregroundStyle(theme.colors.textOnPrimary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(theme.colors.textPrimary)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(theme.colors.background)
        .navigationBarHidden(true)
    }
}
