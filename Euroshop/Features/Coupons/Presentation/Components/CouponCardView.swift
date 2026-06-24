import DesignSystem
import SwiftUI

struct CouponCardView: View {
    let coupon: Coupon
    let onUse: () -> Void
    @Environment(\.theme) private var theme

    private enum Asset {
        /// Orange clock on card (Figma "Cupones - Por vencer" banner).
        static let expiringBadge = "CouponsIconExpiringBadge"
    }

    /// Figma-only accent without a semantic theme token yet.
    private enum FigmaAccent {
        static let expiring = Color(hex: "#F54900")
    }

    private enum Metrics {
        static let buttonHeight: CGFloat = 36
    }

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.sm + theme.spacing.xs) {
            if let expiringLabel = coupon.expiringSoonLabel {
                HStack(spacing: 6) {
                    Image(Asset.expiringBadge)
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                        .frame(width: 16, height: 16)
                    Text(expiringLabel)
                        .font(theme.typography.bodySmall.weight(.medium))
                }
                .foregroundStyle(FigmaAccent.expiring)
            }

            VStack(alignment: .leading, spacing: theme.spacing.sm) {
                Text(coupon.displayTitle)
                    .font(theme.typography.bodyLarge.weight(.bold))
                    .foregroundStyle(theme.colors.dark.darkest)
                    .fixedSize(horizontal: false, vertical: true)

                Text(coupon.detail)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: theme.spacing.xs) {
                    Text("Código de cupón")
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(theme.colors.textSecondary)
                    Text(coupon.code)
                        .font(theme.typography.bodyLarge.weight(.bold))
                        .foregroundStyle(theme.colors.dark.darkest)
                }

                Spacer(minLength: theme.spacing.md)

                Button(action: onUse) {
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
                .accessibilityLabel("Usar cupón \(coupon.code)")
            }
            .padding(.top, theme.spacing.md)
            .overlay(alignment: .top) {
                Rectangle()
                    .fill(theme.colors.divider)
                    .frame(height: 1)
            }

            Text(coupon.formattedValidUntilLabel)
                .font(theme.typography.bodySmall)
                .foregroundStyle(theme.colors.textSecondary)
                .padding(.top, 13)
                .overlay(alignment: .top) {
                    Rectangle()
                        .fill(theme.colors.divider)
                        .frame(height: 1)
                }
        }
        .padding(theme.spacing.lg)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.lg, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: theme.radius.lg, style: .continuous)
                .stroke(theme.colors.border.opacity(0.35), lineWidth: 1)
        }
        .shadow(color: Color.black.opacity(0.1), radius: 1, x: 0, y: 1)
    }
}
