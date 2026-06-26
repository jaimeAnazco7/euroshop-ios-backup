import Foundation

struct ProfileAppointment: Sendable, Equatable {
    let id: String
    let scheduledAt: Date?
    let description: String?
    let status: String?
}
