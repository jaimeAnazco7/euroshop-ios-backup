import DesignSystem
import SwiftUI

struct StoreAccessoryImageGalleryView: View {
    let items: [StoreAccessoryDetailViewModel.GalleryItem]
    @Binding var selectedIndex: Int
    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let dotActive = Color(hex: "#0C0E10")
        static let dotInactive = Color(hex: "#DDE2E5")
        static let thumbBorder = Color(hex: "#0C0E10")
    }

    private enum Metrics {
        static let mainHeight: CGFloat = 280
        static let thumbSize: CGFloat = 72
        static let thumbRadius: CGFloat = 12
        static let dotWidthActive: CGFloat = 32
        static let dotWidthInactive: CGFloat = 14
        static let dotHeight: CGFloat = 6
    }

    var body: some View {
        VStack(spacing: 16) {
            mainImage
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.mainHeight)

            if items.count > 1 {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                            thumbnail(item, isSelected: index == selectedIndex)
                                .onTapGesture { selectedIndex = index }
                        }
                    }
                    .padding(.horizontal, 2)
                }

                HStack(spacing: 4) {
                    ForEach(items.indices, id: \.self) { index in
                        Capsule()
                            .fill(index == selectedIndex ? FigmaColor.dotActive : FigmaColor.dotInactive)
                            .frame(
                                width: index == selectedIndex ? Metrics.dotWidthActive : Metrics.dotWidthInactive,
                                height: Metrics.dotHeight
                            )
                    }
                }
            }
        }
    }

    @ViewBuilder
    private var mainImage: some View {
        if items.isEmpty {
            placeholder
        } else {
            galleryImage(items[selectedIndex])
        }
    }

    private func thumbnail(_ item: StoreAccessoryDetailViewModel.GalleryItem, isSelected: Bool) -> some View {
        galleryImage(item)
            .frame(width: Metrics.thumbSize, height: Metrics.thumbSize)
            .clipShape(RoundedRectangle(cornerRadius: Metrics.thumbRadius, style: .continuous))
            .overlay {
                if isSelected {
                    RoundedRectangle(cornerRadius: Metrics.thumbRadius, style: .continuous)
                        .stroke(FigmaColor.thumbBorder, lineWidth: 2)
                }
            }
    }

    @ViewBuilder
    private func galleryImage(_ item: StoreAccessoryDetailViewModel.GalleryItem) -> some View {
        switch item {
        case .remote(let url):
            AsyncImage(url: url) { phase in
                switch phase {
                case .success(let image):
                    image.resizable().scaledToFit()
                case .failure:
                    placeholder
                case .empty:
                    ZStack {
                        placeholder
                        ProgressView()
                    }
                @unknown default:
                    placeholder
                }
            }
        case .asset(let name):
            Image(name)
                .resizable()
                .scaledToFit()
        }
    }

    private var placeholder: some View {
        ZStack {
            theme.colors.grey.lighter
            Image(systemName: "photo")
                .font(.title2)
                .foregroundStyle(theme.colors.grey.darkest.opacity(0.4))
        }
    }
}
