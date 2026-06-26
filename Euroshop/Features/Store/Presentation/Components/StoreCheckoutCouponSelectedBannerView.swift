import DesignSystem
import SwiftUI
import UIKit

/// Figma screen 9 — «Cupón Seleccionado» pill shown on checkout when a coupon is applied.
struct StoreCheckoutCouponSelectedBannerView: View {
    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let background = Color(hex: "#EBFFEB")
        static let border = Color(hex: "#F8FFFA")
        static let title = Color(hex: "#42A40A")
        static let checkCircle = Color(hex: "#4DCE03")
    }

    private enum Asset {
        static let checkmark = "StoreCheckoutCouponSelectedCheckmark"
    }

    private enum Metrics {
        static let radius: CGFloat = 16
        static let checkSize: CGFloat = 28
        static let checkIconSize: CGFloat = 16
        static let hPad: CGFloat = 16
        static let vPad: CGFloat = 8
    }

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(FigmaColor.checkCircle)
                    .frame(width: Metrics.checkSize, height: Metrics.checkSize)
                checkmarkIcon
            }

            Text("Cupón Seleccionado")
                .font(theme.typography.bodyLarge)
                .foregroundStyle(FigmaColor.title)
                .lineLimit(1)
        }
        .padding(.horizontal, Metrics.hPad)
        .padding(.vertical, Metrics.vPad)
        .background(FigmaColor.background)
        .overlay(
            RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous)
                .stroke(FigmaColor.border, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Cupón seleccionado")
    }

    @ViewBuilder
    private var checkmarkIcon: some View {
        if UIImage(named: Asset.checkmark) != nil {
            Image(Asset.checkmark)
                .resizable()
                .scaledToFit()
                .frame(width: Metrics.checkIconSize, height: Metrics.checkIconSize)
        } else {
            Image(systemName: "checkmark")
                .font(.caption.weight(.bold))
                .foregroundStyle(Color.white)
        }
    }
}

#Preview {
    StoreCheckoutCouponSelectedBannerView()
        .padding()
        .applyTheme(.euroshop)
}
