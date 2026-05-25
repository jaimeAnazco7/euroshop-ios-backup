import Foundation

struct Workshop: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let address: String
    let distanceKm: Double
    let isPreferredWorkshop: Bool
    let categories: Set<WorkshopServiceCategory>
    let latitude: Double
    let longitude: Double
}
