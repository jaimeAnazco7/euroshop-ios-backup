import DesignSystem
import SwiftUI

/// Figma screen 6 — read-only «Resumen del pedido» card on success detail.
struct StoreCheckoutOrderSummaryCardView: View {
    let productName: String
    let quantityLabel: String
    let linePrice: String
    let couponLabel: String
    let discountAmount: String
    let showsCouponLine: Bool
    let subtotalAmount: String
    let totalAmount: String

    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let heading = Color(hex: "#101828")
        static let body = Color(hex: "#101828")
        static let muted = Color(hex: "#898D9E")
        static let discount = Color(hex: "#D61414")
        static let cardBackground = Color(hex: "#F9FAFB")
        static let divider = Color(hex: "#D6D9DD")
    }

    private enum Metrics {
        static let radius: CGFloat = 16
        static let hPad: CGFloat = 24
        static let vPad: CGFloat = 8
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Resumen del pedido")
                .font(theme.typography.bodyLarge.weight(.semibold))
                .foregroundStyle(FigmaColor.heading)

            productRow

            Divider()
                .overlay(FigmaColor.divider)

            if showsCouponLine {
                summaryRow(label: couponLabel, value: discountAmount, valueColor: FigmaColor.discount)
            }

            summaryRow(label: "Subtotal", value: subtotalAmount)
            summaryRow(label: "Total", value: totalAmount, isTotal: true)
        }
        .padding(.horizontal, Metrics.hPad)
        .padding(.vertical, Metrics.vPad)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(FigmaColor.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous))
    }

    private var productRow: some View {
        HStack(alignment: .top, spacing: 8) {
            VStack(alignment: .leading, spacing: 4) {
                Text(productName)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(FigmaColor.body)
                Text(quantityLabel)
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(FigmaColor.muted)
            }
            Spacer(minLength: 8)
            Text(linePrice)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.body)
        }
    }

    private func summaryRow(
        label: String,
        value: String,
        valueColor: Color? = nil,
        isTotal: Bool = false
    ) -> some View {
        HStack {
            Text(label)
                .font(isTotal ? theme.typography.bodyLarge.weight(.semibold) : theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.body)
            Spacer()
            Text(value)
                .font(isTotal ? theme.typography.bodyLarge.weight(.semibold) : theme.typography.bodyMedium)
                .foregroundStyle(valueColor ?? FigmaColor.body)
        }
    }
}
