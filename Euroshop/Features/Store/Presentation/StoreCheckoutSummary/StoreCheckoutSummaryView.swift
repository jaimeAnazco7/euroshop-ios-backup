import DesignSystem
import SwiftUI
import UIKit

/// Figma «Resumen de Compra» — between product detail and payment (screens 7–8 + `img_1`).
struct StoreCheckoutSummaryView: View {
    @State private var viewModel: StoreCheckoutSummaryViewModel
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    init(viewModel: StoreCheckoutSummaryViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
        static let productThumb = "StoreCheckoutProductThumb"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#303030")
        static let subtitle = Color(hex: "#898D9E")
        static let link = Color(hex: "#303030")
        static let applyButton = Color(hex: "#0C0E10")
        static let payButton = Color(hex: "#0C0E10")
        static let couponDiscount = Color(hex: "#D61414")
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let backSize: CGFloat = 60
        static let listSpacing: CGFloat = 16
        static let thumbSize: CGFloat = 48
        static let applyWidth: CGFloat = 88
        static let applyHeight: CGFloat = 44
        static let payButtonHeight: CGFloat = 52
        static let payButtonRadius: CGFloat = 12
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            theme.colors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                ScrollView {
                    VStack(alignment: .leading, spacing: theme.spacing.lg) {
                        Spacer(minLength: Metrics.backSize)

                        Text("Resumen de Compra")
                            .font(theme.typography.title2)
                            .foregroundStyle(FigmaColor.title)
                            .padding(.horizontal, Metrics.hPad)

                        orderSummarySection
                            .padding(.horizontal, Metrics.hPad)

                        benefitPickerSection
                            .padding(.horizontal, Metrics.hPad)
                            .padding(.bottom, theme.spacing.xl)
                    }
                }
                .scrollBounceBehavior(.basedOnSize)
                .scrollIndicators(.hidden)

                proceedToPaymentButton
                    .padding(.horizontal, Metrics.hPad)
                    .padding(.bottom, theme.spacing.lg)
            }

            backButton
        }
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .task { await viewModel.load() }
    }

    private var backButton: some View {
        Button { router.pop() } label: {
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

    private var orderSummarySection: some View {
        VStack(alignment: .leading, spacing: theme.spacing.md) {
            Text(StoreCheckoutMockDefaults.summarySubtitle)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
                .fixedSize(horizontal: false, vertical: true)

            productRow

            HStack {
                Text("Total:")
                    .font(theme.typography.bodyLarge.weight(.semibold))
                    .foregroundStyle(FigmaColor.title)
                Spacer()
                Text(viewModel.formattedTotal)
                    .font(theme.typography.bodyLarge.weight(.semibold))
                    .foregroundStyle(FigmaColor.title)
            }

            if let formattedCouponDiscount = viewModel.formattedCouponDiscount {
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

            Text("Seleccionar Cupón")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.link)
                .underline()
                .frame(maxWidth: .infinity, alignment: .center)
                .accessibilityLabel("Seleccionar cupón")
        }
    }

    private var productRow: some View {
        HStack(spacing: 12) {
            productThumbnail
            VStack(alignment: .leading, spacing: 4) {
                Text(viewModel.productNameLine)
                    .font(theme.typography.bodyLarge.weight(.semibold))
                    .foregroundStyle(FigmaColor.title)
                    .fixedSize(horizontal: false, vertical: true)
                Text(viewModel.formattedSubtotal)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(FigmaColor.subtitle)
            }
            Spacer(minLength: 8)
        }
    }

    @ViewBuilder
    private var productThumbnail: some View {
        Group {
            if let productImageURL = viewModel.productImageURL {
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
        HStack(spacing: 8) {
            TextField("Ingresa código de descuento", text: $viewModel.discountCode)
                .font(theme.typography.bodyMedium)
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(theme.colors.background)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .stroke(theme.colors.border, lineWidth: 1)
                )

            Button(action: { viewModel.applyDiscountCode() }) {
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

    private var benefitPickerSection: some View {
        VStack(alignment: .leading, spacing: Metrics.listSpacing) {
            StoreCheckoutBenefitTabPickerView(selectedTab: Binding(
                get: { viewModel.selectedTab },
                set: { viewModel.selectTab($0) }
            ))

            if viewModel.isLoading && viewModel.selectedTab == .coupons {
                ProgressView()
                    .frame(maxWidth: .infinity, minHeight: 120)
            } else {
                switch viewModel.selectedTab {
                case .coupons:
                    couponList
                case .promotions:
                    promotionList
                }
            }
        }
    }

    @ViewBuilder
    private var couponList: some View {
        if viewModel.coupons.isEmpty {
            Text("No hay cupones disponibles.")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textSecondary)
                .frame(maxWidth: .infinity, minHeight: 120)
        } else {
            LazyVStack(spacing: Metrics.listSpacing) {
                ForEach(viewModel.coupons) { coupon in
                    CouponCardView(coupon: coupon) {
                        viewModel.applyCoupon(coupon)
                    }
                }
            }
        }
    }

    @ViewBuilder
    private var promotionList: some View {
        LazyVStack(spacing: Metrics.listSpacing) {
            ForEach(viewModel.promotions) { promotion in
                StoreCheckoutPromotionCardView(promotion: promotion) {
                    viewModel.applyPromotion(promotion)
                }
            }
        }
    }

    private var proceedToPaymentButton: some View {
        Button {
            router.push(.storeCheckout(
                accessoryId: viewModel.accessoryId,
                discountCode: viewModel.discountCode,
                appliedDiscount: viewModel.appliedDiscount
            ))
        } label: {
            Text("Ir a pagar")
                .font(theme.typography.button)
                .foregroundStyle(Color.white)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.payButtonHeight)
                .background(FigmaColor.payButton)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.payButtonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Ir a pagar")
    }
}

#Preview {
    NavigationStack {
        StoreCheckoutSummaryView(viewModel: .preview())
    }
    .applyTheme(.euroshop)
    .environment(AppRouter())
}
