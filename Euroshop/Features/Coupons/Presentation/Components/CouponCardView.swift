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

    private enum FigmaColor {
        static let activeTitle = Color(hex: "#0C0E10")
        static let activeDetail = Color(hex: "#525252")
        /// Por vencer card (structure.json heading / paragraph).
        static let expiringTitle = Color(hex: "#101828")
        static let expiringDetail = Color(hex: "#4A5565")
        static let codeLabel = Color(hex: "#6A7282")
        static let codeValue = Color(hex: "#0C0E10")
        static let validity = Color(hex: "#6A7282")
        static let divider = Color(hex: "#F3F4F6")
        static let primaryButton = Color(hex: "#28303F")
        /// Figma rgb(245, 73, 0)
        static let expiringAccent = Color(hex: "#F54900")
        static let cardBorder = Color.black.opacity(0.08)
    }

    private var isExpiringCard: Bool { coupon.daysUntilExpiry != nil }

    private var titleColor: Color {
        isExpiringCard ? FigmaColor.expiringTitle : FigmaColor.activeTitle
    }

    private var detailColor: Color {
        isExpiringCard ? FigmaColor.expiringDetail : FigmaColor.activeDetail
    }

    private enum Metrics {
        static let radius: CGFloat = 14
        static let padding: CGFloat = 24
        static let buttonRadius: CGFloat = 10
        static let buttonHeight: CGFloat = 36
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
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
                .foregroundStyle(FigmaColor.expiringAccent)
            }

            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .top, spacing: 8) {
                    Text(coupon.title)
                        .font(theme.typography.bodyLarge.weight(.bold))
                        .foregroundStyle(titleColor)
                        .fixedSize(horizontal: false, vertical: true)

                    Spacer(minLength: 8)

                    if let badgeLabel = coupon.badgeLabel {
                        Text(badgeLabel)
                            .font(theme.typography.bodySmall.weight(.medium))
                            .foregroundStyle(FigmaColor.codeLabel)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color(hex: "#F3F4F6"))
                            .clipShape(Capsule())
                    }
                }

                Text(coupon.detail)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(detailColor)
                    .fixedSize(horizontal: false, vertical: true)
            }

            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Código de cupón")
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(FigmaColor.codeLabel)
                    Text(coupon.code)
                        .font(theme.typography.bodyLarge.weight(.bold))
                        .foregroundStyle(FigmaColor.codeValue)
                }

                Spacer(minLength: 16)

                Button(action: onUse) {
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
                .accessibilityLabel("Usar cupón \(coupon.code)")
            }
            .padding(.top, 16)
            .overlay(alignment: .top) {
                Rectangle()
                    .fill(FigmaColor.divider)
                    .frame(height: 1)
            }

            Text(coupon.formattedValidUntilLabel)
                .font(theme.typography.bodySmall)
                .foregroundStyle(FigmaColor.validity)
                .padding(.top, 13)
                .overlay(alignment: .top) {
                    Rectangle()
                        .fill(FigmaColor.divider)
                        .frame(height: 1)
                }
        }
        .padding(Metrics.padding)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous)
                .stroke(FigmaColor.cardBorder, lineWidth: 1)
        }
        .shadow(color: Color.black.opacity(0.1), radius: 1, x: 0, y: 1)
    }
}
