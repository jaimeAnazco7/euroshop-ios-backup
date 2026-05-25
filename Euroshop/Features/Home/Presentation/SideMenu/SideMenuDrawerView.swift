import SwiftUI
import DesignSystem

/// Left drawer overlay for HU-011 (Figma). Uses `@Environment(\.theme)` per L-01; panel HEX per L-06 (OBS-013).
struct SideMenuDrawerView: View {
    @Binding var isPresented: Bool
    let onSelect: (SideMenuItem) -> Void

    @Environment(\.theme) private var theme

    /// Layout sizes from Figma export (not all map 1:1 to spacing tokens).
    private enum Metrics {
        static let panelWidth: CGFloat = 294
        static let rowHeight: CGFloat = 44
        static let rowCornerRadius: CGFloat = 10
        static let rowHPadding: CGFloat = 16
        static let rowVPadding: CGFloat = 12
        static let iconSize: CGFloat = 20
        static let iconTextGap: CGFloat = 12
        static let listHorizontalPad: CGFloat = 12
        static let headerLogoSize: CGFloat = 40
        static let closeButtonSize: CGFloat = 36
        static let scrimOpacity: Double = 0.45
    }

    /// Figma-specific panel fill (`rgb(40, 48, 63)`); other colors come from `theme` (L-06).
    private enum FigmaColor {
        static let panelBackground = Color(hex: "#28303F")
    }

    var body: some View {
        ZStack(alignment: .leading) {
            Color.black.opacity(Metrics.scrimOpacity)
                .ignoresSafeArea()
                .onTapGesture { dismiss() }

            HStack(spacing: 0) {
                panel
                Spacer(minLength: 0)
            }
        }
    }

    private var panel: some View {
        VStack(alignment: .leading, spacing: 0) {
            header
            menuDivider
            navigationList
            Spacer(minLength: 0)
            menuDivider
            logoutRow
        }
        .frame(width: Metrics.panelWidth)
        .frame(maxHeight: .infinity, alignment: .topLeading)
        .background(FigmaColor.panelBackground)
        .clipShape(
            UnevenRoundedRectangle(
                cornerRadii: .init(
                    topLeading: 0,
                    bottomLeading: 0,
                    bottomTrailing: theme.radius.xl,
                    topTrailing: theme.radius.xl
                ),
                style: .continuous
            )
        )
    }

    private var header: some View {
        HStack {
            Image("euroshop_logo")
                .resizable()
                .scaledToFit()
                .frame(width: Metrics.headerLogoSize, height: Metrics.headerLogoSize)
                .accessibilityLabel("Euroshop")

            Spacer(minLength: 0)

            Button(action: dismiss) {
                Image("SideMenuIconClose")
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: Metrics.iconSize, height: Metrics.iconSize)
                    .foregroundStyle(theme.colors.textOnPrimary)
                    .frame(width: Metrics.closeButtonSize, height: Metrics.closeButtonSize)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Cerrar menú")
        }
        .padding(.horizontal, theme.spacing.lg)
        .padding(.top, theme.spacing.lg)
        .padding(.bottom, theme.spacing.sm + 4)
    }

    private var navigationList: some View {
        VStack(alignment: .leading, spacing: theme.spacing.xs) {
            ForEach(SideMenuItem.navigationItems) { item in
                menuRow(item)
            }
        }
        .padding(.horizontal, Metrics.listHorizontalPad)
        .padding(.top, theme.spacing.md)
    }

    private var logoutRow: some View {
        menuRow(.logout)
            .padding(.horizontal, Metrics.listHorizontalPad)
            .padding(.vertical, theme.spacing.sm + 5)
    }

    private func menuRow(_ item: SideMenuItem) -> some View {
        Button {
            dismiss()
            onSelect(item)
        } label: {
            HStack(spacing: Metrics.iconTextGap) {
                Image(item.iconAssetName)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: Metrics.iconSize, height: Metrics.iconSize)
                    .foregroundStyle(theme.colors.textOnPrimary)

                Text(item.title)
                    .font(theme.typography.bodyMedium)
                    .fontWeight(item.isLogout ? .medium : .semibold)
                    .foregroundStyle(theme.colors.textOnPrimary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal, Metrics.rowHPadding)
            .padding(.vertical, Metrics.rowVPadding)
            .frame(height: Metrics.rowHeight)
            .contentShape(RoundedRectangle(cornerRadius: Metrics.rowCornerRadius, style: .continuous))
        }
        .buttonStyle(.plain)
    }

    private var menuDivider: some View {
        Rectangle()
            .fill(theme.colors.textOnPrimary.opacity(0.2))
            .frame(height: 1)
    }

    private func dismiss() {
        isPresented = false
    }
}
