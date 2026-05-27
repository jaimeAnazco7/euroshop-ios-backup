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

    private enum FigmaColor {
        static let vehicleName = Color(hex: "#404649")
        static let changeText = Color(hex: "#242930")
        static let changeBackground = Color(hex: "#F8FDFF")
    }

    private enum Metrics {
        static let changeHeight: CGFloat = 36
        static let changeRadius: CGFloat = 12
        static let iconSize: CGFloat = 16
    }

    var body: some View {
        HStack(alignment: .center) {
            Text(vehicleName)
                .font(theme.typography.bodyLarge)
                .foregroundStyle(FigmaColor.vehicleName)
                .lineLimit(1)

            Spacer(minLength: 12)

            Button(action: onChangeTapped) {
                HStack(spacing: 4) {
                    Image(Asset.iconChange)
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                        .frame(width: Metrics.iconSize, height: Metrics.iconSize)
                    Text("Cambiar")
                        .font(theme.typography.bodyMedium)
                }
                .foregroundStyle(FigmaColor.changeText)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(FigmaColor.changeBackground)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.changeRadius, style: .continuous))
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Cambiar vehículo")
        }
        .padding(.horizontal, 8)
    }
}
