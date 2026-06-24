import Foundation

struct Accessory: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let description: String?
    let price: Double?
    let finalPrice: Double?
    let stock: Int?
    let currencyLabel: String?
    let brandLabel: String?
    let modelLabel: String?
    let imageURL: URL?
    /// All gallery images (primary first). From API `imagenes[]`.
    let imageURLs: [URL]
    let categoryLabels: [String]
    let isInStock: Bool
}
