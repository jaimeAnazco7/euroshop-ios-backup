import Foundation

struct AddVehicleUseCase: Sendable {
    private let repository: VehicleRepository

    init(repository: VehicleRepository) {
        self.repository = repository
    }

    func execute(plate: String) async throws -> Vehicle {
        try await repository.addVehicle(plate: plate)
    }
}
