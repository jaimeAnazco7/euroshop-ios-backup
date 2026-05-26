import Foundation

enum AppointmentHistoryTab: String, CaseIterable, Sendable {
    case upcoming
    case closed
}

extension AppointmentHistoryTab {
    var title: String {
        switch self {
        case .upcoming: "Próximos"
        case .closed: "Cerrados"
        }
    }
}
