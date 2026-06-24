import DesignSystem
import SwiftUI

struct CouponTabPickerView: View {
    @Binding var selectedTab: CouponListTab
    @Environment(\.theme) private var theme

    private enum Asset {
        static let tabActive = "CouponsIconTabActive"
        static let tabExpiring = "CouponsIconTabExpiring"
    }

    private enum Metrics {
        static let height: CGFloat = 40
        static let iconSize: CGFloat = 20
    }

    var body: some View {
        HStack(spacing: theme.spacing.sm + theme.spacing.xs) {
            tabButton(tab: .active, title: "Activos", iconAsset: Asset.tabActive)
            tabButton(tab: .expiringSoon, title: "Por vencer", iconAsset: Asset.tabExpiring)
        }
    }

    private func tabButton(tab: CouponListTab, title: String, iconAsset: String) -> some View {
        let isSelected = selectedTab == tab

        return Button {
            selectedTab = tab
        } label: {
            HStack(spacing: theme.spacing.sm) {
                Image(iconAsset)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: Metrics.iconSize, height: Metrics.iconSize)
                Text(title)
                    .font(theme.typography.bodyLarge.weight(.medium))
            }
            .foregroundStyle(isSelected ? theme.colors.textOnPrimary : theme.colors.dark.base)
            .frame(maxWidth: .infinity)
            .frame(height: Metrics.height)
            .background(isSelected ? theme.colors.button.base : theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.md, style: .continuous))
            .overlay {
                if !isSelected {
                    RoundedRectangle(cornerRadius: theme.radius.md, style: .continuous)
                        .stroke(theme.colors.grey.light, lineWidth: 1)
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
