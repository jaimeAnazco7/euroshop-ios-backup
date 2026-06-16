import DesignSystem
import SwiftUI

/// Promociones y Beneficios — Figma vehículo actual, sheet «Cambiar vehículo» y todos los vehículos.
struct PromotionsBenefitsView: View {
    @State private var viewModel: PromotionsBenefitsViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss

    init(viewModel: PromotionsBenefitsViewModel) {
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
                VStack(alignment: .leading, spacing: 24) {
                    headerBlock
                    PromotionScopeTabPickerView(selectedScope: Binding(
                        get: { viewModel.selectedScope },
                        set: { viewModel.selectScope($0) }
                    ))
                    selectedVehicleBar
                    promotionList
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
        .sheet(isPresented: $viewModel.showingVehiclePicker) {
            PromotionVehiclePickerSheet(viewModel: viewModel)
                .applyTheme(.euroshop)
                .presentationDetents([.fraction(0.72)])
                .presentationDragIndicator(.visible)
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

    private var headerBlock: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Promociones y Beneficios")
                .font(theme.typography.title2)
                .foregroundStyle(FigmaColor.screenTitle)
                .fixedSize(horizontal: false, vertical: true)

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
    private var selectedVehicleBar: some View {
        if viewModel.selectedScope == .allVehicles,
           let vehicle = viewModel.selectedVehicle
        {
            PromotionSelectedVehicleBarView(vehicleName: vehicle.name) {
                viewModel.openVehiclePicker()
            }
        }
    }

    @ViewBuilder
    private var promotionList: some View {
        if viewModel.selectedScope == .allVehicles,
           viewModel.selectedVehicle == nil,
           viewModel.showingVehiclePicker || viewModel.promotions.isEmpty
        {
            Color.clear
                .frame(maxWidth: .infinity, minHeight: 1)
        } else if viewModel.isLoading {
            ProgressView("Cargando promociones…")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textSecondary)
                .frame(maxWidth: .infinity, minHeight: 120)
        } else if let errorMessage = viewModel.errorMessage {
            Text(errorMessage)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textSecondary)
                .frame(maxWidth: .infinity, minHeight: 120)
                .multilineTextAlignment(.leading)
        } else if viewModel.promotions.isEmpty {
            Text(emptyStateMessage)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textSecondary)
                .frame(maxWidth: .infinity, minHeight: 120)
                .multilineTextAlignment(.leading)
        } else {
            LazyVStack(spacing: Metrics.listSpacing) {
                ForEach(viewModel.promotions) { promotion in
                    PromotionCardView(promotion: promotion) {
                        viewModel.usePromotion(promotion)
                    }
                }
            }
        }
    }

    private var emptyStateMessage: String {
        switch viewModel.selectedScope {
        case .currentVehicle:
            "No hay promociones para tu vehículo actual."
        case .allVehicles:
            "Selecciona un vehículo para ver sus promociones."
        }
    }
}

#Preview {
    PromotionsBenefitsView(viewModel: .preview())
        .applyTheme(.euroshop)
}
