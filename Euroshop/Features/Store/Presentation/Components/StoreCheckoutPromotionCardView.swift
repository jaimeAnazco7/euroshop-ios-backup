import DesignSystem
import SwiftUI
import UIKit

/// Figma screen 8 — promotion card with hero image and «28% OFF» badge.
struct StoreCheckoutPromotionCardView: View {
    let promotion: StoreCheckoutPromotion
    let onUse: () -> Void

    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let title = Color(hex: "#0C0E10")
        static let detail = Color(hex: "#525252")
        static let badgeBackground = Color(hex: "#FF4842")
        static let codeLabel = Color(hex: "#6A7282")
        static let codeValue = Color(hex: "#0C0E10")
        static let validity = Color(hex: "#6A7282")
        static let primaryButton = Color(hex: "#28303F")
        static let cardBorder = Color.black.opacity(0.08)
        static let divider = Color(hex: "#F3F4F6")
    }

    private enum Metrics {
        static let radius: CGFloat = 14
        static let imageHeight: CGFloat = 160
        static let padding: CGFloat = 16
        static let buttonHeight: CGFloat = 36
        static let buttonRadius: CGFloat = 10
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            heroImage

            Text(promotion.title)
                .font(theme.typography.bodyLarge.weight(.bold))
                .foregroundStyle(FigmaColor.title)
                .fixedSize(horizontal: false, vertical: true)

            Text(promotion.detail)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.detail)
                .fixedSize(horizontal: false, vertical: true)

            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Código de cupón")
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(FigmaColor.codeLabel)
                    Text(promotion.promoCode)
                        .font(theme.typography.bodyLarge.weight(.bold))
                        .foregroundStyle(FigmaColor.codeValue)
                }

                Spacer(minLength: 16)

                Button(action: onUse) {
                    Text("Usar cupón")
                        .font(theme.typography.button)
                        .foregroundStyle(Color.white)
                        .padding(.horizontal, 20)
                        .frame(height: Metrics.buttonHeight)
                        .background(FigmaColor.primaryButton)
                        .clipShape(RoundedRectangle(cornerRadius: Metrics.buttonRadius, style: .continuous))
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Usar promoción \(promotion.promoCode)")
            }
            .padding(.top, 8)
            .overlay(alignment: .top) {
                Rectangle()
                    .fill(FigmaColor.divider)
                    .frame(height: 1)
            }

            Text(promotion.validUntilLabel)
                .font(theme.typography.bodySmall)
                .foregroundStyle(FigmaColor.validity)
                .padding(.top, 4)
        }
        .padding(Metrics.padding)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous)
                .stroke(FigmaColor.cardBorder, lineWidth: 1)
        }
        .shadow(color: Color.black.opacity(0.08), radius: 4, x: 0, y: 2)
    }

    private var heroImage: some View {
        ZStack(alignment: .topTrailing) {
            Group {
                if UIImage(named: promotion.imageAsset) != nil {
                    Image(promotion.imageAsset)
                        .resizable()
                        .scaledToFill()
                } else {
                    ZStack {
                        theme.colors.grey.lighter
                        Image(systemName: "wrench.and.screwdriver")
                            .font(.largeTitle)
                            .foregroundStyle(theme.colors.grey.darkest.opacity(0.35))
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: Metrics.imageHeight)
            .clipped()

            Text(promotion.discountBadge)
                .font(theme.typography.bodySmall.weight(.bold))
                .foregroundStyle(Color.white)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(FigmaColor.badgeBackground)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .padding(10)
        }
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}
