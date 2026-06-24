import DesignSystem
import SwiftUI
import UIKit

/// Figma screen 6 — «Tienda - Home - Exito - Detalle» (order receipt mock; no order API in swagger).
struct StoreCheckoutSuccessDetailView: View {
    @State private var viewModel: StoreCheckoutSuccessDetailViewModel
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    init(viewModel: StoreCheckoutSuccessDetailViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let successCheckmark = "StoreCheckoutSuccessCheckmark"
    }

    private enum FigmaColor {
        static let successGreen = Color(hex: "#54D62C")
        static let successGreenSoft = Color(hex: "#54D62C").opacity(0.18)
        static let title = Color(hex: "#637381")
        static let subtitle = Color(hex: "#919EAB")
        static let link = Color(hex: "#171819")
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
        Group {
            if viewModel.isLoading && viewModel.accessory == nil {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let errorMessage = viewModel.errorMessage, viewModel.accessory == nil {
                Text(errorMessage)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.error.base)
                    .padding(.horizontal, Metrics.hPad)
            } else {
                ScrollView {
                    VStack(spacing: 24) {
                        successBadge
                        textBlock
                        expandedDetailsLabel
                        orderSummaryCard
                    }
                    .frame(maxWidth: Metrics.contentWidth)
                    .padding(.top, 24)
                    .padding(.bottom, 16)

                    bottomActions
                        .padding(.horizontal, Metrics.hPad)
                        .padding(.bottom, 24)
                }
                .scrollBounceBehavior(.basedOnSize)
                .scrollIndicators(.hidden)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        .task { await viewModel.load() }
    }

    private var successBadge: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 36, style: .continuous)
                .fill(FigmaColor.successGreenSoft)
                .frame(width: Metrics.badgeSize, height: Metrics.badgeSize)

            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(FigmaColor.successGreen)
                .frame(width: Metrics.innerBadgeSize, height: Metrics.innerBadgeSize)

            successCheckmark
        }
    }

    @ViewBuilder
    private var successCheckmark: some View {
        if UIImage(named: Asset.successCheckmark) != nil {
            Image(Asset.successCheckmark)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 40, height: 40)
                .foregroundStyle(theme.colors.textOnPrimary)
        } else {
            Image(systemName: "checkmark")
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(theme.colors.textOnPrimary)
        }
    }

    private var textBlock: some View {
        VStack(spacing: 12) {
            Text(StoreCheckoutMockDefaults.successTitle)
                .font(theme.typography.title2)
                .fontWeight(.bold)
                .foregroundStyle(FigmaColor.title)
                .multilineTextAlignment(.center)

            Text(StoreCheckoutMockDefaults.successSubtitle)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
                .multilineTextAlignment(.center)
        }
    }

    private var expandedDetailsLabel: some View {
        HStack(spacing: 9) {
            Text("Ver detalles del pedido")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.link)
            Image(systemName: "chevron.up")
                .font(.caption.weight(.semibold))
                .foregroundStyle(FigmaColor.link)
        }
        .padding(.vertical, 8)
        .accessibilityLabel("Detalles del pedido expandidos")
    }

    private var orderSummaryCard: some View {
        StoreCheckoutOrderSummaryCardView(
            productName: viewModel.productName,
            quantityLabel: viewModel.quantityLabel,
            linePrice: viewModel.formattedLinePrice,
            couponLabel: "CUPON",
            discountAmount: viewModel.formattedDiscount,
            showsCouponLine: viewModel.showsCouponLine,
            subtotalAmount: viewModel.formattedSubtotal,
            totalAmount: viewModel.formattedTotal
        )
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
            router.pop()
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
            router.popToRoot()
        } label: {
            Text("Ir a Inicio")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textOnPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.buttonHeight)
                .background(FigmaColor.primaryButton)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.buttonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Ir a inicio")
    }
}

#Preview {
    NavigationStack {
        StoreCheckoutSuccessDetailView(viewModel: .preview())
    }
    .applyTheme(.euroshop)
    .environment(AppRouter())
}
