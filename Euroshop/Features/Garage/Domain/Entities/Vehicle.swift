import Foundation

struct Vehicle: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let brand: String
    let year: Int
    let color: String
    let plate: String
    let description: String
    /// Optional PostScript name of a TypographyTokens preset (e.g. "mazda", "toyota").
    /// Nil means the app default typography is used.
    let typographyTheme: String?
}
