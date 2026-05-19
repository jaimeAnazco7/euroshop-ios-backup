final class WorkshopRepositoryImpl: WorkshopRepository, @unchecked Sendable {
    private let dataSource: WorkshopMockDataSource

    init(dataSource: WorkshopMockDataSource = WorkshopMockDataSource()) {
        self.dataSource = dataSource
    }

    func getNearbyWorkshops() async throws -> [Workshop] {
        await dataSource.getNearbyWorkshops()
    }
}
