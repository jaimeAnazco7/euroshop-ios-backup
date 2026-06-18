import DesignSystem
import SwiftUI

/// Store catalog — lists accessories from `GET /me/accesorios`.
struct StoreView: View {
    @State private var viewModel: StoreViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss

    init(viewModel: StoreViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
    }

    private enum FigmaColor {
        static let screenTitle = Color(hex: "#404649")
        static let subtitle = Color(hex: "#525252")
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
                    searchField
                    inStockToggle
                    accessoryList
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
        VStack(alignment: .leading, spacing: 8) {
            Text("Tienda")
                .font(theme.typography.title1)
                .foregroundStyle(FigmaColor.screenTitle)

            Text("Accesorios y productos para tu vehículo")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var searchField: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(theme.colors.textSecondary)
            TextField("Buscar accesorio", text: $viewModel.searchText)
                .font(theme.typography.bodyMedium)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .onSubmit { viewModel.submitSearch() }
                .onChange(of: viewModel.searchText) { _, _ in
                    viewModel.submitSearch()
                }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.md, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: theme.radius.md, style: .continuous)
                .stroke(theme.colors.border, lineWidth: 1)
        )
    }

    private var inStockToggle: some View {
        Toggle(isOn: Binding(
            get: { viewModel.inStockOnly },
            set: { _ in viewModel.toggleInStockOnly() }
        )) {
            Text("Solo con stock")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textPrimary)
        }
        .toggleStyle(.switch)
    }

    @ViewBuilder
    private var accessoryList: some View {
        if viewModel.isLoading && viewModel.accessories.isEmpty {
            ProgressView()
                .frame(maxWidth: .infinity)
                .padding(.top, theme.spacing.xl)
        } else if let errorMessage = viewModel.errorMessage, viewModel.accessories.isEmpty {
            Text(errorMessage)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.error.base)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, theme.spacing.md)
        } else if viewModel.accessories.isEmpty {
            Text("No hay accesorios disponibles.")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
                .padding(.top, theme.spacing.md)
        } else {
            LazyVStack(spacing: Metrics.listSpacing) {
                ForEach(viewModel.accessories) { accessory in
                    AccessoryCardView(accessory: accessory)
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
