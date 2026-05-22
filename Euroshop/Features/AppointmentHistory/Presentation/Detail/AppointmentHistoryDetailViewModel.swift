import Foundation
import Observation

@Observable
@MainActor
final class AppointmentHistoryDetailViewModel {
    private(set) var detail: AppointmentHistoryDetail

    init(detail: AppointmentHistoryDetail) {
        self.detail = detail
    }

    func confirmAppointment() {}
    func rescheduleAppointment() {}
    func cancelAppointment() {}

    static func make(detail: AppointmentHistoryDetail) -> AppointmentHistoryDetailViewModel {
        AppointmentHistoryDetailViewModel(detail: detail)
    }
}
