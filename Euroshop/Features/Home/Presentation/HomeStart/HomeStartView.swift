import SwiftUI
import UIKit
import DesignSystem

/// Start / onboarding screen: vehicle hero, telematics row, primary CTA to open the home dashboard.
struct HomeStartView: View {
    @Bindable var viewModel: HomeViewModel
    @Environment(\.theme) private var theme

    private enum Metrics {
        static let hPad: CGFloat = 24
        static let topInset: CGFloat = 56
        static let heroMinHeight: CGFloat = 280
        static let metricRing: CGFloat = 44
        static let metricIcon: CGFloat = 22
        static let powerOuter: CGFloat = 81
        static let powerGlyph: CGFloat = 34
        static let titleDescriptionGap: CGFloat = 10
    }

    private enum HomeStartAsset {
        static let temperature = "HomeStartIconTemperature"
        static let maintenance = "HomeStartIconMaintenance"
        static let mileage = "HomeStartIconMileage"
        static let exchange = "HomeStartIconExchange"
        static let power = "HomeStartIconPower"
        static let heroVehicle = "HomeStartHeroVehicle"
    }

    private var activeTheme: Theme {
        guard let name = viewModel.selectedVehicle?.typographyTheme,
              let typography = TypographyTokens.named(name) else {
            return theme
        }
        return theme.withTypography(typography)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: activeTheme.spacing.lg) {
                startHeroHeader
                heroVehicleVisual
                startHeroMetricsRow
                startNowBlock
            }
            .padding(.horizontal, Metrics.hPad)
            .padding(.top, Metrics.topInset)
            .padding(.bottom, activeTheme.spacing.xxl)
        }
        .scrollBounceBehavior(.basedOnSize)
        .scrollIndicators(.hidden)
    }

    private var startHeroHeader: some View {
        VStack(alignment: .center, spacing: Metrics.titleDescriptionGap) {
            Text(viewModel.selectedVehicle?.name ?? "Sin vehículo")
                .font(activeTheme.typography.title1)
                .foregroundStyle(activeTheme.colors.textPrimary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)

            Text(viewModel.selectedVehicle?.description ?? "")
                .font(activeTheme.typography.bodyLarge)
                .foregroundStyle(activeTheme.colors.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity)
        }
    }

    private var heroVehicleVisual: some View {
        ZStack(alignment: .topTrailing) {
            RoundedRectangle(cornerRadius: activeTheme.radius.lg, style: .continuous)
                .fill(activeTheme.colors.background)
                .frame(minHeight: Metrics.heroMinHeight)
                .overlay {
                    Group {
                        let heroAsset = viewModel.heroAssetName(for: viewModel.selectedVehicle)
                        if UIImage(named: heroAsset) != nil {
                            Image(heroAsset)
                                .resizable()
                                .scaledToFit()
                                .padding(.horizontal, activeTheme.spacing.sm)
                                .padding(.vertical, activeTheme.spacing.md)
                        } else {
                            Image(systemName: "car.side.fill")
                                .font(.system(size: 120, weight: .ultraLight))
                                .foregroundStyle(activeTheme.colors.textSecondary.opacity(0.35))
                        }
                    }
                }

            changeButtonStartHero
                .padding(.top, activeTheme.spacing.sm)
                .padding(.trailing, activeTheme.spacing.sm)
        }
    }

    private var startHeroMetricsRow: some View {
        let m = viewModel.startHeroMetrics(for: viewModel.selectedVehicle)
        return HStack(alignment: .top, spacing: activeTheme.spacing.md) {
            metricColumn(asset: HomeStartAsset.temperature, value: m.temperatureValue, label: "TEMPERATURA")
            metricColumn(asset: HomeStartAsset.maintenance, value: m.maintenanceValue, label: "MANTENIMIENTOS")
            metricColumn(asset: HomeStartAsset.mileage, value: m.mileageValue, label: "KILOMETRAJE")
        }
        .frame(maxWidth: .infinity)
    }

    private func metricColumn(asset: String, value: String, label: String) -> some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .stroke(activeTheme.colors.border, lineWidth: 1)
                    .frame(width: Metrics.metricRing, height: Metrics.metricRing)
                Image(asset)
                    .resizable()
                    .renderingMode(.template)
                    .aspectRatio(contentMode: .fit)
                    .frame(width: Metrics.metricIcon, height: Metrics.metricIcon)
                    .foregroundStyle(activeTheme.colors.textSecondary)
            }
            Text(value)
                .font(activeTheme.typography.title2)
                .foregroundStyle(activeTheme.colors.textPrimary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .minimumScaleFactor(0.8)
                .lineLimit(1)
            Text(label)
                .font(activeTheme.typography.bodySmall)
                .foregroundStyle(activeTheme.colors.textSecondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
    }

    private var startNowBlock: some View {
        VStack(spacing: 16) {
            Button {
                viewModel.continueAfterStartHero()
            } label: {
                ZStack {
                    Circle()
                        .fill(activeTheme.colors.dark.darker)
                        .frame(width: Metrics.powerOuter, height: Metrics.powerOuter)
                        .shadow(
                            color: Color(red: 164 / 255, green: 164 / 255, blue: 164 / 255).opacity(0.08),
                            radius: 24,
                            x: 0,
                            y: 1
                        )
                    Image(HomeStartAsset.power)
                        .resizable()
                        .renderingMode(.original)
                        .scaledToFit()
                        .frame(width: Metrics.powerGlyph, height: Metrics.powerGlyph)
                }
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Empieza ahora")

            Text("Empieza Ahora")
                .font(activeTheme.typography.bodyLarge)
                .foregroundStyle(activeTheme.colors.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, activeTheme.spacing.lg)
    }

    private var changeButtonStartHero: some View {
        Button {
            viewModel.pendingSelection = viewModel.selectedVehicle
            viewModel.showingPicker = true
        } label: {
            HStack(spacing: 4) {
                Image(HomeStartAsset.exchange)
                    .resizable()
                    .renderingMode(.template)
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 16, height: 16)
                Text("Cambiar")
                    .font(activeTheme.typography.bodyMedium)
            }
            .foregroundStyle(activeTheme.colors.textPrimary)
            .padding(.vertical, 6)
            .padding(.horizontal, 12)
            .background(activeTheme.colors.grey.lightest)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(activeTheme.colors.border, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}
