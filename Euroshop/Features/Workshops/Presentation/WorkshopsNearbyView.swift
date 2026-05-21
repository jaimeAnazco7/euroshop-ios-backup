import SwiftUI
import UIKit
import DesignSystem

/// Appointment booking step 1 — Figma "Agendar Cita" (map + workshop picker sheet).
struct WorkshopsNearbyView: View {
    @State private var viewModel: WorkshopsNearbyViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: WorkshopsNearbyViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let mapLight = "WorkshopsMapLight"
        static let mapPin = "WorkshopsMapPin"
        static let mapRadar = "WorkshopsMapRadar"
        static let mapUserLocation = "WorkshopsMapUserLocation"
        static let iconBack = "WorkshopsIconBack"
        static let iconWash = "WorkshopsIconFilterWash"
        static let iconMaintenance = "WorkshopsIconFilterMaintenance"
        static let iconPaint = "WorkshopsIconFilterPaint"
        static let iconPlating = "WorkshopsIconFilterPlating"
        static let iconGPS = "WorkshopsIconGPS"
        static let iconCalendar = "WorkshopsIconCalendar"
    }

    private enum Metrics {
        static let hPad: CGFloat = 24
        static let sheetTopRadius: CGFloat = 24
        static let mapHeightRatio: CGFloat = 0.49
        static let backButtonSize: CGFloat = 44
        static let dragHandleWidth: CGFloat = 200
        static let dragHandleHeight: CGFloat = 4
        static let chipWidth: CGFloat = 79
        static let chipHeight: CGFloat = 68
        static let chipRowGap: CGFloat = 12
        static let cardRadius: CGFloat = 24
        static let scheduleButtonHeight: CGFloat = 33
    }

    /// Screen-specific colors from Figma "Talleres disponibles" (HEX via DesignSystem).
    private enum FigmaColor {
        static let chipUnselectedBackground = Color(hex: "#F8FDFF")
        static let chipUnselectedBorder = Color(hex: "#F2F4F5")
        static let chipSelectedBorder = Color(hex: "#404649")
        static let addressText = Color(hex: "#898D9E")
        static let nearBadgeBackground = Color(hex: "#E2F1FF")
        static let nearBadgeText = Color(hex: "#191C21")
        static let scheduleButtonBackground = Color(hex: "#191C21")
        static let dragHandle = Color(hex: "#DDE2E5")
        static let mapFallback = Color(hex: "#E8ECF0")
    }

    private enum Copy {
        static let categoryHint =
            "Lorem ipsum dolor sit amet consectetur. Tincidunt ante vestibulum nunc vestibulum nunc  et id justo."
        static let preferredWorkshopBadge = "TALLER PREFERIDO"
    }

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .top) {
                VStack(spacing: 0) {
                    mapSection(height: geometry.size.height * Metrics.mapHeightRatio)
                    bottomSheet
                }

                backButton
                    .padding(.leading, Metrics.hPad)
                    .padding(.top, 12)
            }
        }
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .task { await viewModel.load() }
    }

    // MARK: - Map (Figma static light map + pins + user radar)

    private func mapSection(height: CGFloat) -> some View {
        GeometryReader { proxy in
            ZStack {
                mapBackground
                    .frame(width: proxy.size.width, height: height)
                    .clipped()

                if viewModel.isLoaded {
                    Image(Asset.mapRadar)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 180, height: 180)
                        .position(x: proxy.size.width * 0.48, y: height * 0.52)

                    Image(Asset.mapUserLocation)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 64, height: 64)
                        .position(x: proxy.size.width * 0.48, y: height * 0.52)

                    Image(Asset.mapPin)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 48, height: 56)
                        .position(x: proxy.size.width * 0.28, y: height * 0.38)

                    Image(Asset.mapPin)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 48, height: 56)
                        .position(x: proxy.size.width * 0.62, y: height * 0.32)

                    Image(Asset.mapPin)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 48, height: 56)
                        .position(x: proxy.size.width * 0.78, y: height * 0.46)
                } else {
                    ProgressView()
                }
            }
        }
        .frame(height: height)
    }

    @ViewBuilder
    private var mapBackground: some View {
        if UIImage(named: Asset.mapLight) != nil {
            Image(Asset.mapLight)
                .resizable()
                .scaledToFill()
        } else {
            FigmaColor.mapFallback
        }
    }

    private var backButton: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                catalogIcon(Asset.iconBack, size: 24)
                    .rotationEffect(.degrees(180))
                    .foregroundStyle(theme.colors.textPrimary)
                    .frame(width: Metrics.backButtonSize, height: Metrics.backButtonSize)
                    .background(theme.colors.surface)
                    .clipShape(Circle())
                    .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 1)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Volver")
            Spacer()
        }
    }

    // MARK: - Bottom sheet

    private var bottomSheet: some View {
        VStack(spacing: 0) {
            Capsule()
                .fill(FigmaColor.dragHandle)
                .frame(width: Metrics.dragHandleWidth, height: Metrics.dragHandleHeight)
                .padding(.top, 12)
                .padding(.bottom, 16)

            filterChipsRow
                .padding(.bottom, 12)

            Text(Copy.categoryHint)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.addressText)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 16)

            ScrollView {
                VStack(spacing: 24) {
                    ForEach(viewModel.filteredWorkshops) { workshop in
                        workshopCard(workshop)
                    }
                }
                .padding(.bottom, theme.spacing.lg)
            }
            .scrollIndicators(.hidden)
        }
        .padding(.horizontal, Metrics.hPad)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(theme.colors.surface)
        .clipShape(
            UnevenRoundedRectangle(
                topLeadingRadius: Metrics.sheetTopRadius,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: Metrics.sheetTopRadius
            )
        )
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: -1)
    }

    private var filterChipsRow: some View {
        HStack(spacing: Metrics.chipRowGap) {
            ForEach(WorkshopServiceCategory.allCases, id: \.self) { category in
                filterChip(category)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func filterChip(_ category: WorkshopServiceCategory) -> some View {
        let isSelected = viewModel.selectedCategory == category
        return Button {
            viewModel.selectCategory(category)
        } label: {
            VStack(spacing: 6) {
                catalogIcon(filterAsset(for: category), size: 18)
                    .foregroundStyle(FigmaColor.chipSelectedBorder)
                Text(displayTitle(for: category))
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(FigmaColor.chipSelectedBorder)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 8)
            .frame(width: Metrics.chipWidth, height: Metrics.chipHeight)
            .background(isSelected ? theme.colors.surface : FigmaColor.chipUnselectedBackground)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(
                        isSelected ? FigmaColor.chipSelectedBorder : FigmaColor.chipUnselectedBorder,
                        lineWidth: 1
                    )
            )
            .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 1)
        }
        .buttonStyle(.plain)
    }

    private func workshopCard(_ workshop: Workshop) -> some View {
        ZStack(alignment: .topTrailing) {
            HStack(alignment: .center, spacing: 0) {
                VStack(alignment: .leading, spacing: 17) {
                    VStack(alignment: .leading, spacing: 0) {
                        Text(workshop.name)
                            .font(.custom(TypographyTokens.FontName.din2014Regular, size: 20))
                            .foregroundStyle(FigmaColor.chipSelectedBorder)
                            .lineLimit(2)
                            .minimumScaleFactor(0.85)
                        Text(workshop.address)
                            .font(theme.typography.bodySmall)
                            .foregroundStyle(FigmaColor.addressText)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    scheduleButton(for: workshop)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                VStack(spacing: 7) {
                    catalogIcon(Asset.iconGPS, size: 24)
                        .foregroundStyle(FigmaColor.nearBadgeText)
                    Text(distanceLabel(for: workshop))
                        .font(theme.typography.bodyLarge)
                        .foregroundStyle(FigmaColor.nearBadgeText)
                }
                .frame(width: 48)
            }

            if workshop.isPreferredWorkshop {
                Text(Copy.preferredWorkshopBadge)
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(FigmaColor.nearBadgeText)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(FigmaColor.nearBadgeBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .shadow(color: Color.black.opacity(0.08), radius: 4, x: 0, y: 1)
                    .offset(x: -4, y: -8)
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 16)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous))
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 0)
    }

    private func scheduleButton(for workshop: Workshop) -> some View {
        Button {
            router.push(.appointmentBookingAdvisor(workshop: AppointmentWorkshopSnapshot(workshop: workshop)))
        } label: {
            HStack(spacing: 6) {
                catalogIcon(Asset.iconCalendar, size: 16)
                    .foregroundStyle(theme.colors.background)
                Text("Agendar Cita")
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(theme.colors.background)
            }
            .padding(.horizontal, 12)
            .frame(height: Metrics.scheduleButtonHeight)
            .background(FigmaColor.scheduleButtonBackground)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(FigmaColor.chipUnselectedBorder, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Helpers

    @ViewBuilder
    private func catalogIcon(_ name: String, size: CGFloat) -> some View {
        if UIImage(named: name) != nil {
            Image(name)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: size, height: size)
        } else {
            Image(systemName: "circle")
                .font(.system(size: size * 0.7))
        }
    }

    private func filterAsset(for category: WorkshopServiceCategory) -> String {
        switch category {
        case .wash: Asset.iconWash
        case .maintenance: Asset.iconMaintenance
        case .paint: Asset.iconPaint
        case .plating: Asset.iconPlating
        }
    }

    private func displayTitle(for category: WorkshopServiceCategory) -> String {
        switch category {
        case .wash: "Lavado"
        case .maintenance: "Mantenim."
        case .paint: "Pintura"
        case .plating: "Plateado"
        }
    }

    private func distanceLabel(for workshop: Workshop) -> String {
        String(format: "%.1f KM", workshop.distanceKm)
    }
}

#Preview {
    NavigationStack {
        WorkshopsNearbyView(viewModel: .make())
            .applyTheme(.euroshop)
    }
    .environment(AppRouter())
}
