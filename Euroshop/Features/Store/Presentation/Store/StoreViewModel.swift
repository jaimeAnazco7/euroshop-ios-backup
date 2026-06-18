import Foundation
import Observation

@Observable
@MainActor
final class StoreViewModel {
    private(set) var accessories: [Accessory] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    var searchText: String = ""
    var inStockOnly = false

    private let getAccessories: GetAccessoriesUseCase
    private var searchTask: Task<Void, Never>?

    init(getAccessories: GetAccessoriesUseCase) {
        self.getAccessories = getAccessories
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

    func submitSearch() {
        searchTask?.cancel()
        searchTask = Task {
            try? await Task.sleep(for: .milliseconds(350))
            guard !Task.isCancelled else { return }
            await load()
        }
    }

    func toggleInStockOnly() {
        inStockOnly.toggle()
        Task { await load() }
    }

    private var currentFilter: AccessoryListFilter {
        AccessoryListFilter(
            searchText: searchText,
            brandId: nil,
            modelId: nil,
            inStockOnly: inStockOnly ? true : nil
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
