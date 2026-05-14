final class VehicleRepositoryImpl: VehicleRepository, @unchecked Sendable {
    private let dataSource: VehicleMockDataSource

    init(dataSource: VehicleMockDataSource = VehicleMockDataSource()) {
        self.dataSource = dataSource
    }

    func getVehicles() async throws -> [Vehicle] {
        await dataSource.getVehicles()
    }
}
