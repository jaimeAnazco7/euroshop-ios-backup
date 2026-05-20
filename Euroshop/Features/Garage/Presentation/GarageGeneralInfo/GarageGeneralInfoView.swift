import SwiftUI
import UIKit
import DesignSystem

/// Garage — general information tab (Figma "Garage - inf. General").
struct GarageGeneralInfoView: View {
    @State private var viewModel: GarageGeneralInfoViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss

    init(viewModel: GarageGeneralInfoViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
        static let iconExchange = "GarageIconExchange"
        static let iconAdd = "GarageIconAdd"
        static let headerAvatar = "HomeDashboardHeaderAvatar"
    }

    private enum Metrics {
        static let hPad: CGFloat = 24
        static let backSize: CGFloat = 44
        static let heroMinHeight: CGFloat = 200
        static let cardRadius: CGFloat = 16
        static let segmentHeight: CGFloat = 44
    }

    /// Figma-specific colors (L-06); layout uses `theme` (L-01).
    private enum FigmaColor {
        static let segmentSelected = Color(hex: "#28303F")
        static let segmentBorder = Color(hex: "#D6D9DD")
        static let mileageCard = Color(hex: "#0F172B")
        static let statusBackground = Color(hex: "#F0FDF4")
        static let statusText = Color(hex: "#00A63E")
        static let cardSubtitle = Color(hex: "#898D9E")
        static let addButton = Color(hex: "#28303F")
        static let maintenanceCircle = Color(hex: "#404649")
        static let maintenanceTitle = Color(hex: "#404649")
        static let scheduleBorder = Color(hex: "#F2F4F5")
    }

    private enum MaintenanceMetrics {
        static let cardRadius: CGFloat = 24
        static let circleSize: CGFloat = 56
        static let iconSize: CGFloat = 22
    }

    var body: some View {
        ZStack(alignment: .top) {
            theme.colors.background
                .ignoresSafeArea()

            if viewModel.isLoaded, let overview = viewModel.overview {
                ScrollView {
                    VStack(alignment: .leading, spacing: theme.spacing.md) {
                        vehicleHeader(overview.vehicle)
                        vehicleHero(overview.vehicle)
                        segmentControl
                        tabContent(overview)
                    }
                    .padding(.horizontal, Metrics.hPad)
                    .padding(.bottom, theme.spacing.xl)
                }
                .scrollBounceBehavior(.basedOnSize)
                .scrollIndicators(.hidden)
            } else {
                ProgressView("Cargando garage…")
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.textSecondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }

            navBar
        }
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .task { await viewModel.load() }
        .sheet(isPresented: $viewModel.showingVehiclePicker) {
            garageVehiclePickerSheet
                .applyTheme(.euroshop)
                .presentationDetents([.fraction(0.58)])
                .presentationDragIndicator(.visible)
        }
    }

    // MARK: - Top bar

    private var navBar: some View {
        HStack {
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
                    .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Volver")

            Spacer()

            Text("Garage")
                .font(theme.typography.title2)
                .foregroundStyle(theme.colors.textPrimary)

            Spacer()

            headerAvatar
        }
        .padding(.horizontal, Metrics.hPad)
        .padding(.top, 8)
    }

