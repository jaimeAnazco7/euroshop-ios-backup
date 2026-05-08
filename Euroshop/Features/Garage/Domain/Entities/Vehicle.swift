import Foundation

struct Vehicle: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let brand: String
    let year: Int
    let color: String
    let plate: String
    let description: String
    /// Key that maps to a Theme variant (e.g. "playfair", "cossette"). Nil uses the app default theme.
    let themeVariant: String?
}
