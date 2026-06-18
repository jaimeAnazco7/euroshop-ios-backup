import Foundation

struct AccessoryListFilter: Sendable, Equatable {
    var searchText: String?
    var brandId: String?
    var modelId: String?
    var inStockOnly: Bool?
}