    @ViewBuilder
    private var headerAvatar: some View {
        if UIImage(named: Asset.headerAvatar) != nil {
            Image(Asset.headerAvatar)
                .resizable()
                .scaledToFill()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
        } else {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 40))
                .foregroundStyle(theme.colors.grey.darkest)
        }
        .accessibilityLabel("Perfil")
    }

    // MARK: - Vehicle block

    private func vehicleHeader(_ vehicle: Vehicle) -> some View {
        HStack(alignment: .center, spacing: theme.spacing.sm) {
            Text(vehicle.name)
                .font(theme.typography.title1)
                .foregroundStyle(theme.colors.textPrimary)
                .lineLimit(2)
                .minimumScaleFactor(0.85)

            Spacer(minLength: 8)

            changeVehicleButton
            addVehicleButton
        }
        .padding(.top, 56)
    }

    private var changeVehicleButton: some View {
        Button {
            viewModel.pendingVehicleId = viewModel.overview?.vehicle.id
            viewModel.showingVehiclePicker = true
        } label: {
            HStack(spacing: 6) {
                Image(Asset.iconExchange)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                Text("Cambiar")
                    .font(theme.typography.bodySmall)
            }
            .foregroundStyle(theme.colors.textPrimary)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(theme.colors.surface)
            .clipShape(Capsule())
            .overlay(Capsule().stroke(theme.colors.border, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }

    private var addVehicleButton: some View {
        Button {} label: {
            Image(Asset.iconAdd)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 18, height: 18)
                .foregroundStyle(theme.colors.textOnPrimary)
                .frame(width: 44, height: 44)
                .background(FigmaColor.addButton)
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Añadir vehículo")
    }

    private func vehicleHero(_ vehicle: Vehicle) -> some View {
        let asset = vehicle.heroAssetName ?? "HomeStartHeroVehicle"
        return ZStack {
            RoundedRectangle(cornerRadius: theme.radius.lg, style: .continuous)
                .fill(theme.colors.grey.lighter)
                .frame(minHeight: Metrics.heroMinHeight)
            if UIImage(named: asset) != nil {
                Image(asset)
                    .resizable()
                    .scaledToFit()
                    .padding(theme.spacing.sm)
            } else {
                Image(systemName: "car.side.fill")
                    .font(.system(size: 80, weight: .ultraLight))
                    .foregroundStyle(theme.colors.textSecondary.opacity(0.35))
            }
        }
    }

    // MARK: - Tabs

    private var segmentControl: some View {
        HStack(spacing: 0) {
            ForEach(GarageDetailTab.allCases, id: \.rawValue) { tab in
                segmentButton(tab)
            }
        }
        .padding(4)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.segmentHeight / 2, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Metrics.segmentHeight / 2, style: .continuous)
                .stroke(FigmaColor.segmentBorder, lineWidth: 1)
        )
    }

    private func segmentButton(_ tab: GarageDetailTab) -> some View {
        let isOn = viewModel.selectedTab == tab
        return Button {
            viewModel.selectedTab = tab
        } label: {
            Text(tab.title)
                .font(theme.typography.bodyMedium)
                .fontWeight(isOn ? .semibold : .regular)
                .foregroundStyle(isOn ? theme.colors.textOnPrimary : theme.colors.textPrimary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(
                    Group {
                        if isOn {
                            RoundedRectangle(cornerRadius: Metrics.segmentHeight / 2 - 4, style: .continuous)
                                .fill(FigmaColor.segmentSelected)
                        }
                    }
                )
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private func tabContent(_ overview: GarageOverview) -> some View {
        switch viewModel.selectedTab {
        case .generalInfo:
            generalInfoContent(overview)
        case .maintenance:
            maintenanceContent(overview.maintenanceItems)
        }
    }

    private func generalInfoContent(_ overview: GarageOverview) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.md) {
            infoCardsGrid(overview.infoCards)
            mileageCard(overview)
        }
        .padding(.top, theme.spacing.sm)
    }

    private func infoCardsGrid(_ cards: [GarageInfoCard]) -> some View {
        LazyVGrid(
            columns: [
                GridItem(.flexible(), spacing: theme.spacing.sm),
                GridItem(.flexible(), spacing: theme.spacing.sm),
            ],
            spacing: theme.spacing.sm
        ) {
            ForEach(cards) { card in
                infoCard(card)
            }
        }
    }

    private func infoCard(_ card: GarageInfoCard) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.sm) {
            HStack(alignment: .top) {
                Image(card.iconAssetName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)

                Spacer(minLength: 0)

                if let status = card.statusLabel {
                    Text(status)
                        .font(theme.typography.bodyXSmall)
                        .fontWeight(.medium)
                        .foregroundStyle(FigmaColor.statusText)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(FigmaColor.statusBackground)
                        .clipShape(Capsule())
                }
            }

            Text(card.title)
                .font(theme.typography.bodyMedium)
                .fontWeight(.bold)
                .foregroundStyle(theme.colors.textPrimary)

            Text(card.subtitle)
                .font(theme.typography.bodySmall)
                .foregroundStyle(FigmaColor.cardSubtitle)
        }
        .padding(theme.spacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous))
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 2)
    }

    private func mileageCard(_ overview: GarageOverview) -> some View {
        HStack(spacing: theme.spacing.md) {
            Image("GarageIconOdometer")
                .resizable()
                .scaledToFit()
                .frame(width: 48, height: 48)

            VStack(alignment: .leading, spacing: 4) {
                Text(overview.lastMileageTitle)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.textOnPrimary.opacity(0.9))
                Text(overview.lastMileageValue)
                    .font(theme.typography.title2)
                    .foregroundStyle(theme.colors.textOnPrimary)
            }
            Spacer(minLength: 0)
        }
        .padding(theme.spacing.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(FigmaColor.mileageCard)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous))
    }

    private func maintenanceContent(_ items: [GarageMaintenanceItem]) -> some View {
        VStack(spacing: theme.spacing.md) {
            ForEach(items) { item in
                maintenanceCard(item)
            }
        }
        .padding(.top, theme.spacing.sm)
    }

    private func maintenanceCard(_ item: GarageMaintenanceItem) -> some View {
        HStack(alignment: .center, spacing: 24) {
            maintenanceIconCircle(item)

            VStack(alignment: .leading, spacing: 4) {
                Text(item.categoryLabel)
                    .font(theme.typography.bodyXSmall)
                    .foregroundStyle(FigmaColor.cardSubtitle)
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)

                Text(item.title)
                    .font(.custom(TypographyTokens.FontName.din2014Regular, size: 20))
                    .foregroundStyle(FigmaColor.maintenanceTitle)

                scheduleButton(label: item.scheduleButtonLabel)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 24)
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: MaintenanceMetrics.cardRadius, style: .continuous))
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 2)
    }

    private func maintenanceIconCircle(_ item: GarageMaintenanceItem) -> some View {
        ZStack {
            Circle()
                .fill(FigmaColor.maintenanceCircle)
                .frame(width: MaintenanceMetrics.circleSize, height: MaintenanceMetrics.circleSize)

            maintenanceIcon(item)
        }
    }

    @ViewBuilder
    private func maintenanceIcon(_ item: GarageMaintenanceItem) -> some View {
        if UIImage(named: item.iconAssetName) != nil {
            Image(item.iconAssetName)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: MaintenanceMetrics.iconSize, height: MaintenanceMetrics.iconSize)
                .foregroundStyle(theme.colors.textOnPrimary)
        } else {
            Image(systemName: item.iconAssetName.contains("Filter") ? "line.3.horizontal.decrease.circle" : "battery.100")
                .font(.system(size: MaintenanceMetrics.iconSize, weight: .medium))
                .foregroundStyle(theme.colors.textOnPrimary)
        }
    }

    @ViewBuilder
    private var maintenanceScheduleIcon: some View {
        let name = "GarageMaintenanceIconCalendar"
        if UIImage(named: name) != nil {
            Image(name)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 14, height: 14)
                .foregroundStyle(FigmaColor.maintenanceTitle)
        } else {
            Image("GarageIconCalendar")
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 14, height: 14)
                .foregroundStyle(FigmaColor.maintenanceTitle)
        }
    }

    private func scheduleButton(label: String) -> some View {
        Button {} label: {
            HStack(spacing: 6) {
                maintenanceScheduleIcon
                Text(label)
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(FigmaColor.maintenanceTitle)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(FigmaColor.scheduleBorder, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }

    // MARK: - Vehicle picker (simplified)

    private var garageVehiclePickerSheet: some View {
        GarageVehiclePickerSheet(viewModel: viewModel)
    }
}

// MARK: - Picker sheet

private struct GarageVehiclePickerSheet: View {
    @Bindable var viewModel: GarageGeneralInfoViewModel
    @Environment(\.theme) private var theme
    @State private var vehicles: [Vehicle] = []

    var body: some View {
        VStack(spacing: 0) {
            Text("Cambiar vehículo")
                .font(theme.typography.title2)
                .foregroundStyle(theme.colors.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.top, 12)
                .padding(.bottom, 16)

            ScrollView {
                VStack(spacing: 12) {
                    ForEach(vehicles) { vehicle in
                        Button {
                            viewModel.pendingVehicleId = vehicle.id
                        } label: {
                            HStack {
                                Text(vehicle.name)
                                    .font(theme.typography.bodyMedium)
                                    .foregroundStyle(theme.colors.textPrimary)
                                Spacer()
                                if viewModel.pendingVehicleId == vehicle.id {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(theme.colors.primary.base)
                                }
                            }
                            .padding(12)
                            .background(theme.colors.surface)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .stroke(
                                        viewModel.pendingVehicleId == vehicle.id
                                            ? theme.colors.primary.base
                                            : theme.colors.border,
                                        lineWidth: 1
                                    )
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 24)
            }

            Button {
                Task { await viewModel.confirmVehicleChange() }
            } label: {
                Text("Confirmar cambio")
                    .font(theme.typography.bodyMedium)
                    .fontWeight(.semibold)
                    .foregroundStyle(theme.colors.textOnPrimary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(theme.colors.dark.darker)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 24)
            .padding(.vertical, 24)
        }
        .background(theme.colors.background)
        .task { vehicles = await viewModel.vehiclesForPicker() }
    }
}
