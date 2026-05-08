protocol VehicleRepository: Sendable {
    func getVehicles() async throws -> [Vehicle]
}
