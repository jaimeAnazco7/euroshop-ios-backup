import DesignSystem
import SwiftUI

/// Figma «Todos los vehículos» — barra vehículo seleccionado + botón Cambiar.
struct PromotionSelectedVehicleBarView: View {
    let vehicleName: String
    let onChangeTapped: () -> Void
    @Environment(\.theme) private var theme

    private enum Asset {
        static let iconChange = "PromotionsIconChangeVehicle"
    }

    private enum Metrics {
        static let changeHeight: CGFloat = 36
        static let iconSize: CGFloat = 16
    }

    var body: some View {
        HStack(alignment: .center) {
            Text(vehicleName)
                .font(theme.typography.bodyLarge)
                .foregroundStyle(theme.colors.textPrimary)
                .lineLimit(1)

            Spacer(minLength: theme.spacing.sm + theme.spacing.xs)

            Button(action: onChangeTapped) {
                HStack(spacing: theme.spacing.xs) {
                    Image(Asset.iconChange)
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                        .frame(width: Metrics.iconSize, height: Metrics.iconSize)
                    Text("Cambiar")
                        .font(theme.typography.bodyMedium)
                }
                .foregroundStyle(theme.colors.button.base)
                .padding(.horizontal, theme.spacing.sm + theme.spacing.xs)
                .padding(.vertical, 6)
                .background(theme.colors.button.light)
                .clipShape(RoundedRectangle(cornerRadius: theme.radius.md, style: .continuous))
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Cambiar vehículo")
        }
        .padding(.horizontal, theme.spacing.sm)
    }
}
