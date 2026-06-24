import DesignSystem
import SwiftUI

/// Figma screens 7–8 — checkout coupon/promotion picker (`CouponCardView` + promotion image cards).
struct StoreCheckoutCouponPickerView: View {
    @State private var viewModel: StoreCheckoutCouponPickerViewModel
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    init(viewModel: StoreCheckoutCouponPickerViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#303030")
        static let link = Color(hex: "#303030")
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let backSize: CGFloat = 60
        static let listSpacing: CGFloat = 16
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            theme.colors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: theme.spacing.lg) {
                    Spacer(minLength: Metrics.backSize)

                    Text("Pagar Compra")
                        .font(theme.typography.title2)
                        .foregroundStyle(FigmaColor.title)
                        .padding(.horizontal, Metrics.hPad)

                    summarySection
                        .padding(.horizontal, Metrics.hPad)

                    benefitPickerSection
                        .padding(.horizontal, Metrics.hPad)
                        .padding(.bottom, theme.spacing.xl)
                }
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollIndicators(.hidden)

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
        .accessibilityLabel("Volver al pago")
        .padding(.leading, Metrics.hPad)
        .padding(.top, 15)
    }

    private var summarySection: some View {
        VStack(alignment: .leading, spacing: theme.spacing.md) {
            StoreCheckoutSummaryCardView(
                productName: viewModel.productNameLine,
                productPrice: viewModel.formattedSubtotal,
                productImageURL: viewModel.productImageURL,
                summarySubtitle: StoreCheckoutMockDefaults.summarySubtitle,
                totalLabel: viewModel.formattedSubtotal,
                formattedCouponDiscount: viewModel.formattedCouponDiscount,
                discountCode: $viewModel.discountCode,
                onApplyDiscount: { viewModel.applyDiscountCode() },
                onSelectCoupon: { }
            )

            HStack(spacing: 9) {
                Text("Seleccionar Cupón")
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(FigmaColor.link)
                    .underline()
                Image(systemName: "chevron.down")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(FigmaColor.link)
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .accessibilityLabel("Seleccionar cupón")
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
                        router.pendingCheckoutCouponSelection = viewModel.makeSelection(for: coupon)
                        router.pop()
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
                    router.pendingCheckoutCouponSelection = viewModel.makeSelection(for: promotion)
                    router.pop()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        StoreCheckoutCouponPickerView(viewModel: .preview())
    }
    .applyTheme(.euroshop)
    .environment(AppRouter())
}
