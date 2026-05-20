protocol VehicleRepository: Sendable {
    func getVehicles() async throws -> [Vehicle]
    func addVehicle(plate: String) async throws -> Vehicle
}
