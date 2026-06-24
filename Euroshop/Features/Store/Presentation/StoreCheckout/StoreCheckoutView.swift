import DesignSystem
import SwiftUI
import UIKit
import UIComponents

/// Figma screens 3 + 9 — checkout / «Pagar Compra» (screen 9 = coupon applied state).
struct StoreCheckoutView: View {
    @State private var viewModel: StoreCheckoutViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: StoreCheckoutViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
        static let iconCard = "StoreCheckoutIconCard"
        static let iconVisa = "StoreCheckoutIconVisa"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#303030")
        static let trustGreen = Color(hex: "#16A34A")
        static let payButton = Color(hex: "#0C0E10")
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let backSize: CGFloat = 60
        static let payButtonHeight: CGFloat = 52
        static let payButtonRadius: CGFloat = 12
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            theme.colors.background
                .ignoresSafeArea()

            if viewModel.isLoading && viewModel.accessory == nil {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let errorMessage = viewModel.errorMessage, viewModel.accessory == nil {
                Text(errorMessage)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.error.base)
                    .padding(.horizontal, Metrics.hPad)
                    .padding(.top, 100)
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: theme.spacing.lg) {
                        Spacer(minLength: Metrics.backSize)

                        checkoutHeader
                            .padding(.horizontal, Metrics.hPad)

                        paymentForm
                            .padding(.horizontal, Metrics.hPad)

                        trustBadges
                            .padding(.horizontal, Metrics.hPad)

                        payButton
                            .padding(.horizontal, Metrics.hPad)

                        StoreCheckoutSummaryCardView(
                            productName: viewModel.productNameLine,
                            productPrice: viewModel.formattedSubtotal,
                            productImageURL: viewModel.productImageURL,
                            summarySubtitle: StoreCheckoutMockDefaults.summarySubtitle,
                            totalLabel: viewModel.summaryTotalLabel,
                            formattedCouponDiscount: viewModel.formattedCouponDiscount,
                            discountCode: $viewModel.discountCode,
                            onApplyDiscount: { viewModel.applyDiscountCode() },
                            onSelectCoupon: {
                                router.push(.storeCheckoutSelectCoupon(
                                    accessoryId: viewModel.accessoryId,
                                    discountCode: viewModel.discountCode,
                                    appliedDiscount: viewModel.appliedDiscount
                                ))
                            }
                        )
                        .padding(.horizontal, Metrics.hPad)
                        .padding(.bottom, theme.spacing.xl)
                    }
                }
                .scrollBounceBehavior(.basedOnSize)
                .scrollIndicators(.hidden)
            }

            backButton
        }
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .task { await viewModel.load() }
        .onAppear { viewModel.consumePendingCouponSelection(from: router) }
        .onChange(of: viewModel.paymentResult) { _, result in
            guard let result else { return }
            switch result {
            case .success:
                router.push(.storeCheckoutSuccess(
                    accessoryId: viewModel.accessoryId,
                    appliedDiscount: viewModel.appliedDiscount
                ))
            case .failure:
                router.push(.storeCheckoutFailure(accessoryId: viewModel.accessoryId))
            }
            viewModel.clearPaymentResult()
        }
    }

    private var checkoutHeader: some View {
        HStack(alignment: .center, spacing: theme.spacing.sm) {
            Text("Pagar Compra")
                .font(theme.typography.title2)
                .foregroundStyle(FigmaColor.title)

            Spacer(minLength: 8)

            if viewModel.showsCouponSelectedBanner {
                StoreCheckoutCouponSelectedBannerView()
            }
        }
    }

    private var backButton: some View {
        Button { dismiss() } label: {
            Image(Asset.iconBack)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 20, height: 20)
                .foregroundStyle(theme.colors.textPrimary)
                .frame(width: Metrics.backSize, height: Metrics.backSize)
                .background(theme.colors.surface)
                .clipShape(Circle())
                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 1)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Volver")
        .padding(.leading, Metrics.hPad)
        .padding(.top, 15)
    }

    private var paymentForm: some View {
        VStack(spacing: theme.spacing.md) {
            cardNumberField
            EuroshopTextField(
                placeholder: "Nombre del Titular",
                text: $viewModel.cardholderName
            )
            HStack(spacing: theme.spacing.md) {
                EuroshopTextField(
                    placeholder: "MM/AA",
                    text: $viewModel.expiry,
                    keyboardType: .numbersAndPunctuation
                )
                EuroshopTextField(
                    placeholder: "CVV",
                    text: $viewModel.cvv,
                    isSecure: true,
                    keyboardType: .numberPad
                )
            }
        }
    }

    private var cardNumberField: some View {
        ZStack(alignment: .trailing) {
            EuroshopTextField(
                placeholder: "Número de Tarjeta",
                text: $viewModel.cardNumber,
                icon: cardIconImage,
                keyboardType: .numberPad
            )

            if UIImage(named: Asset.iconVisa) != nil {
                Image(Asset.iconVisa)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 36, height: 12)
                    .padding(.trailing, 14)
            }
        }
    }

    private var cardIconImage: Image? {
        if UIImage(named: Asset.iconCard) != nil {
            return Image(Asset.iconCard)
        }
        return Image(systemName: "creditcard")
    }

    private var trustBadges: some View {
        HStack(spacing: theme.spacing.lg) {
            trustBadge(icon: "lock.fill", label: "Pago seguro SSL")
            trustBadge(icon: "checkmark.shield.fill", label: "Certificado PCI-DSS")
        }
    }

    private func trustBadge(icon: String, label: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.caption)
                .foregroundStyle(FigmaColor.trustGreen)
            Text(label)
                .font(theme.typography.bodySmall)
                .foregroundStyle(FigmaColor.trustGreen)
        }
    }

    private var payButton: some View {
        Button {
            Task { await viewModel.pay() }
        } label: {
            Group {
                if viewModel.isPaying {
                    ProgressView()
                        .tint(Color.white)
                } else {
                    Text("Pagar")
                        .font(theme.typography.button)
                        .foregroundStyle(Color.white)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: Metrics.payButtonHeight)
            .background(FigmaColor.payButton)
            .clipShape(RoundedRectangle(cornerRadius: Metrics.payButtonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(viewModel.isPaying)
        .accessibilityLabel("Pagar")
    }
}

#Preview("Checkout") {
    NavigationStack {
        StoreCheckoutView(viewModel: .preview())
    }
    .applyTheme(.euroshop)
    .environment(AppRouter())
}

#Preview("Cupón seleccionado") {
    NavigationStack {
        StoreCheckoutView(viewModel: .previewCouponApplied())
    }
    .applyTheme(.euroshop)
    .environment(AppRouter())
}
