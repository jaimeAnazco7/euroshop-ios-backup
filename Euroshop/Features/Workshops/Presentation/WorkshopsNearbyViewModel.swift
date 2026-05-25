import Foundation
import Observation

@Observable
@MainActor
final class WorkshopsNearbyViewModel {
    private(set) var workshops: [Workshop] = []
    private(set) var isLoaded = false
    var selectedCategory: WorkshopServiceCategory = .wash

    private let getNearbyWorkshopsUseCase: GetNearbyWorkshopsUseCase

    init(getNearbyWorkshopsUseCase: GetNearbyWorkshopsUseCase) {
        self.getNearbyWorkshopsUseCase = getNearbyWorkshopsUseCase
    }

    var filteredWorkshops: [Workshop] {
        workshops
            .filter { $0.categories.contains(selectedCategory) }
            .sorted { $0.distanceKm < $1.distanceKm }
    }

    func load() async {
        guard let list = try? await getNearbyWorkshopsUseCase.execute(), !list.isEmpty else { return }
        workshops = list
        isLoaded = true
    }

    func selectCategory(_ category: WorkshopServiceCategory) {
        selectedCategory = category
    }

}

extension WorkshopsNearbyViewModel {
    static func make() -> WorkshopsNearbyViewModel {
        let repository = WorkshopRepositoryImpl()
        let useCase = GetNearbyWorkshopsUseCase(repository: repository)
        return WorkshopsNearbyViewModel(getNearbyWorkshopsUseCase: useCase)
    }
}
