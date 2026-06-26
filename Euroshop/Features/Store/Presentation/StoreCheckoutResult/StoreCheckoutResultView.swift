import DesignSystem
import SwiftUI
import UIKit

/// Figma screens 4–6 (success) and 5 (failure) — single result message; order detail expands in-place on success.
struct StoreCheckoutResultView: View {
    @State private var viewModel: StoreCheckoutResultViewModel
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    init(viewModel: StoreCheckoutResultViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let successCheckmark = "StoreCheckoutSuccessCheckmark"
        static let failureMark = "StoreCheckoutFailureMark"
    }

    private enum FigmaColor {
        static let successGreen = Color(hex: "#54D62C")
        static let successGreenSoft = Color(hex: "#54D62C").opacity(0.18)
        static let errorRed = Color(hex: "#FF4842")
        static let errorRedSoft = Color(hex: "#FF4842").opacity(0.18)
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
            if viewModel.isOrderDetailExpanded {
                expandedSuccessContent
            } else {
                collapsedContent
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
    }

    private var collapsedContent: some View {
        VStack(spacing: 0) {
            Spacer(minLength: 0)

            VStack(spacing: 24) {
                outcomeBadge
                textBlock
                if viewModel.isSuccess {
                    orderDetailsToggle
                }
            }
            .frame(maxWidth: Metrics.contentWidth)

            Spacer(minLength: 0)

            collapsedBottomActions
                .padding(.horizontal, Metrics.hPad)
                .padding(.bottom, 24)
        }
    }

    private var expandedSuccessContent: some View {
        ScrollView {
            VStack(spacing: 24) {
                outcomeBadge
                textBlock
                expandedDetailsLabel

                if viewModel.isLoading && viewModel.accessory == nil {
                    ProgressView()
                        .frame(maxWidth: .infinity, minHeight: 80)
                } else if let errorMessage = viewModel.errorMessage, viewModel.accessory == nil {
                    Text(errorMessage)
                        .font(theme.typography.bodyMedium)
                        .foregroundStyle(theme.colors.error.base)
                        .multilineTextAlignment(.center)
                } else {
                    orderSummaryCard
                }

                expandedBottomActions
                    .padding(.bottom, 24)
            }
            .frame(maxWidth: Metrics.contentWidth)
            .padding(.top, 24)
        }
        .scrollBounceBehavior(.basedOnSize)
        .scrollIndicators(.hidden)
    }

    @ViewBuilder
    private var outcomeBadge: some View {
        if viewModel.isSuccess {
            successBadge
        } else {
            failureBadge
        }
    }

    private var successBadge: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 36, style: .continuous)
                .fill(FigmaColor.successGreenSoft)
                .frame(width: Metrics.badgeSize, height: Metrics.badgeSize)

            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(FigmaColor.successGreen)
                .frame(width: Metrics.innerBadgeSize, height: Metrics.innerBadgeSize)

            badgeImage(named: Asset.successCheckmark, systemName: "checkmark")
        }
    }

    private var failureBadge: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 36, style: .continuous)
                .fill(FigmaColor.errorRedSoft)
                .frame(width: Metrics.badgeSize, height: Metrics.badgeSize)

            Circle()
                .fill(FigmaColor.errorRed)
                .frame(width: Metrics.innerBadgeSize, height: Metrics.innerBadgeSize)

            badgeImage(named: Asset.failureMark, systemName: "xmark")
        }
    }

    @ViewBuilder
    private func badgeImage(named assetName: String, systemName: String) -> some View {
        if UIImage(named: assetName) != nil {
            Image(assetName)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 40, height: 40)
                .foregroundStyle(theme.colors.textOnPrimary)
        } else {
            Image(systemName: systemName)
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(theme.colors.textOnPrimary)
        }
    }

    private var textBlock: some View {
        VStack(spacing: 12) {
            Text(viewModel.title)
                .font(theme.typography.title2)
                .fontWeight(.bold)
                .foregroundStyle(FigmaColor.title)
                .multilineTextAlignment(.center)

            Text(viewModel.subtitle)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
                .multilineTextAlignment(.center)
        }
    }

    private var orderDetailsToggle: some View {
        Button {
            Task { await viewModel.toggleOrderDetails() }
        } label: {
            HStack(spacing: 9) {
                Text("Ver detalles del pedido")
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(FigmaColor.link)
                Image(systemName: "chevron.down")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(FigmaColor.link)
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Ver detalles del pedido")
    }

    private var expandedDetailsLabel: some View {
        Button {
            viewModel.collapseOrderDetails()
        } label: {
            HStack(spacing: 9) {
                Text("Ver detalles del pedido")
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(FigmaColor.link)
                Image(systemName: "chevron.up")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(FigmaColor.link)
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Ocultar detalles del pedido")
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

    private var collapsedBottomActions: some View {
        HStack(spacing: Metrics.bottomBarSpacing) {
            secondaryButton(title: "Regresar") {
                router.pop(count: 3)
            }

            if viewModel.isSuccess {
                primaryButton(title: "Pagar") {
                    router.pop(count: 3)
                }
            } else {
                primaryButton(title: "Volver a Intentarlo") {
                    router.pop()
                }
            }
        }
        .frame(maxWidth: Metrics.contentWidth)
    }

    private var expandedBottomActions: some View {
        HStack(spacing: Metrics.bottomBarSpacing) {
            secondaryButton(title: "Regresar") {
                viewModel.collapseOrderDetails()
            }

            primaryButton(title: "Ir a Inicio") {
                router.popToRoot()
            }
        }
        .frame(maxWidth: Metrics.contentWidth)
    }

    private func secondaryButton(title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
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
        .accessibilityLabel(title)
    }

    private func primaryButton(title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textOnPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.buttonHeight)
                .background(FigmaColor.primaryButton)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.buttonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
    }
}

#Preview("Éxito") {
    NavigationStack {
        StoreCheckoutResultView(viewModel: .previewSuccess())
    }
    .applyTheme(.euroshop)
    .environment(AppRouter())
}

#Preview("Fallo") {
    NavigationStack {
        StoreCheckoutResultView(viewModel: .previewFailure())
    }
    .applyTheme(.euroshop)
    .environment(AppRouter())
}
