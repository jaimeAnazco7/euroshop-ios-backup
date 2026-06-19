import DesignSystem
import SwiftUI
import UIKit

struct PromotionCardView: View {
    let promotion: Promotion
    let onUseCoupon: () -> Void
    @Environment(\.theme) private var theme

    /// Figma-only accent without a semantic theme token yet.
    private enum FigmaAccent {
        static let discountBadge = Color(hex: "#EE5A61")
    }

    private enum Metrics {
        static let imageHeight: CGFloat = 165
        static let buttonHeight: CGFloat = 36
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            heroImage
            contentBlock
        }
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.lg, style: .continuous))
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
                    .foregroundStyle(theme.colors.textOnPrimary)
                    .padding(.horizontal, theme.spacing.sm + theme.spacing.xs)
                    .padding(.vertical, theme.spacing.xs)
                    .background(FigmaAccent.discountBadge)
                    .clipShape(Capsule())
                    .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)
                    .padding(theme.spacing.sm + theme.spacing.xs)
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
                    theme.colors.grey.light
                }
            }
        } else if let asset = promotion.imageAssetName, UIImage(named: asset) != nil {
            Image(asset)
                .resizable()
                .scaledToFill()
        } else {
            theme.colors.grey.light
        }
    }

    private var contentBlock: some View {
        VStack(alignment: .leading, spacing: theme.spacing.sm + theme.spacing.xs) {
            VStack(alignment: .leading, spacing: theme.spacing.sm) {
                Text(promotion.displayTitle)
                    .font(theme.typography.bodyLarge.weight(.bold))
                    .foregroundStyle(theme.colors.dark.darkest)
                    .fixedSize(horizontal: false, vertical: true)

                Text(promotion.detail)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            actionRow

            if promotion.couponCode != nil {
                Text(promotion.formattedValidUntilLabel)
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(theme.colors.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, theme.spacing.sm + theme.spacing.xs)
                    .overlay(alignment: .top) {
                        dividerLine
                    }
            }
        }
        .padding(.horizontal, theme.spacing.lg)
        .padding(.vertical, theme.spacing.sm + theme.spacing.xs)
    }

    @ViewBuilder
    private var actionRow: some View {
        HStack(alignment: .center) {
            if let couponCode = promotion.couponCode {
                VStack(alignment: .leading, spacing: theme.spacing.xs) {
                    Text("Código de cupón")
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(theme.colors.textSecondary)
                    Text(couponCode)
                        .font(theme.typography.bodyLarge.weight(.bold))
                        .foregroundStyle(theme.colors.dark.darkest)
                }
            } else {
                Text(promotion.formattedValidUntilLabel)
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(theme.colors.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            Spacer(minLength: theme.spacing.md)

            useCouponButton
        }
        .padding(.top, theme.spacing.md)
        .overlay(alignment: .top) {
            dividerLine
        }
    }

    private var useCouponButton: some View {
        Button(action: onUseCoupon) {
            Text("Usar cupón")
                .font(theme.typography.button)
                .foregroundStyle(theme.colors.textOnPrimary)
                .padding(.horizontal, 20)
                .frame(height: Metrics.buttonHeight)
                .background(theme.colors.button.base)
                .clipShape(RoundedRectangle(cornerRadius: theme.radius.md, style: .continuous))
                .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 2)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(
            promotion.couponCode.map { "Usar cupón \($0)" }
                ?? "Usar cupón para \(promotion.displayTitle)"
        )
    }

    private var dividerLine: some View {
        Rectangle()
            .fill(theme.colors.divider)
            .frame(height: 1)
    }
}
