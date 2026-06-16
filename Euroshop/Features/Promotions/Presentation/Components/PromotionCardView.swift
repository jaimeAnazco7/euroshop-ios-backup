import DesignSystem
import SwiftUI
import UIKit

struct PromotionCardView: View {
    let promotion: Promotion
    let onUseCoupon: () -> Void
    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let title = Color(hex: "#0C0E10")
        static let detail = Color(hex: "#525252")
        static let validity = Color(hex: "#6A7282")
        static let imagePlaceholder = Color(hex: "#E5E7EB")
        static let discountBadge = Color(hex: "#EE5A61")
        static let primaryButton = Color(hex: "#28303F")
        static let footerDivider = Color(hex: "#F3F4F6")
    }

    private enum Metrics {
        static let radius: CGFloat = 14
        static let imageHeight: CGFloat = 165
        static let contentHPadding: CGFloat = 24
        static let contentVPadding: CGFloat = 12
        static let buttonRadius: CGFloat = 10
        static let buttonHeight: CGFloat = 36
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            heroImage
            contentBlock
        }
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous))
        .shadow(color: Color.black.opacity(0.1), radius: 1, x: 0, y: 1)
    }

    private var heroImage: some View {
        ZStack(alignment: .topTrailing) {
            heroImageContent
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.imageHeight)
                .clipped()

            if let badge = promotion.discountBadgeLabel {
                Text(badge)
                    .font(theme.typography.bodySmall.weight(.bold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(FigmaColor.discountBadge)
                    .clipShape(Capsule())
                    .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)
                    .padding(12)
            }
        }
    }

    @ViewBuilder
    private var heroImageContent: some View {
        if let imageURL = promotion.imageURL {
            AsyncImage(url: imageURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                default:
                    FigmaColor.imagePlaceholder
                }
            }
        } else if let asset = promotion.imageAssetName, UIImage(named: asset) != nil {
            Image(asset)
                .resizable()
                .scaledToFill()
        } else {
            FigmaColor.imagePlaceholder
        }
    }

    private var contentBlock: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 8) {
                Text(promotion.title)
                    .font(theme.typography.bodyLarge.weight(.bold))
                    .foregroundStyle(FigmaColor.title)
                    .fixedSize(horizontal: false, vertical: true)

                Text(promotion.detail)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(FigmaColor.detail)
                    .fixedSize(horizontal: false, vertical: true)
            }

            HStack(alignment: .center) {
                Text(promotion.formattedValidUntilLabel)
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(FigmaColor.validity)

                Spacer(minLength: 8)

                Button(action: onUseCoupon) {
                    Text("Usar cupón")
                        .font(theme.typography.button)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 20)
                        .frame(height: Metrics.buttonHeight)
                        .background(FigmaColor.primaryButton)
                        .clipShape(RoundedRectangle(cornerRadius: Metrics.buttonRadius, style: .continuous))
                        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 2)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Usar cupón para \(promotion.title)")
            }
            .padding(.top, 4)
            .overlay(alignment: .top) {
                Rectangle()
                    .fill(FigmaColor.footerDivider)
                    .frame(height: 1)
            }
        }
        .padding(.horizontal, Metrics.contentHPadding)
        .padding(.vertical, Metrics.contentVPadding)
    }
}
