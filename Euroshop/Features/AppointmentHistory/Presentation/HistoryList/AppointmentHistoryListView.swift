import SwiftUI
import UIKit
import DesignSystem

/// Appointment history list — Figma "Historial Citas" (screen 1 of flow).
struct AppointmentHistoryListView: View {
    @State private var viewModel: AppointmentHistoryListViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: AppointmentHistoryListViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum HomeAsset {
        static let iconMenu = "HomeDashboardIconMenu"
        static let iconNotification = "HomeDashboardIconNotification"
        static let headerAvatar = "HomeDashboardHeaderAvatar"
    }

    private enum Asset {
        static let iconSearch = "AppointmentHistoryIconSearch"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#404649")
        static let subtitle = Color(hex: "#525252")
        static let searchBorder = Color(hex: "#D1D5DC")
        static let searchPlaceholder = Color(hex: "#0A0A0A")
        static let tabSelected = Color(hex: "#000000")
        static let tabUnselectedText = Color(hex: "#364153")
        static let tabUnselectedBorder = Color(hex: "#D1D5DC")
    }

    private enum Copy {
        static let screenTitle = "Historial de Citas"
        static let subtitle = "Lorem ipsum dolor sit amet consectetur."
        static let searchPlaceholder = "Buscar por número de cita o vehículo..."
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let contentTopPad: CGFloat = 8
        static let searchHeight: CGFloat = 49
        static let searchRadius: CGFloat = 14
        static let tabHeight: CGFloat = 44
        static let tabRadius: CGFloat = 14
    }

    var body: some View {
        VStack(spacing: 0) {
            historyTopBar
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    titleBlock
                    searchField
                    tabSelector
                    if viewModel.filteredItems.isEmpty {
                        emptyState
                    } else {
                        ForEach(viewModel.filteredItems) { item in
                            Button {
                                openDetail(for: item)
                            } label: {
                                AppointmentHistoryCardView(item: item)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal, Metrics.hPad)
                .padding(.top, Metrics.contentTopPad)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)
        }
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .task { await viewModel.load() }
    }

    private func openDetail(for item: AppointmentHistoryItem) {
        let detail = AppointmentHistoryDetail.from(listItem: item)
        router.push(.appointmentHistoryDetail(detail: detail))
    }

    private var historyTopBar: some View {
        HStack(spacing: theme.spacing.md) {
            Button {
                dismiss()
            } label: {
                Image(HomeAsset.iconMenu)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 22, height: 22)
                    .foregroundStyle(theme.colors.textOnPrimary)
                    .frame(width: 44, height: 44)
                    .background(theme.colors.dark.darker)
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Volver al inicio")

            Text("Hola \(viewModel.userFirstName)")
                .font(theme.typography.title2)
                .foregroundStyle(theme.colors.textPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.85)

            Spacer(minLength: 8)

            ZStack(alignment: .topTrailing) {
                Image(HomeAsset.iconNotification)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 22, height: 22)
                    .foregroundStyle(theme.colors.textPrimary)
                Circle()
                    .fill(theme.colors.error.base)
                    .frame(width: 8, height: 8)
                    .offset(x: 2, y: -2)
            }
            .accessibilityLabel("Notificaciones")

            headerAvatarView
        }
        .padding(.horizontal, Metrics.hPad)
        .padding(.vertical, 8)
    }

    @ViewBuilder
    private var headerAvatarView: some View {
        if UIImage(named: HomeAsset.headerAvatar) != nil {
            Image(HomeAsset.headerAvatar)
                .resizable()
                .scaledToFill()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
                .overlay(Circle().stroke(theme.colors.border, lineWidth: 1))
        } else {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 40))
                .foregroundStyle(theme.colors.grey.darkest)
        }
        .accessibilityLabel("Perfil")
    }

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(Copy.screenTitle)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 36))
                .fontWeight(.bold)
                .foregroundStyle(FigmaColor.title)
                .fixedSize(horizontal: false, vertical: true)

            Text(Copy.subtitle)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
        }
        .padding(.leading, 6)
    }

    private var searchField: some View {
        HStack(spacing: 12) {
            catalogIcon(Asset.iconSearch, size: 20)
                .foregroundStyle(Color(hex: "#99A1AF"))
            TextField("", text: $viewModel.searchQuery, prompt: Text(Copy.searchPlaceholder).foregroundStyle(FigmaColor.searchPlaceholder.opacity(0.6)))
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 16))
                .foregroundStyle(FigmaColor.searchPlaceholder)
        }
        .padding(.horizontal, 16)
        .frame(height: Metrics.searchHeight)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.searchRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Metrics.searchRadius, style: .continuous)
                .stroke(FigmaColor.searchBorder, lineWidth: 1)
        )
    }

    private var tabSelector: some View {
        HStack(spacing: 12) {
            ForEach(AppointmentHistoryTab.allCases, id: \.self) { tab in
                tabButton(tab)
            }
        }
    }

    private func tabButton(_ tab: AppointmentHistoryTab) -> some View {
        let isSelected = viewModel.selectedTab == tab
        return Button {
            viewModel.selectedTab = tab
        } label: {
            Text(tab.title)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 16))
                .foregroundStyle(isSelected ? theme.colors.background : FigmaColor.tabUnselectedText)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.tabHeight)
                .background(isSelected ? FigmaColor.tabSelected : theme.colors.surface)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.tabRadius, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: Metrics.tabRadius, style: .continuous)
                        .stroke(isSelected ? Color.clear : FigmaColor.tabUnselectedBorder, lineWidth: 1)
                )
                .shadow(color: isSelected ? Color.black.opacity(0.1) : .clear, radius: 1, x: 0, y: 1)
        }
        .buttonStyle(.plain)
    }

    private var emptyState: some View {
        Text("No hay citas en esta sección.")
            .font(theme.typography.bodyMedium)
            .foregroundStyle(theme.colors.textSecondary)
            .frame(maxWidth: .infinity)
            .padding(.top, 24)
    }

    @ViewBuilder
    private func catalogIcon(_ name: String, size: CGFloat) -> some View {
        if UIImage(named: name) != nil {
            Image(name)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: size, height: size)
        } else {
            Image(systemName: "magnifyingglass")
                .font(.system(size: size * 0.85, weight: .medium))
        }
    }
}

#Preview {
    NavigationStack {
        AppointmentHistoryListView(viewModel: .make())
            .applyTheme(.euroshop)
    }
    .environment(AppRouter())
}
