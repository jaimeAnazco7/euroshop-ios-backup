import Foundation
import Observation

@Observable
@MainActor
final class AppointmentBookingSummaryViewModel {
    private(set) var draft: AppointmentBookingDraft

    init(draft: AppointmentBookingDraft) {
        self.draft = draft
    }

    var canConfirm: Bool {
        draft.isReadyForSummary
    }

    var workshopName: String { draft.workshop.name }
    var workshopAddress: String { draft.workshop.address }
    var advisorName: String { draft.selectedAdvisorName ?? "—" }
    var timeLabel: String { draft.selectedTimeLabel ?? "—" }
    var dateLabel: String { draft.formattedSelectedDate ?? "—" }

    /// Success screen — wired when `pantalla_agendar_Cita_exito` is implemented.
    func confirmAppointment() {
        guard canConfirm else { return }
    }
}

extension AppointmentBookingSummaryViewModel {
    static func make(draft: AppointmentBookingDraft) -> AppointmentBookingSummaryViewModel {
        AppointmentBookingSummaryViewModel(draft: draft)
    }
}
