import DesignSystem
import SwiftUI

/// Help screen — Figma «Ayuda» (contact options + FAQ accordion).
struct HelpView: View {
    @State private var viewModel: HelpViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss

    init(viewModel: HelpViewModel) {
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
        static let sectionSpacing: CGFloat = 24
        static let contactSpacing: CGFloat = 16
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            theme.colors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: Metrics.sectionSpacing) {
                    headerBlock
                    contactOptionsSection
                    faqSection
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
            Text("Ayuda")
                .font(theme.typography.title2)
                .foregroundStyle(FigmaColor.screenTitle)
                .fixedSize(horizontal: false, vertical: true)

            Text("Elige la opción que mejor se adapte a tus necesidades")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
                .fixedSize(horizontal: false, vertical: true)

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
    private var contactOptionsSection: some View {
        if viewModel.isLoading {
            ProgressView("Cargando ayuda…")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textSecondary)
                .frame(maxWidth: .infinity, minHeight: 80)
        } else {
            VStack(spacing: Metrics.contactSpacing) {
                ForEach(viewModel.contactOptions) { option in
                    HelpContactOptionRowView(option: option) {
                        viewModel.selectContactOption(option)
                    }
                }
            }
        }
    }

    @ViewBuilder
    private var faqSection: some View {
        if !viewModel.faqItems.isEmpty {
            HelpFaqSectionView(
                items: viewModel.faqItems,
                isExpanded: viewModel.isFaqExpanded,
                onToggle: viewModel.toggleFaq
            )
        }
    }
}

#Preview {
    HelpView(viewModel: .make())
        .applyTheme(.euroshop)
}
