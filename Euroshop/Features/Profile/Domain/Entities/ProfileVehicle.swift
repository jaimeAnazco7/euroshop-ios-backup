import Foundation

struct ProfileVehicle: Sendable, Equatable {
    let id: String
    let licensePlate: String?
    let brand: String?
    let model: String?
    let isLastSelected: Bool
}
