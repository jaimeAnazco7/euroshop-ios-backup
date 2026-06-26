import Foundation

struct StoreCatalogFilterOption: Identifiable, Hashable, Sendable {
    let id: String
    let title: String
    let categoryID: String?

    init(id: String, title: String, categoryID: String? = nil) {
        self.id = id
        self.title = title
        self.categoryID = categoryID
    }

    static let figmaDefaults: [StoreCatalogFilterOption] = [
        StoreCatalogFilterOption(id: "newest", title: "Mas Nuevo"),
        StoreCatalogFilterOption(id: "used", title: "Usados"),
        StoreCatalogFilterOption(id: "filter-03", title: "Filtro 03"),
        StoreCatalogFilterOption(id: "last-filter", title: "Ultimo filtro"),
    ]
}
