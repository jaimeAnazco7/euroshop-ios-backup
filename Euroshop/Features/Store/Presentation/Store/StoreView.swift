import DesignSystem
import SwiftUI
import UIKit

/// Store home — Figma "Tienda - Home" (screen 1). Catalog from `GET /me/accesorios`.
struct StoreView: View {
    @State private var viewModel: StoreViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: StoreViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
        static let iconSearch = "StoreIconSearch"
        static let iconExchange = "StoreIconExchange"
        static let heroVehicle = "StoreHeroVehicle"
        static let heroVehicleFallback = "HomeStartHeroVehicle"
    }

    private enum FigmaColor {
        static let heroBackground = Color(hex: "#0C0E10")
        static let searchBackground = Color(hex: "#545252")
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let backSize: CGFloat = 60
        static let heroMinHeight: CGFloat = 360
        static let gridSpacing: CGFloat = 12
        static let gridColumns = 2
    }

    private let gridColumns = [
        GridItem(.flexible(), spacing: Metrics.gridSpacing),
        GridItem(.flexible(), spacing: Metrics.gridSpacing),
    ]

    var body: some View {
        ZStack(alignment: .topLeading) {
            ScrollView {
                VStack(spacing: 0) {
                    heroSection
                    productGridSection
                }
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollIndicators(.hidden)
            .background(Color.white)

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
                .background(Color.white)
                .clipShape(Circle())
                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 1)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Volver")
        .padding(.leading, Metrics.hPad)
        .padding(.top, 15)
    }

    private var heroSection: some View {
        ZStack(alignment: .bottomTrailing) {
            FigmaColor.heroBackground
                .frame(maxWidth: .infinity)

            VStack(alignment: .leading, spacing: 16) {
                Spacer(minLength: Metrics.backSize + 8)

                headerRow
                StoreFilterChipRowView(
                    options: viewModel.filterOptions,
                    selectedID: Binding(
                        get: { viewModel.selectedFilterID },
                        set: { viewModel.selectFilter($0) }
                    )
                )

                Spacer(minLength: 12)

                vehicleHeroImage
                    .frame(maxWidth: .infinity)
                    .frame(height: 180)
            }
            .padding(.horizontal, Metrics.hPad)
            .padding(.bottom, 20)

            cambiarButton
                .padding(.trailing, Metrics.hPad)
                .padding(.bottom, 24)
        }
        .frame(minHeight: Metrics.heroMinHeight)
    }

    private var headerRow: some View {
        HStack(alignment: .center) {
            Text("Tienda")
                .font(theme.typography.title2.weight(.bold))
                .foregroundStyle(Color.white)

            Spacer(minLength: 12)

            searchButton
        }
    }

    private var searchButton: some View {
        Button {
            // Screen 2+ — search flow.
        } label: {
            searchIcon
                .frame(width: 40, height: 40)
                .background(FigmaColor.searchBackground)
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Buscar")
    }

    @ViewBuilder
    private var searchIcon: some View {
        if UIImage(named: Asset.iconSearch) != nil {
            Image(Asset.iconSearch)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 18, height: 18)
                .foregroundStyle(Color.white)
        } else {
            Image(systemName: "magnifyingglass")
                .font(.body.weight(.medium))
                .foregroundStyle(Color.white)
        }
    }

    private var vehicleHeroImage: some View {
        Group {
            if UIImage(named: Asset.heroVehicle) != nil {
                Image(Asset.heroVehicle)
            } else {
                Image(Asset.heroVehicleFallback)
            }
        }
        .resizable()
        .scaledToFit()
        .accessibilityHidden(true)
    }

    private var cambiarButton: some View {
        Button {
            // Vehicle picker — wired in a later screen of the store flow.
        } label: {
            HStack(spacing: 4) {
                Image(Asset.iconExchange)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                Text("Cambiar")
                    .font(theme.typography.bodyMedium)
            }
            .foregroundStyle(Color(hex: "#F2F4F5"))
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.black.opacity(0.35))
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Cambiar vehículo")
    }

    private var productGridSection: some View {
        VStack(alignment: .leading, spacing: Metrics.gridSpacing) {
            accessoryGrid
        }
        .padding(.horizontal, Metrics.hPad)
        .padding(.top, 20)
        .padding(.bottom, theme.spacing.xl)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
    }

    @ViewBuilder
    private var accessoryGrid: some View {
        if viewModel.isLoading && viewModel.accessories.isEmpty {
            ProgressView()
                .frame(maxWidth: .infinity)
                .padding(.top, theme.spacing.xl)
        } else if let errorMessage = viewModel.errorMessage, viewModel.accessories.isEmpty {
            Text(errorMessage)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.error.base)
                .frame(maxWidth: .infinity, alignment: .leading)
        } else if viewModel.accessories.isEmpty {
            Text("No hay accesorios disponibles.")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textSecondary)
        } else {
            LazyVGrid(columns: gridColumns, spacing: Metrics.gridSpacing) {
                ForEach(Array(viewModel.accessories.enumerated()), id: \.element.id) { index, accessory in
                    StoreAccessoryGridCardView(
                        accessory: accessory,
                        style: index.isMultiple(of: 2) ? .featuredDark : .standardLight,
                        onTap: {
                            router.push(.storeAccessoryDetail(accessoryId: accessory.id))
                        }
                    )
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        StoreView(viewModel: .preview())
    }
    .applyTheme(.euroshop)
}
