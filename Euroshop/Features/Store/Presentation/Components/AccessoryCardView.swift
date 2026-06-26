import DesignSystem
import SwiftUI

struct AccessoryCardView: View {
    let accessory: Accessory
    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let title = Color(hex: "#0C0E10")
        static let detail = Color(hex: "#525252")
        static let price = Color(hex: "#28303F")
        static let outOfStock = Color(hex: "#F54900")
        static let cardBorder = Color.black.opacity(0.08)
    }

    private enum Metrics {
        static let radius: CGFloat = 14
        static let imageHeight: CGFloat = 160
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            accessoryImage
            VStack(alignment: .leading, spacing: 8) {
                Text(accessory.name)
                    .font(theme.typography.bodyLarge.weight(.bold))
                    .foregroundStyle(FigmaColor.title)
                    .fixedSize(horizontal: false, vertical: true)

                if let description = accessory.description, !description.isEmpty {
                    Text(description)
                        .font(theme.typography.bodyMedium)
                        .foregroundStyle(FigmaColor.detail)
                        .lineLimit(2)
                }

                HStack(alignment: .firstTextBaseline) {
                    Text(accessory.priceLabel)
                        .font(theme.typography.bodyLarge.weight(.semibold))
                        .foregroundStyle(FigmaColor.price)
                    Spacer(minLength: 8)
                    Text(accessory.stockLabel)
                        .font(theme.typography.bodySmall.weight(.medium))
                        .foregroundStyle(accessory.isInStock ? FigmaColor.detail : FigmaColor.outOfStock)
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
        }
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Metrics.radius, style: .continuous)
                .stroke(FigmaColor.cardBorder, lineWidth: 1)
        )
    }

    @ViewBuilder
    private var accessoryImage: some View {
        if let imageURL = StoreRemoteImageURL.url(from: accessory.imagePath) {
            AsyncImage(url: imageURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    imagePlaceholder
                case .empty:
                    ZStack {
                        imagePlaceholder
                        ProgressView()
                    }
                @unknown default:
                    imagePlaceholder
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: Metrics.imageHeight)
            .clipped()
        } else {
            imagePlaceholder
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.imageHeight)
        }
    }

    private var imagePlaceholder: some View {
        ZStack {
            theme.colors.grey.lighter
            Image(systemName: "photo")
                .font(.title2)
                .foregroundStyle(theme.colors.grey.darkest.opacity(0.45))
        }
    }
}
