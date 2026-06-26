import DesignSystem
import SwiftUI

struct StoreAccessoryGridCardView: View {
    enum Style {
        case featuredDark
        case standardLight
    }

    let accessory: Accessory
    let style: Style
    var onTap: (() -> Void)?

    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let darkBackground = Color(hex: "#0C0E10")
        static let lightBackground = Color.white
        static let lightBorder = Color(hex: "#F0F0F0")
        static let lightTitle = Color(hex: "#525252")
        static let cardShadow = Color.black.opacity(0.08)
    }

    private enum Metrics {
        static let radius: CGFloat = 8
        static let imageHeight: CGFloat = 120
        static let padding: CGFloat = 12
    }

    var body: some View {
        Button {
            onTap?()
        } label: {
            ZStack(alignment: .bottomTrailing) {
                VStack(alignment: .leading, spacing: 0) {
                    Text(accessory.name)
                        .font(theme.typography.bodyLarge)
                        .foregroundStyle(titleColor)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.bottom, Metrics.padding)

                    Spacer(minLength: 0)

                    Text(accessory.storeGridPriceLabel)
                        .font(theme.typography.title2)
                        .foregroundStyle(titleColor)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(Metrics.padding)
                .frame(maxWidth: .infinity, minHeight: 220, alignment: .topLeading)

                accessoryImage
                    .frame(width: 120, height: Metrics.imageHeight)
                    .padding([.trailing, .bottom], 8)
            }
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous))
            .overlay {
                if style == .standardLight {
                    RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous)
                        .stroke(FigmaColor.lightBorder, lineWidth: 1)
                }
            }
            .shadow(color: FigmaColor.cardShadow, radius: 8, x: 0, y: 0)
        }
        .buttonStyle(.plain)
    }

    private var titleColor: Color {
        switch style {
        case .featuredDark:
            return .white
        case .standardLight:
            return FigmaColor.lightTitle
        }
    }

    private var backgroundColor: Color {
        switch style {
        case .featuredDark:
            return FigmaColor.darkBackground
        case .standardLight:
            return FigmaColor.lightBackground
        }
    }

    @ViewBuilder
    private var accessoryImage: some View {
        if let imageURL = StoreRemoteImageURL.url(from: accessory.imagePath) {
            AsyncImage(url: imageURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                case .failure:
                    imagePlaceholder
                case .empty:
                    ZStack {
                        imagePlaceholder
                        ProgressView()
                            .tint(titleColor)
                    }
                @unknown default:
                    imagePlaceholder
                }
            }
        } else {
            imagePlaceholder
        }
    }

    private var imagePlaceholder: some View {
        ZStack {
            theme.colors.grey.lighter.opacity(style == .featuredDark ? 0.15 : 1)
            Image(systemName: "photo")
                .font(.title3)
                .foregroundStyle(titleColor.opacity(0.45))
        }
    }
}
