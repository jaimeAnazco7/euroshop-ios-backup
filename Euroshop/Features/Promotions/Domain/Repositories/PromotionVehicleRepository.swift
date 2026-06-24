import Foundation

protocol PromotionVehicleRepository: Sendable {
    func fetchVehicles() async throws -> [PromotionVehicle]
}
