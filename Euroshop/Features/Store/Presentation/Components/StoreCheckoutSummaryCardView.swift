import DesignSystem
import SwiftUI
import UIKit
import UIComponents

struct StoreCheckoutSummaryCardView: View {
    let productName: String
    let productPrice: String
    var productImageURL: URL?
    let summarySubtitle: String
    let totalLabel: String
    var formattedCouponDiscount: String?
    var showsDiscountControls: Bool = true

    @Binding var discountCode: String
    let onApplyDiscount: () -> Void
    let onSelectCoupon: () -> Void

    @Environment(\.theme) private var theme

    private enum Asset {
        static let productThumb = "StoreCheckoutProductThumb"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#303030")
        static let subtitle = Color(hex: "#898D9E")
        static let link = Color(hex: "#303030")
        static let applyButton = Color(hex: "#0C0E10")
        static let sheetHandle = Color(hex: "#DDE2E5")
        static let couponDiscount = Color(hex: "#D61414")
    }

    private enum Metrics {
        static let radius: CGFloat = 24
        static let thumbSize: CGFloat = 48
        static let applyWidth: CGFloat = 88
        static let applyHeight: CGFloat = 44
    }

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.md) {
            Capsule()
                .fill(FigmaColor.sheetHandle)
                .frame(width: 40, height: 4)
                .frame(maxWidth: .infinity)

            Text("Resumen de Compra")
                .font(theme.typography.title2)
                .foregroundStyle(FigmaColor.title)

            Text(summarySubtitle)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
                .fixedSize(horizontal: false, vertical: true)

            productRow

            HStack {
                Text("Total:")
                    .font(theme.typography.bodyLarge.weight(.semibold))
                    .foregroundStyle(FigmaColor.title)
                Spacer()
                Text(totalLabel)
                    .font(theme.typography.bodyLarge.weight(.semibold))
                    .foregroundStyle(FigmaColor.title)
            }

            if let formattedCouponDiscount {
                HStack {
                    Text("CUPON")
                        .font(theme.typography.bodyMedium)
                        .foregroundStyle(FigmaColor.title)
                    Spacer()
                    Text(formattedCouponDiscount)
                        .font(theme.typography.bodyMedium)
                        .foregroundStyle(FigmaColor.couponDiscount)
                }
            }

            discountRow

            if showsDiscountControls {
                Button(action: onSelectCoupon) {
                    Text("Seleccionar Cupón")
                        .font(theme.typography.bodyMedium)
                        .foregroundStyle(FigmaColor.link)
                        .underline()
                }
                .buttonStyle(.plain)
                .frame(maxWidth: .infinity, alignment: .center)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 24)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous))
        .shadow(color: Color.black.opacity(0.06), radius: 16, x: 0, y: -4)
    }

    private var productRow: some View {
        HStack(spacing: 12) {
            productThumbnail
            Text(productName)
                .font(theme.typography.bodyLarge.weight(.semibold))
                .foregroundStyle(FigmaColor.title)
                .lineLimit(2)
            Spacer(minLength: 8)
            Text(productPrice)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
        }
    }

    @ViewBuilder
    private var productThumbnail: some View {
        Group {
            if let productImageURL {
                AsyncImage(url: productImageURL) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable().scaledToFill()
                    default:
                        localProductThumbnail
                    }
                }
            } else {
                localProductThumbnail
            }
        }
        .frame(width: Metrics.thumbSize, height: Metrics.thumbSize)
        .clipShape(Circle())
    }

    @ViewBuilder
    private var localProductThumbnail: some View {
        Group {
            if UIImage(named: Asset.productThumb) != nil {
                Image(Asset.productThumb)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    theme.colors.grey.lighter
                    Image(systemName: "circle.grid.2x2")
                        .font(.title3)
                        .foregroundStyle(theme.colors.grey.darkest.opacity(0.4))
                }
            }
        }
    }

    private var discountRow: some View {
        Group {
            if showsDiscountControls {
                HStack(spacing: 8) {
                    TextField("Ingresa código de descuento", text: $discountCode)
                        .font(theme.typography.bodyMedium)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 12)
                        .background(theme.colors.background)
                        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .stroke(theme.colors.border, lineWidth: 1)
                        )

                    Button(action: onApplyDiscount) {
                        Text("Aplicar")
                            .font(theme.typography.bodyMedium.weight(.semibold))
                            .foregroundStyle(Color.white)
                            .frame(width: Metrics.applyWidth, height: Metrics.applyHeight)
                            .background(FigmaColor.applyButton)
                            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
