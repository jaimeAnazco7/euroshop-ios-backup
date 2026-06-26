import DesignSystem
import SwiftUI

struct StoreFilterChipRowView: View {
    let options: [StoreCatalogFilterOption]
    @Binding var selectedID: String
    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let selectedBackground = Color(hex: "#28303F")
        static let selectedBorder = Color(hex: "#F8FDFF")
        static let selectedText = Color(hex: "#F8FDFF")
        static let unselectedBorder = Color(hex: "#353535")
        static let unselectedText = Color(hex: "#DDE2E5")
    }

    private enum Metrics {
        static let height: CGFloat = 35
        static let radius: CGFloat = 62
        static let hPadding: CGFloat = 16
        static let vPadding: CGFloat = 8
    }

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(options) { option in
                    chip(option)
                }
            }
            .padding(.horizontal, 16)
        }
        .padding(.horizontal, -16)
    }

    private func chip(_ option: StoreCatalogFilterOption) -> some View {
        let isSelected = selectedID == option.id

        return Button {
            selectedID = option.id
        } label: {
            Text(option.title)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(isSelected ? FigmaColor.selectedText : FigmaColor.unselectedText)
                .padding(.horizontal, Metrics.hPadding)
                .padding(.vertical, Metrics.vPadding)
                .background(isSelected ? FigmaColor.selectedBackground : Color.clear)
                .clipShape(Capsule())
                .overlay {
                    Capsule()
                        .stroke(
                            isSelected ? FigmaColor.selectedBorder : FigmaColor.unselectedBorder,
                            lineWidth: 1
                        )
                }
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
