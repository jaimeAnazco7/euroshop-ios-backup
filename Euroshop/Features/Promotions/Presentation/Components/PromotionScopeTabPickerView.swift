import DesignSystem
import SwiftUI
import UIKit

/// Figma tabs: "Vehículo actual" / "Todos los vehículos".
struct PromotionScopeTabPickerView: View {
    @Binding var selectedScope: PromotionVehicleScope
    @Environment(\.theme) private var theme

    private enum Asset {
        static let tabCurrentVehicle = "PromotionsIconTabCurrentVehicle"
        static let tabAllVehicles = "PromotionsIconTabAllVehicles"
    }

    private enum FigmaColor {
        static let selectedBackground = Color(hex: "#28303F")
        static let unselectedBorder = Color(hex: "#E5E7EB")
        static let unselectedText = Color(hex: "#364153")
    }

    private enum Metrics {
        static let height: CGFloat = 50
        static let radius: CGFloat = 10
        static let iconSize: CGFloat = 20
    }

    var body: some View {
        HStack(spacing: 16) {
            tabButton(
                scope: .currentVehicle,
                title: "Vehículo actual",
                iconAsset: Asset.tabCurrentVehicle,
                systemFallback: "car.fill"
            )
            tabButton(
                scope: .allVehicles,
                title: "Todos los vehículos",
                iconAsset: Asset.tabAllVehicles,
                systemFallback: "tag.fill"
            )
        }
    }

    private func tabButton(
        scope: PromotionVehicleScope,
        title: String,
        iconAsset: String,
        systemFallback: String
    ) -> some View {
        let isSelected = selectedScope == scope

        return Button {
            selectedScope = scope
        } label: {
            HStack(spacing: 8) {
                tabIcon(assetName: iconAsset, systemFallback: systemFallback, isSelected: isSelected)
                Text(title)
                    .font(theme.typography.bodyLarge)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }
            .foregroundStyle(isSelected ? Color.white : FigmaColor.unselectedText)
            .frame(maxWidth: .infinity)
            .frame(height: Metrics.height)
            .background(isSelected ? FigmaColor.selectedBackground : Color.white)
            .clipShape(RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous))
            .overlay {
                if !isSelected {
                    RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous)
                        .stroke(FigmaColor.unselectedBorder, lineWidth: 1)
                }
            }
            .shadow(
                color: Color.black.opacity(isSelected ? 0.1 : 0),
                radius: 2,
                x: 0,
                y: 2
            )
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    @ViewBuilder
    private func tabIcon(assetName: String, systemFallback: String, isSelected: Bool) -> some View {
        if UIImage(named: assetName) != nil {
            Image(assetName)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: Metrics.iconSize, height: Metrics.iconSize)
        } else {
            Image(systemName: systemFallback)
                .font(.system(size: Metrics.iconSize - 4, weight: .medium))
        }
    }
}
