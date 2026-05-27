import DesignSystem
import SwiftUI

struct HelpFaqSectionView: View {
    let items: [HelpFaqItem]
    let isExpanded: (HelpFaqItem) -> Bool
    let onToggle: (HelpFaqItem) -> Void
    @Environment(\.theme) private var theme

    private enum Asset {
        static let chevron = "HelpIconFaqChevron"
    }

    private enum FigmaColor {
        static let sectionTitle = Color(hex: "#101828")
        static let question = Color(hex: "#101828")
        static let answer = Color(hex: "#4A5565")
        static let border = Color(hex: "#E5E7EB")
        static let divider = Color(hex: "#F3F4F6")
        static let chevron = Color(hex: "#99A1AF")
    }

    private enum Metrics {
        static let cardRadius: CGFloat = 14
        static let rowHPadding: CGFloat = 20
        static let answerTopPadding: CGFloat = 17
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Preguntas frecuentes")
                .font(theme.typography.bodyLarge.weight(.bold))
                .foregroundStyle(FigmaColor.sectionTitle)

            VStack(spacing: 0) {
                ForEach(items) { item in
                    faqRow(item, isLast: item.id == items.last?.id)
                }
            }
            .overlay {
                RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous)
                    .stroke(FigmaColor.border, lineWidth: 1)
            }
            .clipShape(RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous))
            .shadow(color: Color.black.opacity(0.1), radius: 1, x: 0, y: 1)
        }
    }

    @ViewBuilder
    private func faqRow(_ item: HelpFaqItem, isLast: Bool) -> some View {
        let expanded = isExpanded(item)

        VStack(spacing: 0) {
            Button {
                onToggle(item)
            } label: {
                HStack(alignment: .center) {
                    Text(item.question)
                        .font(theme.typography.bodyLarge)
                        .foregroundStyle(FigmaColor.question)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    Image(Asset.chevron)
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(FigmaColor.chevron)
                        .rotationEffect(.degrees(expanded ? 180 : 0))
                }
                .padding(.horizontal, Metrics.rowHPadding)
                .padding(.vertical, 20)
            }
            .buttonStyle(.plain)

            if expanded, !item.answerBlocks.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(Array(item.answerBlocks.enumerated()), id: \.offset) { _, block in
                        switch block {
                        case .paragraph(let text):
                            Text(text)
                                .font(theme.typography.bodyMedium)
                                .foregroundStyle(FigmaColor.answer)
                                .fixedSize(horizontal: false, vertical: true)
                        case .bullet(let text):
                            HStack(alignment: .top, spacing: 8) {
                                Text("•")
                                Text(text)
                                    .font(theme.typography.bodyMedium)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .foregroundStyle(FigmaColor.answer)
                            .padding(.leading, 8)
                        }
                    }
                }
                .padding(.horizontal, Metrics.rowHPadding)
                .padding(.top, Metrics.answerTopPadding)
                .padding(.bottom, 20)
                .overlay(alignment: .top) {
                    Rectangle()
                        .fill(FigmaColor.divider)
                        .frame(height: 1)
                }
            }

            if !isLast {
                Rectangle()
                    .fill(FigmaColor.divider)
                    .frame(height: 1)
            }
        }
        .background(theme.colors.surface)
    }
}
