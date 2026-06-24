import Foundation
import Observation

@Observable
@MainActor
final class StoreViewModel {
    private(set) var accessories: [Accessory] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    let filterOptions: [StoreCatalogFilterOption]
    var selectedFilterID: String

    private let getAccessories: GetAccessoriesUseCase

    init(
        getAccessories: GetAccessoriesUseCase,
        filterOptions: [StoreCatalogFilterOption] = StoreCatalogFilterOption.figmaDefaults
    ) {
        self.getAccessories = getAccessories
        self.filterOptions = filterOptions
        self.selectedFilterID = filterOptions.first?.id ?? "newest"
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            accessories = try await getAccessories.execute(filter: currentFilter)
        } catch {
            accessories = []
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "No se pudieron cargar los accesorios."
        }
    }

    func selectFilter(_ id: String) {
        selectedFilterID = id
        // Chip → API `Categorias` mapping pending functional definition.
    }

    private var currentFilter: AccessoryListFilter {
        AccessoryListFilter(
            searchText: nil,
            brandId: nil,
            modelId: nil,
            inStockOnly: nil
        )
    }
}

extension StoreViewModel {
    static func make(repository: AccessoryRepository) -> StoreViewModel {
        StoreViewModel(getAccessories: GetAccessoriesUseCase(repository: repository))
    }

    static func preview() -> StoreViewModel {
        StoreViewModel(getAccessories: GetAccessoriesUseCase(repository: AccessoryRepositoryImpl.preview))
    }
}
