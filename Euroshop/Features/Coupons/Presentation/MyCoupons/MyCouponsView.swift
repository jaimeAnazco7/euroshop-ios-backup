import DesignSystem
import SwiftUI

/// My coupons — tabbed list (Figma "Cupones - Activos" + "Cupones - Por vencer").
struct MyCouponsView: View {
    @State private var viewModel: MyCouponsViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss

    init(viewModel: MyCouponsViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
    }

    private enum FigmaColor {
        static let screenTitle = Color(hex: "#404649")
        static let subtitle = Color(hex: "#525252")
        static let activeDot = Color(hex: "#0C0E10")
        static let inactiveDot = Color(hex: "#DDE2E5")
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let backSize: CGFloat = 60
        static let contentLeadingInset: CGFloat = 76
        static let listSpacing: CGFloat = 16
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            theme.colors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: theme.spacing.md) {
                    headerBlock
                    CouponTabPickerView(selectedTab: Binding(
                        get: { viewModel.selectedTab },
                        set: { viewModel.selectTab($0) }
                    ))
                    couponList
                }
                .padding(.leading, Metrics.contentLeadingInset)
                .padding(.trailing, Metrics.hPad)
                .padding(.top, 8)
                .padding(.bottom, theme.spacing.xl)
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

    private var headerBlock: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Mis Cupones")
                .font(theme.typography.title2)
                .foregroundStyle(FigmaColor.screenTitle)

            Text("Aprovecha tus descuentos y beneficios")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)

            progressDots
        }
        .padding(.leading, 6)
    }

    private var progressDots: some View {
        HStack(spacing: 4) {
            Capsule()
                .fill(FigmaColor.activeDot)
                .frame(width: 32, height: 6)
            Capsule()
                .fill(FigmaColor.inactiveDot)
                .frame(width: 14, height: 6)
            Capsule()
                .fill(FigmaColor.inactiveDot)
                .frame(width: 14, height: 6)
        }
        .padding(.top, 2)
        .accessibilityHidden(true)
    }

    @ViewBuilder
    private var couponList: some View {
        if viewModel.isLoading {
            ProgressView("Cargando cupones…")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textSecondary)
                .frame(maxWidth: .infinity, minHeight: 120)
        } else if let errorMessage = viewModel.errorMessage {
            Text(errorMessage)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textSecondary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, minHeight: 120)
        } else if viewModel.coupons.isEmpty {
            Text(emptyStateMessage)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textSecondary)
                .frame(maxWidth: .infinity, minHeight: 120)
        } else {
            LazyVStack(spacing: Metrics.listSpacing) {
                ForEach(viewModel.coupons) { coupon in
                    CouponCardView(coupon: coupon) {
                        viewModel.useCoupon(coupon)
                    }
                }
            }
        }
    }

    private var emptyStateMessage: String {
        switch viewModel.selectedTab {
        case .active:
            "No tienes cupones activos por ahora."
        case .expiringSoon:
            "No tienes cupones por vencer."
        }
    }
}

#Preview {
    MyCouponsView(viewModel: .preview())
        .applyTheme(.euroshop)
}
