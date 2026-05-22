import Foundation

protocol GarageOverviewRepository: Sendable {
    func fetchOverview(vehicleId: String) async throws -> GarageOverview?
}
