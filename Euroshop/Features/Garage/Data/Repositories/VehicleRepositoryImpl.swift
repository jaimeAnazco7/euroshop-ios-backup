final class VehicleRepositoryImpl: VehicleRepository, @unchecked Sendable {
    private let dataSource: VehicleMockDataSource

    init(dataSource: VehicleMockDataSource = .shared) {
        self.dataSource = dataSource
    }

    func getVehicles() async throws -> [Vehicle] {
        await dataSource.getVehicles()
    }

    func addVehicle(plate: String) async throws -> Vehicle {
        await dataSource.addVehicle(plate: plate)
    }
}
