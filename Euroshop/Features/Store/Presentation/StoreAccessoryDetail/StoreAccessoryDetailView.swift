import DesignSystem
import SwiftUI

/// Figma "Tienda - Home" screen 2 — accessory product detail.
struct StoreAccessoryDetailView: View {
    @State private var viewModel: StoreAccessoryDetailViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: StoreAccessoryDetailViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#303030")
        static let description = Color(hex: "#898D9E")
        static let buyButton = Color(hex: "#0C0E10")
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let backSize: CGFloat = 60
        static let buyButtonHeight: CGFloat = 52
        static let buyButtonRadius: CGFloat = 12
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            theme.colors.background
                .ignoresSafeArea()

            if viewModel.isLoading && viewModel.accessory == nil {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let errorMessage = viewModel.errorMessage, viewModel.accessory == nil {
                Text(errorMessage)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.error.base)
                    .padding(.horizontal, Metrics.hPad)
                    .padding(.top, 100)
            } else if let accessory = viewModel.accessory {
                ScrollView {
                    VStack(alignment: .leading, spacing: theme.spacing.lg) {
                        Spacer(minLength: Metrics.backSize)

                        StoreAccessoryImageGalleryView(
                            items: viewModel.galleryItems,
                            selectedIndex: $viewModel.selectedGalleryIndex
                        )

                        VStack(alignment: .leading, spacing: 12) {
                            Text(accessory.name)
                                .font(theme.typography.title2)
                                .foregroundStyle(FigmaColor.title)
                                .fixedSize(horizontal: false, vertical: true)

                            Text(accessory.storeDetailPriceLabel)
                                .font(theme.typography.title2)
                                .foregroundStyle(FigmaColor.title)

                            Text(accessory.displayDescription)
                                .font(theme.typography.bodyMedium)
                                .foregroundStyle(FigmaColor.description)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(.horizontal, Metrics.hPad)

                        buyButton
                            .padding(.horizontal, Metrics.hPad)
                            .padding(.bottom, theme.spacing.xl)
                    }
                }
                .scrollBounceBehavior(.basedOnSize)
                .scrollIndicators(.hidden)
            }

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

    private var buyButton: some View {
        Button {
            router.push(.storeCheckoutSummary(accessoryId: viewModel.accessoryId))
        } label: {
            Text("Comprar Ahora")
                .font(theme.typography.button)
                .foregroundStyle(Color.white)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.buyButtonHeight)
                .background(FigmaColor.buyButton)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.buyButtonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Comprar ahora")
    }
}

#Preview {
    NavigationStack {
        StoreAccessoryDetailView(viewModel: .preview())
    }
    .applyTheme(.euroshop)
    .environment(AppRouter())
}
