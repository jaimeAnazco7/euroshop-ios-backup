import Foundation
import Observation

@Observable
@MainActor
final class AppointmentTimeSelectionViewModel {
    private(set) var draft: AppointmentBookingDraft
    private(set) var timeSlots: [String] = []
    var selectedTimeLabel: String?

    init(draft: AppointmentBookingDraft) {
        self.draft = draft
        self.selectedTimeLabel = draft.selectedTimeLabel ?? AppointmentBookingMockDefaults.defaultTimeLabel
        syncDraftTime()
    }

    var canContinue: Bool {
        selectedTimeLabel != nil
    }

    func load() async {
        try? await Task.sleep(for: .milliseconds(150))
        timeSlots = AppointmentBookingMockDefaults.timeSlots
        if selectedTimeLabel == nil {
            selectedTimeLabel = AppointmentBookingMockDefaults.defaultTimeLabel
            syncDraftTime()
        }
    }

    func selectTime(_ label: String) {
        selectedTimeLabel = label
        syncDraftTime()
    }

    func confirmBooking() {
        guard canContinue else { return }
        syncDraftTime()
    }

    private func syncDraftTime() {
        draft.selectedTimeLabel = selectedTimeLabel
    }

}

extension AppointmentTimeSelectionViewModel {
    static func make(draft: AppointmentBookingDraft) -> AppointmentTimeSelectionViewModel {
        AppointmentTimeSelectionViewModel(draft: draft)
    }
}
