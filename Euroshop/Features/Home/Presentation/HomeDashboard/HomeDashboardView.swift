import SwiftUI
import UIKit
import DesignSystem

/// Home dashboard: header, vehicle block, service shortcuts, workshops card, pill tab bar, side drawer.
struct HomeDashboardView: View {
    @Bindable var viewModel: HomeViewModel
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    private enum Metrics {
        static let hPad: CGFloat = 24
    }

    private enum HomeStartAsset {
        static let heroVehicle = "HomeStartHeroVehicle"
    }

    /// Asset catalog names for icons exported from the Home dashboard design (SVG imagesets).
    private enum HomeDashboardAsset {
        static let iconMenu = "HomeDashboardIconMenu"
        static let iconNotification = "HomeDashboardIconNotification"
        static let iconExchange = "HomeDashboardIconExchange"
        static let iconGPS = "HomeDashboardIconGPS"
        static let iconPlanchado = "HomeDashboardIconPlanchado"
        static let iconEurosis = "HomeDashboardIconEurosis"
        static let iconMantener = "HomeDashboardIconMantener"
        static let iconWorkshopArrow = "HomeDashboardIconWorkshopArrow"
        static let tabHome = "HomeDashboardTabHome"
        static let tabCalendar = "HomeDashboardTabCalendar"
        static let tabStore = "HomeDashboardTabStore"
        static let tabHelp = "HomeDashboardTabHelp"
        /// Square PNG export from design (header top-right); optional until file is added to the catalog.
        static let headerAvatar = "HomeDashboardHeaderAvatar"
    }

    private var activeTheme: Theme {
        guard let name = viewModel.selectedVehicle?.typographyTheme,
              let typography = TypographyTokens.named(name) else {
            return theme
        }
        return theme.withTypography(typography)
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: activeTheme.spacing.lg) {
                    dashboardTopBar
                    dashboardVehicleBlock
                    serviceShortcutsRow
                    workshopsNearCard
                }
                .padding(.horizontal, Metrics.hPad)
                .padding(.top, activeTheme.spacing.md)
                .padding(.bottom, 100)
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollIndicators(.hidden)

