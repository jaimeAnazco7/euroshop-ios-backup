import DesignSystem
import SwiftUI

struct CouponTabPickerView: View {
    @Binding var selectedTab: CouponListTab
    @Environment(\.theme) private var theme

    private enum Asset {
        static let tabActive = "CouponsIconTabActive"
        static let tabExpiring = "CouponsIconTabExpiring"
    }

    private enum FigmaColor {
        static let selectedBackground = Color(hex: "#28303F")
        static let unselectedBorder = Color(hex: "#E5E7EB")
        static let unselectedText = Color(hex: "#364153")
    }

    private enum Metrics {
        static let height: CGFloat = 40
        static let radius: CGFloat = 10
        static let iconSize: CGFloat = 20
    }

    var body: some View {
        HStack(spacing: 12) {
            tabButton(tab: .active, title: "Activos", iconAsset: Asset.tabActive)
            tabButton(tab: .expiringSoon, title: "Por vencer", iconAsset: Asset.tabExpiring)
        }
    }

    private func tabButton(tab: CouponListTab, title: String, iconAsset: String) -> some View {
        let isSelected = selectedTab == tab

        return Button {
            selectedTab = tab
        } label: {
            HStack(spacing: 8) {
                Image(iconAsset)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: Metrics.iconSize, height: Metrics.iconSize)
                Text(title)
                    .font(theme.typography.bodyLarge.weight(.medium))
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
}
