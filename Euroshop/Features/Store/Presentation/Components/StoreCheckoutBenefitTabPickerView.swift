import DesignSystem
import SwiftUI

/// Figma screen 7 — tabs «Cupones» | «Promociones» (checkout context).
struct StoreCheckoutBenefitTabPickerView: View {
    @Binding var selectedTab: StoreCheckoutBenefitTab
    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let selectedBackground = Color(hex: "#28303F")
        static let unselectedBorder = Color(hex: "#E5E7EB")
        static let unselectedText = Color(hex: "#364153")
    }

    private enum Metrics {
        static let height: CGFloat = 40
        static let radius: CGFloat = 10
    }

    var body: some View {
        HStack(spacing: 12) {
            tabButton(tab: .coupons, title: "Cupones")
            tabButton(tab: .promotions, title: "Promociones")
        }
    }

    private func tabButton(tab: StoreCheckoutBenefitTab, title: String) -> some View {
        let isSelected = selectedTab == tab

        return Button {
            selectedTab = tab
        } label: {
            Text(title)
                .font(theme.typography.bodyLarge.weight(.medium))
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
}