            dashboardBottomTabBar
                .padding(.horizontal, Metrics.hPad)
                .padding(.bottom, activeTheme.spacing.md)
        }
        .overlay {
            if viewModel.showingSideMenu {
                homeSideMenuOverlay
                    .transition(.opacity)
                    .zIndex(2)
            }
        }
    }

    private var dashboardTopBar: some View {
        HStack(spacing: activeTheme.spacing.md) {
            Button {
                viewModel.showingSideMenu = true
            } label: {
                Image(HomeDashboardAsset.iconMenu)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 22, height: 22)
                    .foregroundStyle(activeTheme.colors.textOnPrimary)
                    .frame(width: 44, height: 44)
                    .background(activeTheme.colors.dark.darker)
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Menú")

            Text("Hola \(viewModel.userFirstName)")
                .font(activeTheme.typography.title2)
                .foregroundStyle(activeTheme.colors.textPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.85)

            Spacer(minLength: 8)

            ZStack(alignment: .topTrailing) {
                Image(HomeDashboardAsset.iconNotification)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 22, height: 22)
                    .foregroundStyle(activeTheme.colors.textPrimary)
                Circle()
                    .fill(activeTheme.colors.error.base)
                    .frame(width: 8, height: 8)
                    .offset(x: 2, y: -2)
            }
            .accessibilityLabel("Notificaciones")

            headerAvatarView
        }
    }

    @ViewBuilder
    private var headerAvatarView: some View {
        if UIImage(named: HomeDashboardAsset.headerAvatar) != nil {
            Image(HomeDashboardAsset.headerAvatar)
                .resizable()
                .scaledToFill()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
                .overlay(Circle().stroke(activeTheme.colors.border, lineWidth: 1))
        } else {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 40))
                .foregroundStyle(activeTheme.colors.grey.darkest)
        }
        .accessibilityLabel("Perfil")
    }

    private var dashboardVehicleBlock: some View {
        VStack(alignment: .leading, spacing: activeTheme.spacing.sm) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(viewModel.selectedVehicle?.name ?? "Sin vehículo")
                        .font(activeTheme.typography.title1)
                        .foregroundStyle(activeTheme.colors.textPrimary)

                    HStack(spacing: 6) {
                        Image(HomeDashboardAsset.iconGPS)
                            .resizable()
                            .renderingMode(.template)
                            .scaledToFit()
                            .frame(width: 16, height: 16)
                            .foregroundStyle(activeTheme.colors.textSecondary)
                        Text(viewModel.odometerLabel(for: viewModel.selectedVehicle))
                            .font(activeTheme.typography.bodyMedium)
                            .foregroundStyle(activeTheme.colors.textSecondary)
                    }
                }
                Spacer(minLength: 8)
                changeButtonDashboard
            }

            dashboardVehicleImage
        }
    }

    private var dashboardVehicleImage: some View {
        ZStack {
            RoundedRectangle(cornerRadius: activeTheme.radius.lg, style: .continuous)
                .fill(activeTheme.colors.grey.lighter)
                .frame(minHeight: 220)
            dashboardHeroImageContent
        }
    }

    @ViewBuilder
    private var dashboardHeroImageContent: some View {
        let heroAsset = viewModel.heroAssetName(for: viewModel.selectedVehicle)
        if UIImage(named: heroAsset) != nil {
            Image(heroAsset)
                .resizable()
                .scaledToFit()
                .padding(.horizontal, activeTheme.spacing.sm)
                .padding(.vertical, activeTheme.spacing.md)
        } else {
            Image(systemName: "car.side.fill")
                .font(.system(size: 88, weight: .ultraLight))
                .foregroundStyle(activeTheme.colors.textSecondary.opacity(0.35))
        }
    }

    private var changeButtonDashboard: some View {
        Button {
            viewModel.pendingSelection = viewModel.selectedVehicle
            viewModel.showingPicker = true
        } label: {
            HStack(spacing: 6) {
                Image(HomeDashboardAsset.iconExchange)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                Text("Cambiar")
                    .font(activeTheme.typography.bodySmall)
            }
            .foregroundStyle(activeTheme.colors.textPrimary)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(activeTheme.colors.surface)
            .clipShape(Capsule())
            .overlay(Capsule().stroke(activeTheme.colors.border, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }

    private var serviceShortcutsRow: some View {
        let titles = ["Planchado", "Eurosis", "Mantener"]
        let assets = [HomeDashboardAsset.iconPlanchado, HomeDashboardAsset.iconEurosis, HomeDashboardAsset.iconMantener]
        return HStack(spacing: activeTheme.spacing.sm) {
            ForEach(0 ..< 3, id: \.self) { index in
                serviceShortcutButton(
                    title: titles[index],
                    catalogImage: assets[index],
                    isSelected: viewModel.selectedServiceShortcutIndex == index
                ) {
                    viewModel.selectedServiceShortcutIndex = index
                }
            }
        }
    }

    private func serviceShortcutButton(title: String, catalogImage: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: activeTheme.spacing.sm) {
                Image(catalogImage)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                    .frame(height: 28)
                Text(title)
                    .font(activeTheme.typography.bodySmall)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, activeTheme.spacing.md)
            .foregroundStyle(isSelected ? activeTheme.colors.textOnPrimary : activeTheme.colors.textPrimary)
            .background(isSelected ? activeTheme.colors.dark.darker : activeTheme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: activeTheme.radius.md, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: activeTheme.radius.md, style: .continuous)
                    .stroke(isSelected ? Color.clear : activeTheme.colors.border, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }

    private var workshopsNearCard: some View {
        VStack(alignment: .leading, spacing: activeTheme.spacing.md) {
            HStack(alignment: .top) {
                Text("Talleres disponibles cerca de ti")
                    .font(activeTheme.typography.title2)
                    .foregroundStyle(activeTheme.colors.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 8)
                Button {
                    openWorkshopsNearby()
                } label: {
                    Image(HomeDashboardAsset.iconWorkshopArrow)
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(activeTheme.colors.textOnPrimary)
                        .frame(width: 44, height: 44)
                        .background(activeTheme.colors.dark.darker)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Ver talleres en mapa")
            }

            Button {
                openWorkshopsNearby()
            } label: {
                ZStack {
                    RoundedRectangle(cornerRadius: activeTheme.radius.md, style: .continuous)
                        .fill(activeTheme.colors.grey.lighter)
                    mapPlaceholderContent
                }
                .frame(height: 160)
                .clipShape(RoundedRectangle(cornerRadius: activeTheme.radius.md, style: .continuous))
            }
            .buttonStyle(.plain)
        }
        .padding(activeTheme.spacing.lg)
        .background(activeTheme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: activeTheme.radius.lg, style: .continuous))
        .shadow(color: Color.black.opacity(0.06), radius: 16, x: 0, y: 6)
    }

    private var mapPlaceholderContent: some View {
        ZStack {
            LinearGradient(
                colors: [
                    activeTheme.colors.grey.lighter,
                    activeTheme.colors.grey.light.opacity(0.6)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            HStack(spacing: 28) {
                ForEach(0 ..< 3, id: \.self) { _ in
                    Image(systemName: "mappin.and.ellipse")
                        .font(.title2)
                        .foregroundStyle(activeTheme.colors.dark.base.opacity(0.45))
                }
            }
        }
    }

    private var dashboardBottomTabBar: some View {
        HStack(spacing: 0) {
            tabPillItem(index: 0, asset: HomeDashboardAsset.tabHome)
            tabPillItem(index: 1, asset: HomeDashboardAsset.tabCalendar)
            tabPillItem(index: 2, asset: HomeDashboardAsset.tabStore)
            tabPillItem(index: 3, asset: HomeDashboardAsset.tabHelp)
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 8)
        .background(activeTheme.colors.dark.darker)
        .clipShape(Capsule())
        .shadow(color: Color.black.opacity(0.12), radius: 12, x: 0, y: 4)
    }

    private func tabPillItem(index: Int, asset: String) -> some View {
        let isOn = viewModel.selectedMainTabIndex == index
        return Button {
            viewModel.selectedMainTabIndex = index
        } label: {
            Image(asset)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 22, height: 22)
                .foregroundStyle(isOn ? activeTheme.colors.dark.darker : activeTheme.colors.textOnPrimary.opacity(0.88))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
                .background(
                    Group {
                        if isOn {
                            Circle()
                                .fill(Color.white)
                                .frame(width: 44, height: 44)
                        }
                    }
                )
        }
        .buttonStyle(.plain)
    }

    private var homeSideMenuOverlay: some View {
        ZStack(alignment: .leading) {
            Color.black.opacity(0.45)
                .ignoresSafeArea()
                .onTapGesture {
                    viewModel.showingSideMenu = false
                }

            HStack(alignment: .top, spacing: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Menú")
                        .font(activeTheme.typography.title2)
                        .foregroundStyle(activeTheme.colors.textOnPrimary)
                        .padding(.bottom, activeTheme.spacing.lg)

                    ForEach(sideMenuItems, id: \.self) { item in
                        Button {
                            viewModel.showingSideMenu = false
                        } label: {
                            Text(item)
                                .font(activeTheme.typography.bodyLarge)
                                .foregroundStyle(activeTheme.colors.textOnPrimary.opacity(0.92))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.vertical, activeTheme.spacing.sm)
                        }
                        .buttonStyle(.plain)
                    }

                    Spacer()

                    Button {
                        viewModel.showingSideMenu = false
                    } label: {
                        Text("Cerrar sesión")
                            .font(activeTheme.typography.bodyMedium)
                            .foregroundStyle(activeTheme.colors.errorSemantic.opacity(0.95))
                    }
                    .buttonStyle(.plain)
                    .padding(.top, activeTheme.spacing.lg)
                }
                .padding(activeTheme.spacing.lg)
                .frame(width: 280, maxHeight: .infinity, alignment: .topLeading)
                .background(activeTheme.colors.dark.darker)

                Spacer(minLength: 0)
            }
        }
    }

    private var sideMenuItems: [String] {
        ["Mi perfil", "Garaje", "Citas (Historial)", "Promociones y beneficios", "Descuentos", "Ayuda"]
    }

    private func openWorkshopsNearby() {
        router.push(.workshopsNearby)
    }
}
