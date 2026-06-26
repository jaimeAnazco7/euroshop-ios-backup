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
    /// Raw `urlImagen` / gallery path from API (not prefixed in Data until backend confirms format).
    let imagePath: String?
    /// All gallery image paths (primary first). From API `imagenes[]`.
    let imagePaths: [String]
    let categoryLabels: [String]
    let isInStock: Bool
}
