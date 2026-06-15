import DesignSystem
import SwiftUI

struct HelpContactOptionRowView: View {
    let option: HelpContactOption
    let onTap: () -> Void
    @Environment(\.theme) private var theme

    private enum Asset {
        static let chevronRight = "HelpIconChevronRight"
        static let chevronRightLight = "HelpIconChevronRightLight"
        static let clock = "HelpIconClock"
    }

    private enum FigmaColor {
        static let featuredBackground = Color(hex: "#28303F")
        static let featuredSubtitle = Color(hex: "#DBEAFE")
        static let title = Color(hex: "#101828")
        static let subtitle = Color(hex: "#6A7282")
        static let schedule = Color(hex: "#6C6C6C")
        static let iconCircle = Color(hex: "#EBEBEB")
        static let cardShadow = Color.black.opacity(0.1)
    }

    private enum Metrics {
        static let radius: CGFloat = 14
        static let iconCircleSize: CGFloat = 48
        static let rowIconSize: CGFloat = 24
        static let chevronSize: CGFloat = 24
        static let clockSize: CGFloat = 14
        static let hPadding: CGFloat = 24
        static let vPadding: CGFloat = 8
    }

    var body: some View {
        Button(action: onTap) {
            HStack(alignment: .center, spacing: 16) {
                iconBadge
                textBlock
                Spacer(minLength: 8)
                chevron
            }
            .padding(.horizontal, Metrics.hPadding)
            .padding(.vertical, Metrics.vPadding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(option.isFeatured ? FigmaColor.featuredBackground : theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous))
            .shadow(color: FigmaColor.cardShadow, radius: 3, x: 0, y: 2)
        }
        .buttonStyle(.plain)
    }

    private var iconBadge: some View {
        ZStack {
            Circle()
                .fill(option.isFeatured ? Color.white : FigmaColor.iconCircle)
            Image(option.iconAssetName)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: Metrics.rowIconSize, height: Metrics.rowIconSize)
                .foregroundStyle(option.isFeatured ? FigmaColor.featuredBackground : FigmaColor.title)
        }
        .frame(width: Metrics.iconCircleSize, height: Metrics.iconCircleSize)
    }

    private var textBlock: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(option.title)
                .font(theme.typography.bodyLarge.weight(.bold))
                .foregroundStyle(option.isFeatured ? Color.white : FigmaColor.title)
                .multilineTextAlignment(.leading)

            Text(option.subtitle)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(option.isFeatured ? FigmaColor.featuredSubtitle : FigmaColor.subtitle)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)

            if let schedule = option.schedule {
                HStack(spacing: 6) {
                    Image(Asset.clock)
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                        .frame(width: Metrics.clockSize, height: Metrics.clockSize)
                    Text(schedule)
                        .font(theme.typography.bodySmall)
                }
                .foregroundStyle(FigmaColor.schedule)
                .padding(.top, 2)
            }
        }
    }

    @ViewBuilder
    private var chevron: some View {
        let asset = option.isFeatured ? Asset.chevronRightLight : Asset.chevronRight
        Image(asset)
            .resizable()
            .renderingMode(.template)
            .scaledToFit()
            .frame(width: Metrics.chevronSize, height: Metrics.chevronSize)
            .foregroundStyle(option.isFeatured ? Color.white : FigmaColor.subtitle)
    }
}
