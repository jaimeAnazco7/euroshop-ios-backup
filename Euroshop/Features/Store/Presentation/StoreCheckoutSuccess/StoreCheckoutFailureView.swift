import DesignSystem
import SwiftUI
import UIKit

/// Figma screen 5 — «Tienda - Home - Fallo» (payment gateway mock).
struct StoreCheckoutFailureView: View {
    let accessoryId: String
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    private enum Asset {
        static let failureMark = "StoreCheckoutFailureMark"
    }

    private enum FigmaColor {
        static let errorRed = Color(hex: "#FF4842")
        static let errorRedSoft = Color(hex: "#FF4842").opacity(0.18)
        static let title = Color(hex: "#637381")
        static let subtitle = Color(hex: "#919EAB")
        static let primaryButton = Color(hex: "#000000")
        static let secondaryBorder = Color(hex: "#DDE2E5")
        static let secondaryText = Color(hex: "#898D9E")
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let contentWidth: CGFloat = 318
        static let badgeSize: CGFloat = 120
        static let innerBadgeSize: CGFloat = 88
        static let buttonHeight: CGFloat = 47
        static let buttonRadius: CGFloat = 12
        static let bottomBarSpacing: CGFloat = 104
    }

    var body: some View {
        VStack(spacing: 0) {
            Spacer(minLength: 0)

            VStack(spacing: 24) {
                failureBadge
                textBlock
            }
            .frame(maxWidth: Metrics.contentWidth)

            Spacer(minLength: 0)

            bottomActions
                .padding(.horizontal, Metrics.hPad)
                .padding(.bottom, 24)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
    }

    private var failureBadge: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 36, style: .continuous)
                .fill(FigmaColor.errorRedSoft)
                .frame(width: Metrics.badgeSize, height: Metrics.badgeSize)

            Circle()
                .fill(FigmaColor.errorRed)
                .frame(width: Metrics.innerBadgeSize, height: Metrics.innerBadgeSize)

            failureMark
        }
    }

    @ViewBuilder
    private var failureMark: some View {
        if UIImage(named: Asset.failureMark) != nil {
            Image(Asset.failureMark)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 40, height: 40)
                .foregroundStyle(theme.colors.textOnPrimary)
        } else {
            Image(systemName: "xmark")
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(theme.colors.textOnPrimary)
        }
    }

    private var textBlock: some View {
        VStack(spacing: 12) {
            Text(StoreCheckoutMockDefaults.failureTitle)
                .font(theme.typography.title2)
                .fontWeight(.bold)
                .foregroundStyle(FigmaColor.title)
                .multilineTextAlignment(.center)

            Text(StoreCheckoutMockDefaults.failureSubtitle)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
                .multilineTextAlignment(.center)
        }
    }

    private var bottomActions: some View {
        HStack(spacing: Metrics.bottomBarSpacing) {
            secondaryButton
            primaryButton
        }
        .frame(maxWidth: Metrics.contentWidth)
    }

    private var secondaryButton: some View {
        Button {
            router.pop(count: 3)
        } label: {
            Text("Regresar")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.secondaryText)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(theme.colors.surface)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.buttonRadius, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: Metrics.buttonRadius, style: .continuous)
                        .stroke(FigmaColor.secondaryBorder, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Regresar")
    }

    private var primaryButton: some View {
        Button {
            router.pop()
        } label: {
            Text("Volver a Intentarlo")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textOnPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.buttonHeight)
                .background(FigmaColor.primaryButton)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.buttonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Volver a intentarlo")
    }
}

#Preview {
    NavigationStack {
        StoreCheckoutFailureView(accessoryId: "mock-accessory-2")
    }
    .applyTheme(.euroshop)
    .environment(AppRouter())
}
