import Foundation

protocol WorkshopRepository: Sendable {
    func getNearbyWorkshops() async throws -> [Workshop]
}
